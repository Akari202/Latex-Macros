#import "core/config.typ": (
  author, color-config, compile-host, default-numbering, output-is-html, show-color, show-grades,
  show-solutions,
)
#import "core/numbering.typ": (
  apply-numbering-rules, lib-numbering, make-tiered-numbering, normalize-numbering, pattern-depth,
)
#import "core/setups.typ": debug, homework, html-compat, minimal-setup, setup
#import "core/util.typ": *

#import "modules/symb.typ" as symb
#import "modules/cooking.typ" as cooking
#import "modules/units.typ" as units
#import "modules/calendar/calendar.typ" as calendar
#import "modules/parser/parser.typ" as parser
#import "modules/keyboard.typ" as keyboard
#import "modules/circuits.typ" as circuits
#import "modules/constants.typ" as const

#import "modules/asides.typ": *
#import "modules/table.typ": *
#import "modules/homework.typ": *
#import "modules/writing.typ": *
#import "modules/math.typ": *
#import "wasm/util.typ": fit-monomial, truth-table

#import calendar: range-calendar
