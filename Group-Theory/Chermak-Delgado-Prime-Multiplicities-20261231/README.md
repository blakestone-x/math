# Prime multiplicities and the Chermak–Delgado deficit

**Blake Stone · December 31, 2026 · AI-assisted research preprint**

**January 1, 2027 · [Five questions on the Chermak–Delgado deficit](../Chermak-Delgado-Equality-20261231/submission/README.md).** The [submission manuscript](../Chermak-Delgado-Equality-20261231/submission/five-questions.pdf) gives the unrestricted divisor bound and full nonabelian spectrum. [Lean checks](../Chermak-Delgado-Equality-20261231/submission/replay.txt) cover Questions 1–3 and the arithmetic of Question 5. The [supplement](../Chermak-Delgado-Equality-20261231/submission/two-primes.md) proves that 2 and 3 form the unique least set of primes sufficient for every value. The earlier paper below gives a separate multiplicity argument.

[Paper](manuscript.pdf) · [LaTeX](manuscript.tex) · [Proof audit and source review](audit.md) · [Checks](check.py) · [Output](results.txt)

**[Follow-up on Question 1](../Chermak-Delgado-Divisor-Bound-20261231/README.md)** · The [divisor paper](../Chermak-Delgado-Divisor-Bound-20261231/manuscript.pdf) now covers all finite groups apart from the quaternion exception and classifies nonnilpotent equality. Its [audit](../Chermak-Delgado-Divisor-Bound-20261231/audit.md) revisits the Question 3 proof and records the new checks. The scope below describes this earlier release.

## Answer to Question 3

**Yes.** Let $\delta(G)$ count the individual subgroups outside the Chermak–Delgado lattice of the finite group $G$. Theorem 1.1 proves the stronger inequality

$$
\delta(G)\ge \Omega(|G|)=\sum_{p\mid |G|}v_p(|G|)\qquad (G\not\cong Q_8).
$$

If a subgroup of order $p^k$ exists, then $k\le v_p(|G|)$. The only group requiring a loss is $Q_8$, with $\delta(Q_8)=1$ and $v_2(8)=3$. Cyclic prime-power groups attain the unadjusted bound at every multiplicity. This addresses [Burrell, Cocke and McCulloch, Section 6, Question 3](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=14).

## Proof idea

For a Sylow subgroup of order $p^a$, a cyclic subgroup of order $p^e$ gives at least $2e-a$ omissions by comparing the prime parts of the centralizers. The shortfall from $a$ is exactly twice the number of index-$p$ steps remaining. Lemma 3.1 supplies those two omissions per step for an appropriate chain. A calculation with products of cyclic groups reduces a possible failure to the case of maximizing cyclic subgroups of order four. Proposition 4.1 handles it by counting zeros of a quadratic form. Section 5 adds the counts across primes and deals with the quaternion subgroup inside a larger group.

## Consequences

- For every fixed deficit $k\ge2$, after removing the central cyclic direct factor supported on primes greater than $k$, the remaining group has order at most $k^k$. This makes the finite reduction in the [earlier paper](../Chermak-Delgado-Small-Deficits-20261231/README.md) unconditional.
- For nilpotent groups other than $Q_8$, the deficit is at least the number of proper positive divisors of the order. This proves the nilpotent case of Question 1. The nonnilpotent case is a further problem.

## Reproduction

Use a standard TeX Live distribution and Python 3.10 or later with assertions enabled. No third-party Python packages are required.

```sh
latexmk -pdf -halt-on-error manuscript.tex
python3 check.py > actual.txt
diff -u results.txt actual.txt
```

The finite checks cover 16 named examples and 341 cyclic-extension presentations with isomorphic repetitions. The proof is analytic and uses no finite enumeration as a premise. External peer review and formal verification remain outstanding.
