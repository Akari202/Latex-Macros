#import "../core/numbering.typ": lib-numbering, make-tiered-numbering
#import "../core/config.typ": color-config

#let generic-aside(numbering: true, supplement: "Aside", kind: "aside", title, body) = {
  context {
    let config = lib-numbering.get()

    let format = make-tiered-numbering(config.kinds.at(kind, default: "1.1"), tiered: config.tiered)

    let header-suffix = if format != none {
      " " + counter(figure.where(kind: kind)).display(format)
    } else {
      ""
    }

    let title-part = if title != none {
      [: #title]
    } else {
      [:]
    }

    figure(
      kind: kind,
      supplement: supplement,
      numbering: fmt,
      outlined: true,
      align(left, block(
        width: 100%,
        stroke: 0.5pt + color-config.at(kind),
        inset: 1em,
        fill: color-config.at(kind + "-fill"),
        radius: 2pt,
        breakable: true,
      )[
        #text(size: 0.85em)[
          #strong[#supplement#header-suffix#title-part] \
          #body
        ]
      ]),
    )
  }
}

#let example(numbering: true, title: none, body) = generic-aside(
  numbering: numbering,
  supplement: "Example",
  kind: "example",
  title,
  body,
)
#let theorem = generic-aside.with(supplement: "Theorem", kind: "theorem")
#let define = generic-aside.with(supplement: "Definition", kind: "definition")
#let formula = generic-aside.with(supplement: "Formula", kind: "formula")


