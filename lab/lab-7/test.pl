:- dynamic student/2.

start:-
    nl,
    write('--- Student Gradebook Management ---'),nl,
    menu.

menu:-
    nl,
    write('1. Add student record'),nl,
    write('2. Remove student'),nl,
    write('3. Update student grade'),nl,
    write('4. Show all students'),nl,
    write('5. Exit'),nl,
    write('Choose an option (1-5): '),
    read(Choice),
    handle_choice(Choice).

% Add student
handle_choice(1):-
    write('Enter name of student to add: '),
    read(Student),
    write('Enter grade of student to add: '),
    read(Grade),
    assertz(student(Student,Grade)),
    format('Student Added: ~w, Grade: ~w~n',[Student,Grade]),
    menu.

% Remove student
handle_choice(2):-
    write('Enter student name to remove: '),
    read(Student),
    (retract(student(Student,_))
        -> write('Student removed successfully.'),nl
        ;  write('Student not found.'),nl
    ),
    menu.

% Update student grade
handle_choice(3):-
    write('Enter student name to update: '),
    read(Student),
    (retract(student(Student,_))
        -> write('Enter new grade: '),
           read(NewGrade),
           assertz(student(Student,NewGrade)),
           write('Student grade updated successfully.'),nl
        ;  write('Student not found.'),nl
    ),
    menu.

% Show all students
handle_choice(4):-
    write('--- Student Records ---'),nl,
    (student(_,_)
        -> forall(student(Student,Grade),
             format('Name: ~w, Grade: ~w~n',[Student,Grade]))
        ;  write('No student records found.'),nl
    ),
    menu.

% Exit
handle_choice(5):-
    write('GoodBye!'),nl.

% Invalid option
handle_choice(_):-
    write('Invalid option! Please choose 1-5.'),nl,
    menu.
