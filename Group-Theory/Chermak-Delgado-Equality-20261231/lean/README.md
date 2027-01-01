# Question 1 is proved in Lean

**January 1, 2027 · Blake Stone · AI-assisted formalization**

**Further verification · January 1, 2027.** [Lean proofs](../formal/README.md) now cover all five answers, the fixed-prime criterion and nilpotent realization of the even values. Questions 4 and 5 use finite checks via Lean’s native compiler. [Axioms](../formal/axioms.txt) · [Proof audit](../formal/audit.md).

**Extended verification · January 1, 2027.** The [five-question paper](../submission/five-questions.pdf) and [review packet](../submission/README.md) add a [proper-divisor equivalence](../submission/Statement.lean), [Questions 2 and 3 and the arithmetic for Question 5](../submission/More.lean), and a [combined replay](../submission/replay.txt). The counts and paths below describe the original Question 1 release.

[Proof companion](../unrestricted.pdf) · [LaTeX](../unrestricted.tex) · [Reviewer guide](Verification.md) · [Final theorems](Unrestricted.lean) · [Direct statements](Literal.lean) · [Replay](replay.txt)

For every finite group $G$,

$$
\delta_{CD}(G)\ge \tau(|G|)-1 \quad\Longleftrightarrow\quad G\not\cong Q_8.
$$

Here $\delta_{CD}$ counts individual subgroups whose Chermak–Delgado measure is below the maximum. The right side of the inequality is the number of proper positive divisors. **CD.divisor_bound_iff** proves this equivalence, **CD.question_one** gives the bound whenever the order differs from eight, and **CD.cyclic_minimum** compares with any cyclic group of the same order outside order eight. [Literal.lean](Literal.lean) states the last two results using only standard subgroup, centralizer and cardinality operations.

The [clean replay](replay.txt) checks **58 proof modules, one audit and one direct statement check, 8,401 lines of Lean**. It reproduces all 218 axiom reports in [axioms.txt](axioms.txt) and the six checks in [literal.txt](literal.txt). The final statements depend only on propositional extensionality, classical choice and quotient soundness.

The development uses Lean 4.19.0 and Mathlib v4.19.0. The definitions in [Deficit.lean](Deficit.lean) use actual subgroups, finite cardinalities and group centralizers. There is no table of assumed group counts. The checked sources contain no placeholders, added axioms, or native decision procedures. The [report](axioms.txt) records the standard axiom dependencies and prints the central reductions with their hypotheses.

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
| [Chain](Chain.lean) | An ambient measure forces all low subgroup levels to be omitted. If every index-$p$ step above a cyclic subgroup supplies two omissions, Question 1 follows. The counting and chain construction are checked. |
| [ThinStep](ThinStep.lean) | If a step supplies at most one omission, every crossing noncyclic subgroup maximizes. When the lower group contains the center of the ambient $p$-group, every crossing cyclic subgroup contains that center too. |
| [Restriction](Restriction.lean) | For an ambient maximizer $H$ and $K\le H$, internal maximality is equivalent to ambient maximality together with $Z(H)\le K$. The proof uses the subgroup map from $H$ into $G$. |
| [Outside](Outside.lean) | The exact product order identity for two maximizers, a characteristic maximizing $p$-subgroup containing each maximizing $p$-subgroup, and a simultaneous lower bound counting subgroups outside the intersection of the Sylow subgroups. |
| [CubeFree](CubeFree.lean) | Unconditional lower bound and equality classification for all nilpotent groups of cube-free order. |
| [P2Q](P2Q.lean) | Question 1 for every group of order $p^2q$ with distinct primes, in either order, including the small Sylow numbers three and four. |
| [Refined](Refined.lean) | The necessary configuration of a prime-power counterexample, and the reduction to **CD.Narrow** for the general problem. |
| [Factors](Factors.lean) | The measure comparison for abelian factors of a set product. Equal-order factors have equal central intersections when the whole group maximizes. |
| [QRecognition](QRecognition.lean) | Explicit equivalence to the quaternion group from two order-four cyclic factors with product of generators of order four in a group of order eight. |
| [SmallFactors](SmallFactors.lean) | The class-two power identity and the prime-square case of Lemma 3.4, even without internal maximality in this case. |
| [SetProduct](SetProduct.lean) | Every element of the join of two maximizers is an actual product of elements of the factors. |
| [PrimeCube](PrimeCube.lean) | For every prime $p$, a group of order $p^3$ violating the bound is quaternion of order eight. |
| [FourthFree](FourthFree.lean) | Question 1 for every nilpotent group with fourth-power-free order, separating $Q_8$, and a sharper global reduction. |
| [CyclicIndex](CyclicIndex.lean) | Question 1 for all groups of order $p^a$ with $a\ge4$ and a cyclic subgroup of index $p$. This proof cancels powers in a group of central index $p^2$. |
| [PrimeFourth](PrimeFourth.lean) | Question 1 for all groups of order $p^4$. A maximizing subgroup of order $p^3$ cannot have measure $p^5$. |
| [ZBound](ZBound.lean) | Every finite group with cyclic Sylow subgroups has one maximizer, subgroups of every divisor order, and satisfies the divisor bound. The squarefree corollary is explicit. |
| [ZGap](ZGap.lean) | In this class, repeated orders of Sylow subgroups and their normalizers force excess at least two for a noncyclic group. Transfer excludes a self-normalizing Sylow 3-subgroup of index four. |
| [ZSharp](ZSharp.lean) | A cyclic Sylow 2-subgroup of index three with three conjugates gives exactly two repetitions in the Z-group case. |
| [ZClass](ZClass.lean) | Among noncyclic Z-groups the excess is at most three exactly at orders $3\cdot 2^a$, $a\ge1$, and equals two there. The conclusion is numerical, with no isomorphism certificate for the presentation. |
| [FifthFree](FifthFree.lean) | Question 1 for nilpotent groups of fifth-power-free order except the computed $Q_8$ exception, with a new residual condition for the unrestricted theorem. |
| [SquareMax](SquareMax.lean) | For any prime power, Question 1 holds outside $Q_8$ if every cyclic maximizer has order at most $p^2$. This includes every group of exponent dividing $p^2$ with the same exception. |
| [PowerRange](PowerRange.lean) | Nilpotent extension with a separate choice of size or exponent condition at each prime. In the residual prime-power case a cyclic maximizer of order at least $p^3$ must exist. |
| [FourthLevel](FourthLevel.lean) | A maximizing subgroup with cyclic Sylow subgroups is cyclic in any ambient group. The fourth-level Z-group Sylow alternatives are proved. Two numerical lemmas derive the growth estimates from the explicit counting hypotheses, without verifying the hypotheses in general. |

## Higher powers and quotient weights

The [higher-power argument](LongFactors.lean) proves Question 1 for every finite group of nilpotency class at most two outside $Q_8$. In a putative prime-power counterexample let $X=\langle x\rangle$ be a largest cyclic maximizer, of order $p^e$. The square-maximizer result allows $e\ge3$. Choose a minimum-order crossing element $u$ of order $p^{d+1}$. Both cyclic subgroups contain the ambient center of order $p^z$, with $1\le z\le d<e$.

**CD.long_cancel** needs only that the commutator of this pair is central. It matches the inverse of the top nontrivial power of $u$ with a suitable power of $x$. The binomial coefficient $\binom{p^d}2$ is divisible by $p^{d-1}$, so a commutator in the center is killed if $z<d$. When $z=d$, the element $u^p$ is central and the commutator has order dividing $p$. For $d=1$ the cancelling multiplier must be chosen in $X^p$. This is possible since $e\ge3$. The resulting shorter crossing contradicts minimality. **CD.prime_central_commutators** and **CD.nilpotent_central_commutators** apply this to all primes and coprime products. **CD.higher_residual_question_one** also derives nilpotence from the central-commutator hypothesis in its reduction.

[Weights.lean](Weights.lean) treats an arbitrary quotient order $h$ and kernel order $t$, with no coprimality restriction. Write $c(t,j)$ for the largest divisor of $t$ prime to $j$. For $d\mid th$ put $g=\gcd(d,t)$, $j=d/g$, $u=c(g,j)$. Then $j\mid h$, $u\mid t$, $\gcd(u,j)=1$ and $d=j(t/c(t,j))u$. This covers every divisor of $th$ by the coprime pairs used in the weight sum. The argument counts actual cyclic subgroups, including the identity with weight $\tau(t)$.

The generic inequality **CD.quotient_weights** assumes the [Jafari–Madadi count](https://www.kci.go.kr/kciportal/landing/article.kci?arti_id=ART002285003) for the quotient, explicitly printed as **CD.Enough**. **CD.strict_weights** also assumes strictness for the full cyclic count. [NilWeights.lean](NilWeights.lean) discharges both conditions for every nilpotent quotient by prime-power chains and coprime products. Thus **CD.nilpotent_quotient_weights** is unconditional for a normal kernel and a nilpotent quotient, even when the ambient group is nonnilpotent. It includes the strict inequality for a noncyclic quotient.

## Actual lifts and arbitrary quotients

The [proof guide](Counting.md) gives the mathematical argument and links each step to the Lean source. The December 31 replay at this stage covered **48 proof modules plus the audit, 6,562 lines**. All 153 dependency reports used only standard Lean axioms.

| Module | What Lean checks |
| --- | --- |
| [HallPart](HallPart.lean) | Construction of a normal Hall subgroup of a nilpotent normal kernel with order the largest divisor coprime to a given integer. |
| [Lifts](Lifts.lean) | For any finite quotient with nilpotent kernel, the weighted number of distinct cyclic lifts of each cyclic image, also with an arbitrary coprimality restriction. |
| [Soluble](Soluble.lean) | Lower bounds for all selected cyclic counts by induction on solvable groups. Question 1 follows when at most one cyclic subgroup maximizes. |
| [HallBound](HallBound.lean) | The actual outside count for solvable quotients, transfer of the bound from a self-centralizing normal nilpotent Hall maximizer with solvable quotient, and the class-two theorem with no nilpotence instance required. |
| [StrictCount](StrictCount.lean) | The Richards strict cyclic count for every noncyclic solvable group and the strict outside count for noncyclic solvable quotients. |
| [Orbit](Orbit.lean) | Strictness for cyclic quotients of nonnilpotent groups, the combined strict outside theorem, the Hall transfer with strictness, and an intermediate residual equivalence. |
| [Roots](Roots.lean) | Frobenius's divisibility theorem for roots of unity in every finite group, by induction on centralizers. |
| [Average](Average.lean) | Menon's identity and the Jafari–Madadi cyclic subgroup count at every divisor by averaging over units. |
| [Universal](Universal.lean) | Richards' strict inequality, the strict outside count with arbitrary quotient and Question 1 for every finite group with at most two cyclic maximizers. |
| [CenterTransfer](CenterTransfer.lean) | The center index obstruction, the transfer theorem for arbitrary quotients and an intermediate reduction. |
| [Envelope](Envelope.lean) | Subnormality by successive normal steps, relative index divisibility, closure under joins and the largest nilpotent maximizer. |
| [SmallCenter](SmallCenter.lean) | An extra noncyclic omission, the quaternion kernel case and the earlier two-case reduction. |

**CD.universal_crossings** proves $c(G,N)\ge\tau(|G|)-\tau(|N|)$ for every finite group $G$ and nilpotent normal subgroup $N$. Here $c(G,N)$ counts cyclic subgroups not contained in $N$. The inequality is strict if $G$ is nonnilpotent or $G/N$ is noncyclic. This removes the solvability restriction of **CD.strict_crossings**. The proof for a cyclic quotient uses the action of a moving $p$-element on a normal Hall subgroup.

**CD.general_step** gives the divisor bound for nonnilpotent $G$ if all cyclic maximizers lie in $N$ and the number of ambient omissions inside $N$ is at least $\tau(|N|)-2$. **CD.center_transfer** instead assumes that $N$ maximizes, contains all cyclic maximizers, satisfies the divisor bound, and has center of order coprime to $[G:N]$. Then $G$ satisfies the bound, strictly for nonnilpotent $G$. The [proof guide](Counting.md) details the difference between counting crossings and counting actual omissions.

## Closing the two cases

The earlier equivalence **CD.two_cases_question_one** retained both a prime-power obstruction and a possible loss of center inside a nilpotent maximizer. The proof below discharges the underlying cases directly. No residual condition is an input to **CD.divisor_bound_iff**.

| Module | What Lean checks |
| --- | --- |
| [TransferStep](TransferStep.lean) | Computes transfer for a cyclic factor with a cyclic transversal. Compares the transfers on two twists and forces the intersection to have order two. |
| [BinaryDescent](BinaryDescent.lean) | Descends through index-two subgroups and bounds the order of the normal subgroup generated by powers. |
| [BinaryEnd](BinaryEnd.lean) | Rules out three distinct order-four subgroups obtained by taking these powers, using the upper central series. |
| [PrimeComplete](PrimeComplete.lean) | Derives all required set products at a deficient step. Proves Question 1 for prime powers and all nilpotent groups, isolating $Q_8$. |
| [MixedWitness](MixedWitness.lean) | Produces a prime $p$ and a noncyclic index-$p$ extension of the Sylow $p$-subgroup of the kernel when a maximizer misses part of its center. |
| [ExtensionCount](ExtensionCount.lean) | Counts subgroups in an ambient Sylow subgroup, including an extra cyclic subgroup when the intersection is noncentral. |
| [Slice](Slice.lean) | Bounds the span of maximizing levels of a cyclic chain for each fixed coprime factor. Adds its omissions to the previous count. |
| [ExtraLifts](ExtraLifts.lean) | Lifts the selected subgroups by coprime products and conjugation. Recovers the input subgroup and proves disjointness. |
| [Assembly](Assembly.lean) | Reserves the weights of two quotient images and combines the internal and external counts without duplication. |
| [Unrestricted](Unrestricted.lean) | Proves the stronger bound $\delta(G)\ge\tau(\lvert G\rvert)$ in the center-loss case and completes the theorem for every finite group in any universe. |
| [Literal](Literal.lean) | Checks the exact divisor and cyclic comparison statements with the counts expanded. |

## Scope and history

The earlier reductions remain available for inspection. The 33-module release had 3,767 lines including the audit. The 36-module release had 4,274. The [counting guide](Counting.md) explains the later 48-module reduction. The [order-32 example](../factor-audit.md) and [center-loss examples](../center-loss.pdf) explain why weaker arguments failed.

**CD.nilpotent_of_local** still assumes **CD.LocalGap G** for the stronger equality classification. It asks for at least $a+1$ omissions in certain nonabelian groups of order $p^a$ outside $Q_8$. Question 1 requires only $a$. A natural next formal target is this extra unit. The complete excess classification, sharp nonnilpotent bounds, [noncyclic minima](../minimum.pdf) and fixed-deficit corollary are separate manuscript results. Independent review and priority assessment remain open.

## Reproduction

From this directory with elan and access to Mathlib's dependency and build caches, run

~~~sh
lake update
lake exe cache get
lake env bash replay.sh
~~~

The replay script compiles the modules into a fresh temporary directory, runs the kernel with trust level zero and treats warnings as errors. It compares both dependency reports to the checked-in files. The recorded run used the specified Lean binary and Mathlib release with the matching dependency sources and cached build products on LEAN_PATH. It ran this same script directly. The external Lake download step is provided for a clean installation.
