:- dynamic known/2.

start :-
    clear_facts,
    (   result(Answer)
    ->  format('~nPerformance identified: ~w~n', [Answer])
    ;   write('No matching rule found.'), nl
    ),
    clear_facts.

% Rules: Prolog checks these requirements using backward chaining.
result(excellent) :- has(high_attendance), has(high_marks), has(regular_study).
result(good) :- has(high_attendance), has(average_marks), has(regular_study).
result(needs_improvement) :- has(low_attendance), has(low_marks).
result(irregular_performance) :- has(average_marks), has(irregular_study).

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
feature(high_attendance, 'high attendance').
feature(low_attendance, 'low attendance').
feature(high_marks, 'high marks').
feature(average_marks, 'average marks').
feature(low_marks, 'low marks').
feature(regular_study, 'regular study habits').
feature(irregular_study, 'irregular study habits').
