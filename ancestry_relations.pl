% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖父关系规则：X是Z的祖父，如果X是Y的父亲且Y是Z的父亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则：X是Z的祖母，如果X是Y的母亲且Y是Z的父亲或母亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母关系（统称祖父母关系）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义孙子/孙女关系（反向的祖父母关系）
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义男性和女性的基本事实（根据需要添加）
male(tom).
male(bob).
male(jim).
% ann, liz, pat 假设为女性

% 测试查询示例：
% ?- grandparent(tom, liz).  % true
% ?- grandparent(tom, jim).  % true
% ?- grandfather(tom, jim).  % true (如果tom是男性)
% ?- grandchild(liz, tom).  % true