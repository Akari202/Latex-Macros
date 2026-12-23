#import "../core/config.typ": output-is-html


#let boxed(body) = {
  rect(body, outset: 4pt, stroke: 0.5pt)
}

#let checkbox = box(width: 1em, height: 1em, stroke: 0.5pt, " ")

#let hr = line(length: 100%)

#let todo = {
  context if output-is-html() {
    html.elem("div", attrs: (style: "color: red;"), "TODO")
  } else {
    // warn("There's still work to do!")
    text(color-config.todo)[TODO]
  }
}

#let todo-lorem(count) = {
  context if output-is-html() {
    html.elem("div", attrs: (style: "color: red;"), lorem(count))
  } else {
    // warn("There's still work to do!")
    text(color-config.todo, lorem(count))
  }
}

#let oeis(id) = {
  link("https://oeis.org/" + str(id), id)
}

#let LaTeX = {
  let A = (
    offset: (
      x: -0.33em,
      y: -0.3em,
    ),
    size: 0.7em,
  )
  let T = (
    x_offset: -0.12em,
  )
  let E = (
    x_offset: -0.2em,
    y_offset: 0.23em,
    size: 1em,
  )
  let X = (
    x_offset: -0.1em,
  )
  let output = [L#h(A.offset.x)#text(size: A.size, baseline: A.offset.y)[A]#h(T.x_offset)T#h(
      E.x_offset,
    )#text(
      size: E.size,
      baseline: E.y_offset,
    )[E]#h(X.x_offset)X]
  context if output-is-html() {
    box(html.frame(output))
  } else {
    output
  }
}

#let appendix(body, repeat-figures: false) = {
  pagebreak(weak: true)
  set heading(numbering: "A.a:", supplement: [Appendix])
  counter(heading).update(0)
  body
  if repeat-figures {
    [= All Figures]
    context {
      let figures = query(figure)
      for i in figures {
        [== #query(selector(heading).before(i.location())).at(-1).body | #i.supplement #numbering(i.numbering, i.counter.at(i.location()).at(0))]
        i
      }
    }
  }
}
