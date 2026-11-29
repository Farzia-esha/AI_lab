:- dynamic known/2.

start :-
    clear_facts,
    (   bird(Answer)
    ->  format('~nBird identified: ~w~n', [Answer])
    ;   write('No matching rule found.'), nl
    ),
    clear_facts.

% Rules: Prolog checks these requirements using backward chaining.
bird(eagle) :- has(sharp_beak), can(fly), eats(meat).
bird(parrot) :- has(colorful_feathers), can(fly), eats(seeds).
bird(penguin) :- has(feathers), cannot(fly), can(swim).
bird(duck) :- has(webbed_feet), can(swim), can(fly).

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
feature(sharp_beak, 'a sharp beak').
feature(colorful_feathers, 'colorful feathers').
feature(feathers, 'feathers').
feature(webbed_feet, 'webbed feet').
feature(can(fly), 'fly').
feature(cannot(fly), 'not fly').
feature(can(swim), 'swim').
feature(eats(meat), 'eat meat').
feature(eats(seeds), 'eat seeds').
