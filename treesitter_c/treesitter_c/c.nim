import treesitter/api
import strutils
const
  sourcePath = currentSourcePath().split({'\\', '/'})[0..^2].join("/")
  headerlang = sourcePath & "/c.h"

{.compile: ("../treesitter_c/c/src/parser.c", "parserc.o").}
# {.compile: ("../treesitter_c/c/src/scanner.c", "scannerc.o").}

proc treeSitterc*(): ptr TSLanguage {.stdcall, importc: "tree_sitter_c", header: headerlang.}
