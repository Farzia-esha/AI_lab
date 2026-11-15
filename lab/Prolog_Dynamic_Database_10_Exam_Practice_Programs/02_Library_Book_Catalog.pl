:- use_module(library(readutil)).
:- dynamic library_book/2.

start_library_catalog :-
    writeln('=== LIBRARY BOOK CATALOG ==='),
    library_catalog_menu.

library_catalog_menu :-
    nl,
    writeln('1. Add book'),
    writeln('2. Search book by title'),
    writeln('3. Remove book by title'),
    writeln('4. Show all books'),
    writeln('5. Clear catalog'),
    writeln('6. Exit'),
    write('Choose option: '),
    read_line_to_string(user_input, Choice),
    library_catalog_handle(Choice).

library_catalog_handle("1") :-
    write('Enter book title: '),
    read_line_to_string(user_input, Title),
    write('Enter author name: '),
    read_line_to_string(user_input, Author),
    ( library_book(Title, _) ->
        writeln('This title is already in the catalog.')
    ;   assertz(library_book(Title, Author)),
        format('Added: ~s by ~s~n', [Title, Author])
    ),
    library_catalog_menu.

library_catalog_handle("2") :-
    write('Enter title to search: '),
    read_line_to_string(user_input, Title),
    ( library_book(Title, Author) ->
        format('Book found: ~s | Author: ~s~n', [Title, Author])
    ;   writeln('Book not found.')
    ),
    library_catalog_menu.

library_catalog_handle("3") :-
    write('Enter title to remove: '),
    read_line_to_string(user_input, Title),
    ( retract(library_book(Title, Author)) ->
        format('Removed: ~s by ~s~n', [Title, Author])
    ;   writeln('Book not found.')
    ),
    library_catalog_menu.

library_catalog_handle("4") :-
    ( library_book(_, _) ->
        writeln('Books in catalog:'),
        forall(library_book(Title, Author), format('- ~s | ~s~n', [Title, Author]))
    ;   writeln('Catalog is empty.')
    ),
    library_catalog_menu.

library_catalog_handle("5") :-
    retractall(library_book(_, _)),
    writeln('Catalog cleared.'),
    library_catalog_menu.

library_catalog_handle("6") :-
    writeln('Goodbye!').

library_catalog_handle(_) :-
    writeln('Invalid option. Please choose 1 to 6.'),
    library_catalog_menu.
