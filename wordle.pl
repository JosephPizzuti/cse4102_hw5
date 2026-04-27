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

% Guess:  A R O S E
% Result: Y G X X Y

possible(W) :-
    true


possible([G1, G2, G3, G4, G5], [R1, R2, R3, R4, R5], W) :-
    true
