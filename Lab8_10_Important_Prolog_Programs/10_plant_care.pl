:- dynamic known/2.

start :-
    clear_facts,
    (   plant_problem(Answer)
    ->  format('~nPlant problem identified: ~w~n', [Answer])
    ;   write('No matching rule found.'), nl
    ),
    clear_facts.

% Rules: Prolog checks these requirements using backward chaining.
plant_problem(overwatering) :- has(yellow_leaves), has(wet_soil), has(soft_stem).
plant_problem(underwatering) :- has(dry_soil), has(wilted_leaves), has(dry_edges).
plant_problem(low_light) :- has(weak_growth), has(pale_leaves), has(shady_place).
plant_problem(sunburn) :- has(brown_patches), has(direct_strong_sunlight).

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
feature(yellow_leaves, 'yellow leaves').
feature(wet_soil, 'wet soil').
feature(soft_stem, 'a soft stem').
feature(dry_soil, 'dry soil').
feature(wilted_leaves, 'wilted leaves').
feature(dry_edges, 'dry leaf edges').
feature(weak_growth, 'weak growth').
feature(pale_leaves, 'pale leaves').
feature(shady_place, 'a shady place').
feature(brown_patches, 'brown patches on leaves').
feature(direct_strong_sunlight, 'direct strong sunlight').
