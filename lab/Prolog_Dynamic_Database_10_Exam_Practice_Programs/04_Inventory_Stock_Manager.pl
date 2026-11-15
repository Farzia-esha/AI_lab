:- use_module(library(readutil)).
:- dynamic inventory_item/2.

start_inventory_manager :-
    writeln('=== INVENTORY STOCK MANAGER ==='),
    inventory_manager_menu.

inventory_manager_menu :-
    nl,
    writeln('1. Add item or increase stock'),
    writeln('2. Sell item or reduce stock'),
    writeln('3. Check item quantity'),
    writeln('4. Show all items'),
    writeln('5. Clear inventory'),
    writeln('6. Exit'),
    write('Choose option: '),
    read_line_to_string(user_input, Choice),
    inventory_manager_handle(Choice).

inventory_manager_handle("1") :-
    write('Enter item name: '),
    read_line_to_string(user_input, Item),
    inventory_manager_read_positive('Enter quantity to add: ', Added),
    ( inventory_item(Item, OldQty) ->
        NewQty is OldQty + Added,
        retractall(inventory_item(Item, _)),
        assertz(inventory_item(Item, NewQty)),
        format('Stock increased. ~s now has ~d units.~n', [Item, NewQty])
    ;   assertz(inventory_item(Item, Added)),
        format('Added ~s with ~d units.~n', [Item, Added])
    ),
    inventory_manager_menu.

inventory_manager_handle("2") :-
    write('Enter item name: '),
    read_line_to_string(user_input, Item),
    inventory_manager_read_positive('Enter quantity to sell: ', Sold),
    ( inventory_item(Item, OldQty) ->
        ( OldQty >= Sold ->
            NewQty is OldQty - Sold,
            retractall(inventory_item(Item, _)),
            assertz(inventory_item(Item, NewQty)),
            format('Sale recorded. Remaining ~s stock: ~d~n', [Item, NewQty])
        ;   format('Not enough stock. Available quantity: ~d~n', [OldQty])
        )
    ;   writeln('Item not found.')
    ),
    inventory_manager_menu.

inventory_manager_handle("3") :-
    write('Enter item name to check: '),
    read_line_to_string(user_input, Item),
    ( inventory_item(Item, Qty) ->
        format('~s has ~d units.~n', [Item, Qty])
    ;   writeln('Item not found.')
    ),
    inventory_manager_menu.

inventory_manager_handle("4") :-
    ( inventory_item(_, _) ->
        writeln('Inventory:'),
        forall(inventory_item(Item, Qty), format('- ~s: ~d units~n', [Item, Qty]))
    ;   writeln('Inventory is empty.')
    ),
    inventory_manager_menu.

inventory_manager_handle("5") :-
    retractall(inventory_item(_, _)),
    writeln('Inventory cleared.'),
    inventory_manager_menu.

inventory_manager_handle("6") :-
    writeln('Goodbye!').

inventory_manager_handle(_) :-
    writeln('Invalid option. Please choose 1 to 6.'),
    inventory_manager_menu.

inventory_manager_read_positive(Prompt, Number) :-
    repeat,
    write(Prompt),
    read_line_to_string(user_input, Text),
    ( catch(number_string(Value, Text), _, fail), integer(Value), Value > 0 ->
        Number = Value,
        !
    ;   writeln('Please enter a positive whole number.'),
        fail
    ).
