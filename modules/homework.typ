#import "../core/config.typ": color-config, show-grades, show-solutions

#let problem(name: none, body) = {
  counter("part").update(0)
  counter(heading).step()

  context {
    let problem-number = counter(heading).get().first()
    let heading-title = if name != none {
      [Problem #problem-number: #name]
    } else {
      [Problem #problem-number]
    }
    [#heading(level: 1, heading-title)#label("problem" + str(problem-number))]
  }
  body
}

#let part(body) = {
  counter("part").step()

  context {
    heading(level: 2)[Part #counter("part").display("A")]
  }
  body
}

#let solution(body) = {
  context {
    let part-val = counter("part").get().first()
    if part-val == 0 {
      heading(level: 2)[Solution]
    } else {
      heading(level: 3)[Solution]
    }
  }
  if show-solutions {
    body
  } else {
    pagebreak(weak: true)
  }
}

#let hint(body) = {
  pad(x: 2em, top: 0.5em, bottom: 0.5em)[
    #text(size: 0.85em)[
      #emph[#strong[Hint:] #body]
    ]
  ]
}

#let graded(score, feedback: none) = {
  if show-grades {
    v(-1.5em)
    pad(x: 2em, top: 0.5em, bottom: 0.5em)[
      #text(size: 0.85em, fill: color-config.grade)[
        #emph[#strong[Grade: #score] #feedback]
      ]
    ]
  }
}
