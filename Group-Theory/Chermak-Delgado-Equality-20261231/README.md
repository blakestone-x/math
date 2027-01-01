# Equality in the Chermak–Delgado divisor bound

**Blake Stone · December 31, 2026 · AI-assisted research preprint**

**January 1, 2027 · [Five questions on the Chermak–Delgado deficit](submission/README.md).** The [submission manuscript](submission/five-questions.pdf) gives the unrestricted divisor bound and full nonabelian spectrum. [Lean proofs](formal/README.md) now cover all five answers, the fixed-prime criterion and nilpotent realization of the even values. Questions 4 and 5 use finite checks via Lean’s native compiler. [Axioms](formal/axioms.txt) · [Proof audit](formal/audit.md). The [supplement](submission/two-primes.md) proves that 2 and 3 form the unique least set of primes sufficient for every value. The earlier papers below retain their distinct classification results.

[Paper](manuscript.pdf) · [LaTeX](manuscript.tex) · [Adversarial review](audit.md) · [Lean status](lean/README.md) · [GAP check](screen.g) · [Computed counts](screen.txt)

For a finite group $G$ of order $n$, let $\delta(G)$ count individual subgroups outside the Chermak–Delgado lattice, and let $\tau(n)$ count positive divisors. Put $g(G)=\delta(G)-(\tau(n)-1)$.

**January 1, 2027 · Question 1 proved in Lean.** Every finite group $G$ satisfies $\delta(G)\ge\tau(|G|)-1$ if and only if $G\not\cong Q_8$. This isolates the only failure even at order eight. [Proof companion](unrestricted.pdf) · [LaTeX](unrestricted.tex) · [Lean theorem](lean/Unrestricted.lean) · [Direct statements](lean/Literal.lean) · [Reviewer guide](lean/Verification.md) · [Replay](lean/replay.txt).

**The paper classifies all finite groups through excess four.** Section 10 also gives the complete lists for exactly seven, eight and nine omissions. The proofs apply at arbitrarily large orders. They are research results pending independent review.

## Exact minimum for noncyclic nilpotent groups

[New paper](minimum.pdf) · [LaTeX](minimum.tex) · [Referee checklist and priority comparison](minimum-audit.md) · [Minimum test](minimum.txt) · [Partition test](packets.txt)

Theorem 1.1 gives the following proposed sharp result, with uniqueness up to isomorphism.

| Order | Minimum deficit | Minimizer |
| --- | --- | --- |
| $p^2$ | $p+2$ | $C_p^2$ |
| $8$ | $1$ | $Q_8$ |
| $p^a$ with $a\ge3$ and $p^a\ne8$ | $(a-2)(p+1)$ | $C_{p^{a-1}}\rtimes C_p$ with action by $1+p^{a-2}$ |

In the last row the minimum excess over the cyclic value is $p(a-2)-2$. Proposition 4.1 counts omitted cyclic groups by partitioning elements according to the subgroup they generate together with a fixed cyclic maximizer. This sharpens the earlier growth estimate below. The minimum test covers 59,390 records, including every group of order 256. The proof is independent of the finite tests and awaits external review.

**Theorem 7.1 extends this to every order divisible by a square.** A minimizing noncyclic nilpotent group has exactly one noncyclic Sylow subgroup. For each $p^a\parallel n$ with $a\ge2$, take the local winner above with deficit $D$ and total subgroup count $S$. Its score is

$$
D+\bigl(\tau(n/p^a)-1\bigr)S.
$$

Here $S=p+3$ at $a=2$, $S=6$ at order eight, and $S=(a-1)(p+1)+2$ otherwise. Minimize over these primes. For each winning prime, take the local group times the cyclic group of the remaining order. For example at $2^{15}5^2$, both $M(2,15)\times C_{25}$ and $C_{2^{15}}\times C_5^2$ have the minimum deficit 127. The [screened calculation](mixed-screen.g) and [full enumeration](mixed-minimum.g) agree on all 713 eligible groups through order 255. A [sieve of the formula](tie-search.py) gives the [first tie](tie-search.txt) at 614,400 and the example above as the only other tie through one million. These large-order conclusions depend on Theorem 7.1.

## Which groups tie the cyclic group?

**Exactly the cyclic groups and $Q_8\times C_q$ for odd primes $q$.** At order eight the cyclic deficit is three and the exceptional minimum is one, attained only by $Q_8$. At orders $8q$ with $q$ an odd prime the two minimizers are $C_{8q}$ and $Q_8\times C_q$. At every other order the cyclic group alone minimizes the deficit.

**Exactly one group has $g=1$.** It is $M_{27}$, the nonabelian group of order 27 and exponent nine. [Burrell, Cocke and McCulloch, Theorem 5.8](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf) already established its deficit of four. Theorem 1.1 excludes every other finite group from having $\delta(G)=\tau(|G|)$, even when the number of divisors grows without bound.

## All groups exactly two above the cyclic value

| Type | Groups |
| --- | --- |
| Prime power | $C_2^2$, the dihedral group $D_8$ of order eight, and $M_{16}=C_8\rtimes C_2$ with the fifth-power action |
| Nilpotent of mixed order | $Q_8\times C_{q^2}$ for any odd prime $q$ |
| Nonnilpotent | $C_3\rtimes C_{2^a}$ with inversion by a generator, for every $a\ge1$ |

## All groups exactly three above the cyclic value

Only $C_3^2$ and $M_{125}=C_{25}\rtimes C_5$ with action by sixth powers occur. Their deficits are five and six respectively. No group of mixed order has excess three. The excess-two version asked whether a nonabelian example existed. The group of order 125 already answers that question.

Theorem 1.3 proves $\delta(P)\ge a+4$ for a noncyclic group of order $p^a$ outside the five prime-power examples at excess two and three, $M_{27}$ and $Q_8$. The [classification through six omissions](https://doi.org/10.3934/era.2025256) already covers the individual small examples. The new exclusion applies even when $a+3$ is arbitrarily large.

The proof counts omissions according to the intersection with a cyclic subgroup. The [step lemma](../Chermak-Delgado-Divisor-Bound-20261231/manuscript.pdf) and Lemma 3.1 force tight conditions on the first two centralizers. The last binary case requires a third centralizer. The [proof audit](audit.md) details the boundary cases, including a separate argument for order 32.

The semidirect product classification uses the [nonnilpotent theorem](../Chermak-Delgado-Divisor-Bound-20261231/README.md). Theorem 6.2 proves a stronger bound for nonnilpotent groups with at least one noncyclic Sylow subgroup. There are at least $\tau(|G|)+2$ **nilpotent** omissions, and at least $\tau(|G|)+3$ if the whole group maximizes. Either way $g(G)\ge4$. The bound is sharp at $A_4$, where eight nilpotent subgroups and the group itself are omitted.

## All groups exactly four above the cyclic value

| Type | Groups |
| --- | --- |
| Prime power | $C_4\times C_2$, $M_{32}=C_{16}\rtimes C_2$ by ninth powers, $M_{81}=C_{27}\rtimes C_3$ by tenth powers |
| Mixed nilpotent | $C_2^2\times C_q$ for $q$ odd prime, and $Q_8\times C_m$ for $m$ odd with $\tau(m)=4$ |
| Nonnilpotent with a noncyclic Sylow subgroup | $A_4$ alone |
| Nonnilpotent with cyclic Sylow subgroups | $C_5\rtimes C_{2^a}$ and $(C_3\rtimes C_{2^a})\times C_r$ for $a\ge1$ and $r>3$ prime, with inversion by a generator |

The new argument for $A_4$ starts from the strengthened nilpotent count. Every proper nonnilpotent subgroup of a competing group must maximize. This implies that every subgroup whose Sylow subgroups are cyclic is itself cyclic. The proof then rules out the remaining possibilities for the largest nilpotent maximizer.

## Growth and fixed deficits

For a noncyclic $P$ of order $p^a$ other than $Q_8$, Theorem 8.1 gives

$$
g(P)\ge\begin{cases}
\lfloor a/2\rfloor & p=2,\\
(p-2)\lfloor a/2\rfloor+\mathbf 1_{2\mid a} & p>2.
\end{cases}
$$

Thus any fixed nonnegative excess $g$ allows only finitely many noncyclic prime-power groups. In particular $a\le 2g+1$ and $p\le g+2$. The modular groups of order $p^3$ for odd $p$ attain the odd bound. The bound need not be sharp at other orders.

Corollary 10.1 extends the [classification through six omissions](https://doi.org/10.3934/era.2025256) to nine, using [Liu and Qu](https://doi.org/10.15672/hujms.1936953) for the odd prime powers. For example, exactly two noncyclic groups have eight omissions, the modular groups of orders 81 and 343. The [audit](audit.md) distinguishes the earlier examples from the exclusions here.

The multiplicity equality $\delta(G)=\Omega(n)$ is now also classified. It holds for the trivial group and cyclic groups of prime-power order.

## An unbounded loss inside the largest nilpotent maximizer

[Short note](center-loss.pdf) · [Source](center-loss.tex) · [GAP](center-loss.g) · [Output](center-loss.txt)

For every prime $p$ and $r\ge1$ there is a solvable example with largest nilpotent maximizer $A=C_{p^{r+s}}$, where $s=1$ at odd primes and $s=2$ at two. On its own this cyclic group omits $r+s$ subgroups. Just $s$ of its subgroups are omitted by the ambient measure. Thus the sufficient internal inequality $\delta_G(A)\ge\tau(|A|)-2$ can fail by an arbitrarily large amount. The note computes all $2^{p^r}+2r$ maximizers, and counts enough involution subgroups outside $A$ to prove the global bound directly. The example rules out a shortcut in the formalization. The original divisor proof already counts additional outside subgroups.

## Lean verification

The [checked development](lean/README.md) proves the full cyclic minimum bound, including arbitrary nonnilpotent groups. The [proof companion](unrestricted.pdf) follows the formal proof. In the prime-power case, [transfer](lean/TransferStep.lean) and [descent](lean/BinaryDescent.lean) exclude the last higher-order cyclic obstruction. The [prime-power and nilpotent proofs](lean/PrimeComplete.lean) need no class or exponent bound.

For a nonnilpotent group the [outside count](lean/Counting.md) works for every finite quotient by a normal nilpotent subgroup. An ambient maximizer can miss part of the center of the [largest nilpotent maximizer](lean/Envelope.lean), as in this [group of order 216](kernel-examples.txt). [Combining the counts](lean/Assembly.lean) over two reserved images handles this loss and gives $\delta(G)\ge\tau(|G|)$ in that case.

The [factor audit](factor-audit.md) records 8,448 failures of a weakened cyclic-factor lemma among 183,888 generator pairs. The [order-32 witness](witness.g) fails one of the set-product hypotheses used for transfer. The [earlier modules](lean/README.md) retain the cyclic Sylow classification, the quaternion computation, the restriction theorem and other intermediate results.

## Evidence and limits

The [kernel replay](lean/replay.txt) checks 58 proof modules, [the audit](lean/Audit.lean) and the [two expanded statements](lean/Literal.lean). The [main report](lean/axioms.txt) records exact hypotheses and axiom dependencies. The [short report](lean/literal.txt) isolates the final conclusions and key lemmas. The sharper excess and noncyclic minimum classifications remain research preprints outside the full formal verification.

GAP checked all 7,012 isomorphism classes of orders 1 through 255. A lower bound from cyclic subgroups settled 6,391 cases. The remaining 621 were checked by enumerating every conjugacy class of subgroups with its multiplicity. A separate full enumeration through order 127 counted 118,763 individual subgroups in 1,268 groups. The [local count](growth.txt) tested 2,651 triples of a maximal cyclic overgroup and an index-$p$ step. The [additional order-343 run](screen-343.txt) covers the other noncyclic example with eight omissions. The paper uses no finite test as a premise. External refereeing remains outstanding.

~~~sh
set -e
latexmk -pdf -halt-on-error manuscript.tex
gap -q -A -b -T --quitonbreak screen.g > actual-screen.txt
diff -u screen.txt actual-screen.txt
gap -q -A -b -T --quitonbreak check.g > actual-full.txt
diff -u full-127.txt actual-full.txt
gap -q -A -b -T --quitonbreak growth.g > actual-growth.txt
diff -u growth.txt actual-growth.txt
gap -q -A -b -T --quitonbreak square-check.g
echo 'START:=343;; STOP:=343;; Read("screen.g");' | gap -q -A -b -T --quitonbreak > actual-343.txt
diff -u screen-343.txt actual-343.txt
~~~

The [audit](audit.md) explains the output columns, the failed test and its repair.
