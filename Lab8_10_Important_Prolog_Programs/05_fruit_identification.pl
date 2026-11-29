/*
===============================================================================
LAB 8 - EXAM PRACTICE: FRUIT IDENTIFICATION EXPERT SYSTEM
FILE: 05_fruit_identification.pl

RUN IN SWI-PROLOG:
  1. Open Command Prompt in this folder.
  2. Type: swipl
  3. Load: ?- [05_fruit_identification].
  4. Start: ?- start.
  5. Answer each question with y. or n. (include the period).
  6. Run start. again to test another case.
  7. Exit: ?- halt.

INPUT: y. = YES, n. = NO.
OUTPUT: The matching fruit or "No matching rule found."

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
    (   fruit(Answer)
    ->  format('~nFruit identified: ~w~n', [Answer])
    ;   write('No matching rule found.'), nl
    ),
    clear_facts.

% Rules: Prolog checks these requirements using backward chaining.
fruit(banana) :- color(yellow), has(curved_shape), has(soft_pulp).
fruit(orange) :- color(orange), has(citrus_smell), has(juicy_pulp).
fruit(apple) :- has(round_shape), has(crunchy_pulp), color(red).
fruit(watermelon) :- has(green_rind), has(red_inside), has(large_size).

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
feature(color(yellow), 'yellow in color').
feature(color(orange), 'orange in color').
feature(color(red), 'red in color').
feature(curved_shape, 'a curved shape').
feature(soft_pulp, 'soft pulp').
feature(citrus_smell, 'a citrus smell').
feature(juicy_pulp, 'juicy pulp').
feature(round_shape, 'a round shape').
feature(crunchy_pulp, 'crunchy pulp').
feature(green_rind, 'a green rind').
feature(red_inside, 'red inside').
feature(large_size, 'a large size').
