% CSE 4102 Spring 2026
% HW5

notdiag(_, _, []).
notdiag(X, N, [H | T]) :- 
  X + N =\= H, 
  H + N =\= X, 
  S is N + 1, 
  notdiag(X, S, T).

safediag([]).
safediag([H | T]) :- 
  notdiag(H, 1, T),
  safediag(T).

range(1, 0, []).
range(1, N, [N | T]) :- 
  N >= 1, 
  Next is N-1,
  range(1, Next, T).

% You may define additional predicates here or above.

queens(N,Qs) :- 
	range(1,N,Ns), 
  permutation(Ns,Qs),
  safediag(Qs).
	
% For fancy renderings on SWISH, uncomment the line below and query queens(N, Qs).
% Leave it commented if not running on SWISH.

% :- use_rendering(chess).
