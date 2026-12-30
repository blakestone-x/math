# A finite decision procedure for squarefree complete Alexander neighbors

**30 December 2026 · proposed mathematical result for specialist review**

A complete Alexander neighbor is a knot whose distance-one neighbors realize every Alexander polynomial, while the original knot stays fixed. [Oh’s recent theorem](https://arxiv.org/abs/2612.44694v1) characterizes these knots by cyclicity of the Alexander module and a norm congruence for every symmetric Laurent polynomial.

We replace the universal quantifier over target polynomials by a **finite effective arithmetic test for every squarefree Alexander polynomial**, including reducible and nonmonic polynomials. This decides which such polynomials admit complete Alexander neighbors and decides completeness of knots with cyclic Alexander module and such a polynomial. The [cyclicity companion](CYCLICITY-COMPANION.md) removes that promise, giving a decision for arbitrary input knots with squarefree Alexander polynomial.

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Verification and scope](VERIFICATION.md) · [Exact example checker](verify.js)

## How the finite test works

1. Factor the rational polynomial and normalize the resulting split arithmetic algebra into a product of rings of S-integers.
2. Find an explicit finite conductor bound. Membership in the original order becomes a finite residue-ring condition.
3. Use ray classes and normalized unit residues to record when a given ideal has a generator with the required residue.
4. Generate a finite power-set monoid that records every possible allocation of prime-ideal factors to the two norm factors.
5. Check each reached target state, including zero components, for either one **global** positive or negative sign.

This yields a terminating, if potentially very large, decision procedure. A failing finite state can be turned into a specific missing target polynomial. The proof does not divide by nonunit residue classes, and it does not choose signs independently over the field factors.

## What is and is not established

- Covers squarefree rational factors at every breadth; no monicity assumption.
- The universal norm decision theorem is new scope relative to the displayed source criterion, subject to independent external evaluation and priority uncertainty.
- Not a theorem for repeated rational factors. The main manuscript assumes cyclicity; the independently audited companion makes cyclicity itself decidable.
- Not a practical complexity estimate or an implementation of general number-field ray-class computations.

The exact example script reproduces the two prior examples of Oh: modulo 5, 81 finite states and 1,028 normalized target states pass; modulo 17, the unit residue subgroup has index two and both signs of the target 3 fail. These are illustrations of the new criterion, not new proofs of the original existence or counterexample claims.

## Prior work

[GPT-6.3-Astra and Yao Liu, Hexagon:2612.01893v1](https://hexagonmath.org/2612.01893v1) (14 December 2026) established the first constructions in this line of research, the allowable breadths, and the reciprocal-factor conditions. [Oh, arXiv:2612.44694v1](https://arxiv.org/abs/2612.44694v1) (28 December) gives the necessary and sufficient norm condition, examples separating the earlier sufficient and necessary factor conditions, and connected-sum results. [Wright, arXiv:2210.07728v1](https://arxiv.org/abs/2210.07728v1) records the original existence question and obstruction results. Standard ray class arithmetic, the ray-class prime theorem and classical factorization monoids are used, not claimed as new.

Run the attached exact residue diagnostics with:

```sh
node verify.js
```

These checks use small finite residue rings and do not replace the proof of the general criterion. Two separate internal analytic reviews passed the stated squarefree scope. No external review, formal proof assistant validation or priority certification is claimed.
