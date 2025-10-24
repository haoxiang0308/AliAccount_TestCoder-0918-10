% База фактов о семье на языке Prolog

% Пол
male(alex).
male(bob).
male(charlie).
male(david).
female(eva).
female(fiona).
female(grace).
female(helen).

% Родители
parent(alex, bob).    % alex - родитель bob
parent(alex, fiona).
parent(eva, bob).
parent(eva, fiona).
parent(bob, david).
parent(bob, grace).
parent(fiona, helen).

% Правила
father(F, C) :- parent(F, C), male(F).
mother(M, C) :- parent(M, C), female(M).
grandparent(G, C) :- parent(G, X), parent(X, C).
grandfather(G, C) :- grandparent(G, C), male(G).
grandmother(G, C) :- grandparent(G, C), female(G).
sibling(X, Y) :- parent(P, X), parent(P, Y), X \= Y.
brother(B, S) :- sibling(B, S), male(B).
sister(S, Sib) :- sibling(S, Sib), female(S).