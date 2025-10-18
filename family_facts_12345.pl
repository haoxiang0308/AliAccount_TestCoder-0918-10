% Family facts database in Prolog
% Gender facts
male(john).
male(mike).
male(david).
male(alex).
female(mary).
female(lisa).
female(sarah).
female(emma).

% Parent-child relationships
parent(john, mike).
parent(john, sarah).
parent(mary, mike).
parent(mary, sarah).
parent(mike, alex).
parent(mike, emma).
parent(lisa, alex).
parent(lisa, emma).
parent(david, john).

% Derived relationships
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).