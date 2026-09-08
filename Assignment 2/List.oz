%%% PROGRAMMING LANGUAGES - FUNCTIONS FROM ASSIGNMENT 1 %%%
%%% Author: Hugo Fache %%%


%% TASK 7 %%

declare
fun {Length List}
    if List==nil then % List is empty
        0
    else
        1 + {Length List.2} % Remember first element of the list and do again for rest of the list
    end
end

declare
fun {Take List Count}
    if Count==0 % Have taken everything we need to take
    orelse List==nil then % OR arrived at end of the list, nothing more left to take
        nil
    else
        List.1|{Take List.2 Count-1} % Remember first element of the list and do again for rest of the list and decrement count
    end
end

declare
fun {Drop List Count}
    if Count==0 % Have dropped everything we need to drop
    orelse List==nil then % OR arrived at end of the list, nothing more left to drop
        List 
    else
        {Drop List.2 Count-1} % Drop the first element of the list and do again for rest of the list and decrement count
    end
end

declare
fun {Append List1 List2}
    if List1 == nil then
        List2 % Nothing to add (anymore) to list 2
    else
        List1.1|{Append List1.2 List2} % Remember first element of List 1 and do again for rest of List 1 and List 2 
    end
end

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

declare
fun {Position List Element}
    if List.1==Element then
        0 % Assuming first element is at position 0
    else
        1 + {Position List.2 Element} % Add one to the count and try again with rest
    end
end


%% TASK 8 %%

declare
fun {Push List Element}
    Element|List % Add the element to the front of the list
end

declare
fun {Peek List}
    if List==nil then
        nil % List is empty, nothing to peek
    else
        List.1 % Return the first element of the list
    end
end

declare
fun {Pop List}
    if List==nil then
        nil % List is empty, nothing to pop
    else
        List.2 % Return the list without the first element
    end
end