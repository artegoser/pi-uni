from html import escape
from pathlib import Path

class SVG:
    def __init__(self,w,h):
        self.items=[f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}"><defs><marker id="arr" markerWidth="9" markerHeight="7" refX="8" refY="3.5" orient="auto" markerUnits="userSpaceOnUse"><path d="M1 1L8 3.5L1 6" fill="none" stroke="#111" stroke-width="1.3"/></marker></defs>']
    def line(self,x,y,X,Y,dash=False,arr=False):
        self.items.append(f'<line x1="{x}" y1="{y}" x2="{X}" y2="{Y}" stroke="#111" stroke-width="1.5"'+(' stroke-dasharray="6 4"' if dash else '')+(' marker-end="url(#arr)"' if arr else '')+'/>')
    def rect(self,x,y,w,h,fill="white"):
        self.items.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{fill}" stroke="#111" stroke-width="1.5"/>')
    def ellipse(self,x,y,rx,ry):
        self.items.append(f'<ellipse cx="{x}" cy="{y}" rx="{rx}" ry="{ry}" fill="white" stroke="#111" stroke-width="1.5"/>')
    def text(self,x,y,s,sz=18,b=False,anchor="middle",ul=False):
        self.items.append(f'<text x="{x}" y="{y}" fill="#111" font-family="Liberation Serif" font-size="{sz}" text-anchor="{anchor}"'+(' font-weight="700"' if b else '')+(' text-decoration="underline"' if ul else '')+f'>{escape(s)}</text>')
    def obj(self,x,y,w,title,details):
        h=34+22*len(details)+8
        self.rect(x,y,w,h)
        self.text(x+w/2,y+22,title,18,True,ul=True)
        self.line(x,y+31,x+w,y+31)
        for i,s in enumerate(details): self.text(x+8,y+50+22*i,s,17,anchor="start")
    def klass(self,x,y,w,title,fields,methods,isinterface=False):
        h1=48 if isinterface else 31
        h2=23*len(fields)+8 if fields else 0
        h3=25*len(methods)+8 if methods else 0
        self.rect(x,y,w,h1+h2+h3)
        if isinterface:
            self.text(x+w/2,y+17,"«интерфейс»",15)
        self.text(x+w/2,y+h1-9,title,20,True)
        n=y+h1
        for items,h in [(fields,h2),(methods,h3)]:
            if items:
                self.line(x,n,x+w,n)
                for i,s in enumerate(items): self.text(x+8,n+23*(i+1),s,17,anchor="start")
            n+=h
    def save(self,name):
        Path(name).write_text('\n'.join(self.items+['</svg>']))

g=SVG(760,167)
g.line(215,51,258,51);g.line(215,115,258,115)
g.line(487,51,539,51);g.line(487,115,539,115)
g.line(539,51,539,115)
g.obj(10,38,205,"рейс : Рейс",["база = база", "точки = [точка]"])
g.obj(258,6,229,"база : ТочкаМаршрута",["адрес = пр. М. Горького, 8"])
g.obj(258,88,229,"точка : ТочкаМаршрута",["адрес = ул. Гузовского, 4"])
g.obj(539,38,209,"маршрут : Маршрут",["точки = база, точка, база","расстояние = 2400 м"])
g.save("objects.svg")

g=SVG(760,199)
g.rect(245,7,500,181)
g.text(495,31,"Маршрутизатор курьерской доставки",20,True)
for y,t in [(57,"Указать базу"),(92,"Изменить точки"),(127,"Выбрать режим"),(162,"Просмотреть маршрут")]:
    g.line(126,91,359,y)
    g.ellipse(493,y,134,15)
    g.text(493,y+6,t,19)
g.ellipse(97,66,8,8)
g.line(97,74,97,103);g.line(66,91,127,91)
g.line(97,103,81,123);g.line(97,103,113,123)
g.text(97,148,"Курьер",20)
g.save("use-case.svg")

g=SVG(760,302)
# Trip has one base and up to 50 stops. Route points are ordered and may repeat.
g.line(233,75,274,75);g.text(252,67,"1",15)
g.line(233,105,274,105);g.text(252,128,"0..50",15)
g.line(574,98,501,98)
# Dashed dependencies run to the types named in each operation signature.
g.line(256,244,197,244,True,True)
g.line(300,193,300,163,True)
g.line(300,163,120,163,True)
g.line(120,163,120,136,True,True)
g.line(512,242,655,242,True)
g.line(655,242,655,113,True,True)
g.klass(8,27,225,"Рейс",["база: ТочкаМаршрута","точки: Список","режим: РежимПоездки"],[])
g.klass(274,27,227,"ТочкаМаршрута",["адрес: Строка","широта: Число","долгота: Число"],[])
g.klass(574,27,178,"Маршрут",["точки: Список","расстояние: м"],[])
g.klass(10,193,186,"ДорожнаяСеть",[],["расстояние(a, b, режим)"],True)
g.klass(256,193,256,"РасчётМаршрута",[],["расчёт(рейс, сеть): Маршрут?"],True)
g.save("classes.svg")

g=SVG(760,260)
xs=[85,275,475,682]
for x,t in zip(xs,["Курьер","Экран рейса","Расчёт маршрута","Дорожная сеть"]):
    g.rect(x-72,10,144,29);g.text(x,30,t,17,True);g.line(x,39,x,249,True)
for left,right,y,label,ret in [
    (0,1,71,"Изменить рейс",False),
    (1,2,109,"Пересчитать рейс",False),
    (2,3,150,"Запросить расстояния",False),
    (3,2,181,"Расстояния / нет проезда",True),
    (2,1,213,"Маршрут / нет проезда",True),
    (1,0,246,"Обновить маршрут",True),
]:
    g.line(xs[left],y,xs[right],y,ret,True)
    g.text((xs[left]+xs[right])/2,y-6,label,16)
g.save("sequence.svg")
