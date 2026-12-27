if exists("b:current_syntax")
  finish
endif

syntax clear

syn match coleNumber "\v[0-9]*"
hi link coleNumber Number

syntax match coleIdentifier "\v<[a-z_][A-Za-z0-9_]*"
hi link coleIdentifier Identifier 

syntax keyword colePreproc import
hi link colePreproc PreProc

syntax match coleScoping "\v<[A-Za-z_]* *\ze::"
hi link coleScoping Statement

syntax match coleFunction "\v<[a-z_][A-Za-z0-9_]* *\ze[(]"
hi link coleFunction Function

syntax match coleOperator "\v(\+|-|\*|/|!|\=|\>|\<|:|\(|\)|\{|\}|\.|\,|\||\;|\&|\[|\])"
hi link coleOperator Operator

syntax keyword coleLiteral true false undefined
syntax match coleLiteral "\v\@[A-Za-z_][A-Za-z0-9_]*"
hi link coleLiteral Boolean

syntax keyword coleType u32 i32 u8 i8 float void bool type noreturn any
syntax match coleType "\v<[A-Z][A-Za-z0-9_]*"
hi link coleType Type

syntax region coleKeyword start="#(" end=")" keepend
syntax keyword coleKeyword pub mut fn struct let enum union
syntax keyword coleKeyword while if else code return switch
syntax keyword coleKeyword defer break continue
syntax keyword coleKeyword and or for
syntax keyword coleKeyword extern unreachable
hi link coleKeyword Keyword

syn keyword coleTODO TODO contained
hi link coleTODO Todo

syntax region coleString start="\"" end="\""
syntax match coleString /'[^']'/
hi link coleString String

syntax region coleComment start="//" end="\n" contains=coleTODO keepend
" doesn't support nesting sadly
syntax region coleComment start="/\*" end="\*/" contains=coleTODO keepend
hi link coleComment Comment

syntax keyword coleBuiltin typeInfo hasField compileError bitSet
syntax keyword coleBuiltin bitSizeOf unreachable enumStr typeOf
syntax keyword coleBuiltin field fieldIndex hasDef definitionIndex
syntax keyword coleBuiltin this sizeOf as cast compileLog unsafeCast
hi link coleBuiltin Statement

setlocal foldignore=

let b:current_syntax = "cole"
