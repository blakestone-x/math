# The tenth greedy term has least period 324,000

**13 December 2026 · Blake Stone math project · AI-assisted, computer-assisted proof proposal**

[Proof](proof.pdf) · [LaTeX](proof.tex) · [Calculator](tenth.py) · [Replay](replay.py) · [Exact sign and period checks](arithmetic.txt)

Start with zero. For each positive integer $h$, append the least larger integer preserving uniqueness of sums of $h$ members up to reordering. Repeated summands are allowed. Write $\gamma_k(h)$ for the $k$th positive term.

## Exact from order 23,324

The tenth term is a degree-nine quasipolynomial of **least period 324,000**. Its first valid order is **23,324**, the same as for the [ninth term](../../ninth/README.md). A one-copy collision at order 23,323 rules out every earlier onset, regardless of the proposed period.

The [formula](proof.pdf#page=3) uses five digit increments and nine linear inequalities per model. The complete computation has 57,000 progressions of step 36,000 or 162,000. For $S=\{1,5,11,15,21\}$ modulo 30 the coefficient of $h^9$ equals

$$
\begin{cases}
239289886507/88573500000000 & h\bmod 30\in S,\\
1075251541/379687500000 & h\bmod 30\notin S.
\end{cases}
$$

Every other coefficient has least period 324,000.

## All decreases from that order onwards

For $h\ge 23324$, the step from $h$ to $h+1$ decreases exactly on

* $0,4,10,14,20$ modulo 30, and
* $2394,2694,2844,5394,5694,8394,11394,24144,27144,29844,30144,32694,32844,33144,35694,35844$ modulo 36,000.

All other steps increase strictly. The least eventual sign period is **36,000** and the natural density of decreases is **188/1125**. The second line adds 16 classes where the leading coefficients tie. Their differences have degree eight.

## Collision multiplicity

For each integer strictly between $\gamma_9(h)$ and $\gamma_{10}(h)$, minimize the number of uncancelled copies needed in a collision. For every $h\ge23324$ the maximum of these minima equals **one on $S$ and two elsewhere**. A second family of digit vectors supplies a point escaping every one-copy collision on each of the other 25 classes modulo 30.

The [previous all-order bound](../README.md) is three. The earlier computation through order 171 found three-copy skips only at orders 5 and 21. Any later one must now occur among **23,152 orders from 172 to 23,323 inclusive**. The present result leaves this finite interval open.

## Why the proof works

For $w=(\gamma_1,\ldots,\gamma_9)$, the previous eight digit relations form an integer kernel basis $B$ of $w$. A collision using $m$ copies of $w\cdot d$ corresponds to a signed vector $md+Bz$ obeying two bounds. At the proposed limiting digits exactly nine one-copy shifts reach one of these bounds with equality. They determine a cone of inequalities. A positive last row of the scaled inverse gives an exact integer minimum by a small enumeration of slack vectors.

A direct attempt to use these nine rows in the canonical digits alone left unresolved boxes near a digit boundary. Adding a common kernel vector to the digits handles these boxes. The proof minimizes the **weighted value** over the cone, so the translated digits need not be canonical. A second issue is that avoiding a limiting collision alone gives no finite threshold. The exclusion proof bounds integer carries, enumerates every shift in enlarged budgets, and checks an affine inequality along each progression.

## Replay

Use Python 3.10 or later and a C++17 compiler. Run from this directory in a checkout containing the previous term files. The Python checks use the standard library. All transcripts are deterministic. Prior proofs through index nine and the earlier tenth-term prefix have separate replays.

~~~sh
python3 -B tenth.py 23324 23325 24144 24145 1000000000000
python3 -B replay.py --part boundary
python3 -B replay.py --jobs 4
tectonic proof.tex
~~~

The calculator accepts every order from 23,324. The full replay compares the following checks with the stored outputs.

| Mode | Source and transcript | What is verified |
|---|---|---|
| boundary | [Code](boundary.py) · [Output](boundary.txt) | Old prefix targets, both known three-copy skips, and the signed test from 23,322 through 23,333 |
| arithmetic | [Code](arithmetic.py) · [Output](arithmetic.txt) | 57,000 polynomial expansions, least periods and all 324,000 adjacent comparisons |
| exclusion | [Code](exclusion.py) · [Output](exclusion.txt) | Every target and all 22,500 one-copy witness classes |
| cover | [Inputs](emit.py) · [Checker](cover.cpp) · [Output](coverage.txt) | 28,664,791 real boxes across all five models, with 191,977 leaves using the contact inequalities |

The boundary test at 23,322 establishes only admissibility of the continued value. At 23,323 it rejects the continued value using the [actual ninth term](../../ninth/finite/README.md). Minimality from 23,324 follows from the uniform cover.

## Sources and next question

[Nathanson and O'Bryant](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3) gave the fourth term and raised the growth and monotonicity questions. [O'Bryant](https://doi.org/10.37236/12977), Lemma 4, equation (2), gives the collision criterion. This proof uses the [preceding project formulas](../../ninth/README.md) and adapts the [earlier box method](../proof.pdf#page=3). Formal verification, external specialist review and priority review remain pending.

**Next question.** Can one settle all 23,152 remaining orders, including whether another three-copy skip exists, by transferring the shared cover to finite batches and testing unresolved boxes at integer scale?
