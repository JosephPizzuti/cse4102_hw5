% CSE 4102 Spring 2026
% HW5
:- multifile word/6.

word(slate, s, l, a, t, e).
word(arose, a, r, o, s, e).
word(later, l, a, t, e, r).
word(stale, s, t, a, l, e).
word(pious, p, i, o, u, s).
word(fluid, f, l, u, i, d).
word(choir, c, h, o, i, r).
word(chord, c, h, o, r, d).
word(fling, f, l, i, n, g).
word(pales, p, a, l, e, s).
word(sleep, s, l, e, e, p).
word(bread, b, r, e, a, d).
word(erase, e, r, a, s, e).
word(order, o, r, d, e, r).
word(argue, a, r, g, u, e).

% You may define additional predicates here.
check_color(green, Guess, Guess, _).

check_color(yellow, Guess, Pos, Letters) :-
  Guess \= Pos,
  member(Guess, Letters).

check_color(gray, Guess, _, [L1,L2,L3,L4,L5]) :-
  Guess \= L1, Guess \= L2, Guess \= L3, Guess \= L4, Guess \= L5.

check_all([], [], [], _).
check_all([L | Ls], [C | Cs], [P | Ps], Letters) :-
  check_color(C, L, P, Letters),
  check_all(Ls, Cs, Ps, Letters).


% Guess:  A R O S E
% Result: Y G X X Y

possible(W) :-
  word(W,L1,L2,L3,L4,L5),
  L2 = r,
  L1 \= o, L2 \= o, L3 \= o, L4 \= o, L5 \= o,
  L1 \= s, L2 \= s, L3 \= s, L4 \= s, L5 \= s,
  L1 \= a,
  L5 \= e,
  member(a, [L1,L2,L3,L4,L5]),
  member(e, [L1,L2,L3,L4,L5]).


possible([G1, G2, G3, G4, G5], [R1, R2, R3, R4, R5], W) :-
  word(W,L1,L2,L3,L4,L5),
  Letters = [L1,L2,L3,L4,L5],
  check_all([G1, G2, G3, G4, G5], [R1, R2, R3, R4, R5], [L1, L2, L3, L4, L5], Letters).

