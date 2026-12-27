# The supporting inequality on the Hilbert image

27 December 2026. This is an independent formal proof of [the Baire argument](../baire.tex). For every nonempty norm-closed subset K of the unit ball of a real Hilbert space and every positive δ, there are y in K and w of norm at most 1+δ such that

$$
\|x-y\|^2\le 2\langle w,y-x\rangle \qquad (x\in K).
$$

The theorem [Farthest.support](Support.lean) applies to the underlying real Hilbert space of the range in the paper. The intermediate theorem [Farthest.perturb](Perturb.lean) proves the density of points admitting a farthest point in K.

* [Cost](Cost.lean) proves the identity for a change of center.
* [Centers](Centers.lean) proves openness and density at each precision.
* [Maximum](Maximum.lean) proves convergence of an approximating sequence for a good center.
* [Perturb](Perturb.lean) uses Baire's theorem.
* [Support](Support.lean) derives the simultaneous inequality for all x.

This is partial verification of the paper. The Jordan transvection, normality, state and matrix arguments, and the Little Grothendieck conclusions themselves are outside the formal proof.

With a built mathlib checkout at revision 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf and the matching Lean 4.37.1 toolchain, run

~~~sh
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
~~~

[Check script](check.sh) · [Nine reports and source hashes](receipt.txt). The only reported axioms are propositional extensionality, classical choice and quotient soundness. The check rejects unfinished proof markers and builds the five modules in a fresh directory.
