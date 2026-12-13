# A transcendental derangement limit in a rational permutation class

**[The derangement series is D-finite](d-finite/README.md).** It is the complete diagonal of a rational function in three variables, and three variables are necessary. Fixed-point strata zero through three are transcendental D-finite; every fixed stratum from four onward is algebraic.

**12 December 2026 · AI-assisted proof proposal · external review and priority confirmation pending**

[Eight-page manuscript](proof.pdf) · [LaTeX source](proof.tex) · [The 92 forbidden patterns](basis.txt)

**Yes.** A proper finitely based class with a rational ordinary generating function can have a transcendental limiting derangement proportion. For the class below the limit is

$$
\frac{243}{400}+\frac{3\arcsin(1/3)}{200\pi}=0.60912260171954\ldots.
$$

The generating function counting only its derangements is transcendental over $\mathbb Q(z)$. The manuscript also gives the limiting distribution of the number of fixed points.

## The class

Split positions and values each into three consecutive intervals, allowing empty intervals. A permutation belongs if some such pair of splits gives the following five cells, where each direction describes the values as positions increase.

| Values | Left | Middle | Right |
|---|---|---|---|
| High | Empty | Increasing | Empty |
| Middle | Decreasing | Decreasing | Decreasing |
| Low | Empty | Increasing | Empty |

The class has size asymptotic to $16\cdot4^n/27$. The all-permutation series has denominator
$(1-z)^3(1-2z)(1-3z)(1-4z)(1-3z+z^2)(1-4z+2z^2)$ and numerator listed in Section 6.

## Why an angle appears

Write $l,r,b,t$ for the left, right, bottom and top cell sizes. A fixed point can occur in the left and right arms only if $l-b$ and $r-t$ respectively are positive. These signs are correlated. The two normalized differences approach a bivariate normal law of correlation $1/3$. Its positive quadrant has probability $1/4+\arcsin(1/3)/(2\pi)$.

For each available arm the limiting chance of a fixed point is $1/5$, and for the center it is $1/4$. The proof exposes the random words only up to a short distance before each potential hit. The remaining draws couple to independent geometric waiting times. A separate end-of-word test selects one gridding per permutation. In particular, treating the two signs as independent or treating every gridding as a distinct permutation would need correction. The arithmetic uses [Gelfond–Schneider, Niven Theorem 10.1](https://doi.org/10.5948/9781614440116.011).

## Reproduce the checks

Run from this directory with Python 3.10 or later, then C++17 with assertions enabled.

```sh
python3 check.py > replay.txt
diff -u certificate.txt replay.txt
c++ -std=c++17 -O3 -Wall -Wextra avoid.cpp -o /tmp/check-x-avoidance
/tmp/check-x-avoidance > census.txt
diff -u avoidance.txt census.txt
```

- [Exact verifier](check.py) and [expected output](certificate.txt). All 2,622 states of the canonical automaton satisfy the transfer identity at degree 14, proving the whole rational function. A second automaton has 681 reachable states and at most 16 strict moves. All candidate minimal exclusions are exhausted, giving exactly 92 of length six.
- [Independent C++ census](avoid.cpp) and [fixed-point distributions](avoidance.txt). Every permutation through length eight is tested against all cuts, including checks on the hit equations and vertical cut tests. A separate extension recursion enumerates all 27,741,772 avoiders at length 13, including 14,199,502 derangements. The observed ratio there is only about 0.512. The finite census cannot justify extrapolating the limit.
- Build the PDF by running `pdflatex proof.tex` twice. The limit, rationality and existence of a finite basis have mathematical proofs independent of execution. The exact rational fraction and specific basis list use the finite certificates.

## Scope and prior work

[Vatter, p. 18, after Question 4.3](https://dmtcs.episciences.org/en/articles/17543/download#page=18) asks which limiting proportions occur. The [earlier unrestricted construction](../README.md) allows infinite bases and treats every real target. The finite-basis rational-series restriction considered here comes from this project's research queue. It is a narrower question than characterizing convergence in Vatter's Question 4.3.

[Albert, Atkinson, Bouvel, Ruškuc and Vatter](https://arxiv.org/abs/1108.6319) developed general language and basis methods for geometric grids. [Alshammari and Bevan, Section 4](https://dmtcs.episciences.org/articles/15958/download) established asymptotic enumeration results for one-corner grids including X shapes. We give the specialization directly because control of the canonical event relative to the three fixed-point tests matters. A targeted search found no previous proof of this specific transcendental limit. No priority claim is made. The next question is whether the derangement series is D-finite.
