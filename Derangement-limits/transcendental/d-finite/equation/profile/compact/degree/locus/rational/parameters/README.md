# A unique quadratic of defect two over the 173-adics

**13 December 2026 · AI-assisted proof proposal · External review, formal verification and priority confirmation pending**

[Eleven-page proof](proof.pdf) · [Editable source](proof.tex) · [Local tests](certify.py) · [Local transcript](certify.txt) · [Lift and height certificate](lift.py) · [Lift transcript](lift.txt)

For the five-cell derangement series, take a monic residual quadratic $K$ with $K(0)\ne0$. Its [optimal recurrence degree](../../../README.md) at minimum span is $623-\kappa-\delta$, where $\kappa$ measures overlap with the leading symbol $A$ and $\delta$ is the degree of a normalized gcd $D_K(t)$.

## Main result

**Every such quadratic over $\mathbb Q_{173}$ has $\delta\le2$. Exactly one has $\delta=2$.** This unique $K_*$ is algebraic over $\mathbb Q$ and splits locally. Its parameter polynomial $D_*$ is irreducible over $\mathbb Q_{173}$. Both are specified by four polynomial equations and the reductions

$$
 K_*\equiv z^2+157z+49,\qquad D_*\equiv t^2+154t+29\pmod{173}.
$$

Over $\mathbb Q$ the [earlier exclusions](../README.md) force separability, coprimality to $A$ and primitive height above 32,768 for every positive defect. The new theorem reduces the remaining possibilities to two.

| Defect | Coefficient degree | Necessary conditions |
|---|---:|---|
| 1 | 622 | A unique simple rational parameter |
| 2 | 621 | At most one monic filter, namely $K_*$. If rational, both $K_*$ and $D_*$ have primitive height greater than $10^{6000}$. |

The existence of a rational exception remains open. The [geometric result](../../README.md) gives finiteness but no effective upper search bound. The interval for the least rational defect degree remains $[2,20]$.

## Why the bound is global

The [operator](../../../../expand.py) supplies three rows $P_i=z^i q(t-i,z)$. The [degree formula](../../../proof.pdf) and [normalized minor tests](../proof.pdf) reduce the arithmetic to common roots of two adjacent determinants and one nonadjacent determinant. The tests still apply when an adjacent row pair degenerates.

- Of 29,756 interior reductions, just one allows two finite parameters. For the 16 symbol pairs the finite bound is zero. At parameter infinity, initial forms give 3,416 coprime tests, 35 linear gcds and one quadratic gcd. Third-order coefficients separate the last two possibilities.
- Of 345 boundary reductions with distinct roots, 322 are excluded and 23 allow at most one parameter. At the two double endpoints the proof checks every valuation ratio in the symmetric root variables. The nonadjacent determinant rejects a spurious case at twice-center 6 with residue 34. In six groups of coincident first residues the next coefficients are pairwise distinct.
- At the surviving interior reduction the four-equation Jacobian has determinant 14 modulo 173. Successive lifts determine the coefficients uniquely. Both relevant lattices are checked at modulus $173^{4096}$ using exact determinants and adjugates. The argument only needs the verified basis properties, independent of the quality of lattice reduction.

The proof uses the [simple-root lifting property](https://stacks.math.columbia.edu/tag/04GE) of [complete local rings](https://stacks.math.columbia.edu/tag/04GM). Section 9 checks the middle row explicitly, so the unique local solution gives a genuine rank drop. Adjacent minors alone can give false positives elsewhere.

## Replay

Use Python 3.10 or later with assertions enabled, [python-flint 0.9.0](https://pypi.org/project/python-flint/0.9.0/) and the [upstream dependencies](../../../../README.md). Run here in Bash.

~~~sh
set -euo pipefail
python3 -m pip install python-flint==0.9.0
work=$(mktemp -d)
python3 -B ../../../../expand.py --export "$work/q.csv" | diff -u ../../../../expand.txt -
python3 -B ../../../degree.py "$work/q.csv" 8 -7 3 --times-R --exact
python3 -B certify.py "$work/q.csv" | diff -u certify.txt -
python3 -B lift.py "$work/q.csv" | diff -u lift.txt -
tectonic proof.tex
~~~

The exact degree smoke test gives span 27, degree 623, residual degree two and zero loss and defect. Both new scripts import the [previous checker](../check.py) to enforce the operator digest, leading orders, adjacent congruences and input conventions. The recurrence interpretation remains inherited.

## Next question

Does a rational parameter give a rational quadratic with a genuine normalized rank drop? For defect two alone it suffices to decide the rationality of the two coefficients of the isolated local lift. Finite precision yields a height lower bound and cannot decide that rationality question.
