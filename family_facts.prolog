% База фактов о семье

% Мужчины
male(иван).
male(петр).
male(сергей).
male(андрей).
male(михаил).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).

% Родительские отношения
parent(иван, андрей).     % Иван - отец Андрея
parent(иван, екатерина).  % Иван - отец Екатерины
parent(мария, андрей).    % Мария - мать Андрея
parent(мария, екатерина). % Мария - мать Екатерины

parent(петр, татьяна).    % Петр - отец Татьяны
parent(ольга, татьяна).   % Ольга - мать Татьяны

parent(сергей, анна).     % Сергей - отец Анны
parent(екатерина, анна).  % Екатерина - мать Анны

parent(андрей, миша).     % Андрей - отец Миши
parent(анна, миша).       % Анна - мать Миши

% Предикаты для определения отца и матери
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).

% Предикат для братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Предикат для братьев
brother(X, Y) :- male(X), sibling(X, Y).

% Предикат для сестер
sister(X, Y) :- female(X), sibling(X, Y).

% Предикат для дедушек
grandfather(Grandpa, Grandchild) :- male(Grandpa), parent(Grandpa, Parent), parent(Parent, Grandchild).

% Предикат для бабушек
grandmother(Grandma, Grandchild) :- female(Grandma), parent(Grandma, Parent), parent(Parent, Grandchild).

% Предикат для возрастных отношений (условно)
older(иван, петр).
older(иван, сергей).
older(петр, сергей).
older(михаил, _).  % Миша самый младший