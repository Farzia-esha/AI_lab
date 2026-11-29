:- dynamic known/2.

start :-
    clear_facts,
    (   diagnosis(Answer)
    ->  format('~nDisease identified: ~w~n', [Answer])
    ;   write('No matching rule found.'), nl
    ),
    clear_facts.

% Rules: Prolog checks these requirements using backward chaining.
diagnosis(flu) :- has(fever), has(headache), has(body_ache), has(cough).
diagnosis(common_cold) :- has(sneezing), has(runny_nose), has(sore_throat).
diagnosis(measles) :- has(fever), has(rash), has(cough).
diagnosis(mumps) :- has(fever), has(swollen_glands).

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
feature(fever, 'a fever').
feature(headache, 'a headache').
feature(body_ache, 'body ache').
feature(cough, 'a cough').
feature(sneezing, 'sneezing').
feature(runny_nose, 'a runny nose').
feature(sore_throat, 'a sore throat').
feature(rash, 'a rash').
feature(swollen_glands, 'swollen glands').
