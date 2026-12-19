import treesitter/api
import strutils
const
  sourcePath = currentSourcePath().split({'\\', '/'})[0..^2].join("/")
  headerlang = sourcePath & "/javascript.h"

{.compile: ("../treesitter_javascript/javascript/src/parser.c", "parserjavascript.o").}
{.compile: ("../treesitter_javascript/javascript/src/scanner.c", "scannerjavascript.o").}

proc treeSitterjavascript*(): ptr TSLanguage {.stdcall, importc: "tree_sitter_javascript", header: headerlang.}
