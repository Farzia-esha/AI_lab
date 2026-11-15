:- use_module(library(readutil)).
:- dynamic task_status/2.

start_task_status_manager :-
    writeln('=== TASK STATUS MANAGER ==='),
    task_status_menu.

task_status_menu :-
    nl,
    writeln('1. Add new task'),
    writeln('2. Mark task as completed'),
    writeln('3. Delete task'),
    writeln('4. Show all tasks and statuses'),
    writeln('5. Show pending tasks only'),
    writeln('6. Clear all tasks'),
    writeln('7. Exit'),
    write('Choose option: '),
    read_line_to_string(user_input, Choice),
    task_status_handle(Choice).

task_status_handle("1") :-
    write('Enter task name: '),
    read_line_to_string(user_input, Task),
    ( task_status(Task, _) ->
        writeln('This task already exists.')
    ;   assertz(task_status(Task, pending)),
        format('Added pending task: ~s~n', [Task])
    ),
    task_status_menu.

task_status_handle("2") :-
    write('Enter task name to complete: '),
    read_line_to_string(user_input, Task),
    ( retract(task_status(Task, pending)) ->
        assertz(task_status(Task, completed)),
        format('Task completed: ~s~n', [Task])
    ;   task_status(Task, completed) ->
        writeln('This task is already completed.')
    ;   writeln('Task not found.')
    ),
    task_status_menu.

task_status_handle("3") :-
    write('Enter task name to delete: '),
    read_line_to_string(user_input, Task),
    ( retract(task_status(Task, Status)) ->
        format('Deleted task ~s (status: ~w).~n', [Task, Status])
    ;   writeln('Task not found.')
    ),
    task_status_menu.

task_status_handle("4") :-
    ( task_status(_, _) ->
        writeln('All tasks:'),
        forall(task_status(Task, Status), format('- ~s | ~w~n', [Task, Status]))
    ;   writeln('No tasks found.')
    ),
    task_status_menu.

task_status_handle("5") :-
    ( task_status(_, pending) ->
        writeln('Pending tasks:'),
        forall(task_status(Task, pending), format('- ~s~n', [Task]))
    ;   writeln('There are no pending tasks.')
    ),
    task_status_menu.

task_status_handle("6") :-
    retractall(task_status(_, _)),
    writeln('All tasks cleared.'),
    task_status_menu.

task_status_handle("7") :-
    writeln('Goodbye!').

task_status_handle(_) :-
    writeln('Invalid option. Please choose 1 to 7.'),
    task_status_menu.
