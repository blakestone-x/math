# Global smooth convex approximation

**26 December 2026 · proposed solutions for specialist review**

[Manuscript, 15 pages](paper.pdf) · [Editable source](paper.tex) · [Formal statement and replay](formal/README.md) · [Prior work](prior.tex) · [Project index](../README.md)

**27 December 2026** · [Uniform Legendre approximation and sharp subdifferential graph distances](Monotone/README.md) · [Proof map and continuation](Monotone/HANDOFF.md) · [Sharp Fitzpatrick and Fenchel–Young bounds](Monotone/Area/README.md)

[Follow-up on Odell’s Problem 4](Odell/README.md) proves the subquotient obstruction and the exact smooth convex approximation dichotomy on spaces of continuous functions over compact metric spaces.

## What fails in Hilbert space

Azagra asked about global convex \(C^2\) approximation in the [question after Corollary 3](https://arxiv.org/abs/1201.4760v6), p. 4. Azagra and Mudarra asked about smooth convex approximation, globally or from below with accuracy only on a bounded convex set, in [Open Problems 1.4 and 1.5](https://journalofconvexanalysis.com/articles/jca22062/jca22062.pdf), pp. 1199–1200. These problems date back at least to the 2012 and 2014 preprints. Their work includes positive \(C^1\) results. In finite dimensions global convex approximation can even be real analytic.

On real \(\ell_2\), let \(f(x)=\|x^+\|_2\), the distance to the nonpositive cone. For convex \(C^2\) functions \(g\) the sharp implication is
\[
 g\le f+b\ \text{everywhere},\qquad
 g\ge f-a\ \text{on } \{x\ge0:\|x\|=R\}
 \quad\Longrightarrow\quad a+b\ge R.
\]
The constant \(g=b\) realizes equality. Thus even finite uniform error is impossible. Under global minorization the best possible worst deficit on a ball centered at zero is its radius. This gives negative answers to all three questions. [Lean](formal/Convex.lean) verifies the Hilbert counterexample end to end, including the implication for all \(R>0\) under a pointwise expansion at every point. The paper needs that expansion only in the nonnegative cone.

Imagine measuring just the positive entries in a long list of numbers. We want to smooth the measurement while preserving convexity. A global upper bound forces the smoothed measurement to increase, or stay fixed, when an entry increases. In infinitely many dimensions one can add a small positive entry where the first derivative is almost zero. Looking at both signs of the change cancels the second derivative. Monotonicity then makes even the increase in one direction cheap compared with the squared length added. An increasing sequence in the positive cone with bounded length is Cauchy. This makes it possible to accumulate the gains in length all the way to any target radius with arbitrarily small total cost. A single fixed direction or any fixed finite set of coordinates misses the obstruction.

## What survives

* [Regularity and strict convexity](consequences.tex). The input can have a Lipschitz gradient, be strictly convex with a unique minimizer, and tend to infinity on every ray. Directional growth is too weak for the positive theorem below.
* [Order on sequence spaces](powers.tex) and [Banach space consequences](structure.tex). The two universal approximation properties already fail with output of class \(C^{\lceil q\rceil}\) on every infinite-dimensional space of finite cotype \(q\). For smooth output either property implies that every infinite-dimensional closed subspace contains \(c_0\). A thickened negative cone in \(\ell_p\), \(1<p<\infty\), has infinite Hausdorff distance from every convex body with \(C^{\lceil p\rceil}\) boundary.
* [Theorems 7 and 9](positive.tex). Every continuous convex function on an arbitrary open convex subset of a Banach space isomorphic to a subspace of \(c_0(\Gamma)\) admits uniform approximation from below by smooth convex functions locally depending on finitely many affine forms. One can retain an upper Lipschitz bound. In this class the real-analytic property is equivalent to separability. The key selection step prescribes finitely many zero coordinates to be avoided by large entries of the selected slopes.
* [Theorem 10](coercive.tex). On an open convex set in Hilbert space the exact condition for uniform convex approximation from below with the Hessian bounded below locally by positive multiples of the identity is that the conjugate have interior domain. Equivalently the input dominates an affine function plus a positive multiple of the norm. The updated Theorem 13 in the Whitney paper now gives real-analytic output at every density. The local smoothing estimate in Lemma 11 achieves Hessian norm \(1+\delta\) from gradient Lipschitz constant one for arbitrarily small \(\delta>0\). The leading constant matters for recovering convexity. The argument uses the transfinite induction and fine analytic approximation from the [Whitney paper](../Moments/Rio/Whitney/README.md).

These extensions have mathematical proofs for evaluation. The formal verification covers the core Hilbert obstruction only.

## Review, originality and replay

Three independent internal investigations began with the statement before receiving the argument. [First](reviews/convex-am1.md) · [Second](reviews/convex-am2.md) · [Third](reviews/convex-am3.md). See also the [selection construction](reviews/convex-c0.md), the [smoothing audit and dual extension](reviews/hilbert-sharp-audit.md) and the [line-by-line report](reviews/convex-final.md). Reports preserve some earlier formulations and exploratory arguments. The last report's suggestion to repeat the dimension qualification in Theorem 6 has been adopted. These are research-agent reviews, with no external peer review or assurance of worldwide priority. I found no earlier resolution in the papers and searches recorded here. Parts of the older structural literature could only be checked through reviews and secondary statements, including Deville's smooth bump theorem. The elementary core counterexample is independent of that literature.

~~~sh
latexmk -pdf -halt-on-error paper.tex
python3 -B verify.py | diff -u checks.txt -
set -o pipefail
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
~~~

[Finite checks](verify.py) exhaust a five-site skew set-pair problem and test the projection estimates over rational grids. They do not prove the approximation results. The [Lean receipt](formal/receipt.txt) lists the pinned version and 34 axiom reports.

## Handoff

First exploit the freedom to change boundary slopes by arbitrarily small changes in function values. For a closed convex function with both domain interiors nonempty, add small weighted approximations to the cutoffs \((1-4^j d)_+\), where \(d\) is the distance to the complement of the open domain. Gluing to a fixed smooth minorant makes the perturbation locally finite. Test the last interval of a segment to the boundary at distances of order \(4^{-j}\). This should force steepness while preserving both effective domains, and hence allow simultaneous approximation of proximal maps at every parameter. The [dual audit](reviews/hilbert-sharp-audit.md) records the estimates.

The global classification of spaces supporting convex smoothing is open here. The next test is to pass the obstruction through a quotient of a subspace. A convex approximant dominated by a function constant on kernel cosets is itself constant on those cosets. This makes the question of which spaces have \(\ell_2\) as a subquotient especially relevant. Check the proposed construction for the continuous functions on the compact ordinal \([0,\omega^\omega]\).

The repository owner authorizes direct mathematical research checkpoints to main. Follow [AGENTS.md](../../../AGENTS.md), preserve concurrent work, refresh and verify main. External submissions and correspondence require separate authorization.
