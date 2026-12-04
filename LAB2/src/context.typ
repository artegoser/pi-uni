#import "dfd.typ": *

#let context-diagram = block(width: 165mm, height: 120mm)[
  #set text(font: "Times New Roman", size: 10pt, fill: black)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.25em)

  #arc((143, 49), (119, -4), (61, -2), (42, 37))
  #arc((132, 49), (109, 13), (67, 11), (42, 44))
  #arc((121, 49), (99, 28), (69, 25), (42, 51))
  #arc((31, 59), (51, 82), (82, 77), (116, 59), direction: "right")
  #arc((21, 59), (39, 93), (83, 87), (116, 66), direction: "right")
  #arc((11, 59), (29, 103), (82, 100), (116, 73), direction: "right")

  #entity(3, 35, 39, 24, [Курьер])
  #process(116, 49, 46, 30, [1], [Приложение\ «Логистор»])

  #label(56, 1, 52, [Маршрут и порядок посещения])
  #label(63, 15, 44, [Расстояние])
  #label(63, 28, 42, [Сообщения])
  #label(44, 60, 63, [Команды курьера])
  #label(36, 76, 65, [Способ передвижения])
  #label(40, 85, 67, [База и адреса доставки])

  #wire(((127, 102), (127, 79)), direction: "up")
  #wire(((150, 79), (150, 102)), direction: "down")
  #label(90, 88, 35, [Координаты,\ дорожные данные])
  #label(151, 89, 14, [Запросы], size: 8.5pt)
  #entity(116, 102, 46, 16, [Сервисы\ OpenStreetMap])
]
