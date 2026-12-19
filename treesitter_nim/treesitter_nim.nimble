# Package

version       = "0.1.4"
author        = "Nimaoth"
description   = "tree-sitter-nim wrapper for Nim"
license       = "MIT"

skipDirs = @["tests"]

# Dependencies

requires "treesitter >= " & version

var
  name = "treesitter_nim"
  cmd = when defined(Windows): "cmd /c " else: ""
  cc = when defined(MacOSX): "clang" else: "gcc"

task test, "Run tests":
  exec "nim c --" & cc & ".linkerexe:\"g++\" -f -r tests/t" & name & ".nim"

task buildDll, "Build DLL":
  exec cmd & "nim c --app:lib --gc:none --cincludes:D:/dev/tree-sitter/lib/include --nimcache:nimcache treesitter_nim/nim.nim"
