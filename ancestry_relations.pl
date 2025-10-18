% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, david).
parent(tom, sarah).
parent(lisa, ann).
parent(david, mike).

% 定义祖父母关系规则
% X是Z的祖父或祖母，如果X是Y的父母，且Y是Z的父母
grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

% 定义祖父关系（如果需要区分性别）
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 定义祖母关系（如果需要区分性别）
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 定义基本性别事实（可选）
male(john).
male(tom).
male(david).
male(mike).

female(mary).
female(lisa).
female(sarah).
female(ann).