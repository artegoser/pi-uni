from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from threading import Thread
import shutil
import os
from playwright.sync_api import sync_playwright, expect

root = Path(__file__).resolve().parent
screens = root / 'screenshots'
screens.mkdir(exist_ok=True)
server = ThreadingHTTPServer(
    ('127.0.0.1', 0),
    partial(SimpleHTTPRequestHandler, directory=str(root / 'pages')),
)
Thread(target=server.serve_forever, daemon=True).start()
try:
    with sync_playwright() as pw:
        exe = (shutil.which('chromium') or shutil.which('chromium-browser')
               or shutil.which('google-chrome'))
        browser = pw.chromium.launch(executable_path=os.environ.get('CHROMIUM_BIN') or exe)
        page = browser.new_page(viewport={'width': 412, 'height': 892},
                                device_scale_factor=2, is_mobile=True, has_touch=True)
        errors = []
        page.on('pageerror', lambda error: errors.append(str(error)))
        page.goto(f'http://127.0.0.1:{server.server_port}/')
        page.evaluate('document.fonts.ready')
        for component in ('md-gb-button', 'md-gb-icon-button', 'md-gb-list',
                          'md-gb-list-item', 'md-outlined-text-field'):
            assert page.evaluate('(tag) => Boolean(customElements.get(tag))', component), component

        def click(action):
            page.locator(f'[data-action="{action}"]').first.tap()

        def shot(name):
            page.screenshot(path=str(screens / (name + '.png')), animations='disabled')
            assert page.locator('#app').evaluate('(e) => e.scrollWidth <= e.clientWidth+1'), name
            assert not errors, errors
            print(name, flush=True)

        def search_address(text):
            box = page.locator('md-outlined-text-field#query').locator('input')
            box.fill(text)
            box.blur()

        def trip():
            return page.evaluate('JSON.parse(localStorage.getItem("logistor-trip"))')

        expect(page.get_by_role('heading', name='Куда едем?')).to_be_visible()
        road_layers = page.locator('#map .road-casing, #map .road-surface')
        assert road_layers.count() == 2
        casing, surface = road_layers.all()
        assert casing.get_attribute('class') == 'road-casing'
        assert surface.get_attribute('class') == 'road-surface'
        geometry = casing.get_attribute('d')
        assert geometry == surface.get_attribute('d')
        assert geometry and geometry.startswith('M')
        shot('01-start')
        click('add-base')
        search_address('Садовая')
        expect(page.locator('#results md-gb-list-item')).to_have_count(2)
        shot('02-search')
        click('select-4')
        expect(page.get_by_role('heading', name='ул. Садовая, 12')).to_be_visible()
        shot('03-map-point')
        click('confirm')
        expect(page.get_by_role('heading', name='Добавьте адреса')).to_be_visible()
        assert trip()['base']['id'] == 4
        shot('04-base')
        for stop in (11, 6, 8):
            click('add-stop')
            click(f'select-{stop}')
            click('confirm')
        expect(page.get_by_role('heading', name='Маршрут готов')).to_be_visible()
        expect(page.locator('.route-list md-gb-list-item')).to_have_count(5)
        route = page.evaluate('''() => {
          const r = calculate();
          return { order:r.order.map(i=>r.items[i].id), distance:r.d,
                   initial:r.original, legs:r.segments, oneWay:roads.filter(x=>x[2]) };
        }''')
        assert route['order'][0] == route['order'][-1] == 4
        assert sorted(route['order'][1:-1]) == [6, 8, 11]
        assert route['distance'] < route['initial']
        forbidden = {(b,a) for a,b,_ in route['oneWay']}
        assert all((a,b) not in forbidden for leg in route['legs'] for a,b in zip(leg,leg[1:]))
        shot('05-route')

        click('edit-6')
        expect(page.get_by_role('heading', name='ул. Центральная, 24')).to_be_visible()
        shot('06-edit')
        field = page.locator('md-outlined-text-field#name').locator('input')
        field.fill('Передать заказ')
        field.blur()
        click('home')
        page.reload()
        expect(page.get_by_role('heading', name='Маршрут готов')).to_be_visible()
        assert next(p['name'] for p in trip()['stops'] if p['id']==6) == 'Передать заказ'
        click('finish')
        expect(page.get_by_role('heading', name='Куда едем?')).to_be_visible()
        expect(page.get_by_role('status')).to_contain_text('Рейс завершён')
        assert trip()['base'] is None and not trip()['stops']
        shot('07-finish')
        click('undo')
        expect(page.get_by_role('heading', name='Маршрут готов')).to_be_visible()
        assert len(trip()['stops'])==3

        result = page.evaluate('''() => {
          const old = state;
          const nodes = pts.map((_,id)=>({id,name:'',address:''}));
          state = {base:nodes[4], stops:nodes.filter(p=>p.id!==4), mode:'car'};
          const r = calculate();
          state = old;
          return {count:r.items.length-1, ok:r.order[0]===0 && r.order.at(-1)===0 &&
              new Set(r.order.slice(1,-1)).size===15 && Number.isFinite(r.d)};
        }''')
        assert result == {'count': 15, 'ok': True}
        print('Route:', route)
        print('Checks: address search, road directions, optimization, address edit after reload, undo, 15-stop heuristic; Chromium:', browser.version)
        browser.close()
finally:
    server.shutdown()
