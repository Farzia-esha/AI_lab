:- use_module(library(readutil)).
:- dynamic color_fact/2.

start_color_database :-
    retractall(color_fact(_, _)),
    assertz(color_fact(apple, red)),
    writeln('=== COLOR DATABASE OPERATIONS ==='),
    color_database_menu.

color_database_menu :-
    nl,
    writeln('1. Add color at the end (assertz)'),
    writeln('2. Add color at the beginning (asserta)'),
    writeln('3. Remove first color record for a fruit'),
    writeln('4. Search fruit color'),
    writeln('5. Show all color records'),
    writeln('6. Clear all color records'),
    writeln('7. Exit'),
    write('Choose option: '),
    read_line_to_string(user_input, Choice),
    color_database_handle(Choice).

color_database_handle("1") :-
    write('Enter fruit: '),
    read_line_to_string(user_input, Fruit),
    write('Enter color: '),
    read_line_to_string(user_input, Shade),
    assertz(color_fact(Fruit, Shade)),
    format('Added at end: ~s is ~s.~n', [Fruit, Shade]),
    color_database_menu.

color_database_handle("2") :-
    write('Enter fruit: '),
    read_line_to_string(user_input, Fruit),
    write('Enter color: '),
    read_line_to_string(user_input, Shade),
    asserta(color_fact(Fruit, Shade)),
    format('Added at beginning: ~s is ~s.~n', [Fruit, Shade]),
    color_database_menu.

color_database_handle("3") :-
    write('Enter fruit whose first record should be removed: '),
    read_line_to_string(user_input, Fruit),
    ( retract(color_fact(Fruit, Shade)) ->
        format('Removed first matching record: ~s is ~s.~n', [Fruit, Shade])
    ;   writeln('No color record found for that fruit.')
    ),
    color_database_menu.

color_database_handle("4") :-
    write('Enter fruit to search: '),
    read_line_to_string(user_input, Fruit),
    ( color_fact(Fruit, Shade) ->
        format('First matching color: ~s is ~s.~n', [Fruit, Shade])
    ;   writeln('Fruit not found.')
    ),
    color_database_menu.

color_database_handle("5") :-
    ( color_fact(_, _) ->
        writeln('Color records in database order:'),
        forall(color_fact(Fruit, Shade), format('- ~s: ~s~n', [Fruit, Shade]))
    ;   writeln('Color database is empty.')
    ),
    color_database_menu.

color_database_handle("6") :-
    retractall(color_fact(_, _)),
    writeln('All color records cleared.'),
    color_database_menu.

color_database_handle("7") :-
    writeln('Goodbye!').

color_database_handle(_) :-
    writeln('Invalid option. Please choose 1 to 7.'),
    color_database_menu.
