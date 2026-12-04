#import "diagram-common.typ": *

// Рис. 4.5–4.8 (с. 167–168): дуги вызова, условный узел, пары данных и управления.

#let constantine-diagram() = diagram(165, 126)[
  #edge(61, 15, 22, 59, arrow: true)
  #edge(82.5, 19, 82.5, 59, arrow: true)
  #edge(104, 15, 143, 59, arrow: true)
  #edge(68, 74, 22, 109, arrow: true)
  #edge(82.5, 74, 82.5, 109, arrow: true)
  #edge(97, 74, 143, 109, arrow: true)

  #couple(48, 24, 42, 31, control: true)
  #label(20, 20, 26, 6, [Действие], size: 9pt)
  #couple(25, 42, 31, 35)
  #label(0, 34, 28, 7, [Данные рейса], size: 9pt)
  #couple(42, 46, 48, 39, control: true)
  #label(41, 47, 31, 6, [Рейс изменён], size: 9pt)

  #couple(87, 29, 87, 38)
  #label(89, 29, 17, 8, [Рейс], size: 9pt)
  #couple(77.5, 43, 77.5, 34)
  #label(53, 34, 23, 7, [Маршрут], size: 9pt)
  #couple(87, 52, 87, 43, control: true)
  #label(90, 44, 24, 8, [Путь найден], size: 9pt)

  #couple(115, 23, 121, 30, control: true)
  #label(118, 18, 28, 6, [Операция], size: 9pt)
  #couple(113, 40, 119, 47)
  #label(102, 48, 25, 6, [Данные рейса], size: 9pt)
  #couple(142, 48, 136, 41)
  #label(142, 38, 21, 7, [Рейс], size: 9pt)

  #couple(52, 80, 45, 85)
  #label(25, 75, 26, 8, [Пункты, режим], size: 9pt)
  #couple(37, 101, 44, 96)
  #label(38, 101, 27, 6, [Граф, точки], size: 9pt)

  #couple(87, 82, 87, 90)
  #label(89, 80, 23, 8, [Граф, точки], size: 9pt)
  #couple(77.5, 103, 77.5, 95)
  #label(49, 95, 27, 8, [Матрица, пути], size: 9pt)

  #couple(115, 80, 122, 85)
  #label(116, 74, 27, 6, [Матрица], size: 9pt)
  #couple(130, 101, 123, 96)
  #label(104, 102, 25, 6, [Порядок], size: 9pt)

  #module(55, 0.5, 55, 14.5, [Управление рейсом\ и вывод результата], size: 11pt)
  #diamond(82.5, 17)
  #module(1, 59, 42, 15, [Подготовка рейса], size: 11pt)
  #module(61, 59, 43, 15, [Расчёт маршрута], subsystem: true, size: 11pt)
  #module(122, 59, 42, 15, [Хранение рейса], size: 11pt)
  #module(1, 109, 42, 16, [Подготовка графа], size: 11pt)
  #module(61.5, 109, 42, 16, [Расчёт матрицы], size: 11pt)
  #module(122, 109, 42, 16, [Оптимизация\ объезда], size: 11pt)
]
