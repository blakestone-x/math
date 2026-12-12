# Real zeros of powers of the Eulerian triangle

**Ordinary square, every degree.** [New proof manuscript](all-degrees/proof.pdf) · [Checks, sources and review status](all-degrees/README.md). The manuscript proves simplicity and negativity of all nonzero roots. It supplies an alternative to an earlier claim by Xie, with an exact test at degree 331 of a step in that version. The remaining exterior problem concerns varying weights.

**12 December 2026 · Follow-up.** The [closed-disk proof candidate](../eulerian-expansion/README.md) gives a count and simplicity for all roots of modulus at most one in every degree and at each positive weight. The exterior for arbitrary positive weights remains open here.

Mao and Wang conjectured that the row polynomials of the ordinary Eulerian matrix square have only real nonpositive roots. For every fixed positive power, the manuscripts determine the asymptotic proportion and the locations of the largest roots. At the ordinary square they also give the locations of the smallest nonzero roots. For higher powers, see the scope of the partial results below. [Original conjecture](https://arxiv.org/abs/2607.01572v1) · [Companion proof for the Delannoy clause](../Delannoy-square/README.md)

| Scope | Result |
|---|---|
| All fixed powers $A^r$ | Every degree-$n$ row has $n-O_r(n(\log\log n/\log n)^{1/3})$ simple negative zeros. For a simple negative root $x$, the numbers $-\log(-x)$ follow a centered Cauchy law of scale $\pi$, with the same error bound in the counts, uniformly in the interval. The limiting distribution was known for $r=1$. [Bulk manuscript](bulk.pdf) · [LaTeX](bulk.tex) |
| Sharper count for the square | For $A^2$, the same Cauchy interval counts and the number of zeros outside the simple negative ones have error $O(n\sqrt{\log\log n/\log n})$. The proof uses the negative real zeros of the factorial-weighted Eulerian polynomial and shows that the phase of the two nearest poles increases strictly on the whole real axis. [Square manuscript](square-rate.pdf) · [LaTeX](square-rate.tex) |
| Largest roots, all fixed powers | The largest roots in absolute value occur in groups of $r$. For every fixed group number $s\ge0$ the roots are eventually simple and negative, have scale $((s+2)/(s+1))^n$, and have explicit distinct limiting constants. [Edge manuscript](edges.pdf) · [LaTeX](edges.tex) |
| Smallest and largest roots of the square | For every fixed $j$, the $j$th smallest nonzero root in magnitude is asymptotic to $-(m(j)/m(j+1))^{n+1}$ for $m(t)=(t-1)/\log t$ and $m(1)=1$. At the other end the two largest roots in magnitude are asymptotic to $-(1+1/\sqrt2)2^n$ and $-(1-1/\sqrt2)2^n$. |
| Finite full rows | Every row of the square through degree 256 has one simple zero at zero and $n-1$ simple negative zeros. The same holds for the cube through degree 100 and the fourth power through degree 80. The square calculation certifies 32,640 negative roots. [Verifier](verify.py) · [Recorded counts](bulk-verification.txt) |

The matrix uses $A(0,0)=1$ and $A(n,k)$ equal to the number of permutations with $k-1$ descents. The finite verifier forms the exact integer matrix powers. Rational sign brackets certify all zeros in the stated ranges. The edge checker independently enumerates permutations and checks the constants in the limiting polynomials by summing over maximizing compositions. [Edge checks](check_edges.py) · [Recorded output](edges-verification.txt)

Run with Python 3.11 or later and its standard library.

```sh
python3 -B verify.py --power 2 --rows 256
python3 -B verify.py --power 3 --rows 100
python3 -B verify.py --power 4 --rows 80
python3 -B check_edges.py
```

## Stability lifts and weighted fibers

The [stability-lift proof and exact verifier](stability-lift/README.md) show that two natural stronger stability lifts hold through row 12 and fail at row 13. This is not a failure of the original square conjecture. Through row 20 the proof also certifies simple negative roots for every nonnegative weight, a continuous family rather than just the ordinary weight-one rows.

The [weighted follow-up](stability-lift/weighted-regimes.md) certifies all nonnegative weights through row 24, and explicit small- and large-weight ranges in every degree. The [weighted asymptotics](stability-lift/weighted-asymptotics.md) give fixed edge laws and a uniform bulk estimate. These do not settle all rows at weight one.

The [square-root exceptional-set bound](stability-lift/bulk-sqrt.md) gives all but (O(\sqrt n)) simple negative roots uniformly on compact positive weight intervals, with (O(n/\log n)) uniform error for the Cauchy count. This includes weight one but is not an all-roots theorem.

The [eventual real-rootedness theorem](stability-lift/eventual-real-rootedness.md) proves that all sufficiently large weighted square rows have only simple real roots, uniformly on every compact positive weight interval. At weight one the [all-degree proof](all-degrees/README.md) supplies the needed explicit cutoff and finite certificates.
