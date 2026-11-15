:- use_module(library(readutil)).
:- dynamic lab_counter/1.

start_counter_menu :-
    retractall(lab_counter(_)),
    assertz(lab_counter(0)),
    writeln('=== DYNAMIC COUNTER ==='),
    counter_menu.

counter_menu :-
    nl,
    writeln('1. Increment counter'),
    writeln('2. Decrement counter'),
    writeln('3. Show current value'),
    writeln('4. Reset counter'),
    writeln('5. Exit'),
    write('Choose option: '),
    read_line_to_string(user_input, Choice),
    counter_menu_handle(Choice).

counter_menu_handle("1") :-
    lab_counter(Current),
    NewValue is Current + 1,
    retractall(lab_counter(_)),
    assertz(lab_counter(NewValue)),
    format('Counter increased to ~d.~n', [NewValue]),
    counter_menu.

counter_menu_handle("2") :-
    lab_counter(Current),
    ( Current > 0 ->
        NewValue is Current - 1,
        retractall(lab_counter(_)),
        assertz(lab_counter(NewValue)),
        format('Counter decreased to ~d.~n', [NewValue])
    ;   writeln('Counter is already zero; it cannot go lower.')
    ),
    counter_menu.

counter_menu_handle("3") :-
    lab_counter(Current),
    format('Current counter value: ~d~n', [Current]),
    counter_menu.

counter_menu_handle("4") :-
    retractall(lab_counter(_)),
    assertz(lab_counter(0)),
    writeln('Counter reset to zero.'),
    counter_menu.

counter_menu_handle("5") :-
    writeln('Goodbye!').

counter_menu_handle(_) :-
    writeln('Invalid option. Please choose 1 to 5.'),
    counter_menu.
