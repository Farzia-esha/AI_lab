:- use_module(library(readutil)).
:- dynamic phone_contact/2.

start_contact_book :-
    writeln('=== CONTACT BOOK MANAGER ==='),
    contact_book_menu.

contact_book_menu :-
    nl,
    writeln('1. Add contact'),
    writeln('2. Change phone number'),
    writeln('3. Search contact'),
    writeln('4. Delete contact'),
    writeln('5. Show all contacts'),
    writeln('6. Clear all contacts'),
    writeln('7. Exit'),
    write('Choose option: '),
    read_line_to_string(user_input, Choice),
    contact_book_handle(Choice).

contact_book_handle("1") :-
    write('Enter contact name: '),
    read_line_to_string(user_input, Name),
    write('Enter phone number: '),
    read_line_to_string(user_input, Phone),
    ( phone_contact(Name, _) ->
        writeln('Contact already exists. Use option 2 to change the number.')
    ;   assertz(phone_contact(Name, Phone)),
        format('Contact saved: ~s - ~s~n', [Name, Phone])
    ),
    contact_book_menu.

contact_book_handle("2") :-
    write('Enter contact name: '),
    read_line_to_string(user_input, Name),
    write('Enter new phone number: '),
    read_line_to_string(user_input, NewPhone),
    ( phone_contact(Name, _) ->
        retractall(phone_contact(Name, _)),
        assertz(phone_contact(Name, NewPhone)),
        format('Phone number updated for ~s.~n', [Name])
    ;   writeln('Contact not found.')
    ),
    contact_book_menu.

contact_book_handle("3") :-
    write('Enter name to search: '),
    read_line_to_string(user_input, Name),
    ( phone_contact(Name, Phone) ->
        format('Found: ~s - ~s~n', [Name, Phone])
    ;   writeln('Contact not found.')
    ),
    contact_book_menu.

contact_book_handle("4") :-
    write('Enter name to delete: '),
    read_line_to_string(user_input, Name),
    ( retract(phone_contact(Name, Phone)) ->
        format('Deleted contact ~s - ~s~n', [Name, Phone])
    ;   writeln('Contact not found.')
    ),
    contact_book_menu.

contact_book_handle("5") :-
    ( phone_contact(_, _) ->
        writeln('Saved contacts:'),
        forall(phone_contact(Name, Phone), format('- ~s: ~s~n', [Name, Phone]))
    ;   writeln('Contact book is empty.')
    ),
    contact_book_menu.

contact_book_handle("6") :-
    retractall(phone_contact(_, _)),
    writeln('All contacts cleared.'),
    contact_book_menu.

contact_book_handle("7") :-
    writeln('Goodbye!').

contact_book_handle(_) :-
    writeln('Invalid option. Please choose 1 to 7.'),
    contact_book_menu.
