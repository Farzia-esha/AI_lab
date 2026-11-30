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
