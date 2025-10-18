% 定义父子关系（示例事实）
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖母关系规则（可选，如果需要区分性别）
% 也可以用同一个规则，因为parent关系已定义

% 查询示例：
% ?- grandparent(tom, ann).  % 应该返回 true
% ?- grandparent(tom, jim).  % 应该返回 true
% ?- grandparent(bob, jim).  % 应该返回 true
% ?- grandparent(ann, _).    % 应该返回 false