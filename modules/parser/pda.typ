
#let show-pda-trace(pda-trace) = {
  set par(leading: 0.5em)
  let counts = (
    row: pda-trace.input.len(),
  )
  table(
    columns: 3,
    stroke: (x, y) => {
      let stroke = (top: none, bottom: none, left: none, right: none)
      let weight = 0.5pt
      if y < 1 {
        stroke.top = weight
        stroke.bottom = weight
      }
      if y == counts.row + 1 {
        stroke.bottom = weight
      }
      if (x == 0 and y == 0) or x == 1 or x == 2 {
        stroke.right = weight
      }
      return stroke
    },
    inset: (x: 8pt, y: 5pt),
    table.header(
      table.cell(colspan: 2, align(center + horizon)[Stack]),
      align(center)[Input], align(center)[Action],
    ),
    ..range(counts.row)
      .map(i => {
        (
          [(#i)],
          align(left, raw(pda-trace.stack.at(i).map(str).join(" "))),
          align(right, raw(pda-trace.input.at(i).join(" "))),
        )
      })
      .flatten(),
  )
}

#let pda-input(start, grammar, tokens) = {
  let trace = (stack: ((start,),), input: ())
  let nonterminals = grammar.keys()
  let terminals = grammar.pairs().flatten().filter(i => { not i in nonterminals })
  let ip = 0
  tokens.push("$")

  while true {
    if trace.stack.last().len() == 0 {
      break
    }
    trace.stack.push(trace.stack.last())
    trace.input.push(tokens.slice(ip))

    if trace.stack.last().last() in nonterminals {}

    break
  }

  [
    #terminals \
    #nonterminals \
    #trace
  ]
  // return trace
}

#let grammar = (
  E: (("E", "+", "T"), ("T",)),
  T: (("T", "*", "F"), ("F",)),
  F: (("(", "E", ")"), ("a",)),
)


#let input = ("(", "a", "+", "a", ")", "*", "a")

#pda-input("E", grammar, input)
