# Package

version       = "0.1.2"
author        = "genotrance"
description   = "tree-sitter-json wrapper for Nim"
license       = "MIT"

skipDirs = @["tests"]

# Dependencies

requires "treesitter >= " & version

var
  name = "treesitter_json"
  cmd = when defined(Windows): "cmd /c " else: ""
  cc = when defined(MacOSX): "clang" else: "gcc"

task test, "Run tests":
  exec "nim c --" & cc & ".linkerexe:\"g++\" -f -r tests/t" & name & ".nim"

task buildDll, "Build DLL":
  exec cmd & "nim c --app:lib --gc:none treesitter_json/json.nim"