# Minimum coefficient degree for every polynomial filter

**13 December 2026 · AI-assisted proof proposal · External review, formal verification and priority confirmation pending**

[Eight-page proof](proof.pdf) · [LaTeX](proof.tex) · [Degree calculator](degree.py) · [Linear exceptions](linear.py) · [Certificate](linear.txt) · [Independent checks](verify.txt)

For the five-cell derangement series $D_0(z)=\sum d_Nz^N$, the [unfiltered result](../../README.md) stays **span 70, degree 603**. The [filter theorem](../README.md) gives the minimum span for every nonzero $H\in\mathbb C[z]$. Here we determine the least coefficient degree at that span by a finite determinant and a univariate polynomial gcd. In residual degree one we also classify and count all exceptions.

## Exact formula

We consider eventual identities $\sum_{i=0}^s p_i(N)a_{N-i}=0$ for $a_N=[z^N]H(z)D_0(z)$, with $p_0p_s\ne0$. Minimize $s$ first, then $\max\deg p_i$.

Let $R$ be the [degree-43 rational-coordinate denominator](../blocks.py). Write $H=z^uDK$ with $D=\gcd(H,R)$ and $K(0)\ne0$. Put $f=\deg K$. The earlier [expansion](../expand.py) gives $q(t,z)=\sum_{j=0}^{27}q_j(t)z^j$ for the primitive shortest recurrence on $[z^N]R D_0$. Define $A(z)=[t^{603}]q(t,z)$ and

$$
\kappa=\sum_\alpha \operatorname{ord}_\alpha K\cdot\operatorname{ord}_\alpha A.
$$

Form $P_i=z^i q(t-i,z)$ for $0\le i\le f$. The $(f+1)\times f$ matrix $M$ has rows of coefficients of $P_i\bmod K$ in ascending powers of $z$. Delete row $i$ to get $M_{\widehat i}$ and take an empty determinant as 1. Compute

$$
W=\sum_{i=0}^f(-1)^iP_i\det M_{\widehat i},
\qquad
\delta=\deg\gcd_t\{[z^j]W:0\le j\le27+f\}-593f.
$$

The optimum pair is exactly

$$
\boxed{(s,m)=(70-\deg D,\ 603+10f-\kappa-\delta).}
$$

Here $\delta\ge0$. For each $f$ there is a nonempty Zariski open set of residual filters with $\kappa=\delta=0$. The full formula covers repeated roots and specializations, with no unknown rank or recurrence search. It gives a recurrence as well. Divide $W$ by $K$ in $z$, multiply by $R/D$, remove the common polynomial in $t$ and substitute $t=N-u$. The lag coefficients of that polynomial in $z$ act on $a_N,a_{N-1},\ldots$.

The proof uses the earlier indicial identities to compute the two extreme degrees even for repeated roots. A degree-593 common factor between adjacent lag rows contributes exactly $593f$ degrees to the gcd of their full maximal minors. After removing these factors, the rows are independent at every finite parameter. The extra cancellation $\delta$ measures a rank drop after reduction modulo $K$.

## All linear residual filters

For $K=z-\alpha$ with $\alpha\ne0$ the answer depends on the following disjoint cases.

| Location of $\alpha$ | Number of values | $\kappa$ | $\delta$ | Minimum degree |
|---|---:|---:|---:|---:|
| Simple root of $A$ | 15 | 1 | 0 | 612 |
| Double root of $A$ | 4 | 2 | 0 | 611 |
| Quadruple root of $A$ | 1 | 4 | 0 | 609 |
| Root of $E$ from equation (4) of the proof | 17,022 | 0 | 1 | 612 |
| All other nonzero values | Infinitely many | 0 | 0 | 613 |

The 17,022 roots of $E$ are distinct algebraic numbers outside the roots of $zAR$. **None is rational**, so rational filters of residual degree one need only the multiplicity test for $A$. A filter $H=z-\alpha$ with $\alpha$ a root of $R$ has residual degree zero. For instance $H=z+1$ gives $(69,603)$, while $H=R(z)(z+1)$ gives $(27,609)$.

The raw resultant $\operatorname{Res}_t(q(t,z),q(t-1,z))$ contains many forced zeros. Its nominal degree 32,562 loses 19 at infinity, 29 at zero, 15,418 from the adjacent-row factor and 74 at the symbol roots. The proof establishes these bounds before reducing modulo $1{,}000{,}000{,}009$. Exact interpolation and squarefreeness show that every degree is accounted for. The monic reduction of $E$ is reproducible as a single row of comma-separated residues in ascending powers, with a final LF and SHA-256
**a3a49f5ec21c4a2ee8c0b0c76c2ad5cefbdcbe63a6f17ab2bbd45c2dce1064db**.

## Filter changes

These are exact gcd certificates, including two damaged versions of the original filter. Every row in this table has $\delta=0$.

| Filter $H$ | $\deg D$ | $f$ | $\kappa$ | Span | Degree |
|---|---:|---:|---:|---:|---:|
| $1$ | 0 | 0 | 0 | 70 | 603 |
| $R$ | 43 | 0 | 0 | 27 | 603 |
| $R(z)(z+1)^3$ | 43 | 3 | 12 | 27 | 621 |
| $R^2$ | 43 | 43 | 22 | 27 | 1011 |
| $z^{43}R(1/z)$ | 18 | 25 | 0 | 52 | 853 |
| $R-288z^{43}$ | 0 | 42 | 0 | 70 | 1023 |
| $R+1$ | 0 | 43 | 0 | 70 | 1033 |

## Replay

Use Python 3.10 or later with assertions enabled and [python-flint 0.9.0](https://pypi.org/project/python-flint/0.9.0/). Run here. The 14,972,888-byte CSV is regenerated locally and checked on load.

~~~sh
python3 -m pip install python-flint==0.9.0
python3 -B ../expand.py --export /tmp/d0-filter.csv | diff -u ../expand.txt -
python3 -B linear.py /tmp/d0-filter.csv | diff -u linear.txt -
python3 -B verify.py /tmp/d0-filter.csv | diff -u verify.txt -
python3 -B degree.py /tmp/d0-filter.csv 1 1
python3 -B degree.py /tmp/d0-filter.csv 1 1 --times-R
python3 -B degree.py /tmp/d0-filter.csv -2 1 --exact
tectonic proof.tex
~~~

- [degree.py](degree.py) takes the integer coefficients of $H$ in increasing powers, after clearing any rational denominators. The option **--times-R** multiplies the input by $R$. Default arithmetic uses exact modular upper bounds where sharp and falls back to integer determinants when needed. The option **--exact** forces the latter, which can be expensive for large $f$. The theorem applies over $\mathbb C$. The numerical interface accepts integer coefficients.
- [linear.py](linear.py) proves the adjacent-row identities by exact polynomial divisions and checks the resultant certificate. It uses 32,563 nodes for the numerator and 15,419 for the auxiliary denominator. The modular transcript is [linear.txt](linear.txt).
- [verify.py](verify.py) checks all 20 distinct symbol roots over finite extensions, repeated roots, monomial shifts, fixed-seed reducible filters and damaged filters. It evaluates rational determinants independently of the polynomial elimination on 28 filters. All 84 residuals agree with the [moment expansion](../../../compare.py). The four large filters receive separate degree certificates. The [transcript](verify.txt) also records negative tests. Finite series tests check the implementation separately from the proof.

The argument assumes the [rational system](../../../proof.pdf), the [recurrence profile](../../proof.pdf) and Sections 2–5 of the [filter theorem](../proof.pdf), including its exact expansion and indicial table. Scripts import [evaluate.py](../evaluate.py), [expand.py](../expand.py) and [blocks.py](../blocks.py), with their dependencies [span70.py](../../span70.py), [frontier.py](../../frontier.py), [equation.py](../../../equation.py), [exact.py](../../../exact.py), [span.py](../../../span.py) and [coefficients.txt](../../../coefficients.txt).

## Limits and next question

The optimum concerns eventual relations. It does not determine all valid starting indices or forward solvability for arbitrary filters. The gcd in the general formula matters even for one extra linear factor. For residual degree at least two the formula decides any fixed exact input, but the geometry of the exceptional sets remains open here.

**Next question.** Which monic quadratic residual filters have $\delta>0$, and does any have rational coefficients?
