# Reviewer guide for Burrell–Cocke–McCulloch Question 1

**January 1, 2027 · Blake Stone · AI-assisted research and formalization**

[Original question, Section 6, page 14 of the PDF](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=14) · [Proof](../unrestricted.pdf) · [Source](../unrestricted.tex) · [Formal statements](Literal.lean) · [Main proof](Unrestricted.lean) · [Replay log](replay.txt)

## What was proved

For $H\le G$ put $m(H)=|H||C_G(H)|$. An omission is an individual subgroup $H$ admitting a subgroup $K$ with $m(H)<m(K)$. Let $\delta(G)$ count all such $H$ and let $\tau(n)$ count positive divisors of $n$. For **every finite group** of order $n$,

$$
\delta(G)\ge\tau(n)-1 \quad\Longleftrightarrow\quad G\not\cong Q_8.
$$

The answer to Question 1 is yes. For $n\ne8$, $\delta(G)\ge\delta(C_n)$. The theorem also handles the other groups of order eight. In $Q_8$, the center, the three subgroups of order four and the whole group have measure 16. The trivial subgroup has measure 8. Thus $\delta(Q_8)=1$, compared with $\delta(C_8)=3$. At order one the bound reads $0\ge0$.

## Inspect the statements first

1. [Literal.lean](Literal.lean) contains two universe-polymorphic statements. **BurrellCockeMcCulloch.question_one** counts the subgroups with a strictly better competitor. **BurrellCockeMcCulloch.cyclic_minimum** subtracts the number of maximizers from the total number of subgroups on each side. Read the types up to the proof bodies. Neither uses project-specific definitions. The proofs translate both statements to the common formalization.
2. [Deficit.lean](Deficit.lean) defines the measure, maximizers, omitted subgroups and divisor count. The centralizer is taken in the ambient group. The cardinality is over subgroups, with no quotient by conjugacy or isomorphism.
3. [Unrestricted.lean](Unrestricted.lean) ends with **CD.divisor_bound_iff**, **CD.question_one** and **CD.cyclic_minimum**. The exception in the first theorem is isomorphism to Mathlib's **QuaternionGroup 2**. The [quaternion calculation](QuaternionCase.lean) and [cyclic calculation](CyclicCase.lean) are part of the development. The last lines of the [audit report](axioms.txt) give the elaborated hypotheses. In particular, there is no solvability, exponent, nilpotency class, order cutoff or computational certificate hypothesis.

## Where to challenge the proof

**Prime powers, Section 2.** If an index-$p$ step contributes at most one new omission, that omission is normal. The other crossing subgroups maximize. [PrimeComplete](PrimeComplete.lean) derives the set products needed for [transfer](TransferStep.lean) from this distinction. The equation for every twist $uy$ prevents cancellation. Comparing the twists $xy$ and $x^{-1}y$ then forces the common intersection to have order two. [Descent](BinaryDescent.lean) and the [upper central series](BinaryEnd.lean) preclude the resulting three cyclic subgroups of order four when their generators are squares. The [order-32 example](../factor-audit.md) is a useful control. Its product $X\langle xy\rangle$ has only 16 elements, so it fails the covering hypothesis even though it passes simpler order tests.

**Quotient count, Section 3.** The [counting guide](Counting.md) details the weights, lifts and strict outside estimate. In the nonnilpotent case the proof can use the deficit of the largest nilpotent maximizer $N$ internally when its center is retained. There is a separate [quaternion kernel argument](SmallCenter.lean). When part of the center is lost, the [solvable examples](../center-loss.pdf) rule out relying solely on a uniform internal estimate.

**Replacing two weights, Section 4.** [MixedWitness](MixedWitness.lean) produces $B<L\le P$, where $B$ is a Sylow $p$-subgroup of $N$, $P$ a Sylow $p$-subgroup of $G$, and $L$ noncyclic with $[L:B]=p$. Reserve the trivial quotient image and $LN/N$. For $|B|=p^b$ and $R$ the Hall $p'$-subgroup of $N$, their total weight is $(b+2)\tau(|R|)$.

- [ExtensionCount](ExtensionCount.lean) counts $s$ subgroups outside $B$ in $P$ that are noncyclic or contained in $L$. [Slice](Slice.lean) counts $e(F)$ internal omissions of the form $UF$ for $U\le B$ at each fixed $F\le R$. Check the centralizer index argument giving $s+e(F)\ge b+2$.
- [ExtraLifts](ExtraLifts.lean) supplies at least $\tau(|R|)$ distinct omissions per selected subgroup by conjugating products with coprime factors. Recovering the original subgroup by intersection with $P$ prevents double counting between choices. Every cyclic product in this count has image $LN/N$.
- [Assembly](Assembly.lean) combines these counts with the other images. In summing over cyclic $F$, keep the nonnegative lower bound $\max(0,b+2-s)$ before using the cyclic subgroup estimate. This proves **CD.Envelope.lost_center** with the stronger conclusion $\delta(G)\ge\tau(n)$.

## Reproduce the check

Use the [toolchain](lean-toolchain) and [Mathlib revision](lakefile.toml) in this directory. With elan installed and dependency downloads available, run from here

~~~sh
lake update
lake exe cache get
lake env bash replay.sh
~~~

The recorded run used Lean 4.19.0 with Mathlib v4.19.0 and its matching cached dependencies on LEAN_PATH, then ran [replay.sh](replay.sh) directly. The script starts with an empty temporary directory for the project modules and sets trust level zero and warnings as errors. It builds the 58 proof modules in dependency order, checks [Audit.lean](Audit.lean) and then checks [Literal.lean](Literal.lean). It compares both generated reports byte for byte. The last two lines should read

~~~text
Axiom report matches.
Literal statements checked. Dependencies match.
~~~

The [main report](axioms.txt) gives 218 dependency checks. The six entries in the [short report](literal.txt) each list only **propext**, **Classical.choice** and **Quot.sound**. The sources contain no admitted proofs, new axioms or native decision procedures. No GAP data enter the proof. The GitHub publication contains the sources and recorded checks. A separate replay by a reviewer would give independent confirmation.

## Scope and next question

This completes the cyclic minimum inequality from the [December divisor manuscript](../../Chermak-Delgado-Divisor-Bound-20261231/manuscript.pdf) by a different argument. The formal result covers the stated theorem. It does not certify every argument in that manuscript or the [equality](../manuscript.pdf) and [noncyclic minimum](../minimum.pdf) preprints. Independent refereeing and a definitive assessment of priority remain outstanding.

Can the prime-power argument retain one extra omission for every nonabelian $p$-group outside $Q_8$ with at least two cyclic maximizers? This is the **LocalGap** hypothesis in [Classification.lean](Classification.lean). Proving it would make the existing conditional nilpotent equality classification unconditional. A separate target is the sharper nonnilpotent bound $\delta(G)\ge\tau(n)+1$.
