# Lean verification status

The development uses Lean 4.19.0 and Mathlib v4.19.0. The definitions in [Deficit.lean](Deficit.lean) use actual subgroups, finite cardinalities and group centralizers. There is no table of assumed group counts. The checked sources contain no placeholders, added axioms, or native decision procedures. The [report](axioms.txt) records the standard axiom dependencies and prints the two central reductions with their hypotheses.

## Unconditional results

| Module | What Lean checks |
| --- | --- |
| [Deficit](Deficit.lean) | Subgroups of a coprime product split, measures multiply, maximizers and deficits satisfy the product identities, and isomorphism preserves the counts. |
| [CyclicCase](CyclicCase.lean) | The subgroup size map is a bijection onto divisors for a cyclic group. Noncyclic abelian prime-power groups have a strict deficit gap. |
| [QuaternionCase](QuaternionCase.lean) | All six subgroups of Mathlib's QuaternionGroup 2 are exhibited. Exactly five maximize. Explicit membership and multiplication checks use kernel reduction. |
| [SylowSplit](SylowSplit.lean) | Any chosen Sylow prime can be split off a finite nilpotent group with a strictly smaller coprime nilpotent complement. |
| [PrimeCase](PrimeCase.lean) | A noncyclic group of order $p^a$ has at least $a+2$ cyclic subgroups. At most one cyclic maximizer implies the strict deficit gap. |
| [Classification](Classification.lean) | All abelian groups satisfy the divisor bound with equality exactly for cyclic groups. The groups $Q_8\times C_q$ for odd primes $q$ attain equality. |
| [Lattice](Lattice.lean) | The measure inequality, closure of maximizers under meet and join, double centralization, and the prime-power gap for noncyclic center. |
| [TwoPrimes](TwoPrimes.lean) | If $p<q$ are primes and $G$ is noncyclic of order $pq$, then $\delta(G)\ge q+2$. |
| [QuestionOne](QuestionOne.lean) | Question 1 for orders $pq$, closure under coprime products including the quaternion exception, and a minimal counterexample reduction. |
| [Gap](Gap.lean) | The count of at least $a+3$ subgroups of a noncyclic prime-power group and the numerical gap inequalities under their stated local hypotheses. |

## What remains

**CD.nilpotent_of_local** proves the nilpotent classification assuming **CD.LocalGap G**. The latter quantifies over embedded nonabelian groups of prime-power order other than $Q_8$ with at least two cyclic maximizers. It requires the strict inequality in Theorem 1.3 for these groups. This is the substantial unformalized part of Sections 2–4. The paper handles it with the earlier two-omission lemma, saturation of the cyclic chain and the order-four argument.

**CD.question_one_reduction** proves an equivalence. To obtain the unconditional general bound it remains to prove the right-hand side for **CD.Remaining**. A minimal counterexample must be nonabelian, cannot split as a nontrivial coprime direct product, cannot have order $pq$ for distinct primes, and must be either nonnilpotent or a prime-power group with cyclic center and at least two cyclic maximizers. The nonnilpotent quotient count and the assembly using the largest nilpotent maximizer have yet to be formalized.

An axiom check alone cannot discharge a theorem's explicit hypotheses. The two reductions are deliberately labeled and printed in [Audit.lean](Audit.lean). Neither is an unconditional Lean proof of the full problem.

## Reproduction

From this directory with elan and access to Mathlib's dependency and build caches, run

~~~sh
lake update
lake exe cache get
lake env bash replay.sh
~~~

The replay script compiles the modules into a fresh temporary directory, runs the kernel with trust level zero and treats warnings as errors. It compares the axiom report to the checked-in file. The recorded run used the specified Lean binary and Mathlib release with the matching dependency sources and cached build products on LEAN_PATH. It ran this same script directly. The external Lake download step is provided for a clean installation.
