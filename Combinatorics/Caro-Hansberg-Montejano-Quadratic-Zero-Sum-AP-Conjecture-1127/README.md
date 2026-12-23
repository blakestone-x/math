# Quadratic threshold for zero-sum arithmetic progressions in balanced sequences

[Paper (PDF)](paper.pdf) • [TeX source](paper.tex) • [Optional exact residue checker](check.py)

This proves the full quadratic-order conjecture of Caro–Hansberg–Montejano (Conjecture 5.6, arXiv:1612.06523, JCTA 2019), equivalently Sun's Conjecture 1.13 (arXiv:1907.06623, JCTA 2021), for every fixed pair of positive integers r,s and the stipulated lengths k divisible by r+s. Sun's prior quadratic upper bound is used; the newly established general quadratic lower bound comes from an explicit periodic sequence of period k+1 with a constant imbalance. Sun's previous lower bound for general r,s was order k^1.475; quadratic bounds were known in special pairs.

This does not determine the optimal leading constant, exact finite threshold or the separate good-shift question. The periodic-construction mechanism is credited to Sun; the adjustment removes the need for a coprimality condition on the shift. Prior-art search is provisional. Two independent internal mathematical audits passed; not external peer review or formal Lean verification.
