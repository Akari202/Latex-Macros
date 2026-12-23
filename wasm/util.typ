#import "../core/config.typ": color-config, output-is-html, show-grades, show-solutions

#let __typ-utils = plugin("./typ-utils/typ_utils.wasm")

#let fit-monomial(data, max_degree: 5) = {
  import "@preview/sertyp:0.1.2"
  assert(
    max_degree < calc.pow(2, 7) - 1,
    message: "Cannot have a degree higher than 127",
  )
  let fit = cbor(__typ-utils.fit_monomial(
    sertyp.serialize-cbor(data.map(i => { i.map(float) })),
    sertyp.serialize-cbor(max_degree),
  ))
  (
    "coefficients": fit.at(0),
    "equation": $#fit.at(1)$,
    "degree": fit.at(2),
    "r-squared": fit.at(3),
    "fn": x => {
      let out = 0
      for i in range(fit.at(2) + 1) {
        out = out + fit.at(0).at(i) * calc.pow(x, i)
      }
      out
    },
  )
}

#let truth-table(statement, caption: "Truth table for the statement") = {
  let data = cbor(__typ-utils.truth_table(bytes(statement)))
  figure(
    caption: caption,
    table(
      columns: data.headers.len(),
      align: center,
      stroke: (x, y) => {
        let s = (thickness: 0.5pt)
        (
          top: if y == 1 { s },
          bottom: if y == 0 { s },
          left: if x > 0 { s },
          right: if x < data.headers.len() - 1 { s },
        )
      },
      ..data.headers.map(i => [#eval(i, mode: "math")]),
      ..data.rows.flatten().map(i => if i [T] else [F])
    ),
  )
}

