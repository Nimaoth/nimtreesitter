import treesitter/api
import strutils
const
  sourcePath = currentSourcePath().split({'\\', '/'})[0..^2].join("/")
  headerlang = sourcePath & "/markdown.h"
  includeTreeSitter = "-I" & sourcePath & "/markdown/tree-sitter-markdown-inline/src"

{.compile("markdown/tree-sitter-markdown-inline/src/parser.c", includeTreeSitter).}
{.compile("markdown/tree-sitter-markdown-inline/src/scanner.c", includeTreeSitter).}

proc treeSitterMarkdownInline*(): ptr TSLanguage {.stdcall, importc: "tree_sitter_markdown_inline", header: headerlang.}
