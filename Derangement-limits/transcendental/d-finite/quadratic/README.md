# One square root for every fixed-point count from four onward

**13 December 2026 · AI-assisted proof proposal · External review and priority confirmation pending**

[Six-page manuscript](proof.pdf) · [LaTeX source](proof.tex) · [Symbolic verifier](check.py) · [Independent enumeration](census.py)

**The four-fixed-point series is irrational.** For the [five-cell class](../../README.md), every series $D_k$ counting members with exactly $k\ge4$ fixed points has algebraic degree two. All of them lie in the same quadratic extension of $\mathbb Q(z)$. The [previous diagonal theorem](../README.md) established algebraicity for this range and transcendence for $k=0,1,2,3$.

| Fixed points | Series | Minimum number of variables in a complete rational diagonal |
|---|---|---|
| 0 through 3 | Transcendental and D-finite, by the preceding result | 3 |
| 4 or more | Quadratic, with minimal homogeneous differential order 2 | 2 |

The exact formula for $k\ge4$ is

$$
z^{-k}D_k=P(z)+\frac{2kz^2}{(1+z)(1-3z)}
+\frac{A(z)}{\sqrt{(1-z)^4-4z^2(1-z)}}.
$$

The square root has constant term one. [Page one](proof.pdf#page=1) gives all coefficients of the two fixed rational functions $P,A$. The recurrence is particularly short.

$$
D_{k+1}-zD_k=\frac{2z^{k+3}}{(1+z)(1-3z)}.
$$

For instance, there are 69,096 permutations of length 13 with four fixed points and 72,376 of length 14 with five. The difference is $(3^8-1)/2=3{,}280$.

## Why the recurrence holds

Remove all initial and terminal fixed points from a nonidentity permutation. The remaining permutation has neither endpoint fixed. If a leading run was removed, the remaining permutation admits cuts with the left arm empty. For a trailing run the right arm is empty. The converse follows by restoring those runs in the increasing cells.

Only the three decreasing cells can fix points in the remaining permutation. Four fixed points force at least one run at an end. Increasing $k$ by one after dividing by $z^k$ changes only the number of ways to split two nonempty runs. The resulting difference comes from the three cells of the middle column, which gives the rational function above.

With one arm absent a 20-state automaton suffices. A marked right point and a marked center can be counted by two constant terms. Taking the difference of their displacements makes the first extraction use only linear factors. One quadratic remains in the second extraction. Its discriminant gives the square root in the formula.

For fixed $k\ge4$ the dominant simple pole is $r=1-1/\sqrt2$. The first term of $[z^n]D_k$ is $((18-8\sqrt2)/7)(2+\sqrt2)^{n-k}$. Section 7 proves a nonzero second term of order $\rho^{-(n-k)}/\sqrt{n-k}$, where $(1-\rho)^3=4\rho^2$ and $\rho=0.2955977425\ldots$. Section 5 independently proves irrationality without the symbolic calculation. It bounds the remaining positive counts after rational terms are removed.

## Reproduce the proof and tests

Run with Python 3.10 or newer, assertions enabled. Only the symbolic proof needs SymPy, tested with version 1.14.0. The PDF was built with Tectonic.

~~~sh
python3 -B check.py | diff -u certificate.txt -
python3 -B census.py | diff -u census.txt -
tectonic proof.tex
~~~

- [Symbolic proof](check.py) and [expected output](certificate.txt). The program constructs the canonical automaton, solves the weighted path equations over rational function fields, finds the poles on each side of the integration circles and computes the residues. It checks the two rational coefficients in the quadratic extension by exact identities. The output includes the entire automaton. State 0 is initial and $-1$ rejects.
- [Separate census](census.py) and [expected output](census.txt). This standard-library program expands the formula with rational arithmetic. It decodes and deduplicates all griddings of the full five-cell class through length nine without a canonical automaton. It also compares all 91 applicable counts through length 16 with the [earlier avoidance census](../../avoidance.txt) through 13 and the [earlier transfer](../certificate.txt) for 14 through 16. These finite tests check the implementation. The identities in the symbolic verifier establish the fractions at every length.

## Scope and review

The question comes from the [previous manuscript](../proof.pdf), building on the [transcendental-limit example](../../proof.pdf). The asymptotic transfer uses [Flajolet and Odlyzko](https://doi.org/10.1137/0403019). A targeted literature search found no prior formula for these particular strata. No priority claim is made.

For review, check that both empty-arm conditions hold on the same core gridding, that the right mark precedes the center mark in word order, and that the mixed quadratic contributes exactly one small root. The independent argument in Section 5 requires the last bottom point to stop any extension of the decreasing suffix. The dominant pole alone does not detect irrationality.

**Still open here.** Extract a compact scalar differential equation for the derangement series $D_0$. Removing fixed ends makes no progress for derangements. Direct elimination with both arms and the center marked produced higher-degree mixed factors, so the one-arm calculation does not extend directly. A useful next step is to isolate the two terms with both arms marked in the [eight-term decomposition](../proof.pdf#page=3) before attempting creative telescoping. The general convergence question for permutation classes remains separate.
