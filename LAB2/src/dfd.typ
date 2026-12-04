#let pen = 0.6pt + black
#let at(x, y, body) = place(top + left, dx: x * 1mm, dy: y * 1mm, body)
#let point(p) = (p.at(0) * 1mm, p.at(1) * 1mm)

#let arrowhead(x, y, direction: "right") = {
  let points = if direction == "right" {
    ((x, y), (x - 1.8, y - 0.75), (x - 1.8, y + 0.75))
  } else if direction == "left" {
    ((x, y), (x + 1.8, y - 0.75), (x + 1.8, y + 0.75))
  } else if direction == "down" {
    ((x, y), (x - 0.75, y - 1.8), (x + 0.75, y - 1.8))
  } else {
    ((x, y), (x - 0.75, y + 1.8), (x + 0.75, y + 1.8))
  }
  place(top + left, curve(
    fill: black,
    stroke: none,
    curve.move(point(points.at(0))),
    curve.line(point(points.at(1))),
    curve.line(point(points.at(2))),
    curve.close(),
  ))
}

#let wire(points, direction: "right") = {
  place(top + left, curve(
    stroke: pen,
    curve.move(point(points.first())),
    ..points.slice(1).map(p => curve.line(point(p))),
  ))
  let finish = points.last()
  arrowhead(finish.at(0), finish.at(1), direction: direction)
}

#let arc(start, first, second, finish, direction: "left") = {
  place(top + left, curve(
    stroke: pen,
    curve.move(point(start)),
    curve.cubic(point(first), point(second), point(finish)),
  ))
  arrowhead(finish.at(0), finish.at(1), direction: direction)
}

#let label(x, y, width, body, size: 9pt, alignement: center) = at(x, y, block(
  width: width * 1mm,
  fill: none,
  inset: (x: 0.5mm, y: 0.2mm),
  align(alignement, text(size: size, body)),
))

#let entity(x, y, width, height, body) = at(x, y, rect(
  width: width * 1mm, height: height * 1mm, stroke: pen, fill: white,
  inset: 1mm, align(center + horizon, body),
))

#let process(x, y, width, height, number, strip: false, body) = {
  entity(x, y, width, height, [])
  if strip { at(x, y + height - 3.2, line(length: width * 1mm, stroke: pen)) }
  at(x, y + 5.5, line(length: width * 1mm, stroke: pen))
  at(x, y + 0.8, block(width: width * 1mm, align(center, number)))
  at(x + 1, y + 5.5, block(
    width: (width - 2) * 1mm, height: (height - (if strip { 8.7 } else { 5.5 })) * 1mm,
    align(center + horizon, body),
  ))
}

#let datastore(x, y, width, height, number, body) = {
  entity(x, y, width, height, [])
  at(x + 6, y, line(angle: 90deg, length: height * 1mm, stroke: pen))
  at(x, y, block(width: 6mm, height: height * 1mm, align(center + horizon, rotate(-90deg, number))))
  at(x + 7, y, block(width: (width - 8) * 1mm, height: height * 1mm,
    align(center + horizon, body)))
}
