%%% PROGRAMMING LANGUAGES - ASSIGNMENT 3 %%%
%%% Author: Hugo Fache %%%

%% TASK 1 %%

% PART 1A
declare ToFloat QuadraticEquation in
fun {ToFloat X}
    if {IsInt X} then {Int.toFloat X}
    else X
    end
end

proc {QuadraticEquation A B C ?RealSol ?X1 ?X2}
    local FA FB FC D in
        FA = {ToFloat A}
        FB = {ToFloat B}
        FC = {ToFloat C}

        D = FB*FB - 4.0*FA*FC
        if D < 0.0 then
            RealSol = false
        else
            RealSol = true
            X1 = (~FB + {Sqrt D}) / (2.0*FA)
            X2 = (~FB - {Sqrt D}) / (2.0*FA)
        end
    end
end

% PART 1B
{System.show 'Quadratic Equation Test Case 1:'}
local RealSol X1 X2 in
    {QuadraticEquation 2 1 ~1 RealSol X1 X2}
    {System.show 'RealSol: '#RealSol}
    {System.show 'X1: ' #X1} 
    {System.show 'X2: ' #X2}
end
{System.show 'Quadratic Equation Test Case 2:'}
local RealSol X1 X2 in
    {QuadraticEquation 2 1 2 RealSol X1 X2}
    {System.show 'RealSol: '#RealSol}
    {System.show 'X1: ' #X1} 
    {System.show 'X2: ' #X2}
end

% PART 1C
% Answered in pdf

% PART 1D
% Answered in pdf

%% TASK 2 %%

declare Sum in
fun {Sum List}
    if List == nil then 0
    else List.1 + {Sum List.2}
    end
end

{System.show 'Sum Test Case: (should return 10)'}
{System.show {Sum [1 2 3 4]}}

%% TASK 3 %%
% PART 3A & 3B %
declare RightFold in
fun {RightFold List Op U}
    if List == nil then U % if list is empty, we finised iterating over list, return neutral element
    else {Op List.1 {RightFold List.2 Op U}} % if list is not empty, apply operation to first element and result of iteration over rest of list
    end
end
% -> Need to put comments in pdf report

{System.show 'RightFold Test Case Sum: (should return 10)'}
{System.show {RightFold [1 2 3 4] fun {$ X Y} X + Y end 0}} 
{System.show 'RightFold Test Case Length: (should return 4)'}
{System.show {RightFold [1 2 3 4] fun {$ X Y} 1 + Y end 0}} 

% PART 3C %
declare Length Sum in
fun {Length List}
    {RightFold List fun {$ X Y} 1 + Y end 0}
end

fun {Sum List}
    {RightFold List fun {$ X Y} X + Y end 0}
end

% PART 3D %
% Leftfold and Rightfold give the same result for length and sum because both use an addition in their operation, which is assosiative.
% Division or subtraction are not assosiative, so using these operation would give different results for left and rightfold.
% -> Need to put in pdf report

% PART 3E %
% When implementing the product of list elements, the neutral element would be 1. This is the neutral element of multiplication. 
% Using 0 like in the addition operation would always make the result equal 0
% -> Need to put in pdf report


%% TASK 4 %%
declare Quadratic in

fun {Quadratic A B C}
    fun {$ X}
        A*X*X + B*X + C
    end
end

{System.show 'Quadratic Test Case: (should return 17)'}
{System.show {{Quadratic 3 2 1} 2}}

%% TASK 5 %%
declare LazyNumberGenerator in
fun {LazyNumberGenerator StartValue}
    StartValue # fun {$}
        {LazyNumberGenerator StartValue + 1}
    end
end

{System.show 'LazyNumberGenerator Test Case: (should return 0)'}
{System.show {LazyNumberGenerator 0}.1}

{System.show 'LazyNumberGenerator Test Case: (should return 1)'}
{System.show {{LazyNumberGenerator 0}.2}.1}

{System.show 'LazyNumberGenerator Test Case: (should return 5)'}
{System.show {{{{{{LazyNumberGenerator 0}.2}.2}.2}.2}.2}.1}


%% TASK 6 %%

% PART 6A %
% No the Sum function is not tail recursive. 
% This function starts from the last element of the list. The sum is added from back to front
% To make this tail recursive, we add an accumulator 
% that keeps track of the sum while we iterate from front to back through the list

declare SumTail in

fun {SumTail List}
    local SumIterate in
        fun {SumIterate List Accumulator}
            if List == nil then Accumulator
            else {SumIterate List.2 Accumulator+List.1}
            end
        end

        {SumIterate List 0}
    end
end

{System.show 'SumTail Test Case: (should return 10)'}
{System.show {SumTail [1 2 3 4]}}

% PART 6B %
% The benefit of using tail recursion is that instead of iterating through the list and 
% then making the addition by unwinding this iteration again, 
% we can keep track of the sum while iterating through the list, and dont need to go back up the list again to make the addition.
% This keep the memory usage constant and the function more efficient
% -> Add to pdf report

% PART 6C %
% Not all programming languages that allow it, benefit from tail recursion.
% In a lot of high level languages, using recursion uses a lot of memory because every function call
% adds a frame on the callstack and it kept track of until the function returns.
% In these languages deep recursion uses a lot of memory and can cause stack overflow.
% -> Add to pdf report