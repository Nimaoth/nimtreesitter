# Package

version       = "0.1.2"
author        = "genotrance"
description   = "tree-sitter-javascript wrapper for Nim"
license       = "MIT"

skipDirs = @["tests"]

# Dependencies

requires "treesitter >= " & version

var
  name = "treesitter_javascript"
  cmd = when defined(Windows): "cmd /c " else: ""
  cc = when defined(MacOSX): "clang" else: "gcc"

task test, "Run tests":
  exec "nim c --" & cc & ".linkerexe:\"g++\" -f -r tests/t" & name & ".nim"

task buildDll, "Build DLL":
  exec cmd & "nim c --app:lib --gc:none treesitter_javascript/javascript.nim"