#!/usr/bin/env zsh
cd -- "$(dirname -- "$0")" || exit

compile_typst "./demo.typ" --root ../
compile_typst "./test_hw.typ" --root ../
compile_typst "./test_report.typ" --root ../
