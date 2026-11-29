/*
===============================================================================
LAB 8 - EXAM PRACTICE: COMPUTER TROUBLESHOOTING EXPERT SYSTEM
FILE: 04_computer_troubleshooting.pl

RUN IN SWI-PROLOG:
  1. Open Command Prompt in this folder.
  2. Type: swipl
  3. Load: ?- [04_computer_troubleshooting].
  4. Start: ?- start.
  5. Answer each question with y. or n. (include the period).
  6. Run start. again to test another case.
  7. Exit: ?- halt.

INPUT: y. = YES, n. = NO.
OUTPUT: The matching computer problem or "No matching rule found."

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
    (   fault(Answer)
    ->  format('~nComputer problem identified: ~w~n', [Answer])
    ;   write('No matching rule found.'), nl
    ),
    clear_facts.

% Rules: Prolog checks these requirements using backward chaining.
fault(no_power) :- has(no_display), has(no_fan), has(no_power_light).
fault(battery_problem) :- has(laptop), has(works_with_charger), has(shuts_down_unplugged).
fault(overheating) :- has(very_hot), has(loud_fan), has(sudden_shutdown).
fault(network_problem) :- has(no_internet), has(wifi_connected), has(other_devices_online).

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
feature(no_display, 'no display').
feature(no_fan, 'the fan does not spin').
feature(no_power_light, 'no power light').
feature(laptop, 'a laptop').
feature(works_with_charger, 'it works with the charger connected').
feature(shuts_down_unplugged, 'it shuts down when unplugged').
feature(very_hot, 'the computer becomes very hot').
feature(loud_fan, 'the fan is loud').
feature(sudden_shutdown, 'it suddenly shuts down').
feature(no_internet, 'there is no internet').
feature(wifi_connected, 'Wi-Fi shows connected').
feature(other_devices_online, 'other devices have internet').
