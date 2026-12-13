# The geometry of recurrence-degree defects

**13 December 2026 · AI-assisted proof proposal · External review, formal verification and priority confirmation pending**

[Twelve-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Exact certificates](certify.py) · [Transcript](certify.txt)

For the five-cell derangement series $D_0$, the [degree theorem](../README.md) gives the optimal span and coefficient degree of an eventual polynomial recurrence for $[z^N]H D_0$. With $H=z^uDK$, $D=\gcd(H,R)$, $K(0)\ne0$ and $f=\deg K$, this pair is

$$
(70-\deg D,\ 603+10f-\kappa-\delta).
$$

The symbol loss $\kappa$ pairs root multiplicities of $K$ with those of $A=[t^{603}]q(t,z)$. The **defect** $\delta$ is the extra saving. Normalize $K$ to be monic. Any such $K$ is realizable with $H=RK$.

## Results

For **every $f\ge2$**, the projective closure $C_f$ of the exceptional filters $\delta>0$ is one absolutely irreducible hypersurface over $\mathbb Q$ with

$$
\boxed{\deg C_f=16\,742+280f.}
$$

Its general point has $\delta=1$. For admissible filters having at most one root on $A$, counting repetitions, membership is equivalent to positive defect.

| Residual degree | Geometric and arithmetic conclusions |
|---|---|
| $f=2$ | The plane curve $C_2$ has degree 17,302. Precisely the points on $C_2$ with $K\nmid A^2$ are exceptional among monic quadratics with $K(0)\ne0$. This includes repeated roots. |
| $f=2$ over a number field | The smooth projective normalization has genus at least 106. Only finitely many exceptional monic quadratics exist over any fixed number field. Whether there is one over $\mathbb Q$ remains open. |
| $f\ge20$ | A rational family of dimension $f-2$ over $\mathbb Q$ consists generically of exceptional filters. |
| $f\ge28$ | $C_f$ itself is rational over $\mathbb Q$, and exceptional rational filters are Zariski dense. |

The [linear classification](../proof.pdf) gave 17,022 exceptional roots, none rational. The least degree of an exceptional rational residual filter is therefore between 2 and 20 inclusive.

## Defining the hypersurface

Take $P_i=z^i q(t-i,z)$ for $0\le i\le f$, with the [expanded operator](../../expand.py) of lag span 27. Over $\mathbb Q(t)$ impose rank below $f$ on the remainder matrix of these rows modulo $K$. Take the closure of this generic fiber in $\mathbb P^1_t\times\mathbb P^f_K$ and project to the second factor. This specifies $C_f$ by elimination. For an individual exact filter the [earlier gcd algorithm](../degree.py) remains simpler.

The parameter $t$ matters. For a general fixed $t$ in degree two, the three rows parametrize a degree-29 plane curve. Its 378 ordinary nodes give 378 unordered pairs of parameters, hence 378 quadratics. As $t$ varies, the pairs trace the incidence curve whose projection is birational onto $C_2$ in the **coefficient plane**. Boundary fibers must be removed before computing its degree.

## Proof and checks

- A degree-756 ordered collision resultant at $t=100,101,102$ modulo $1\,000\,000\,009$ has factor-degree patterns with no common proper subset size. This proves irreducibility over $\mathbb Q(t)$. A simple quadratic fiber gives a linear gcd recovering $t$ rationally.
- Two Galois-stable sets of branches have coprime sizes 26 and 23, proving absolute irreducibility of the unordered curve. Explicit endpoint branches contribute at least 966 to ramification. [Riemann–Hurwitz](https://stacks.math.columbia.edu/tag/0C1B) on the smooth projective normalization gives $2g-2\ge966-756=210$. [Faltings's theorem](https://www.cambridge.org/core/books/abs/mordell-conjecture/proof-of-faltingss-theorem/F57D9BD62F84A4C9A128C87C19D9C9DE) then gives finiteness. The finitely many singular points of the plane model do not affect that conclusion.
- [Thom–Porteous](https://doi.org/10.1007/978-1-4612-1700-8_15) gives the projected cycle degree $28(603+10f)$. The proof accounts for vertical lengths 39 at zero and 29 at infinity in the root coordinate and 74 at the infinite parameter. It checks all 210 quadratic symbol pairs over a quadratic extension of the prime field.
- Restricting the generic rank scheme to $K=zK'$ recovers degree $f-1$ at $t-1$. The hyperplane section proves irreducibility and generic reducedness inductively. The degree inequality $d_f<2d_{f-1}$ forces birationality of the projection.
- Sections 17–18 construct rational filters by solving a Hankel system. At $t=7$ removing the common factor $z^8$ lowers the size from 28 to 20. The transcript records nonzero consecutive minors and ranks for two explicit seeds. These give exact existence proofs through reduction of characteristic-zero constructions.

## Replay

Use Python 3.10 or later with assertions enabled and [python-flint 0.9.0](https://pypi.org/project/python-flint/0.9.0/). Run from this directory.

~~~sh
python3 -m pip install python-flint==0.9.0
python3 -B ../../expand.py --export /tmp/d0-locus.csv | diff -u ../../expand.txt -
python3 -B certify.py /tmp/d0-locus.csv | diff -u certify.txt -
tectonic proof.tex
~~~

The script imports [degree.py](../degree.py) and its [documented dependencies](../README.md). The expansion loader verifies the CSV digest. The proof inherits the [rational system](../../../../proof.pdf), [recurrence profile](../../../proof.pdf), [filter theorem](../../proof.pdf) and [degree theorem](../proof.pdf), including its linear exceptions and endpoint orders. The new script verifies the additional exact modular claims. It does not independently reprove the inherited results.

## Limits and next question

The proof gives a geometric classification of the quadratic defect locus and arithmetic finiteness. It gives no effective bound on rational heights or list of rational exceptional quadratics. For $f>2$ with multiple roots on the symbol, the earlier exact gcd test still decides individual inputs. The closure degree alone does not settle such boundary membership.

**Next question.** Does $C_2(\mathbb Q)$ contain an admissible point with $K\nmid A^2$? More generally, what is the first residual degree admitting a rational defect?
