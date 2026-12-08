# Affine sequencings of finite fields and packings of circular orders

An explicit solution to [Tad White’s §8, Question 3](https://arxiv.org/abs/2110.04973) and a partial answer to [MathOverflow question 490545](https://mathoverflow.net/q/490545), also catalogued on [Left to Solve](https://lefttosolve.com/p/mo-490545). The upstream [checked theorem](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/62478) is the general counting upper bound.

The [manuscript](manuscript.pdf) constructs an affine sequencing for every nonprime finite field, gives optimal triple-window packings on the projective line, a four-window lower bound for all prime powers, and the exact values $f(11,4)=720$, $f(12,5)=7{,}920$, and $f(13,6)=95{,}040$. The two anchored values follow from White’s published linear designs. For windows of length $n-2$ it classifies the optimal odd-order families using Woodall's parity theorem, bounds the even-order deficit on both sides, and determines the chromatic number of the even cyclic-order graph. [Editable LaTeX](manuscript.tex).

## Reproduce the checks

- With Lean 4.33.1 and Mathlib from commit `0df444a360eaa60ab8c11dca51a86af692955474`, run `lake env lean AffineRatios.lean` and `lake env lean AffineOrbits.lean` in a Mathlib environment. These files prove the ratio identity, its injectivity, the orbit classification, and uniqueness of the affine map over any field. [Ratio identities](AffineRatios.lean) and [affine orbit classification](AffineOrbits.lean).
- `python3 affine_sequencing.py` checks all affine images and their consecutive triples over nine nonprime fields. [Finite-field checks](affine_sequencing.py).
- `python3 anchored_mathieu.py` checks the two anchored Mathieu designs, including all 1,235,520 six-windows on 13 labels. [Anchored packing verifier](anchored_mathieu.py).
- `lean Packing11.lean` with Lean 4.33.1 checks the 720 normalized permutation rows and proves that, for every starting label, their four-windows form a permutation of the list of all required tuples. It imports only `Std`. [Lean certificate](Packing11.lean).
- `python3 verify.py` with Python 3.8 or later constructs the Mathieu packing from the ATLAS generators and checks its 7,920 windows independently. It also tests the projective constructions over five prime fields and the long-window constructions for $4\le n\le8$. [Verifier](verify.py).

The general families are proved in the manuscript. The finite Lean certificate verifies the explicit witness attaining the counting bound at $(11,4)$.
