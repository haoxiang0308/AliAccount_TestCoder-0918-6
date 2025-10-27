% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(liz, ann).
parent(liz, pat).
parent(pat, jim).

% 定义祖父关系规则：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖母关系规则（如果需要）
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖父关系规则（如果需要）
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖先关系规则（更通用）：直接父关系或通过中间人连接的间接关系
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 性别定义（可选，用于区分祖父母性别）
female(tom).
female(liz).
female(ann).
male(bob).
male(pat).
male(jim).