:- use_module(library(readutil)).
:- dynamic attendance_record/1.

start_attendance_register :-
    writeln('=== ATTENDANCE REGISTER ==='),
    attendance_register_menu.

attendance_register_menu :-
    nl,
    writeln('1. Mark student present'),
    writeln('2. Cancel attendance'),
    writeln('3. Check attendance'),
    writeln('4. Show present students'),
    writeln('5. Clear attendance list'),
    writeln('6. Exit'),
    write('Choose option: '),
    read_line_to_string(user_input, Choice),
    attendance_register_handle(Choice).

attendance_register_handle("1") :-
    write('Enter student name: '),
    read_line_to_string(user_input, Name),
    ( attendance_record(Name) ->
        format('~s is already marked present.~n', [Name])
    ;   assertz(attendance_record(Name)),
        format('Attendance marked for ~s.~n', [Name])
    ),
    attendance_register_menu.

attendance_register_handle("2") :-
    write('Enter student name to cancel: '),
    read_line_to_string(user_input, Name),
    ( retract(attendance_record(Name)) ->
        format('Attendance cancelled for ~s.~n', [Name])
    ;   writeln('Student was not in the attendance list.')
    ),
    attendance_register_menu.

attendance_register_handle("3") :-
    write('Enter student name to check: '),
    read_line_to_string(user_input, Name),
    ( attendance_record(Name) ->
        format('~s is PRESENT.~n', [Name])
    ;   format('~s is NOT marked present.~n', [Name])
    ),
    attendance_register_menu.

attendance_register_handle("4") :-
    ( attendance_record(_) ->
        writeln('Present students:'),
        forall(attendance_record(Name), format('- ~s~n', [Name]))
    ;   writeln('Attendance list is empty.')
    ),
    attendance_register_menu.

attendance_register_handle("5") :-
    retractall(attendance_record(_)),
    writeln('Attendance list cleared.'),
    attendance_register_menu.

attendance_register_handle("6") :-
    writeln('Goodbye!').

attendance_register_handle(_) :-
    writeln('Invalid option. Please choose 1 to 6.'),
    attendance_register_menu.
