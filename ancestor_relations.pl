% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖父关系：X是Y的祖父，如果X是Z的父亲，且Z是Y的父亲
grandfather(X, Y) :- parent(X, Z), parent(Z, Y), male(X).

% 定义祖母关系：X是Y的祖母，如果X是Z的母亲，且Z是Y的父亲
grandmother(X, Y) :- parent(X, Z), parent(Z, Y), female(X).

% 定义祖先关系：X是Y的祖先，如果X是Y的直接父亲，或X是Z的祖先且Z是Y的父亲
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 定义性别事实（用于区分祖父和祖母关系）
male(tom).
male(bob).
male(jim).
female(ann).
female(liz).
female(pat).

% 测试查询示例：
% ?- grandfather(tom, liz).  % 应该返回 true
% ?- grandmother(ann, jim).  % 应该返回 true
% ?- ancestor(tom, liz).     % 应该返回 true