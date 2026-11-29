:- dynamic known/2.

start:-
    clear_facts,
    (   animal(Answer)
            -> format('~nAnimal identified: ~w~n',[Answer])
            ;  write('No matching rule found.'),nl
    ),
    clear_facts.

%animal identification rules
animal(tiger):- has(fur), has(claws),eats(meat).
animal(elephant):- has(trunk), has(big_ears),eats(plants).
animal(eagle):- has(feathers), can(fly),eats(meat).
animal(shark):- lives_in(water), has(fins),eats(meat).
animal(frog):- lives_in(water), has(moist_skin),can(jump).

% feature access predicates
has(X):- ask_feature(X).
eats(X):- ask_feature(eats(X)).
can(X): ask_feature(can(X)).
cannot(X): ask_feature(cannot(X)).
color(X): ask_feature(color(X)).
prefers(X): ask_feature(prefers(X)).

%reuse previous answers
ask_feature(X):- known(X,yes),!.
ask_feature(X):- known(X,no),!, fail.
ask_feature(X):- 
    feature(X, Description),
    ask_yes_no(Description, Answer),
    assertz(known(X,Answer)),
    Answer == yes.


%read & validate user answer
ask_yes_no(Description, Answer):-
    repeat,
    format('Does it/ is it ~w? (y/n)',[Description]),
    read(Input),
    ( Input == y
        -> Answer = yes, !
        ; Input == n
        -> Answer = no, !
        ; write('Invalid input. Enter y. or n.'),nl,
            fail
    ).

% remove all remembered answers
clear_facts:-
    retractall(known(_,_)).

% feature descriptions
feature(fur,'fur').
feature(claws,'claws').
feature(trunk,'trunk').
feature(big_ears,'big ears').
feature(feathers,'feathers').
feature(fins,'fins').
feature(moist_skin, 'moist skin').
feature(eats(meat), 'eat meat').
feature(eats(plants), 'eat plants').
feature(can(fly), 'fly').
feature(can(jump), 'jump').
feature(lives_in(water), 'live in water').
