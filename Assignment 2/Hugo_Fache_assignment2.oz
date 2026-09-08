%%% PROGRAMMING LANGUAGES - ASSIGNMENT 2 %%%
%%% Author: Hugo Fache %%%

%\insert 'List.oz'

%% TASK 1 %%
% Description: The mdc splits the input string into lexemes by splitting on spaces. 
% Then the lexemes are converted to tokens by pattern matching operators and commands. 
% If none match we assume the lexeme is a number.  
% Then the tokens are interpreted by iterating over them. 
% If the token is a number its pushed on the stack.
% If it is an operator, the top two numbers are popped from the stack and the operation is performed on them. 
% (The number on top of the stack is the second operand and the number below it is the first operand => RPN) 
% The result is then pushed back on the stack. 
% This is repeated until all tokens have been iterated over. The final stack is then returned.

declare
fun {Lex Input}
    {String.tokens Input 32} % 32 is decimal value for space in ASCII
end

{Show {Lex "1 2 + 3 *"}}

declare 
fun {Tokenize Lexemes}
    if Lexemes==nil then
        nil
    else
        case Lexemes.1 
        % Cases of operators and commands
        of "+" then
            operator(type:plus) | {Tokenize Lexemes.2}
        [] "-" then
            operator(type:minus) | {Tokenize Lexemes.2}
        [] "*" then
            operator(type:multiply) | {Tokenize Lexemes.2}
        [] "/" then
            operator(type:divide) | {Tokenize Lexemes.2}
        [] "p" then
            command(type:print) | {Tokenize Lexemes.2}
        [] "d" then
            command(type:duplicate) | {Tokenize Lexemes.2}
        [] "i" then
            command(type:invert) | {Tokenize Lexemes.2}
        [] "c" then
            command(type:clear) | {Tokenize Lexemes.2}
        else
            % If not an operator or command, it must be a number
            number({String.toFloat Lexemes.1}) | {Tokenize Lexemes.2}
        end
    end
end

{Show {Tokenize {Lex "1 2 + 3 * p"}}}

declare
fun {Iterate Tokens Stack}
    case Tokens
    of nil then Stack % No more tokens to iterate over, return final stack
    [] number(Value)|RestTokens then
        % If token is a number, push it to the stack and continue with rest of tokens
        {Iterate RestTokens Value|Stack} 
    [] operator(type:plus)|RestTokens then
        % If token is a plus operator, pop two numbers from stack, add them and push result back to stack
        local A B RestStack in
            A|B|RestStack = Stack
            {Iterate RestTokens (B+A)|RestStack}
        end
    [] operator(type:minus)|RestTokens then
        % If token is a minus operator, pop two numbers from stack, subtract them and push result back to stack
        local A B RestStack in
            A|B|RestStack = Stack
            {Iterate RestTokens (B-A)|RestStack}
        end
    [] operator(type:multiply)|RestTokens then
        % If token is a multiply operator, pop two numbers from stack, multiply them and push result back to stack
        local A B RestStack in
            A|B|RestStack = Stack
            {Iterate RestTokens (B*A)|RestStack}
        end
    [] operator(type:divide)|RestTokens then
        % If token is a divide operator, pop two numbers from stack, divide them and push result back to stack
        local A B RestStack in
            A|B|RestStack = Stack
            {Iterate RestTokens (B/A)|RestStack}
        end
    [] command(type:print)|RestTokens then
        % If token is a print command, print the current stack and continue with rest of tokens and same stack
        {Show Stack}
        {Iterate RestTokens Stack}
    [] command(type:duplicate)|RestTokens then
        % If token is a duplicate command, pop a number from stack and push it back twice
        local A RestStack in
            A|RestStack = Stack
            {Iterate RestTokens A|A|RestStack}
        end
    [] command(type:invert)|RestTokens then
        % If token is an invert command, pop a number from stack and push its negative
        local A RestStack in
            A|RestStack = Stack
            {Iterate RestTokens (~A)|RestStack}
        end
    [] command(type:clear)|RestTokens then
        % If token is a clear command, clear the stack and continue with rest of tokens
        {Iterate RestTokens nil}
    end
end

declare
fun {Interpret Tokens}
    {Iterate Tokens nil} % Start with an empty stack
end

{Show {Interpret {Tokenize {Lex "1 2 3 + d"}}}}
{Show {Interpret {Tokenize {Lex "5 d i +"}}}}
{Show {Interpret {Tokenize {Lex "1 2 p c 3"}}}}

%% TASK 2 %%
% Description: The expression tree is built by iterating over the tokens.
% If the token is a number, it is pushed to the expression stack.
% If the token is an operator, the top two expression are popped from the stack and a new expression is created with the operator and the two expressions as operands.
% (The expression on top of the stack is the second operand and the expression below it is the first operand => RPN)
% This new expression is pushed on the stack.
% This is repeated until all tokens have been iterated over.
% The expression stack now only contains one top element. This element is returned
declare
fun {ExpressionTreeInternal Tokens ExpressionStack}
    case Tokens
    of nil then ExpressionStack.1 % No more tokens to iterate over, return element at top of stack
    [] number(Value)|RestTokens then
        % If token is a number, push it to the expression stack and continue with rest of tokens
        {ExpressionTreeInternal RestTokens Value|ExpressionStack}
    [] operator(type:plus)|RestTokens then
        local A B RestStack in
            A|B|RestStack = ExpressionStack
            {ExpressionTreeInternal RestTokens plus(B A)|RestStack}
        end
    [] operator(type:minus)|RestTokens then
        local A B RestStack in
            A|B|RestStack = ExpressionStack
            {ExpressionTreeInternal RestTokens minus(B A)|RestStack}
        end
    [] operator(type:multiply)|RestTokens then
        local A B RestStack in
            A|B|RestStack = ExpressionStack
            {ExpressionTreeInternal RestTokens multiply(B A)|RestStack}
        end
    [] operator(type:divide)|RestTokens then
        local A B RestStack in
            A|B|RestStack = ExpressionStack
            {ExpressionTreeInternal RestTokens divide(B A)|RestStack}
        end
    end
end

declare
fun {ExpressionTree Tokens}
    {ExpressionTreeInternal Tokens nil} % Start with an empty expression stack
end

{Show {ExpressionTree {Tokenize {Lex "3 10 9 * - 7 +"}}}}

%% TASK 3 %%

% Q1: Describe the grammar that defines the language whose strings are the lexemes in Task 1 using a formal notation. 
% This means not using EBNF, but using the formal notation with sets and tuples. Refer to slide 53 in Lecture 2
% A1:
% V (Non-terminals) = {lexeme, number, digit, operator, command}
% S (Terminals)= {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, +, -, *, /, p, d, i, c}
% R = {(lexeme, number), (lexeme, operator), (lexeme, command), 
%       (number, digit), (number, digit number), 
%       (digit, 0), (digit, 1), (digit, 2), (digit, 3), (digit, 4), (digit, 5), (digit, 6), (digit, 7), (digit, 8), (digit, 9),
%       (operator, +), (operator, -), (operator, *), (operator, /), (command, p), (command, d), (command, i), (command, c)}
% v_s = lexeme

% Q2: Describe the grammar that defines the language whose strings are the records 
% returned by the ExpressionTree function in Task 2, using (E)BNF
% A2: 
% <digit> ::= "0" | "1" | "2" | "3" | "4" | "5" | "6" | "7" | "8" | "9"
% <number> ::= <digit> | <digit><number>
% <operator> ::= "plus" | "minus" | "multiply" | "divide"
% <expression> ::= <number> 
%                   | <operator>(<expression> <expression>)

% Q3: Which kind of grammar is the grammar you defined in Q1?
% Is it regular, context-free, context-sensitive, or unconstrained? What about the one from Q2?
% A3: 
% The grammar in Q1 is context-free. 
% A regular grammar requires the right side of the rules to start with a terminal symbol.
% In the rule (number, digit number) the right side starts with a non-terminal symbol (digit).
% Because it is defined in terms of non-terminals, it is not regular.
% The grammar in Q2 is also context-free. 
% A Regular Grammar only allows a single non-terminal to carry the derivation forward in a straight line, 
% it cannot branch out to evaluate two separate <expression> variables.
% The rule <expression> ::= <operator>(<expression> <expression>) calls itself recursively twice, 
% which is not allowed in a regular grammar.
% So it is a context-free grammar.

