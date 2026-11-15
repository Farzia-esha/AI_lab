:- use_module(library(readutil)).
:- dynamic employee_salary/2.

start_employee_salary_database :-
    writeln('=== EMPLOYEE SALARY DATABASE ==='),
    employee_salary_menu.

employee_salary_menu :-
    nl,
    writeln('1. Add employee'),
    writeln('2. Update employee salary'),
    writeln('3. Search employee'),
    writeln('4. Delete employee'),
    writeln('5. Show all employees'),
    writeln('6. Clear all records'),
    writeln('7. Exit'),
    write('Choose option: '),
    read_line_to_string(user_input, Choice),
    employee_salary_handle(Choice).

employee_salary_handle("1") :-
    write('Enter employee name: '),
    read_line_to_string(user_input, Name),
    employee_salary_read_integer('Enter salary: ', Salary),
    ( employee_salary(Name, _) ->
        writeln('Employee already exists. Use option 2 to update salary.')
    ;   assertz(employee_salary(Name, Salary)),
        format('Added ~s with salary ~d.~n', [Name, Salary])
    ),
    employee_salary_menu.

employee_salary_handle("2") :-
    write('Enter employee name: '),
    read_line_to_string(user_input, Name),
    employee_salary_read_integer('Enter new salary: ', NewSalary),
    ( employee_salary(Name, _) ->
        retractall(employee_salary(Name, _)),
        assertz(employee_salary(Name, NewSalary)),
        format('Salary updated for ~s: ~d~n', [Name, NewSalary])
    ;   writeln('Employee not found.')
    ),
    employee_salary_menu.

employee_salary_handle("3") :-
    write('Enter employee name to search: '),
    read_line_to_string(user_input, Name),
    ( employee_salary(Name, Salary) ->
        format('Employee: ~s | Salary: ~d~n', [Name, Salary])
    ;   writeln('Employee not found.')
    ),
    employee_salary_menu.

employee_salary_handle("4") :-
    write('Enter employee name to delete: '),
    read_line_to_string(user_input, Name),
    ( retract(employee_salary(Name, Salary)) ->
        format('Deleted ~s with salary ~d.~n', [Name, Salary])
    ;   writeln('Employee not found.')
    ),
    employee_salary_menu.

employee_salary_handle("5") :-
    ( employee_salary(_, _) ->
        writeln('Employee salary records:'),
        forall(employee_salary(Name, Salary), format('- ~s: ~d~n', [Name, Salary]))
    ;   writeln('No employee records.')
    ),
    employee_salary_menu.

employee_salary_handle("6") :-
    retractall(employee_salary(_, _)),
    writeln('All employee records cleared.'),
    employee_salary_menu.

employee_salary_handle("7") :-
    writeln('Goodbye!').

employee_salary_handle(_) :-
    writeln('Invalid option. Please choose 1 to 7.'),
    employee_salary_menu.

employee_salary_read_integer(Prompt, Number) :-
    repeat,
    write(Prompt),
    read_line_to_string(user_input, Text),
    ( catch(number_string(Value, Text), _, fail), integer(Value) ->
        Number = Value,
        !
    ;   writeln('Please enter a whole number.'),
        fail
    ).
