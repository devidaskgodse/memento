#set page(
  flipped: true,
  fill: rgb("444352"),
)
#set align(horizon)

#set text(
  font: "Lucida Grande UI",
  fill: white,
  size: 14pt,
)

#let is-leap-year(year) = {
  let initial = datetime(year: year, month: 2, day: 28)
  let target = datetime(year: year, month: 3, day: 1)
  target - initial == duration(days: 2)
}

#let group-pipes(pipe-list, group-size) = {
  // Split into chunks and map through each group
  pipe-list
    .chunks(group-size)
    .map(group => {
      [
        #group.map(p => "|").join("")
      ]
    })
    .join("")
}

#let color-with-pivot(items, group-size, pivot) = {
  let chunks = items.chunks(group-size)

  chunks
    .enumerate()
    .map(((index, group)) => {
      [
        #(
          group
            .map(x => {
              let txt-color = if x < pivot { gray } else if x == pivot { green } else { white }
              [#text(fill: txt-color)[|]]
            })
            .join("")
        )
      ]
    })
    .join("")
}

#let content(months, day, base: 5) = for month in months.values() [
  #let is-leap = month.number == 2 and is-leap-year(day.year())
  #let total-days = if is-leap { month.leap_days } else { month.days }

  #if day.month() > month.number [
    #text(gray)[= #group-pipes(range(0, total-days), base)]
  ] else if day.month() < month.number [
    = #group-pipes(range(0, total-days), base)
  ] else if day.month() == month.number [
    = #color-with-pivot(range(1, total-days, inclusive: true), base, day.day())
  ]
]

#let q1 = (
  jan: (number: 1, days: 31),
  feb: (number: 2, days: 28, leap_days: 29),
  mar: (number: 3, days: 31),
)

#let q2 = (
  apr: (number: 4, days: 30),
  may: (number: 5, days: 31),
  jun: (number: 6, days: 30),
)

#let q3 = (
  jul: (number: 7, days: 31),
  aug: (number: 8, days: 31),
  sep: (number: 9, days: 30),
)

#let q4 = (
  oct: (number: 10, days: 31),
  nov: (number: 11, days: 30),
  dec: (number: 12, days: 31),
)

#let today = datetime.today()

= #today.year()

#grid(
  columns: 2,
  column-gutter: 50pt,
  row-gutter: 50pt,
  [#content(q1, today)], [#content(q3, today)],
  [#content(q2, today)], [#content(q4, today)],
)
