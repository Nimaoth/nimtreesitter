import treesitter/api
import strutils
const
  sourcePath = currentSourcePath().split({'\\', '/'})[0..^2].join("/")
  headerlang = sourcePath & "/markdown.h"
  includeTreeSitter = "-I" & sourcePath & "/markdown/tree-sitter-markdown/src"

{.compile("markdown/tree-sitter-markdown/src/parser.c", includeTreeSitter).}
{.compile("markdown/tree-sitter-markdown/src/scanner.c", includeTreeSitter).}

proc treeSitterMarkdown*(): ptr TSLanguage {.stdcall, importc: "tree_sitter_markdown", header: headerlang.}
