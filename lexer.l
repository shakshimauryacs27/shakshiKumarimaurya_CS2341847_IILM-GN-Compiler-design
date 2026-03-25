%{
#include "parser.tab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int line = 1;
%}

DIGIT      [0-9]
LETTER     [a-zA-Z]
ID         {LETTER}({LETTER}|{DIGIT})*
NUMBER     {DIGIT}+
STRING     \"([^\\\"]|\\.)*\"

%%

"int"           { return INT; }
"string"        { return STRING; }

{ID}            {  yylval.str = strdup(yytext);
                   return IDENTIFIER;
                }
{NUMBER}        { return NUMBER; }
{STRING}        {yylval.str = strdup(yytext);
                  return STRING_LITERAL;
                }

"="             { return ASSIGN; }
";"             { return SEMICOLON; }
"+"             { return PLUS; }
"-"             { return MINUS; }
"//".*          { /* ignore comments */ }
[ \t]+          { }
\n              { line++; }

.               { printf("Lexical Error at line %d: Invalid token (%s)\n", line, yytext); }

%%