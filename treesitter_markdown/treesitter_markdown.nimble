# Package

version       = "0.1.4"
author        = "Nimaoth"
description   = "tree-sitter-markdown wrapper for Markdown"
license       = "MIT"

skipDirs = @["tests"]

# Dependencies

requires "treesitter >= 0.1.1"

var
  name = "treesitter_markdown"
  cmd = when defined(Windows): "cmd /c " else: ""
  cc = when defined(MacOSX): "clang" else: "gcc"

task test, "Run tests":
  exec "nim c --" & cc & ".linkerexe:\"g++\" -f -r tests/t" & name & ".nim"

task buildDll, "Build DLL":
  exec cmd & "nim c --app:lib --gc:none treesitter_markdown/markdown.nim"
