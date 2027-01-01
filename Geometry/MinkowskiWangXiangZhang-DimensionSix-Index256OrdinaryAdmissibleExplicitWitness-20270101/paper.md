# A six-dimensional lattice crosspolytope with ordinary admissible index 256

**Blake Stone — January 1, 2027**

The recent Case-I enumeration of Wang–Xiang–Zhang gives largest ordinary index \(210\) in its restricted class. Here is a short exact construction outside that class with index \(256\). Independently of any global classification, the proposed equality of the unrestricted ordinary maximum with the Case-I maximum is false. The complete global classification is treated in a separate companion and is not needed for this construction.

## Problem and source

Let \(O=\{x\in\mathbb R^6:\sum_i|x_i|\le1\}\). A superlattice \(\Lambda\supset\mathbb Z^6\) is ordinarily admissible if \(\Lambda\cap\operatorname{int}O=\{0\}\). The index is \([\Lambda:\mathbb Z^6]\). The free variant additionally requires that the only lattice points on the boundary are the twelve vertices. Case I, in [Wang–Xiang–Zhang, arXiv:2612.28385v1](https://arxiv.org/pdf/2612.28385v1), means a basis of the lattice obtained by replacing one of the six standard coordinate vectors by a lattice vector. Their Theorem 6.1 gives \(194\) for the free Case-I threshold and \(210\) for the ordinary Case-I threshold. They do not assert those numbers for the unrestricted non-Case-I problem. The current historical compilation [Forgotten Open Questions II, question 16, p. 34](https://hexagonmath.org/pdf/2612.08091v1#page=34) explicitly asks whether the unrestricted indices agree with the Case-I values. We give the negative answer to the ordinary-index equality.

## Explicit lattice

Put
\[
 a=(1,0,4,2,8,1)^T,\qquad b=(0,1,2,4,1,8)^T,\qquad
 \Lambda=\mathbb Z^6+\mathbb Z(a/16)+\mathbb Z(b/16).
 \tag{1}
\]
The first and second coordinates prove immediately that the \(16^2\) residues
\[
             (i a+j b)/16,\qquad 0\le i,j<16,
 \tag{2}
\]
are distinct modulo \(\mathbb Z^6\). They exhaust the residue subgroup by reduction of the two coefficients modulo sixteen. Hence \([\Lambda:\mathbb Z^6]=256\), and the quotient is \((\mathbb Z/16\mathbb Z)^2\). In particular the lattice is not Case I: any basis consisting of five standard coordinate vectors and one additional vector gives a cyclic quotient, whereas this quotient is not cyclic.

For an integer \(r\), let \(\ell(r)=\min(r\bmod16,(-r)\bmod16)\), using least nonnegative residues. The minimum \(\ell^1\) norm among all points in the coset (2) is
\[
 \frac1{16}\big[
 \ell(i)+\ell(j)+\ell(4i+2j)+\ell(2i+4j)+\ell(8i+j)+\ell(i+8j)
 \big].
 \tag{3}
\]
This follows by minimizing each coordinate independently over its integer translates. Denote the bracketed integer numerator by \(w(i,j)\).

The following complete histogram verifies \(w(i,j)\ge16\) at every nonzero coset:

| Lee numerator | Count |
|---:|---:|
| 0 | 1 |
| 16 | 54 |
| 20 | 24 |
| 24 | 84 |
| 28 | 64 |
| 32 | 17 |
| 36 | 8 |
| 40 | 4 |
| **Total** | **256** |

It is an elementary exact calculation, independently reproducible by this complete Python code. There is no floating-point arithmetic.

~~~python
from collections import Counter

def lee(r):
    s = r % 16
    return min(s, 16 - s)

C = Counter(lee(i) + lee(j) + lee(4*i + 2*j)
            + lee(2*i + 4*j) + lee(8*i + j) + lee(i + 8*j)
            for i in range(16) for j in range(16))
assert C == {0: 1, 16: 54, 20: 24, 24: 84,
             28: 64, 32: 17, 36: 8, 40: 4}
assert sum(C.values()) == 256
assert min(w for w in C if w) == 16
print(sorted(C.items()))
~~~

The zero residue coset consists of integer points, none with nonzero norm strictly less than one. Every nonzero coset has all lifts of norm at least one by (3). Thus (1) is ordinarily admissible. It is **not** freely admissible: for example \(a/16=(1,0,4,2,8,1)/16\) is a nonvertex boundary point with norm exactly one. The construction makes no free-index claim.

Therefore the unrestricted ordinary six-dimensional index is at least \(256>210\). Equivalently, the normalized admissible vertex-containing lattice \(O\) has covolume \(1/256\), whereas the best ordinary Case-I covolume is \(1/210\). For translates of \(O/2\) with this lattice the packing density is \(256/6!=16/45\): nonoverlap of interiors follows because the difference set of \(O/2\) is \(O\), and volume \(\operatorname{vol}(O/2)=1/6!\). This concerns the specific vertex-containing lattice setting and does not assert a global unrestricted packing optimum.

The histogram was reconstructed by an independent integer calculation in addition to the direct program above. The separation from Case I is algebraic and exact.
