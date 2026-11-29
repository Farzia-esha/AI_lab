/*
===============================================================================
LAB 8 - EXAM PRACTICE: WEATHER CONDITION EXPERT SYSTEM
FILE: 06_weather_prediction.pl

RUN IN SWI-PROLOG:
  1. Open Command Prompt in this folder.
  2. Type: swipl
  3. Load: ?- [06_weather_prediction].
  4. Start: ?- start.
  5. Answer each question with y. or n. (include the period).
  6. Run start. again to test another case.
  7. Exit: ?- halt.

INPUT: y. = YES, n. = NO.
OUTPUT: The matching weather condition or "No matching rule found."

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
    (   weather(Answer)
    ->  format('~nWeather condition identified: ~w~n', [Answer])
    ;   write('No matching rule found.'), nl
    ),
    clear_facts.

% Rules: Prolog checks these requirements using backward chaining.
weather(rainy) :- has(dark_clouds), has(high_humidity), has(strong_wind).
weather(sunny) :- has(clear_sky), has(high_temperature), has(no_rain).
weather(stormy) :- has(dark_clouds), has(thunder), has(strong_wind).
weather(foggy) :- has(low_visibility), has(cold_air), has(high_humidity).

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
feature(dark_clouds, 'dark clouds').
feature(high_humidity, 'high humidity').
feature(strong_wind, 'strong wind').
feature(clear_sky, 'a clear sky').
feature(high_temperature, 'high temperature').
feature(no_rain, 'no rain').
feature(thunder, 'thunder').
feature(low_visibility, 'low visibility').
feature(cold_air, 'cold air').
