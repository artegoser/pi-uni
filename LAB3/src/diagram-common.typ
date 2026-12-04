#let pen = 0.65pt

#let diagram(width, height, body) = {
  set text(font: "Times New Roman", size: 10.5pt, fill: black)
  set par(justify: false, first-line-indent: 0pt, leading: 0.15em)
  block(width: width * 1mm, height: height * 1mm, breakable: false, body)
}

#let label(x, y, w, h, body, size: 10.5pt) = {
  place(top + left, dx: x * 1mm, dy: y * 1mm,
    block(width: w * 1mm, height: h * 1mm, inset: 0.6mm)[
      #set text(size: size)
      #align(center + horizon, body)
    ]
  )
}

#let edge(x1, y1, x2, y2, arrow: false) = {
  place(top + left, line(start: (x1 * 1mm, y1 * 1mm), end: (x2 * 1mm, y2 * 1mm), stroke: pen))
  if arrow {
    let dx = x2 - x1
    let dy = y2 - y1
    let length = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / length
    let uy = dy / length
    place(top + left, polygon(
      (x2 * 1mm, y2 * 1mm),
      ((x2 - 1.8 * ux + 0.65 * uy) * 1mm, (y2 - 1.8 * uy - 0.65 * ux) * 1mm),
      ((x2 - 1.8 * ux - 0.65 * uy) * 1mm, (y2 - 1.8 * uy + 0.65 * ux) * 1mm),
      fill: black, stroke: none,
    ))
  }
}

#let module(x, y, w, h, body, subsystem: false, repeat: false, size: 10.5pt) = {
  place(top + left, dx: x * 1mm, dy: y * 1mm, rect(width: w * 1mm, height: h * 1mm, stroke: pen, fill: white))
  if subsystem {
    edge(x + 1.8, y, x + 1.8, y + h)
    edge(x + w - 1.8, y, x + w - 1.8, y + h)
  }
  label(x + 2, y, w - 4, h, body, size: size)
  if repeat { label(x + w - 5, y, 4, 5, [\*], size: 13pt) }
}

#let couple(x1, y1, x2, y2, control: false) = {
  edge(x1, y1, x2, y2, arrow: true)
  place(top + left, dx: (x1 - 0.9) * 1mm, dy: (y1 - 0.9) * 1mm,
    circle(radius: 0.9mm, stroke: pen, fill: if control { black } else { white }))
}

#let diamond(x, y, r: 2) = {
  place(top + left, polygon(
    (x * 1mm, (y - r) * 1mm), ((x + r) * 1mm, y * 1mm),
    (x * 1mm, (y + r) * 1mm), ((x - r) * 1mm, y * 1mm),
    fill: white, stroke: pen,
  ))
}

#let input(x, y, w, h, body) = {
  place(top + left, dx: x * 1mm, dy: y * 1mm, polygon(
    (0mm, 3mm), (w * 1mm, 0mm), (w * 1mm, h * 1mm), (0mm, h * 1mm),
    fill: white, stroke: pen,
  ))
  label(x + 1, y + 2, w - 2, h - 2, body)
}

#let stored(x, y, w, h, body) = {
  place(top + left, dx: x * 1mm, dy: y * 1mm, curve(
    curve.move((2mm, 0mm)), curve.line((w * 1mm, 0mm)),
    curve.cubic(((w - 3) * 1mm, h * 0.3mm), ((w - 3) * 1mm, h * 0.7mm), (w * 1mm, h * 1mm)),
    curve.line((2mm, h * 1mm)),
    curve.cubic((-1mm, h * 0.7mm), (-1mm, h * 0.3mm), (2mm, 0mm)),
    curve.close(mode: "straight"), stroke: pen, fill: white,
  ))
  label(x + 2, y, w - 4, h, body)
}

#let memory(x, y, w, h, body) = {
  module(x, y, w, h, [])
  edge(x + 2, y, x + 2, y + h)
  edge(x, y + 2, x + w, y + 2)
  label(x + 3, y + 2, w - 4, h - 2, body)
}

#let display(x, y, w, h, body) = {
  place(top + left, dx: x * 1mm, dy: y * 1mm, curve(
    curve.move((h * 0.35mm, 0mm)), curve.line(((w - 3) * 1mm, 0mm)),
    curve.cubic(((w + 1) * 1mm, h * 0.2mm), ((w + 1) * 1mm, h * 0.8mm), ((w - 3) * 1mm, h * 1mm)),
    curve.line((h * 0.35mm, h * 1mm)),
    curve.cubic((2mm, h * 0.85mm), (0mm, h * 0.65mm), (0mm, h * 0.5mm)),
    curve.cubic((0mm, h * 0.35mm), (2mm, h * 0.15mm), (h * 0.35mm, 0mm)),
    curve.close(mode: "straight"), stroke: pen, fill: white,
  ))
  label(x + 4, y, w - 7, h, body)
}
