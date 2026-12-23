#let author = "Akari Harada"

#let compile-host = sys.inputs.at("compile-host", default: "cli")
#let show-solutions = sys.inputs.at("solutions", default: "true") == "true"
#let show-grades = sys.inputs.at("grades", default: "true") == "true"
#let show-color = sys.inputs.at("color", default: "true") == "true"

#let output-is-html() = {
  compile-host == "didactic" or sys.inputs.at("target", default: "paged") == "html"
}


#let default-numbering = (
  section: "1.1.1",
  equation: none,
  enum: "1.a.i.",
  figure: "1",
  tiered: true,
  kinds: (
    aside: "1",
    theorem: "1",
    definition: "1",
    formula: "1",
    example: "1",
    grammar: none,
  ),
)


#let color-config = if show-color {
  (
    grade: red,
    todo: red,
    aside: blue,
    aside-fill: blue.lighten(95%),
    theorem: purple,
    theorem-fill: purple.lighten(95%),
    definition: red,
    definition-fill: red.lighten(95%),
    formula: aqua,
    formula-fill: aqua.lighten(95%),
    example: green,
    example-fill: green.lighten(85%),
    grammar: navy,
    grammar-fill: navy.lighten(95%),
    rawb: gray,
    rawb-fill: gray.lighten(90%),
    raw: none,
    raw-fill: gray.lighten(80%),
  )
} else {
  (
    grade: black,
    todo: red,
    aside: black,
    aside-fill: white,
    theorem: black,
    theorem-fill: white,
    definition: black,
    definition-fill: white,
    formula: black,
    formula-fill: white,
    example: black,
    example-fill: white,
    grammar: black,
    grammar-fill: white,
    rawb: gray,
    rawb-fill: gray.lighten(90%),
    raw: none,
    raw-fill: gray.lighten(80%),
  )
}



