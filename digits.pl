% CSE 4102 Spring 2026
% HW5

% You may define additional predicates here.
safe(X, Y) :-
  abs(X - Y) =\= 1.

digits([A, B, C, D, E, F, G, H]) :-
  Numbers = [1,2,3,4,5,6,7,8],
  permutation(Numbers, [A,B,C,D,E,F,G,H]),
  safe(A,B), safe(A,C), safe(A,D),
  safe(B,A), safe(B,C), safe(B,E), safe(B,F),
  safe(C,A), safe(C,B), safe(C,D), safe(C,E), safe(C,F), safe(C,G),
  safe(D,A), safe(D,C), safe(D,F), safe(D,G),
  safe(E,B), safe(E,C), safe(E,F), safe(E,H),
  safe(F,B), safe(F,C), safe(F,D), safe(F,E), safe(F,G), safe(F,H),
  safe(G,C), safe(G,D), safe(G,F), safe(G,H),
  safe(H,E), safe(H,F), safe(H,G).
