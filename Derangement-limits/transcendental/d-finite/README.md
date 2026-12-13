# Three variables suffice for the derangement diagonal

**[Minimal equation for $D_0$](equation/README.md).** The derangement series has minimal homogeneous differential order 11. The explicit operator has shift span 725; a separate dimension argument proves existence of a polynomial recurrence with span at most 145.

**[Quadratic fixed-$k$ classification](quadratic/README.md).** For every $k\ge4$, $D_k$ is explicitly algebraic of exact degree two, irrational, of minimal homogeneous differential order two and of minimal rational-diagonal dimension two. A compact equation for $D_0$ remains open.

**12 December 2026 · AI-assisted proof proposal · External review and priority confirmation pending**

[Five-page proof](proof.pdf) · [Editable source](proof.tex) · [Transition tables](automata.txt) · [Exact verifier](check.py) · [Adversarial tests](adversarial.py)

**Yes.** The derangement generating function in the [five-cell class](../README.md) satisfies a nonzero linear differential equation with polynomial coefficients. It is also transcendental. Three is the smallest number of variables in a rational function whose complete diagonal gives this series.

Write $D_k(z)$ for the ordinary generating function of members with exactly $k$ fixed points.

| Number of fixed points | Type of $D_k$ | Number of rational diagonal variables |
|---|---|---|
| 0, 1, 2 or 3 | Transcendental and D-finite | Exactly three |
| Any fixed $k\ge4$ | Algebraic | At most two |

The joint series $F(z,s)=\sum_{k\ge0} D_k(z)s^k$ is a three-variable rational diagonal with parameter $s$. The same upper bounds hold for every permutation subclass of this class. The lower bounds use the [previous limiting distribution](../proof.pdf) for the whole class.

## Why the number of variables drops

Cut both positions and values into three consecutive intervals. The three cells in the middle row decrease. The cells above and below the center increase. The four corners are empty. Use the lexicographically largest left, right, bottom and top sizes to select one word per permutation.

A bottom point is fixed precisely in the initial bottom run of the middle-column projection when the left cell is empty. The top test is reversed. These tests can assign $s$ to every fixed point in the increasing cells using only finite memory. Each decreasing cell has at most one fixed point. Mark any subset of those cells and charge $s-1$ for each mark. A length-$n$ path puts exponent $n+$ position $-$ value on a variable for each mark. Equality of all these exponents to $n$ enforces the fixed-point conditions simultaneously.

For right and center marks in word order, the difference of their two displacements has a special form. It counts right letters before the pair plus middle-column letters after the pair, minus middle-row letters between the marks. Matching the outside and inside counts with the product of two finite transition matrices removes one diagonal variable. Center and left work in reverse. The only terms still needing three variables involve **both** horizontal arms. They have no vertical fixed points and hence contribute only up to degree three in $s$.

The limiting distribution detects transcendence in all four low degrees. The coefficient of $q=1/4+\arcsin(1/3)/(2\pi)$ there is respectively $3,-5,1,1$ divided by 100. The earlier proof establishes that $q$ is transcendental. An algebraic generating function could not have the corresponding finite transcendental Abel limit after multiplication by $1-4z$.

## Reproduce the checks

Run from this folder with Python 3.10 or later, standard library only, assertions enabled.

~~~sh
python3 -B check.py --tables | diff -u automata.txt -
python3 -B check.py | diff -u certificate.txt -
python3 -B adversarial.py | diff -u adversarial.txt -
pdflatex proof.tex
pdflatex proof.tex
~~~

- [The verifier](check.py) regenerates the 2,622-state canonical automaton from pair comparisons. After minimizing and removing the dead state there are 57 states. [The tables](automata.txt) also give the 59-state restriction with no fixed vertical points and the 102-state version that marks all of them. State 0 is initial, the second column specifies acceptance, and $-1$ rejects.
- The function `edges` supplies the phase transitions, rank increments and $s$-degrees of the eight matrices in equation (1). All entries of the [fixed-point census](certificate.txt) agree through length 13 with the [independent avoidance program](../avoid.cpp) and its [transcript](../avoidance.txt). The local [reference copy](reference.txt) permits a standalone replay. At length 16 the transfer gives **1,100,236,721 derangements** among **2,053,721,620 permutations**.
- [Adversarial tests](adversarial.py) decode all 29,124 griddings through length 7 by literal sorting. They compare canonical words with direct maximization of the cut tuple, test 270,648 decorations, verify 126,216 rank differences and check 60,780 marked pairs. The script reconstructs the matched counts of equation (3) through length 9 by concatenating paths using independently computed rank contributions. This second calculation shares the base automaton. [Expected output](adversarial.txt) includes five concrete counterexamples to shortcuts. For example, the canonical word `RRbbb` has three fixed points despite starting with a right letter. Reading the full word for the endpoint test would miss them. The word `RCL` has all three marked points fixed, so omitting the triple term also fails.

These finite computations test the implementation. The diagonal construction proves the unbounded assertion.

## Sources and scope

[Vincent Vatter, p. 18](https://dmtcs.episciences.org/en/articles/17543/download#page=18) asks which infinite classes have convergent derangement proportions and then which limits occur. The D-finiteness question addressed here was posed in [the preceding project manuscript](../proof.pdf), after its transcendental limit calculation. The general convergence problem remains open here.

The proof uses [Lipshitz's diagonal theorem](https://doi.org/10.1016/0021-8693(88)90166-4), [Pólya's bivariate result](https://doi.org/10.5169/seals-515729), and the [finite-alphabet form of Higman's theorem](https://doi.org/10.1112/plms/s3-2.1.326) as used in [Albert et al., Section 5](https://arxiv.org/abs/1108.6319). These are established results. The new arguments concern the rank calculations, matching of the two counts, and resulting classification for this class. A targeted literature search found no earlier proof of this particular classification. No priority claim is made.

The proof provides a constructive rational diagonal. A compact differential equation or recurrence for $D_0$ remains to be found. Another concrete next question is whether $D_4$ is rational or genuinely algebraic of higher degree.
