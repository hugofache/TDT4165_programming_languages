%%% PROGRAMMING LANGUAGES - ASSIGNMENT 1 %%%
%%% Author: Hugo Fache %%%

%% TASK 1 %%

{Show 'Hello, World!'}
{Browse 'Hello World!'}


%% TASK 3 %%

local X Y Z in
    Y=300
    Z=30
    X=Y*Z
end

local X Y in
    X= "This is a string"
    thread {System.showInfo Y} end 
    % This new thread will wait if Y is not assigned yet. 
    % Only printing Y after it is assigned by another thread. 
    % => Thread automatically synchronizes with the assignment of Y
    Y=X % Assignment wakes up the thread waiting for Y to be assigned
end


%% TASK 4 %%

declare
fun {Max Number1 Number2}
    if Number1>Number2 then
        Number1
    else
        Number2
    end
end

{System.showInfo {Max 10 89}}

declare
proc {PrintGreater Number1 Number2}
    if Number1>Number2 then
        {System.showInfo Number1}
    else
        {System.showInfo Number2}
    end
end

{PrintGreater 10 89}


%% TASK 5 %%

declare
proc {Circle R} A C D Pi in
    Pi = 355.0/113.0
    A = Pi*R*R
    D = 2.0*R
    C = Pi*D
    {System.showInfo "Area: "#A#", Circumference: "#C#", Diameter: "#D}
end

{Circle 10.0}


%% TASK 6 %%

declare
fun {Factorial N} A in
    {System.showInfo "Calculating Factorial of "#N}
    if N==0 then
        A = 1
    else
        A = N*{Factorial N-1}
    end
    {System.showInfo "Factorial of "#N#" is "#A}
    A
end

{System.showInfo {Factorial 5}}


%% TASK 7 %%

declare
fun {Length List}
    if List==nil then % List is empty
        0
    else
        1 + {Length List.2} % Remember first element of the list and do again for rest of the list
    end
end

{Show 'Calling Length() function'}
{Show {Length [1 2 3 4 5 1]}}

declare
fun {Take List Count}
    if Count==0 % Have taken everything we need to take
    orelse List==nil then % OR arrived at end of the list, nothing more left to take
        nil
    else
        List.1|{Take List.2 Count-1} % Remember first element of the list and do again for rest of the list and decrement count
    end
end

{Show 'Calling Take() function'}
{Show {Take [1 2 3 4 5 1] 3}}

declare
fun {Drop List Count}
    if Count==0 % Have dropped everything we need to drop
    orelse List==nil then % OR arrived at end of the list, nothing more left to drop
        List 
    else
        {Drop List.2 Count-1} % Drop the first element of the list and do again for rest of the list and decrement count
    end
end

{Show 'Calling Drop() function'}
{Show {Drop [1 2 3 4 5 1] 3}}

declare
fun {Append List1 List2}
    if List1 == nil then
        List2 % Nothing to add (anymore) to list 2
    else
        List1.1|{Append List1.2 List2} % Remember first element of List 1 and do again for rest of List 1 and List 2 
    end
end


{Show 'Calling Append() function'}
{Show {Append [1 2 3] [4 5 6]}}

declare
fun {Member List Element}
    if List==nil then
        false % Iterated over whole list but didnt find element
    else
        if List.1==Element then
            true % Found the element as the first element in the list
        else
            {Member List.2 Element} % First element of the list is not the element, check the rest of the list
        end 
    end
end

{Show 'Calling Member() function'}
{Show {Member [1 2 3 4 5] 3}}
{Show {Member [1 2 3 4 5] 6}}

declare
fun {Position List Element}
    if List.1==Element then
        0 % Assuming first element is at position 0
    else
        1 + {Position List.2 Element} % Add one to the count and try again with rest
    end
end

{Show 'Calling Position() function'}
{Show {Position [1 5 4 2 3] 3}}


%% TASK 8 %%

declare
fun {Push List Element}
    Element|List % Add the element to the front of the list
end

{Show 'Calling Push() function'}
{Show {Push [3 2 1] 4}}

declare
fun {Peek List}
    if List==nil then
        nil % List is empty, nothing to peek
    else
        List.1 % Return the first element of the list
    end
end

{Show 'Calling Peek() function'}
{Show {Peek [4 3 2 1]}}

declare
fun {Pop List}
    if List==nil then
        nil % List is empty, nothing to pop
    else
        List.2 % Return the list without the first element
    end
end

{Show 'Calling Pop() function'}
{Show {Pop [4 3 2 1]}}