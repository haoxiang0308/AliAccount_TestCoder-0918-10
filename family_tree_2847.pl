% База фактов Prolog о семье
%
% Определение родительских отношений
parent(pam, bob).
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Определение пола
female(pam).
female(liz).
female(ann).
female(pat).
male(tom).
male(bob).
male(jim).

% Правила для определения потомков
child(X, Y) :- parent(Y, X).

% Правила для определения бабушек и дедушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Правила для определения братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Правила для определения братьев
brother(X, Y) :- sibling(X, Y), male(X).

% Правила для определения сестер
sister(X, Y) :- sibling(X, Y), female(X).

% Правила для определения дяди
uncle(X, Y) :- parent(Z, Y), brother(X, Z).