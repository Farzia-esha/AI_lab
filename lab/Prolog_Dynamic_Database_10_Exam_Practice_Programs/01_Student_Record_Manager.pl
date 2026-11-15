:- use_module(library(readutil)).
:- dynamic student_record/2.

start_student_manager :-
    writeln('=== STUDENT MARKS MANAGER ==='),
    student_manager_menu.

student_manager_menu :-
    nl,
    writeln('1. Add student'),
    writeln('2. Search student'),
    writeln('3. Update marks'),
    writeln('4. Delete student'),
    writeln('5. Show all students'),
    writeln('6. Clear all records'),
    writeln('7. Exit'),
    write('Choose option: '),
    read_line_to_string(user_input, Choice),
    student_manager_handle(Choice).

student_manager_handle("1") :-
    write('Enter student name: '),
    read_line_to_string(user_input, Name),
    student_manager_read_integer('Enter marks: ', Marks),
    ( student_record(Name, _) ->
        writeln('Student already exists. Use option 3 to update marks.')
    ;   assertz(student_record(Name, Marks)),
        format('Added ~s with marks ~d.~n', [Name, Marks])
    ),
    student_manager_menu.

student_manager_handle("2") :-
    write('Enter student name to search: '),
    read_line_to_string(user_input, Name),
    ( student_record(Name, Marks) ->
        format('Found: ~s, marks = ~d~n', [Name, Marks])
    ;   writeln('Student not found.')
    ),
    student_manager_menu.

student_manager_handle("3") :-
    write('Enter student name to update: '),
    read_line_to_string(user_input, Name),
    student_manager_read_integer('Enter new marks: ', NewMarks),
    ( student_record(Name, _) ->
        retractall(student_record(Name, _)),
        assertz(student_record(Name, NewMarks)),
        format('Marks updated for ~s: ~d~n', [Name, NewMarks])
    ;   writeln('Student not found.')
    ),
    student_manager_menu.

student_manager_handle("4") :-
    write('Enter student name to delete: '),
    read_line_to_string(user_input, Name),
    ( retract(student_record(Name, _)) ->
        format('Deleted student ~s.~n', [Name])
    ;   writeln('Student not found.')
    ),
    student_manager_menu.

student_manager_handle("5") :-
    ( student_record(_, _) ->
        writeln('Student records:'),
        forall(student_record(Name, Marks), format('- ~s: ~d~n', [Name, Marks]))
    ;   writeln('No student records.')
    ),
    student_manager_menu.

student_manager_handle("6") :-
    retractall(student_record(_, _)),
    writeln('All student records cleared.'),
    student_manager_menu.

student_manager_handle("7") :-
    writeln('Goodbye!').

student_manager_handle(_) :-
    writeln('Invalid option. Please choose 1 to 7.'),
    student_manager_menu.

student_manager_read_integer(Prompt, Number) :-
    repeat,
    write(Prompt),
    read_line_to_string(user_input, Text),
    ( catch(number_string(Value, Text), _, fail), integer(Value) ->
        Number = Value,
        !
    ;   writeln('Please enter a whole number.'),
        fail
    ).
