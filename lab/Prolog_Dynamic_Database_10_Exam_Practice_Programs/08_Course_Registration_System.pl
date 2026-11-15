:- use_module(library(readutil)).
:- dynamic course_registration/2.

start_course_registration :-
    writeln('=== COURSE REGISTRATION SYSTEM ==='),
    course_registration_menu.

course_registration_menu :-
    nl,
    writeln('1. Register student in a course'),
    writeln('2. Drop a course'),
    writeln('3. Show courses for one student'),
    writeln('4. Show all registrations'),
    writeln('5. Remove all courses for one student'),
    writeln('6. Clear all registrations'),
    writeln('7. Exit'),
    write('Choose option: '),
    read_line_to_string(user_input, Choice),
    course_registration_handle(Choice).

course_registration_handle("1") :-
    write('Enter student name: '),
    read_line_to_string(user_input, Student),
    write('Enter course name: '),
    read_line_to_string(user_input, Course),
    ( course_registration(Student, Course) ->
        writeln('This student is already registered in that course.')
    ;   assertz(course_registration(Student, Course)),
        format('Registered ~s in ~s.~n', [Student, Course])
    ),
    course_registration_menu.

course_registration_handle("2") :-
    write('Enter student name: '),
    read_line_to_string(user_input, Student),
    write('Enter course name to drop: '),
    read_line_to_string(user_input, Course),
    ( retract(course_registration(Student, Course)) ->
        format('Dropped ~s from ~s.~n', [Student, Course])
    ;   writeln('Registration not found.')
    ),
    course_registration_menu.

course_registration_handle("3") :-
    write('Enter student name: '),
    read_line_to_string(user_input, Student),
    ( course_registration(Student, _) ->
        format('Courses for ~s:~n', [Student]),
        forall(course_registration(Student, Course), format('- ~s~n', [Course]))
    ;   writeln('No courses found for this student.')
    ),
    course_registration_menu.

course_registration_handle("4") :-
    ( course_registration(_, _) ->
        writeln('All registrations:'),
        forall(course_registration(Student, Course),
               format('- ~s -> ~s~n', [Student, Course]))
    ;   writeln('No registrations found.')
    ),
    course_registration_menu.

course_registration_handle("5") :-
    write('Enter student name: '),
    read_line_to_string(user_input, Student),
    ( course_registration(Student, _) ->
        retractall(course_registration(Student, _)),
        format('All course registrations removed for ~s.~n', [Student])
    ;   writeln('No registrations found for this student.')
    ),
    course_registration_menu.

course_registration_handle("6") :-
    retractall(course_registration(_, _)),
    writeln('All registrations cleared.'),
    course_registration_menu.

course_registration_handle("7") :-
    writeln('Goodbye!').

course_registration_handle(_) :-
    writeln('Invalid option. Please choose 1 to 7.'),
    course_registration_menu.
