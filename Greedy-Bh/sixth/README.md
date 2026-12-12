# The sixth positive term of the greedy $B_h$-set

[Four-page proof](proof.pdf) · [LaTeX](proof.tex) · [Coefficient table and check output](verification.txt) · [Fifth-term theorem](../README.md)

**12 December 2026. AI-assisted proof proposal for external review.** Starting with zero, repeatedly adjoin the least larger integer that keeps distinct multisets of size $h$ from having the same sum. Write $\gamma_k(h)$ for the $k$th positive term. In [§4 of *Bounds for Greedy* $B_h$-*sets*](https://arxiv.org/pdf/2312.10910#page=6), Kevin O'Bryant credits Paul Voutier with computing $\gamma_6$ for $1\le h\le33$ and reports that no formula had been guessed. This sequence is [OEIS A369819](https://oeis.org/A369819).

## The formula

For every $h\ge11$ and $r=h\bmod30$,

$$
90\gamma_6(h)=16h^5+A_rh^4+B_rh^3+C_rh^2+D_rh+E_r.
$$

[Page 1](proof.pdf) lists all thirty coefficient rows. The values for $1\le h\le10$ are

$$
6,\ 30,\ 124,\ 368,\ 926,\ 2214,\ 4181,\ 8043,\ 13818,\ 23614.
$$

The least eventual period is $30$. The exceptions to the formula among positive integers are exactly $1,3,4,5,7,9,10$. The sixth term increases strictly with $h$ at every step. The [seventh term](../seventh/README.md) answers [O'Bryant's §7](https://arxiv.org/pdf/2312.10910#page=12) negatively. Its first decrease occurs at $245\to246$.

The nonnegative coefficients O'Bryant noted in the lower-index formulas do not persist. At $h\equiv27\bmod30$ the numerator is $16h^5+53h^4-17h^3-57h^2-9h-18$.

## What happens at the threshold in Problem 16

[Nathanson's Problem 16](https://arxiv.org/pdf/2310.18277#page=12) asks for the fifth term and asks about quasipolynomiality for all $h\ge5$. The [preceding paper](../proof.pdf) gives the fifth term and proves eventual quasipolynomiality for each fixed index. With the literal starting point $h=5$, the sixth term gives a counterexample.

The residue-ten polynomial returns $23180$ at $h=10$. This value would cause two distinct ten-term sums to coincide,

$$
23180+9\cdot1=3\cdot111+616+5\cdot4448+0.
$$

If a quasipolynomial of any period $P$ worked from $h=5$ onward, its polynomial for the class of ten would agree with ours on all sufficiently large $10+30Pn$. The polynomials would therefore agree at ten, a contradiction.

### Standalone proof of the negative answer

The [single-progression certificate](threshold.md) proves just the needed identities on $h=10+30m$ directly from the first four positive terms. Its [Python checker](threshold.py) requires only the standard library and no digit tables. Run `python3 threshold.py` and compare the [three output lines](threshold.txt).

## Standard-library verification of all classes

The two programs below provide a replay of the whole proof with Python 3.10 or later, without an external solver. Keep the [fifth-term checker](../checker.py) in the parent directory. Run it once to verify the input formula for $X$.

~~~sh
python3 -B ../checker.py | diff -u ../verification.txt -
python3 -B cover.py | diff -u cover.txt -
python3 -B arithmetic.py | diff -u arithmetic.txt -
~~~

[Coverage](cover.py) · [Cell counts](cover.txt) · [Remaining checks](arithmetic.py) · [Output](arithmetic.txt)

The coverage program uses the same proposed digits and carries as the manuscript. Write $m=n+1$ so $m\ge1$. For each class it checks five domains, one for each possible first decrease in the digit list. When $q<Q$ it suffices to check $q=Q-1$ since $e\le0$ and reducing $q$ relaxes the positive budget while $q-e$ stays nonnegative. For each carry it subtracts the region satisfying the signed subset constraints. It first uses the conservative elimination in [the one-class proof](threshold.md). This can leave extra cells, for instance on $H=22$. For each such cell the algorithm includes $m\ge1$ and uses the fifth-term checker's integer elimination on all five variables, including $m$. All cells are certified empty. The five counts printed for each class are peak cell counts before final elimination.

The arithmetic program runs the finite-prefix, target, interpolation, period and monotonicity checks from [check.py](check.py) without calling its solver. It compares the coefficients with the recorded table. The target check covers $30\times10{,}125=303{,}750$ choices.

## Other implementations

Use Python 3.10 or later in this directory. The first two commands use the system Z3 and isl shared libraries respectively, accessed through ctypes. The third uses only the standard library.

~~~sh
python3 check.py | diff -u verification.txt -
python3 isl.py | diff -u isl.txt -
python3 target.py | diff -u target.txt -
~~~

- [Main check](check.py) and [output](verification.txt). Direct enumeration covers $1\le h\le21$. For $h=H+30n$, $22\le H\le51$, $n\ge0$, the [digit table](digits.txt) expresses the candidate in the preceding five terms. Z3 verifies that the [carry lists](carries.txt) supply collisions for every smaller candidate, using 21 rules for even orders and 36 for odd. For the proposed term, a bounded search eliminates all 10,125 possible carry choices per class by linear inequalities. The same program reconstructs the polynomial table and checks the least period and monotonicity.
- [Second lower bound](isl.py) and [output](isl.txt). This implementation derives the earlier digits by division from the preceding formulas. It subtracts integer sets defined by all 31 nonempty subset sums lying in $[1-h,h]$. Nothing remains on any class.
- [Second admissibility check](target.py) and [output](target.txt). This implementation avoids the carry bounds. For residual polynomial $R$, current weight $g$ and next smaller weight $w$, a possible signed coefficient $d$ satisfies $R-hw\le dg\le R+hw$. Subtract $sng$ to cancel the highest-degree term of $R$, checking integrality of $s$. Then $d-sn$ lies between the extreme ratios of corresponding Newton coefficients of $R-sng\pm hw$ to those of $g$. This follows from positivity of the denominator coefficients through its degree and nonnegativity of $\binom nj$ for $n\ge0$. Recurse on each integer in this range, intersecting the subset bounds as integer intervals in $n$. At weight one the remaining coefficient is forced, and no interval survives.

- [Prefix recomputation](prefix.cpp) and [output](prefix.txt). Starting with zero and one, this additional C++17 calculation recovers all of Voutier's 33 values. For each attainable signed sum it stores the maximum number of available copies of the next term under the negative budget. It then tests all multiples of each candidate against that number. Run `g++ -std=c++17 -O3 prefix.cpp -o /tmp/six-prefix` and `/tmp/six-prefix | diff -u prefix.txt -`.

The two solver checks use the same fifth-term result and proposed digits. Both lower bounds use the same carry lists. The standard-library replay provides an independent check of the solver step. We claim neither proof-assistant verification nor priority.
