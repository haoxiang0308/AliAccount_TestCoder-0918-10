% База фактов о семье

% Мужчины
male(иван).
male(павел).
male(сергей).
male(андрей).
male(олег).

% Женщины
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(дарья).

% Родительские отношения
parent(иван, сергей).
parent(иван, анна).
parent(мария, сергей).
parent(мария, анна).
parent(павел, ольга).
parent(павел, дарья).
parent(екатерина, ольга).
parent(екатерина, дарья).
parent(сергей, алексей).
parent(ольга, алексей).

% Предикаты для определения отца и матери
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).

% Предикат для определения братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Предикат для определения брата
brother(Brother, Person) :- male(Brother), sibling(Brother, Person).

% Предикат для определения сестры
sister(Sister, Person) :- female(Sister), sibling(Sister, Person).

% Предикат для определения дедушки
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, Parent), parent(Parent, Grandchild).

% Предикат для определения бабушки
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, Parent), parent(Parent, Grandchild).

% Предикат для определения детей
children(Parent, Child) :- parent(Parent, Child).