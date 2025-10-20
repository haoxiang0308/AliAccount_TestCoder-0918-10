% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖先关系的规则
ancestor(X, Y) :- parent(X, Y).  % 直接父子关系
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).  % 递归定义祖先关系

% 定义祖孙关系的规则（祖父或祖母与孙子或孙女）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义更广义的祖孙关系（祖先与后代，跨越至少两代）
great_ancestor(X, Z) :- ancestor(X, Z), X \= Z, not(parent(X, Z)).

% 查询示例：
% ?- grandparent(tom, liz).  % 应该返回 true
% ?- grandparent(tom, jim).  % 应该返回 true
% ?- ancestor(tom, jim).     % 应该返回 true
% ?- great_ancestor(tom, jim). % 应该返回 true