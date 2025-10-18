% База фактов Prolog о семье
% Родители
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, oleg).
parent(maria, svetlana).
parent(ivan, dmitriy).
parent(ivan, elena).
parent(ivan, andrey).
parent(oleg, ksenia).
parent(oleg, artem).
parent(dmitriy, nina).
parent(dmitriy, pavel).

% Муж/жена
spouse(anna, petr).
spouse(petr, anna).
spouse(maria, sergey).
spouse(sergey, maria).
spouse(ivan, olga).
spouse(olga, ivan).
spouse(oleg, natalia).
spouse(natalia, oleg).
spouse(dmitriy, tatyana).
spouse(tatyana, dmitriy).

% Пол
male(petr).
male(ivan).
male(oleg).
male(dmitriy).
male(andrey).
male(artem).
male(pavel).

female(anna).
female(maria).
female(svetlana).
female(elena).
female(olga).
female(natalia).
female(ksenia).
female(tatyana).
female(nina).

% Возраст (в годах)
age(anna, 70).
age(petr, 72).
age(maria, 45).
age(ivan, 42).
age(sergey, 47).
age(oleg, 20).
age(svetlana, 18).
age(dmitriy, 38).
age(elena, 35).
age(andrey, 32).
age(olga, 37).
age(natalia, 22).
age(ksenia, 1).
age(artem, 3).
age(tatyana, 35).
age(nina, 5).
age(pavel, 7).

% Правила
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandfather(Grandpa, Grandchild) :- parent(Parent, Grandchild), parent(Grandpa, Parent), male(Grandpa).
grandmother(Grandma, Grandchild) :- parent(Parent, Grandchild), parent(Grandma, Parent), female(Grandma).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Brother, Sibling) :- sibling(Brother, Sibling), male(Brother).
sister(Sister, Sibling) :- sibling(Sister, Sibling), female(Sister).