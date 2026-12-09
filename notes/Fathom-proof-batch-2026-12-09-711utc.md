# Fixed-shift solution counts have independent Gaussian log fluctuations

Let \(C_k(n)\) be the number of ordered pairs \(a,b\ge1\) satisfying
\(n(n+k)=a(a+k)+b(b+k)\). Take distinct fixed positive integers
\(k_1,\ldots,k_d\) and choose \(n\) uniformly from \(1,\ldots,X\).
Then, jointly,
\[
 \left(\frac{\log_2(1+C_{k_j}(n))-\log\log X}
 {\sqrt{\log\log X}}\right)_{j=1}^d
 \ \Longrightarrow\ \mathcal N(0,I_d).
\]
Here \(\log_2\) is base two; the inner and outer \(\log\)'s in \(\log\log X\)
are natural. This is a fixed-list theorem: neither the number nor the size of shifts may grow with \(X\).

In particular, for each fixed \(k\), \(C_k(n)=(\log X)^{\log 2+o(1)}\)
in probability, in contrast to its arithmetic mean
\((2/\pi)\log X+O_k(1)\) from [batch 710](Fathom-proof-batch-2026-12-09-710utc.md).
The theorem asserts independence of the *limiting* normalized fluctuations, not exact independence at finite \(X\).

## 1. From ordered representations to distinct primes

Put \(M_k(n)=n^2+(n+k)^2\) and
\(D_k(n)=\prod_{p\equiv1\bmod4}(v_p(M_k(n))+1)\).
Jacobi's two-square formula counts all signs and orders. For odd \(k\),
the count of positive coordinate pairs on the circle of squared radius
\(2M_k(n)\) is \(D_k(n)\): all coordinates are odd, and the bijection
from solutions uses coordinates \(2a+k,2b+k\). For even \(k=2h\), use
the circle of squared radius \(M_k(n)/2\) with coordinates \(a+h,b+h\).
Removing axes changes the count \(D_k(n)\) by at most one. In both cases
discarding pairs with one coordinate not above the applicable threshold
costs \(O_k(1)\), since each candidate small coordinate determines at
most one positive partner. Thus \(C_k(n)=D_k(n)+O_k(1)\).
As \(C_k(n)\ge0\) and \(D_k(n)\ge1\), the difference between
\(\log_2(1+C_k(n))\) and \(\log_2 D_k(n)\) is bounded uniformly in \(n\) for fixed \(k\).

The difference between \(\log_2 D_k(n)\) and
\(\omega_1(M_k(n))=\sum_{p\equiv1\bmod4}1_{p\mid M_k(n)}\) is nonnegative
and bounded above by \(\sum_{p\equiv1\bmod4}\sum_{a\ge2}1_{p^a\mid M_k(n)}\);
use \(v+1\le2^v\) for \(v\ge1\). This last sum has expectation \(O_k(1)\).
Indeed, primes \(p>\sqrt X\) contribute \(O_k(1)\) deterministically by the
size bound \(M_k(n)\ll_k X^2\). For \(p\le\sqrt X\) the number of roots
of \(M_k\bmod p^a\) is 2 when \(p\nmid k\), by simple-root lifting;
when \(v_p(k)=b>0\), this number is at most \(2p^b\). To see the latter,
use \((2n+k)^2+k^2=2M_k(n)\): for \(a\le2b\), the root count is
\(p^{\lfloor a/2\rfloor}\), while for \(a>2b\), writing \(2n+k=p^b u\)
gives two simple unit roots modulo \(p^{a-2b}\) and \(p^b\) lifts per root.
Divide the count of \(n\) up to \(X\) by \(X\); summing the geometric main terms
gives \(O_k(1)\), and the rounding errors are \(O_k(X^{-1/2}\log X)\)
since there are at most \(O_k(\log X)\) exponents per prime.
It follows that the difference, divided by \(\sqrt{\log\log X}\), tends to
zero in probability for all the listed shifts simultaneously.

## 2. Joint prime model

Write \(L=\log\log X\) and take \(y=X^{1/\log L}\) for sufficiently large \(X\).
The number of distinct prime factors of \(M_k(n)\) above \(y\) is
\(O_k(\log L)=o(\sqrt L)\) deterministically. Discard also the finite set of
primes dividing
\[
 2\prod_j k_j \prod_{i<j}(k_i-k_j)(k_i^2+k_j^2).
\]
At any remaining split prime \(p\), each \(M_{k_j}\) has two roots,
and these \(2d\) residues are distinct. In fact, choosing \(i^2=-1\)
in \(\mathbb F_p\), the two roots are \(k_j(-1\pm i)/2\).
Equal signs force equal shifts mod \(p\); opposite signs force the squared
shifts to be negatives of each other mod \(p\). At nonsplit primes
no generic roots occur, and those primes are not counted here.

At each good split \(p\le y\), let \(U_p\) independently take each unit
vector of \(\mathbb R^d\) with probability \(\delta_p=2/p\), and zero with
the remaining probability. This is the law of the vector of divisibility
indicators for a uniform residue mod \(p\). For a fixed real vector \(t\)
the independent centered scalar variables
\(Z_p=t\cdot(U_p-\mathbb E U_p)\) are uniformly bounded. Their sum has variance
\[
 \sum_p\left(\delta_p\|t\|_2^2-\delta_p^2(\textstyle\sum_j t_j)^2\right)
  =\|t\|_2^2 L+o(L),
\]
using Mertens' theorem in the class \(1\bmod4\), \(\sum_p p^{-2}<\infty\),
and \(\log\log y=L-\log\log L\).
The mean of each uncentered coordinate is \(L+O(1+\log\log L)\).

## 3. Comparison of all fixed moments

For any integer \(r\ge1\), expand the \(r\)-th moment of the sum of centered
prime terms over ordered \(r\)-tuples of primes. On each tuple expand
the products of linear combinations of divisibility indicators and constants.
If a prime is repeated, at that prime the product of indicators is either
zero (different shifts), a single indicator (same shift), or one (no indicator).
Each remaining joint indicator has at most \(2^r\) residue classes modulo
the product of the distinct primes on which it imposes a condition,
by the Chinese remainder theorem. Counting these classes among \(n\le X\)
rather than with exactly uniform residues costs \(O_{r,t,d}(1/X)\) per
ordered prime tuple. Summing over at most \(y^r\) tuples gives an error
\(O_{r,t,d}(y^r/X)=o(1)\), even before dividing by \(L^{r/2}\).

For completeness, the model's normalized moments converge to the Gaussian
moments: for each \(m\ge2\), \(\mathbb E|Z_p|^m=O_{m,t,d}(1/p)\).
In the moment expansion independence and centering kill all patterns
with a singleton prime; a pattern with \(h\) distinct primes is \(O(L^h)\).
After dividing by \(L^{r/2}\) only pairings can survive. For \(r=2m\),
discarding the repeated-prime terms in the \(m\)-fold product of variances
costs lower order by the same bound, so the limiting moment is
\((2m-1)!!\|t\|_2^{2m}\); odd moments vanish. These Gaussian moments determine
the limit, including the trivial \(t=0\) case. Cramér–Wold gives the asserted
joint convergence for prime counts. The vanishing mean-centering adjustment
on the normalized scale, the large-prime truncation, and the \(L^1\) error
from section 1 transfer it to the original solution counts.

For context, this uses the classical Erdős–Kac method for polynomial-value
prime factors; compare H. Halberstam,
[On the Distribution of Additive Number-Theoretic Functions (II)](https://doi.org/10.1112/jlms/s1-31.1.1).
The argument here supplies the simultaneous count statement and does not
claim priority for the probabilistic method or for the general theory.
The [exact companion checker](../A134002/verify_joint_gaussian_locals.py)
audits the finite algebra and residue-count inputs, not an asymptotic
approximation to the Gaussian law.
