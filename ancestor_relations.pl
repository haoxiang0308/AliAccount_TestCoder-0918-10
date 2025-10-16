% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(sue, bob).
parent(joe, sam).
parent(sam, ana).
parent(ana, max).

% 定义祖父关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖母关系：如果X是Y的母亲，且Y是Z的父母之一，则X是Z的祖母
% 为了区分性别，我们可以添加如下规则（可选）
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖父（男性祖辈）关系
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖先关系（更通用的概念，包括祖父母、曾祖父母等）
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 示例性别定义（可选）
female(sue).
female(ana).
male(tom).
male(bob).
male(joe).
male(sam).
male(max).