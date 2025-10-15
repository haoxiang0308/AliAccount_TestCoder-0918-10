% Family facts database in Prolog

% Parent relationships
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Male facts
male(tom).
male(bob).
male(jim).

% Female facts
female(liz).
female(ann).
female(pat).

% Spouse relationships
spouse(tom, sally).
spouse(sally, tom).
spouse(bob, mary).
spouse(mary, bob).
spouse(pat, john).
spouse(john, pat).

% Additional facts about family members
age(tom, 65).
age(sally, 62).
age(bob, 40).
age(mary, 38).
age(ann, 18).
age(pat, 35).
age(john, 37).
age(jim, 12).

% Occupation facts
occupation(tom, doctor).
occupation(sally, teacher).
occupation(bob, engineer).
occupation(mary, nurse).
occupation(pat, lawyer).
occupation(john, teacher).
occupation(jim, student).

% Rules derived from facts
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).