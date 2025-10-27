% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(liz, sarah).
parent(john, mary).
parent(mary, ann).
parent(ann, kate).

% 定义祖父关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：如果X是Y的母亲，且Y是Z的父亲或母亲，则X是Z的祖母
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖先关系：直接父关系或间接祖先关系
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 定义孙子/孙女关系：Z是X的祖先，则X是Z的孙子/孙女
descendant(X, Z) :- ancestor(Z, X).

% 辅助谓词：定义性别
male(tom).
male(bob).
male(john).

female(liz).
female(mary).
female(ann).
female(sarah).
female(kate).