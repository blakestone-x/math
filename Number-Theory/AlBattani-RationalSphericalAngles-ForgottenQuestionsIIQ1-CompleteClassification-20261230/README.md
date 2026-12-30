# Rational-degree spherical cosine law: complete classification

A complete answer to Question 1 of [Forgotten open questions II](https://hexagonmath.org/pdf/2612.08091v1), p. 4, a modern problem inspired by al-Battani.

For rational-degree latitudes β₁,β₂ strictly between −90° and 90°, and rational-degree longitude difference Δ and spherical distance d strictly between 0° and 180°, satisfying the spherical cosine law, **there is no solution in which both latitudes are nonzero and Δ differs from 90°**.

Beyond the two elementary families, exactly twelve isolated tuples remain, all in previously studied slices: one latitude zero, the other ±45°, with (Δ,d)=(45°,60°) or (135°,120°), including swapping the latitudes; or both latitudes ±45° and Δ=90°, with d=60° for equal signs and 120° otherwise.

The proof sharpens Mann's torsion bound for the particular fourteen-term rational Laurent relation, excludes nontrivial continuous angular lines, and reduces all possible solutions to four finite grids. Two exact finite-field tests eliminate candidates, then integer cyclotomic division verifies every surviving orbit. The earlier slice classifications are credited.

* [Read the paper](manuscript.pdf)
* [TeX source](manuscript.tex)
* [Exact C++17 enumeration](checker.cpp)
* [Exact integer survivor verification](verify_survivors.py)
* [Verification and replay notes](VERIFICATION.md)
