% 定义父母关系的事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖先关系的递归规则
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 查询示例:
% ?- grandparent(tom, ann).  % 检查tom是否是ann的祖父母
% ?- grandparent(X, jim).    % 找出jim的所有祖父母
% ?- ancestor(tom, jim).     % 检查tom是否是jim的祖先