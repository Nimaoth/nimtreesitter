import treesitter/api
import strutils
const
  sourcePath = currentSourcePath().split({'\\', '/'})[0..^2].join("/")
  headerlang = sourcePath & "/nim.h"

{.compile: ("../treesitter_nim/nim/src/parser.c", "parser_nim.o").}
{.compile: ("../treesitter_nim/nim/src/scanner.c", "scanner_nim.o").}

proc treeSitterNim*(): ptr TSLanguage {.stdcall, importc: "tree_sitter_nim", header: headerlang.}
