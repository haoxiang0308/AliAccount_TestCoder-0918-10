% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(liz, ann).
parent(liz, pat).
parent(pat, jim).

% 定义祖父关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：如果X是Y的母亲，且Y是Z的父亲，则X是Z的祖母
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖先关系：X是Z的祖先如果X直接是Z的父辈，或者X是Z父辈的祖先
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 定义祖孙关系：X是Z的祖先或Z是X的祖先（即X和Z之间存在祖先-后代关系）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 辅助谓词定义性别（用于示例）
male(tom).
male(bob).
male(jim).
male(pat).

female(liz).
female(ann).