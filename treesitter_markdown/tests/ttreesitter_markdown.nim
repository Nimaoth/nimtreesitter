import treesitter/api
import treesitter_markdown/markdown
import treesitter_markdown/markdown_inline

var p = tsParserNew()

assert p.tsParserSetLanguage(treeSitterMarkdown()) == true
assert p.tsParserSetLanguage(treeSitterMarkdownInline()) == true

const source = "An *emphasis*, **strong emphasis**, and `code`."
let tree = p.tsParserParseString(nil, source.cstring, source.len.uint32)
assert tree != nil
assert not tree.tsTreeRootNode().tsNodeHasError()
tree.tsTreeDelete()

p.tsParserDelete()