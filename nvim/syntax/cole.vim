if exists("b:current_syntax")
  finish
endif

syntax clear

syn match jaslNumber "\v[0-9]*"
hi link jaslNumber Number

syntax match jaslIdentifier "\v<[a-z_][A-Za-z0-9_]*"
hi link jaslIdentifier Identifier 

syntax keyword jaslPreproc import
hi link jaslPreproc PreProc

syntax match jaslScoping "\v<[A-Za-z_]* *\ze::"
hi link jaslScoping Statement

syntax match jaslFunction "\v<[a-z_][A-Za-z0-9_]* *\ze[(]"
hi link jaslFunction Function

syntax match jaslOperator "\v(\+|-|\*|/|!|\=|\>|\<|:|\(|\)|\{|\}|\.|\,|\||\;|\&|\[|\])"
hi link jaslOperator Operator

syntax keyword jaslLiteral true false undefined
syntax match jaslLiteral "\v\@[A-Za-z_][A-Za-z0-9_]*"
hi link jaslLiteral Boolean

syntax keyword jaslType u32 i32 u8 i8 float void bool type noreturn any
syntax match jaslType "\v<[A-Z][A-Za-z0-9_]*"
hi link jaslType Type

syntax region jaslKeyword start="#(" end=")" keepend
syntax keyword jaslKeyword pub mut fn struct let enum union
syntax keyword jaslKeyword while if else code return switch
syntax keyword jaslKeyword defer break continue
syntax keyword jaslKeyword and or for
syntax keyword jaslKeyword extern unreachable
hi link jaslKeyword Keyword

syn keyword jaslTODO TODO contained
hi link jaslTODO Todo

syntax region jaslString start="\"" end="\""
syntax match jaslString /'[^']'/
hi link jaslString String

syntax region jaslComment start="//" end="\n" contains=jaslTODO keepend
" doesn't support nesting sadly
syntax region jaslComment start="/\*" end="\*/" contains=jaslTODO keepend
hi link jaslComment Comment

syntax keyword jaslBuiltin typeInfo hasField compileError bitSet
syntax keyword jaslBuiltin bitSizeOf unreachable enumStr typeOf
syntax keyword jaslBuiltin field fieldIndex hasDef definitionIndex
syntax keyword jaslBuiltin this sizeOf as cast compileLog unsafeCast
hi link jaslBuiltin Statement

setlocal foldignore=

let b:current_syntax = "cole"
