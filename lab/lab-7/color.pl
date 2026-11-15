:- dynamic color/2.

color(apple,red).

add_color(Fruit,Shade):-
    assertz(color(Fruit,Shade)).

remove_color(Fruit):-
    retract(color(Fruit,_)).