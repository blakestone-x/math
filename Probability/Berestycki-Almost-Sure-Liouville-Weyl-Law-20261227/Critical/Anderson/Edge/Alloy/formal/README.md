# A finite-dimensional part of the Minami argument

[Quadric.lean](Quadric.lean) verifies the following results over arbitrary finite-dimensional complex inner product spaces E and F. See [the proof in the paper](../forms.tex).

* If B is a continuous complex bilinear map E × E → F and dim F < dim E, there exists a unit vector z such that B(z,z) = 0.
* For m + dim F ≤ dim E we can find m Hermitian orthonormal such vectors. Their mutual cross terms need not vanish.
* Suppose J preserves norms, each Dᵢ is symmetric for the complex inner product and on the unit zeros of B we have ∑ᵢ |⟨Jz,Dᵢz⟩| ≥ c ≥ 0. Then m c² ≤ N ∑ᵢ ∑ⱼ ‖Dᵢeⱼ‖² for every orthonormal basis e, with N the number of indices.

In the application take J to be coordinate conjugation, B to record the selected bilinear forms and Dᵢ to be the Hilbert–Schmidt residual matrices. The residuals give the same measurements as the original matrices on these zeros. The last right-hand sum before multiplication by N is the sum of the squared Hilbert–Schmidt norms.

The formal proof minimizes the norm of B on the diagonal of the unit sphere. Pairing opposite variations and applying the parallelogram law to the outputs with relative phases 1 and i rules out positive minimum. This version uses a finite step and no derivatives. The paper instead minimizes a coercive quartic.

## Reproduction

Use Lean 4.37.1 and a built mathlib4 checkout at `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`. From this directory run

```sh
bash check.sh /path/to/mathlib4
```

The [recorded output](receipt.txt) includes the source hash and eight declaration audits. The only reported axioms are propext, Classical.choice and Quot.sound. The check enables warnings as errors and checks the axiom lists against the expected transcript.

The construction of the residuals, the Gram induction, the separate two-column magnetic lemma and all infinite-dimensional and probabilistic steps are outside this formalization.
