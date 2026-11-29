/*
===============================================================================
LAB 8 - EXAM PRACTICE: VEHICLE PROBLEM DIAGNOSIS EXPERT SYSTEM
FILE: 09_vehicle_problem.pl

RUN IN SWI-PROLOG:
  1. Open Command Prompt in this folder.
  2. Type: swipl
  3. Load: ?- [09_vehicle_problem].
  4. Start: ?- start.
  5. Answer each question with y. or n. (include the period).
  6. Run start. again to test another case.
  7. Exit: ?- halt.

INPUT: y. = YES, n. = NO.
OUTPUT: The matching vehicle problem or "No matching rule found."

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
    (   vehicle_problem(Answer)
    ->  format('~nVehicle problem identified: ~w~n', [Answer])
    ;   write('No matching rule found.'), nl
    ),
    clear_facts.

% Rules: Prolog checks these requirements using backward chaining.
vehicle_problem(battery) :- has(engine_not_starting), has(dim_lights), has(clicking_sound).
vehicle_problem(flat_tire) :- has(vehicle_pulls_side), has(flat_tire_visible).
vehicle_problem(overheating) :- has(temperature_high), has(steam_from_engine).
vehicle_problem(low_fuel) :- has(fuel_warning), has(engine_stops).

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
feature(engine_not_starting, 'the engine does not start').
feature(dim_lights, 'the lights are dim').
feature(clicking_sound, 'a clicking sound is heard').
feature(vehicle_pulls_side, 'the vehicle pulls to one side').
feature(flat_tire_visible, 'a tire looks flat').
feature(temperature_high, 'the temperature gauge is high').
feature(steam_from_engine, 'steam comes from the engine').
feature(fuel_warning, 'the fuel warning light is on').
feature(engine_stops, 'the engine stops').
