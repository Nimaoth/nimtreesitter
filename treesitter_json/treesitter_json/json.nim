import treesitter/api
import strutils
const
  sourcePath = currentSourcePath().split({'\\', '/'})[0..^2].join("/")
  headerlang = sourcePath & "/json.h"

{.compile: ("../treesitter_json/json/src/parser.c", "parserjson.o").}
{.compile: ("../treesitter_json/json/src/scanner.c", "scannerjson.o").}

proc treeSitterJson*(): ptr TSLanguage {.stdcall, importc: "tree_sitter_json", header: headerlang.}
