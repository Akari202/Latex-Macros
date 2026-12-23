#let get-now() = {
  let now-str = if "now" in sys.inputs {
    sys.inputs.now
  } else {
    datetime.today().display("[year] [month] [day]") + " 00 00 00"
  }
  let (year, month, day, hour, minute, second) = now-str.split(" ").map(int)
  datetime(
    year: year,
    month: month,
    day: day,
    hour: hour,
    minute: minute,
    second: second,
  )
}

#let transpose(input, rows, cols) = {
  assert(
    input.len() == rows * cols,
    message: "Input length must equal rows * cols for transpose. The length is "
      + str(input.len())
      + ", expected length is "
      + str(rows * cols),
  )
  let transposed = ()
  for i in range(cols) {
    for j in range(rows) {
      transposed.push(input.at(j * cols + i))
    }
  }
  return transposed
}

#let display-bool(value) = {
  if value {
    [True]
  } else {
    [False]
  }
}

#let make-array(body) = {
  if type(body) == array { body } else { (body,) }
}

#let merge-dictionaries(..args, always-make-array: true) = {
  let args = args.pos()
  let result = if args.len() > 0 { args.first() } else { (:) }

  if args.len() > 1 {
    for i in args.slice(1) {
      for (j, k) in i {
        if j in result {
          let old = result.at(j)
          if type(old) == dictionary and type(k) == dictionary {
            result.insert(j, merge-dictionaries(
              old,
              k,
              always-make-array: always-make-array,
            ))
          } else {
            let new-value = if type(old) == type(k) and not always-make-array {
              old + k
            } else {
              make-array(old) + make-array(k)
            }
            result.insert(j, new-value)
          }
        } else {
          result.insert(j, k)
        }
      }
    }
  }

  return result
}

#let typst-example(
  body,
  scope: (:),
  caption: "A demonstration of typst code",
  columns: (1fr, 1fr),
) = {
  figure(
    caption: caption,
    grid(
      columns: columns,
      inset: 1.5em,
      align: left + horizon,
      raw(lang: "typst", block: true, body), eval(
        body,
        mode: "markup",
        scope: scope,
      ),
    ),
  )
}

