#import "../lib.typ": *
#import "@preview/simple-plot:0.3.0": line-plot, plot
#import circuits: __all-components, draw-circuit
#import units: Mohm, degC, degF, degK, degR, kohm, mpss, ohm, prefix, rankine, temperature, volts
#import const: g
#import cooking: format-ammount
#import parser: (
  augment, cfg, draw-parse-tree, eliminate-left-recursion, generate-slr-table, parse-input,
  show-lr-table, show-parse-trace,
)
#import keyboard: *
#show: minimal-setup.with(
  title: "Demo",
  margin: (x: 0.5in, y: 0.5in),
  landscape: true,
  numbering: (kinds: (grammar: none), tiered: false),
)

// #show: debug
#assert.eq(prefix(1234, ohm, offset: 3), prefix(1234000, ohm))
#assert.eq(prefix(1234, ohm, offset: -3), prefix(1.234, ohm))

#typst-example(
  "#table(
  columns: 7,
  ..latex-style(
    cols: \"c ||c c   c|clr|\",
    rows: \"h||hhh|\"
  ),
  ..range(1, 27).map(str)
)",
  scope: (latex-style: latex-style),
  caption: [#LaTeX inspired table styling],
)

#typst-example(
  "#draw-circuit(
  \",
o-vhcrs#
  *    |
o#####-#
,|VHCR o
 ##### ,\",
  $240#volts$,
  debug: true,
)",
  scope: (draw-circuit: draw-circuit, volts: volts),
  caption: "simple circuit diagrams",
)

#typst-example(
  "#typst-example(
  \"#prefix(6800, ohm)\",
  scope: (prefix: prefix, ohm: ohm),
  caption: \"SI prefix calculation\",
)",
  scope: (prefix: prefix, ohm: ohm, typst-example: typst-example),
  caption: "typst examples",
)

#typst-example(
  "#let value = 68
$#value #rankine = #temperature(value, \"R\", want: \"C\")$",
  scope: (temperature: temperature, rankine: rankine),
  caption: "temperature conversion",
)

#typst-example(
  "#prefix(6800, ohm)",
  scope: (prefix: prefix, ohm: ohm),
  caption: "SI prefix calculation",
)

#typst-example(
  "$#g #mpss$",
  scope: (mpss: mpss, g: g),
  caption: "units and constants",
)

#typst-example(
  "#oeis(\"A000796\")",
  scope: (oeis: oeis),
  caption: "OEIS linking",
)

#typst-example(
  "#let data = ((4, 2.0), (3, 4.5), (1, 4), (-2, 7),)
#let fit = fit-monomial(data, max_degree: 3)
#figure(
  caption: fit.equation,
  plot(
    ..chart-style,
    (fn: fit.fn, stroke: green,),
    line-plot(
      data,
      stroke: red,
      mark-stroke: red,
      mark: \"*\",
    ),
  )
)",
  scope: (
    chart-style: (
      xmin: -5,
      xmax: 5,
      ymin: 0,
      ymax: 10,
      ytick-labels: none,
      xtick-labels: none,
      minor-grid-step: 5,
      show-origin: false,
    ),
    fit-monomial: fit-monomial,
    plot: plot,
    line-plot: line-plot,
  ),
  caption: "monomial curve fitting",
)

#typst-example(
  "#truth-table(
  \"not (p and q) or (p or q)\"
)",
  scope: (truth-table: truth-table),
  caption: "automatic truth table generation",
)

#typst-example(
  "#range-calendar(
  start: (year: 2020, month: \"March\"),
  events: (
    \"2020\": (
      \"March\": (
        \"13\": \"Break first day\",
        \"22\": \"Break last day\",
        \"30\": \"Smash Mouth concert\",
      ),
    ),
  ),
  annual-events: (
    \"March\": (
      \"03\": \"Alice's birthday\",
      \"25\": \"Bob's birthday (calcelled)\",
    ),
  ),
  add-holidays: true,
)",
  scope: (range-calendar: range-calendar),
  caption: "simple calendars with events",
  columns: (4in, auto),
)

#typst-example(
  "#problem[
  Obtain the inverse Laplace transform of the function.
  $ F(s) = s / (s^2 + 2 s + 10) $
  #hint[
    This is TYPE–2 (the denominator has higher order polynomial then numerator; complex poles). So,
    this will typically lead to shifter cos or sin functions in time domain. Follow the example
    problem solved in the class.
  ]
  #solution[
    #graded(\"100%\", feedback: \"Good job!\")
    Using completing the square
    $ F(s) = s / ((s + 1)^2 + 9) $
    $ F(s) = (s + 1 - 1)/ ((s + 1)^2 + 3^2) $
    $ F(s) = (s + 1) / ((s + 1)^2 + 3^2) - (1) / ((s + 1)^2 + 3^2) $
    $ ilaplace(F(s) = (s + 1) / ((s + 1)^2 + 3^2) - (1) / ((s + 1)^2 + 3^2)) $
    $ boxed(f(t) = e^(-t) cos(3 t) - (e^(-t) sin(3 t)) / (3)) $
  ]
]",
  scope: (
    problem: problem,
    hint: hint,
    solution: solution,
    ilaplace: ilaplace,
    boxed: boxed,
    graded: graded,
  ),
  caption: "homework problems",
)

#typst-example(
  "#format-ammount(tbsp: 20)",
  scope: (format-ammount: format-ammount),
  caption: "format cooking measures",
)

#typst-example(
  "#draw-keyboard(
  keymap: qwerty,
  unit: 0.75cm,
  hide-number-row: false
)
#draw-keyboard(
  keymap: colemak-dh,
  unit: 0.75cm,
  diff: qwerty
)",
  scope: (draw-keyboard: draw-keyboard, colemak-dh: colemak-dh, qwerty: qwerty),
  caption: "keyboard layout with diffing",
)

#typst-example(
  "#theorem(\"Pythagorean Theorem\")[
  In a right-angled triangle with legs $a$ and $b$ and hypotenuse $c$
  $ a^2 + b^2 = c^2 $
]<pythagorean>",
  scope: (theorem: theorem),
  caption: "labelable theorem, example, and definition blocks",
)

#typst-example(
  "#let grammar = (
  S: ((\"A\", \"a\"), (\"b\",)),
  A: ((\"A\", \"c\"), (\"S\", \"d\"), ()),
)
#grid(
  columns: 3,
  inset: 1em,
  [*Grammar*],
  [*No left recursion*], 
  [*Augmented*],
  cfg(grammar), 
  cfg(eliminate-left-recursion(grammar)), 
  cfg(augment(grammar)),
)",
  scope: (cfg: cfg, eliminate-left-recursion: eliminate-left-recursion, augment: augment),
  caption: "eliminate left recursion, display, and augment context free grammars",
)

#typst-example(
  "#let grammar = (
  S: ((\"C\", \"C\"),),
  C: ((\"c\", \"C\"), (\"d\",)),
)
#let (action-table, goto-table) = generate-slr-table(\"S'\", augment(grammar))
#show-lr-table(action-table, goto-table)",
  scope: (generate-slr-table: generate-slr-table, show-lr-table: show-lr-table, augment: augment),
  caption: "generate and display slr parse tables",
)

#typst-example(
  "#let input = (\"(\", \"id\", \"+\", \"id\", \")\", \"*\", \"id\")
#let grammar = (
  E: ((\"E\", \"+\", \"T\"), (\"T\",)),
  T: ((\"T\", \"*\", \"F\"), (\"F\",)),
  F: ((\"(\", \"E\", \")\"), (\"id\",)),
)
#let (action-table, goto-table) = generate-slr-table(\"E'\", augment(grammar))
#let parse-trace = parse-input(input, action-table, goto-table)
#draw-parse-tree(parse-trace.output.last().at(0), scale-factor: 75%)",
  scope: (
    generate-slr-table: generate-slr-table,
    parse-input: parse-input,
    draw-parse-tree: draw-parse-tree,
    augment: augment,
  ),
  caption: "generate and display parse trees from a grammar on a list of tokens",
)

#typst-example(
  "#let input = (\"id\", \"*\", \"id\", \"+\", \"id\")
#let grammar = (
  E: ((\"E\", \"+\", \"T\"), (\"T\",)),
  T: ((\"T\", \"*\", \"F\"), (\"F\",)),
  F: ((\"(\", \"E\", \")\"), (\"id\",)),
)
#let (action-table, goto-table) = generate-slr-table(\"E'\", augment(grammar))
#let parse-trace = parse-input(input, action-table, goto-table)
#show-parse-trace(parse-trace)",
  scope: (
    generate-slr-table: generate-slr-table,
    parse-input: parse-input,
    show-parse-trace: show-parse-trace,
    augment: augment,
  ),
  caption: "display a parse trace of an lr parser",
)

