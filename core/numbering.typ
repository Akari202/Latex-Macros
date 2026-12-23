#import "config.typ": default-numbering
#let lib-numbering = state("numbering-scemes", default-numbering)

#let normalize-numbering(overrides) = {
  let merged = default-numbering
  if overrides != none {
    for (k, v) in overrides.pairs() {
      merged.insert(k, v)
    }
  }
  merged
}

#let pattern-depth(pattern) = {
  pattern.trim("(").trim(")").split(".").len()
}

#let make-tiered-numbering(pattern, tiered: true, max-heading-level: none) = {
  if type(pattern) != str {
    none
  } else {
    n => context {
      let depth = pattern-depth(pattern)
      let needed-ancestors = calc.max(0, depth - 1)
      let ancestor-count = if max-heading-level != none {
        calc.min(needed-ancestors, max-heading-level)
      } else {
        needed-ancestors
      }

      if not tiered or ancestor-count == 0 {
        std.numbering(pattern, n)
      } else {
        let header-numbers = counter(heading).get()
        let prefixes = range(0, ancestor-count).map(i => {
          if i < header-numbers.len() {
            header-numbers.at(i)
          } else {
            0
          }
        })
        std.numbering(pattern, ..prefixes, n)
      }
    }
  }
}


#let apply-numbering-rules(config, body) = {
  let cfg = normalize-numbering(config)

  set heading(numbering: cfg.section)
  set enum(numbering: cfg.enum)
  set math.equation(numbering: make-tiered-numbering(cfg.equation, tiered: cfg.tiered))
  set figure(numbering: make-tiered-numbering(cfg.figure, tiered: cfg.tiered))

  show heading.where(level: 1): it => {
    if cfg.tiered {
      for kind in cfg.kinds.keys() {
        counter(figure.where(kind: kind)).update(0)
      }
    }
    it
  }

  lib-numbering.update(cfg)
  body
}
