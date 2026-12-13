# The fifth and sixth positive terms of greedy $B_h$-sets

**[Ninth term complete at every order](ninth/finite/README.md).** The degree-eight tail and finite classification determine every value. Decreases are five arithmetic progressions plus 433 explicit orders; the sign rule starts sharply at 19,709. Two collision copies always suffice in the skipped gap.

**[Ninth term](ninth/README.md).** Its degree-eight quasipolynomial begins sharply at $h=23{,}324$, has least period $54{,}000$, and decreases in five residue classes modulo 30. The first decrease is $111\to112$. Orders 113 through 23,322 remain to classify.

**[Complete eighth-term theorem](eighth/cutoff/README.md).** The all-orders package gives every value and every decrease. The eventual formula is admissible from 146, its signs begin at 3,209, and its values begin at 4,124; all three cutoffs are sharp. The sixteen decrease progressions are explicit.

**[Eventual eighth-term theorem](eighth/tail/README.md).** From $h=15{,}000$, $\gamma_8(h)$ is a degree-seven quasipolynomial of least period 600. Its step signs have least period 300 and decreases have density $61/300$. The corrected package includes all 600 formulas, exact gap coverage and an independent carry audit.

**[Eighth-term first decrease](eighth/README.md).** Exact generation gives $\gamma_8(94)=1{,}784{,}452{,}381{,}502>1{,}783{,}862{,}477{,}264=\gamma_8(95)$, the first nonincrease among all 658 comparisons for indices two through eight and orders through 95. The package includes two exact generators, 68 necessary two-copy obstruction certificates and a separate hostile audit.

**[Seventh-term monotonicity disproof](seventh/README.md).** The first decrease occurs at $245\to246$; the manuscript classifies every later decrease.


**[Sixth-term theorem](sixth/README.md).** The [formula](sixth/proof.pdf) has 30 quintic pieces, least period 30 and sharp threshold 11. It answers the remaining threshold question in Nathanson 16. The [one-class disproof](sixth/threshold.md) can be verified separately from the two full formulas.

## Fifth term and all fixed indices

[Four-page proof](proof.pdf) · [LaTeX](proof.tex) · [Exact checker](checker.py) · [Second implementation](audit.py)

**12 December 2026. AI-assisted proof proposal for external review.** We propose a complete proof of [Kevin O'Bryant's Conjecture 4.1](https://arxiv.org/pdf/2312.10910v3#page=6), including the exception at $h=4$. The [published version](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=6) numbers this Conjecture 9. We also prove the eventual quasipolynomial assertion for every fixed index in [§7](https://arxiv.org/pdf/2312.10910v3#page=12).

A $B_h$-set has different sums for different multisets of $h$ members. Begin with zero and at each step adjoin the least larger integer preserving this property. Write $\gamma_k(h)$ for the $k$th positive term.

## Results

- **Exact answer for [OEIS A369818](https://oeis.org/A369818).** For $r=h\bmod 6$ the formula is $6\gamma_5(h)=2h^4+A_rh^3+B_rh^2+C_rh+D_r$ with the following coefficients, except $\gamma_5(4)=153$.

| $r$ | $A_r$ | $B_r$ | $C_r$ | $D_r$ |
|---:|---:|---:|---:|---:|
| 0 | 5 | 8 | 7 | 6 |
| 1 | 5 | 7 | 7 | 9 |
| 2 | 4 | 10 | 6 | 4 |
| 3 | 7 | 5 | 9 | 3 |
| 4 | 6 | 6 | 8 | 8 |
| 5 | 6 | 6 | 8 | 6 |

- **All fixed indices.** For each $k\ge1$, there is a period such that on each residue class $\gamma_k(h)$ eventually agrees with a polynomial of degree exactly $k-1$. An identity on every positive argument already fails at $k=5$ since the tail polynomial would give $172$ at $h=4$. Nathanson's Problem 16 asks about $h\ge5$. The exception at four falls outside that range. The [sixth term at ten](sixth/threshold.md) rules out a threshold of five.
- **Ehrhart interpretation.** Neither $\gamma_4$ nor $\gamma_5$ agrees even eventually with the lattice-point count of the positive integer dilates of a rational convex polytope. This addresses the standard polytope interpretation of [O'Bryant's §7 question](https://arxiv.org/pdf/2312.10910v3#page=12). More general regions are outside the claim.

## Argument and prior work

[Nathanson's Problem 16](https://arxiv.org/pdf/2310.18277#page=12) asks for the fifth term and for quasipolynomiality. [Nathanson and O'Bryant](https://arxiv.org/abs/2311.14021) give the first four positive terms. [O'Bryant](https://arxiv.org/abs/2312.10910v3) states the signed collision criterion, the fifth-term conjecture and bounds. The formula and the initial data are his. We use coordinates in the four preceding terms. Eleven ways of carrying between those coordinates suffice to give a collision for every intermediate integer. At the proposed next term we bound all possible carries and exclude them.

For the general theorem, counting multisets gives a lower bound of $h^{k-1}/k!$ on an admissible term. The elementary greedy upper bound on the previous term then bounds the number of uncancelled copies of the candidate in any collision by $2k!$. This turns the inductive decision problem into linear integer arithmetic with a single parameter. [Bogart, Goodrick and Woods, Corollary 1.16](https://arxiv.org/pdf/1608.08520#page=6) supplies the eventual polynomial behavior on progressions. This proof and the Ehrhart argument for the fourth term are independent of the computer check.

## Checks

Run the following in this directory using Python 3.10 or later. The main proof needs only the standard library. The optional audit requires a system installation of Z3 that Python can locate as a shared library.

~~~sh
python3 checker.py | diff -u verification.txt -
python3 audit.py | diff -u audit.txt -
~~~

[Main output](verification.txt) · [Audit output](audit.txt)

The main checker enumerates $h=1,\ldots,5$ directly, verifies the polynomial identities by interpolation, and treats the six infinite families $h=6n+r$ with $n\ge1$ symbolically. It certifies every required empty region by integer inequalities. The elimination procedure may fail to prove impossibility in general. Every required exclusion succeeds here.

A separate implementation reconstructs the digits by interpolation and checks all twelve formulas in Z3. It uses positive and negative parts directly and includes every leading digit. The mathematical reduction and the carry lists are shared. This is an implementation cross-check. No formal proof-assistant verification or priority is claimed.

**Next question.** Can the strict increase exhibited by the [sixth term](sixth/README.md) be proved for the seventh, or for every fixed index greater than one?
