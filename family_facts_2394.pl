% База фактов о семье (Family facts database in Prolog)

% Предикаты для родителей
parent(pam, bob).
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Предикаты для пола
female(pam).
female(liz).
female(ann).
female(pat).
male(tom).
male(bob).
male(jim).

% Правила для определения потомков
child(X, Y) :- parent(Y, X).

% Правила для братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Правила для дедушек и бабушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Правила для тетей и дядь
aunt(X, Z) :- female(X), parent(Y, Z), sibling(X, Y).
uncle(X, Z) :- male(X), parent(Y, Z), sibling(X, Y).