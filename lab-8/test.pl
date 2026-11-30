:- dynamic known/2.
start:-
    clear_fact,
    (
        animal(Animal)
        -> format('~n Animal identification: ~w~n',[Animal])
        ;write(' not matching our rules.'), nl
    ), clear_fact.

%identification rules
animal(tiger):- has(fur), has(claws),eats(meat),legs(four),lives_in(land).
animal(elephant):- has(trunk),has(big_ears),eats(plants),legs(four),lives_in(land).
animal(eagle):- has(feathers),can(fly),eats(meat),legs(two),lives_in(air).
animal(shark) :- lives_in(water), has(fins), eats(meat), lays_eggs.
animal(frog) :- has(moist_skin), can(jump), lives_in(water), lays_eggs.

%checking feature
has(X):- ask(has(X)).
can(X) :- ask(can(X)).
eats(X) :- ask(eats(X)).
lives_in(X) :- ask(lives_in(X)).
legs(X) :- ask(legs(X)).
lays_eggs :- ask(lays_eggs).

%ask & remember ans
ask(Feature):- known(Feature, yes),!.
ask(Feature):- known(Feature, no),!, fail.
ask(Feature):-
    feature(Feature, Q),
    ask_y_n(Q,A),
    assertz(known(Feature,A)),
    A == yes.

ask_y_n(Q,A):-
    repeat,
    format('~w (y/n)',[Q]),
    read(Input),
    (
        Input == y
        -> A = yes,!
        ; Input == n
        -> A = no,!
        ; write('Invalid input. enter y. or n.'),nl,
        fail
    ).

clear_fact:- retractall(known(_,_)).

%questionaries
feature(has(fur),'Does it have fur?').
feature(has(claws), 'Does it have claws?').
feature(has(trunk), 'Does it have a trunk?').
feature(has(big_ears), 'Does it have big ears?').
feature(has(feathers), 'Does it have feathers?').
feature(has(fins), 'Does it have fins?').
feature(has(moist_skin), 'Does it have moist skin?').
feature(eats(meat), 'Does it eat meat?').
feature(eats(plants), 'Does it eat plants?').
feature(can(fly), 'Can it fly?').
feature(can(jump), 'Can it jump?').
feature(lives_in(land), 'Does it live on land?').
feature(lives_in(water), 'Does it live in water?').
feature(lives_in(air), 'Does it live in the air?').
feature(legs(four), 'Does it have four legs?').
feature(legs(two), 'Does it have two legs?').
feature(lays_eggs, 'Does it lay eggs?').