%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void yyerror(const char *s);
int yylex();
extern int line;
extern char* yytext;
struct symbol {
    char name[50];
    char type[10];
};

struct symbol table[100];
int count = 0;

void add_symbol(char* name, char* type) {
    strcpy(table[count].name, name);
    strcpy(table[count].type, type);
    count++;
}

char* get_type(char* name) {
    for(int i = 0; i < count; i++) {
        if(strcmp(table[i].name, name) == 0)
            return table[i].type;
    }
    return "unknown";
}
%}
%union {
    char* str;
}
%token INT STRING
%token <str> IDENTIFIER STRING_LITERAL
%token NUMBER
%token ASSIGN SEMICOLON PLUS MINUS
%type <str> expression
%%

program:
      program statement
    | statement
    ;

statement:
    INT IDENTIFIER ASSIGN expression SEMICOLON {
        add_symbol($2, "int");

        if(strcmp($4, "string") == 0) {
           printf("\nSemantic Error (Line %d):\n", line);
printf("What is wrong:\n");
printf("You are trying to store text in integer variable '%s'\n", $2);

printf("\nWhy it is wrong:\n");
printf("Integer variables can store only numeric values.\n");

printf("\nHow to fix:\n");
printf("- Change variable type to string\n");
printf("- OR assign a numeric value like 10\n\n");
        }
    }
    |
    STRING IDENTIFIER ASSIGN expression SEMICOLON {
        add_symbol($2, "string");

        if(strcmp($4, "int") == 0) {
           printf("\nSemantic Error (Line %d):\n", line);
printf("What is wrong:\n");
printf("You are trying to store a number in string variable '%s'\n", $2);

printf("\nWhy it is wrong:\n");
printf("String variables store text, not numbers.\n");

printf("\nHow to fix:\n");
printf("- Change variable type to int\n");
printf("- OR assign a string value like \"hello\"\n\n");
        }
    }
;

expression:
      NUMBER { $$ = "int"; }
    | STRING_LITERAL { $$ = "string"; }
    | IDENTIFIER { $$ = get_type($1); }
    ;

%%

void yyerror(const char *s) {
    printf("\nSyntax Error (Line %d):\n", line);

    printf("What is wrong:\n");

    if(strcmp(yytext, "=") == 0) {
        printf("Missing variable name before '='\n");
printf("You wrote '=' without declaring a variable.\n");
    }
    else if(strcmp(yytext, ";") == 0) {
        printf("Statement may be incomplete before ';'\n");
    }
    else {
        printf("Unexpected token '%s' in statement\n", yytext);
    }

    printf("\nWhy it is wrong:\n");
    printf("Statement does not follow correct format.\n");

    printf("\nHow to fix:\n");
    printf("Correct format:\n");
    printf("TYPE IDENTIFIER = VALUE ;\n");
    printf("Example:\n");
    printf("int a = 10;\n\n");
}

int main() {
    printf(" Syntax Analysis Started \n\n");
    yyparse();
    printf("\nSyntax Analysis Completed \n");
    return 0;
}