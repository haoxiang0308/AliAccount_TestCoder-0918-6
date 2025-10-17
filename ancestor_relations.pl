% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(sue, tom).
parent(mary, bob).
parent(jack, mary).

% 定义祖父关系：X是Z的祖父，如果X是Y的父亲，且Y是Z的父亲，且X是男性
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：X是Z的祖母，如果X是Y的母亲，且Y是Z的父亲或母亲
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖先关系：X是Z的祖先，如果X是Y的父（母），且Y是Z的祖先（或直接是Z的父（母））
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 定义孙子/孙女关系：Z是X的孙子/孙女，如果X是Z的祖先
grandchild(Z, X) :- ancestor(X, Z).

% 定义男性和女性的示例事实（用于区分祖父和祖母关系）
male(tom).
male(bob).
male(jack).
female(sue).
female(liz).
female(mary).