#import "../../core/util.typ": merge-dictionaries

#let month-to-int(month) = {
  let months = (
    "january": 1,
    "february": 2,
    "march": 3,
    "april": 4,
    "may": 5,
    "june": 6,
    "july": 7,
    "august": 8,
    "september": 9,
    "october": 10,
    "november": 11,
    "december": 12,
  )
  months.at(lower(month), default: none)
}

#let int-to-month(month) = {
  let months = (
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  )
  months.at(month - 1, default: none)
}

#let weekday-to-int(weekday) = {
  let weekdays = (
    "monday": 1,
    "tuesday": 2,
    "wednesday": 3,
    "thursday": 4,
    "friday": 5,
    "saturday": 6,
    "sunday": 7,
  )
  weekdays.at(lower(weekday), default: none)
}

#let int-to-weekday(weekday) = {
  let weekdays = (
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
    "Sunday",
  )
  weekdays.at(weekday - 1, default: none)
}

#let get-month-day-count(year, month) = {
  if month == 2 {
    if calc.rem(year, 400) == 0 {
      29
    } else if calc.rem(year, 100) == 0 {
      28
    } else if calc.rem(year, 4) == 0 {
      29
    } else {
      28
    }
  } else {
    (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31).at(month - 1)
  }
}

#let pad-str(i) = {
  if i < 10 { "0" + str(i) } else { str(i) }
}

#let add-event(events, date, name) = {
  let new-event = (
    date.display("[year]"): (
      date.display("[month repr:long]"): (
        date.display("[day]"): (name,),
      ),
    ),
  )

  return merge-dictionaries(events, new-event)
}

// Allowable input formats
// int
// str
#let parse-month(month) = {
  let month-type = type(month)
  if month-type == str {
    month-to-int(month)
  } else if month-type == int {
    month
  } else {
    assert(false, message: "Unable to parse month")
  }
}

// Allowable input formats
// datetime
// dict: (year: int, month: int/str)
#let parse-date(date) = {
  let date-type = type(date)
  if date-type == datetime {
    (year: date.year(), month: date.month())
  } else if date-type == dictionary {
    (year: date.year, month: parse-month(date.month))
  } else {
    assert(false, message: "Unable to parse date")
  }
}

#let add-months-to-date(start, count) = {
  (
    year: start.year + calc.floor((start.month + count) / 12),
    month: calc.rem(start.month + count, 12),
  )
}

#let months-between(start, end) = {
  (end.year - start.year) * 12 + end.month - start.month + 1
}

// Years between might be misleading, actually is the number of years touched by the range
#let years-between(start, end) = {
  calc.ceil((start.month + months-between(start, end) - 1) / 12)
}

// Acceptable inputs
// path
// list: (str/dict)
// dict
#let parse-event-input(input) = {
  let input-type = type(input)
  if input-type == path {
    toml(input)
  } else if input-type == array {
    merge-dictionaries(input.map(i => { parse-event-input(i) }))
  } else {
    input
  }
}

#let iterate-months(start, end, closure) = {
  let start-total = start.year * 12 + (start.month - 1)
  let end-total = end.year * 12 + (end.month - 1)

  if start-total <= end-total {
    for i in range(start-total, end-total + 1) {
      let date = (
        year: calc.trunc(i / 12),
        month: calc.rem(i, 12) + 1,
      )

      closure(date)
    }
  }
}
