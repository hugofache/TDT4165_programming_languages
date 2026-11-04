%%% PROGRAMMING LANGUAGES - ASSIGNMENT 5 %%%
%%% Author: Hugo Fache %%%

:- use_module(library(clpfd)).

%% Task 1: Constraint programming %%

payment(0, []).
payment(Sum, [coin(AmountOfCoinsNeeded, ValueOfCoin, AmountOfCoinsAvailable)|Tail]) :-
    AmountOfCoinsNeeded in 0..AmountOfCoinsAvailable,
    Sum #= AmountOfCoinsNeeded*ValueOfCoin + TailSum,
    payment(TailSum, Tail).


%% Task 2: Relational programming %%

% Facts: distance(Cabin1, Cabin2, Distance, Connected)
distance(c1, c2, 10, 1). distance(c1, c3, 0, 0). distance(c1, c4, 7, 1).
distance(c1, c5, 5, 1). distance(c2, c3, 4, 1). distance(c2, c4, 12, 1).
distance(c2, c5, 20, 1). distance(c3, c4, 0, 0). distance(c3, c5, 0, 0).
distance(c4, c5, 0, 0). distance(c2, c1, 10, 1). distance(c3, c1, 0, 0).
distance(c4, c1, 7, 1). distance(c5, c1, 5, 1). distance(c3, c2, 4, 1).
distance(c4, c2, 12, 1). distance(c5, c2, 20, 1). distance(c4, c3, 0, 0).
distance(c5, c3, 0, 0). distance(c5, c4, 0, 0).

% Task 2.1: Main planner predicate
plan(Cabin1, Cabin2, Path, TotalDistance) :-
    path(Cabin1, Cabin2, [Cabin1], Path, TotalDistance).

% Base case: When current cabin reaches the target destination
path(Target, Target, _, [Target], 0).

% Recursive case: Move to a connected, unvisited neighbor
path(Current, Target, Visited, [Current | PathTail], TotalDistance) :-
    not(Current = Target),
    distance(Current, Next, StepDistance, 1),
    not(member(Next, Visited)),
    path(Next, Target, [Next | Visited], PathTail, RestDistance),
    TotalDistance #= StepDistance + RestDistance.


% Task 2.2: Shortest path planner predicate
bestplan(Cabin1, Cabin2, Path, Distance) :-
    plan(Cabin1, Cabin2, Path, Distance),
    not((plan(Cabin1, Cabin2, _, OtherDistance), OtherDistance < Distance)).