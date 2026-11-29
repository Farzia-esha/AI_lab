/*
===============================================================================
LAB 8 - EXAM PRACTICE: FOOD RECOMMENDATION EXPERT SYSTEM
FILE: 08_food_recommendation.pl

RUN IN SWI-PROLOG:
  1. Open Command Prompt in this folder.
  2. Type: swipl
  3. Load: ?- [08_food_recommendation].
  4. Start: ?- start.
  5. Answer each question with y. or n. (include the period).
  6. Run start. again to test another case.
  7. Exit: ?- halt.

INPUT: y. = YES, n. = NO.
OUTPUT: The matching food recommendation or "No matching rule found."

PRACTISED CONCEPTS:
  Rule-based expert system, facts, rules, backward chaining, dynamic
  predicate known/2, assertz/1, retractall/1, and user interaction.

This is an exam-practice example. The additional domains are practice twists
based on Lab 8's Prolog expert-system pattern, not claims from the lecture.
===============================================================================
*/

:- dynamic known/2.

start :-
    clear_facts,
    (   food(Answer)
    ->  format('~nFood recommendation identified: ~w~n', [Answer])
    ;   write('No matching rule found.'), nl
    ),
    clear_facts.

% Rules: Prolog checks these requirements using backward chaining.
food(rice_and_fish) :- prefers(bangladeshi), prefers(non_vegetarian), has(rice_available).
food(vegetable_rice) :- prefers(bangladeshi), prefers(vegetarian), has(rice_available).
food(salad) :- prefers(healthy), prefers(vegetarian), has(no_cooking).
food(grilled_chicken) :- prefers(high_protein), prefers(non_vegetarian), has(cooking_time).

% Feature access predicates.
has(X) :- ask_feature(X).
eats(X) :- ask_feature(eats(X)).
can(X) :- ask_feature(can(X)).
cannot(X) :- ask_feature(cannot(X)).
color(X) :- ask_feature(color(X)).
prefers(X) :- ask_feature(prefers(X)).

% Reuse an answer if it has already been asked in this session.
ask_feature(X) :- known(X, yes), !.
ask_feature(X) :- known(X, no), !, fail.
ask_feature(X) :-
    feature(X, Description),
    ask_yes_no(Description, Answer),
    assertz(known(X, Answer)),
    Answer == yes.

% Read and validate a yes/no answer.
ask_yes_no(Description, Answer) :-
    repeat,
    format('Does it / is it ~w? (y/n) ', [Description]),
    read(Input),
    (   Input == y
    ->  Answer = yes, !
    ;   Input == n
    ->  Answer = no, !
    ;   write('Invalid input. Enter y. or n.'), nl,
        fail
    ).

% Remove all remembered answers.
clear_facts :-
    retractall(known(_, _)).

% Feature descriptions used by the question handler.
feature(prefers(bangladeshi), 'prefer Bangladeshi food').
feature(prefers(non_vegetarian), 'eat non-vegetarian food').
feature(prefers(vegetarian), 'prefer vegetarian food').
feature(prefers(healthy), 'prefer healthy food').
feature(prefers(high_protein), 'prefer high-protein food').
feature(rice_available, 'rice is available').
feature(no_cooking, 'want food without cooking').
feature(cooking_time, 'have time to cook').
