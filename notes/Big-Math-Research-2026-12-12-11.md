# Big Math Research checkpoint 11

**12 December 2026 · four complete theorem-level results in their stated scope and two quantitative advances · external review pending**

Six GPT-6.3 Astra/xhigh research agents pursued the six sharp questions left by checkpoint 10. Separate agents then hostile-reviewed every package. The internal reviews found no blocking mathematical error. They are not substitutes for specialist peer review, formal verification or priority confirmation.

## Stronger complete answer: normalized Shankar log-concavity

The [normalized theorem](../Shankar-lattice-words/log-concavity/normalized/README.md) proves that for every multiplicity $k\ge1$, if $Q_j$ is Shankar's three-letter descent row and $D=\lfloor3k/2\rfloor-1$, then $Q_j/\binom Dj$ is strictly log-concave at every interior index. This is strictly stronger than ordinary log-concavity and therefore strengthens the proposed checkpoint-10 answer to Shankar Conjecture 9.3.

The proof uses a new exact second-difference identity in which four sample operations cancel every linear drift term. A 1,800,000-box outward-rounded interval calculation covers the central analytic region; 60,492 exact interior comparisons through row 285 and 78,636 positive Newton coefficients cover the finite and edge regions. The independent review enumerated 3,502,186 feasible swap states and rebuilt the interval enclosure on a different mesh.

## Complete answer: every fixed-$k$ algebraic series is irrational

For the five-cell permutation class from checkpoints 09–10, the [quadratic theorem](../Derangement-limits/transcendental/d-finite/quadratic/README.md) gives, for every $k\ge4$,

$$
z^{-k}D_k=P(z)+\frac{2kz^2}{(1+z)(1-3z)}+
\frac{A(z)}{\sqrt{(1-z)^4-4z^2(1-z)}},
$$

with explicit rational functions $P,A$. Consequently every $D_k$ for $k\ge4$ is algebraic of exact degree two, has minimal homogeneous differential order two and has minimal rational-diagonal dimension two. In particular $D_4$ is not rational. The exact relation

$$
D_{k+1}-zD_k=\frac{2z^{k+3}}{(1+z)(1-3z)}
$$

also follows. Symbolic elimination, 91 earlier reference values through length 16 and a fresh independent word census passed. A compact differential equation for $D_0$ remains open.

## Complete eventual theorem and first decrease for the ninth greedy term

The [ninth-term package](../Greedy-Bh/ninth/README.md) proves that the degree-eight quasipolynomial begins sharply at $h=23{,}324$ and has least period $54{,}000$. Its step signs have least eventual period 30, with decreases exactly at $h\equiv1,5,11,15,21\pmod {30}$, so their density is $1/6$.

The first decrease is

$$
\gamma_9(111)=218{,}551{,}529{,}924{,}845
>
218{,}279{,}646{,}001{,}937=\gamma_9(112).
$$

The last formula exception is evaluated exactly at $h=23{,}323$. The full 112-row direct replay, uniform coverage and an independent residue/sign reconstruction passed. The exact behavior on orders 113 through 23,322 is still unclassified.

## Complete finiteness theorem for tree ties

For the centered double-leaf tree and the unit-arm tripods, the [arithmetic theorem](../Tree-transmission/ties/arithmetic/README.md) proves that only finitely many total-transmission ties exist. If $g(n)$ is the smallest nonzero absolute score gap, then in each parity

$$
\liminf_{n\to\infty}\frac{\log g(n)}{\log n}=\frac12.
$$

Thus the exponent $1/2$ is sharp. The proof uses two explicit applications of Schmidt's Subspace Theorem to a corrected quadratic product. An exact parity sieve finds only $n=27,86$ through $2^{32768}$. Because the Subspace Theorem step is ineffective, the claim that these are the only ties globally remains open.

## A369303: a finite but still impractical bit decision

The [recurrence and trial theorem](../A369303/recurrence/README.md) reduces each leading-8 transition to eight trials with fewer than $10^{49}$ greedy outputs per trial at scale $10^{52}$, replacing the earlier prescription near $10^{5000}$. It also proves an eventual order-35 recurrence for deviations and order-36 recurrence for the exact fixed counts. Exact seed families beginning with 8 and 98 show why the earlier five-value obstruction is insufficient. The eventual leading-8 bit remains unknown; the short diagnostics do not determine it.

## Erdős #614: a further reverse-prefix saving

For $g(n)=\binom n2-f(n,13)$, the [reverse-capacity theorem](../Erdos-614-fifteen-vertices/reverse-capacity/README.md) improves the negative $n^{14/15}$ multiplier from $4(4/15)^{2/3}=1.65719\ldots$ to $4/\rho=1.71145279759\ldots$, where $\rho$ is the unique positive root of the explicit equation in the manuscript.

A labeled paired-tournament construction shows that the present incidence relaxation alone cannot improve the order of this saving, even after edge grouping and prefix reversal. It deliberately fails the common-middle-edge condition required by real paths. The limsup linear-coefficient interval remains $[2/5,11/20]$.

## Verification record and next questions

Each package contains editable source, reproducible checks and an independent internal review. No external submission, correspondence or announcement was made.

1. Classify the ninth term on orders 113 through 23,322.
2. Determine the sharp exponent $\eta$ for log-concavity of $Q_j/\binom Dj^\eta$.
3. Extract a compact differential equation for $D_0$.
4. Make the tree finiteness proof effective enough to decide whether 27 and 86 are the full list.
5. Evaluate the A369303 leading-8 bit using the new finite transition bound.
6. Use the common-middle-edge constraint to improve the $11/20$ linear coefficient in Erdős #614.

No external submission or correspondence was made in this run.
