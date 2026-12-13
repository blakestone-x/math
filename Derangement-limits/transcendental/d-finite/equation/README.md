# The five-cell derangement series has exact differential order 11

**13 December 2026 · AI-assisted proof proposal · External review and priority confirmation pending**

[Nine-page proof](proof.pdf) · [LaTeX source](proof.tex) · [Operator generator](equation.py) · [Exact derivation](derive.py)

The [earlier diagonal result](../README.md) proved that the derangement series $D_0$ of the [five-cell class](../../README.md) is transcendental and D-finite. **The shortest homogeneous linear differential equation over $\mathbb C(z)$ has order 11.** An equation over $\mathbb Q(z)$ attains this order. This answers the question left by the [quadratic fixed-point classification](../quadratic/README.md).

The compact equation is a determinant. Its first eleven columns are explicit rational functions, computed by a first-order matrix and one initial row. Only the last column involves $D_0$.

$$
\det\begin{pmatrix}
r_0&D_0\\
r_1&D_0'\\
\vdots&\vdots\\
r_{11}&D_0^{(11)}
\end{pmatrix}=0,\qquad r_{i+1}=r_i'+r_i M.
$$

[Sections 2, 5 and 6](proof.pdf#page=2) specify $r_0,M$ using the [coefficient table](coefficients.txt). The full integer expansion has maximum polynomial degree 727 and takes 1,325,086 bytes in the plain-text format below. Equation (2) on page one determines all coefficients from just nine seeds.

$$
d_0,\ldots,d_8=1,0,1,2,9,44,243,1308,6757.
$$

At step $k\ge0$ the coefficient of $d_{k+9}$ is $81039319408703648563200(k+7)(2k+9)\prod_{i=1}^9(k+i)$, so there is no exceptional step. For example, $d_{50}=438206310492068302942468915249$.

## How the order drops

Mark fixed points in the three decreasing cells and use successive differences of their displacements, with displacement defined as position minus value. In the two difficult cases, eliminating the extra variable of the triple yields the same three mixed quadratics as in the pair. Two of the resulting square-root terms are related by inversion. The third gives a single elliptic integral after substituting $w=x+2+1/x$.

The resulting expression has seven algebraic coordinates and five integrals. A constant identity between the integrals removes one coordinate. A nonsingular determinant shows that the first eleven derivatives starting with $D_0$ span all eleven remaining coordinates. To prove minimality, [Sections 7 and 8](proof.pdf#page=7) also establish independence of the functions themselves. The proof uses a logarithmic singularity, a rational Riccati obstruction and two exact rank-nine tests with bounds on all possible poles.

## Reproduce the proof and tests

Run in this folder with assertions enabled. Python 3.10 or later and [python-flint](https://pypi.org/project/python-flint/) 0.9.0 suffice for the exact proof. The direct count uses C++17 with unsigned 128-bit integers. The PDF was built with Tectonic.

~~~sh
python3 -m pip install python-flint==0.9.0
python3 -B derive.py | diff -u derive.txt -
python3 -B equation.py --expand > /tmp/d0-operator.txt 2> /tmp/d0-cert.txt
diff -u certificate.txt /tmp/d0-cert.txt
g++ -std=c++17 -O3 census.cpp -o /tmp/d0-census
/tmp/d0-census < ../automata.txt | diff -u census.txt -
python3 -B compare.py /tmp/d0-operator.txt | diff -u compare.txt -
tectonic proof.tex
~~~

1. [derive.py](derive.py) rebuilds the 59-state language using [the earlier verifier](../check.py) and checks the [transition tables](../automata.txt). It eliminates the eight transfers exactly. Every factor in [poles.txt](poles.txt) is checked by division and the remaining denominators are checked for missed small poles. The script proves all rational identities of formula (3). [Expected output](derive.txt)
2. [equation.py](equation.py) needs only [exact.py](exact.py) and [coefficients.txt](coefficients.txt) from this folder. It certifies the integral reductions and lower-order obstructions, expands the determinant, and rechecks all eleven polynomial identities. Without arguments it prints the [short certificate](certificate.txt). With `--expand` it writes twelve lines for $P_0$ through $P_{11}$, each a comma-separated list of integers, constant coefficient first. The certificate goes to standard error.
3. [census.cpp](census.cpp) uses the same base automaton but recomputes position and value comparisons and counts marked paths directly. Its [51 exact counts](census.txt) use neither symbolic elimination nor the equation.
4. [compare.py](compare.py) independently expands the algebraic part and elliptic integral of (3) through degree 1,024 using Newton iteration and central binomial moments. It matches the census and checks all 1,016 available recurrence equations, including the full polynomial tails. [Expected output](compare.txt)

The last two checks test implementation. The proof of the unbounded result uses the exact identities and the lower-order argument.

## Sources, limitations and next question

The project question grew out of [Vatter's Question 4.3](https://doi.org/10.46298/dmtcs.17543) on limiting derangement proportions. The general convergence question remains separate. The integral reduction uses the same principle of removing exact derivatives as [Bostan, Chen, Chyzak and Li](https://arxiv.org/abs/1301.5045). A targeted search found no prior equation for this particular series. No priority claim is made.

Direct expansion of the original displacement variables obscured the shared quadratics. The first derivative matrix also had a redundant period, so a full-rank calculation on that larger matrix alone would have given a wrong minimality claim.

**Next question.** What is the smallest shift span of an eventual polynomial recurrence for $d_n$? The explicit equation above gives span 725. A separate [dimension argument](span-bound.md), with [exact block reductions](span.py), proves that some polynomial recurrence has span at most 145 and coefficient degree at most 1,580. Neither bound is claimed minimal. Differential order and shift span are different optimization problems.
