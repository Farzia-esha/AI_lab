:-dynamic todo/1.
start:-
    write('---todo list---'),
    menu.

menu:-
    nl,
    write('1. Add new task'), nl,
    write('2. Remove task'), nl,
    write('3. Update task'), nl,
    write('4. Show All tasks'), nl,
    write('5. Exit'), nl,

    read_line_to_string(user_input, Choice),
    handle_choice(Choice).

%add
handle_choice("1"):-
    write("Enter your task:"),
    read_line_to_string(user_input, Task),
    assertz(todo(Task)),
    format('Added task: ~w ~n',[Task]),
    menu.

%Remove
handle_choice("2"):-
    write('enter your task to remove:'),
    read_line_to_string(user_input, Task),
    (retract(todo(Task))
        -> write('task remove'),nl
        ; write('task not found'),nl
    ),

    menu.

%update task
handle_choice("3"):-
    write('Enter old task:'),
    read_line_to_string(user_input, OldTask),
    (retract(todo(OldTask))
        ->write('Enter new task:'),
          read_line_to_string(user_input, NewTask),
          assertz(todo(NewTask)),
          write('Task updated'),nl

        ;write('not found old task'),nl
    ),
    menu.

%show all
handle_choice("4"):-
    forall(
        todo(Task),
        format('- ~w ~n',[Task])
    ),
    menu.

%Exit
handle_choice("5"):-
    write('GoodBye!'),nl.

%Invalid Input
handle_choice(_):-
    write('Invalid option'),nl,
    menu.