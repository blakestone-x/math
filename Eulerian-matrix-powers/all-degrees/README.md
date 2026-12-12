# Every row of the ordinary Eulerian square

*12 December 2026 · AI-assisted proof proposal with two finite checks. Independent human review and formal verification remain open.*

[Proof, 10 pages](proof.pdf) · [Editable manuscript](proof.tex) · [Earlier results on powers](../README.md) · [Weighted disk theorem](../../eulerian-expansion/README.md)

**Theorem.** Let $A(n,k)$ count permutations of $n$ letters with $k-1$ descents for $1\le k\le n$, and take $A(0,0)=1$. With $E_k(x)=\sum_j A(k,j)x^j$, the polynomial

$$
P_n(x)=\sum_{k=1}^n A(n,k)E_k(x)
$$

has one simple root at zero and $n-1$ distinct negative roots for every $n\ge1$. Row zero is constant. This resolves the Eulerian clause of [Mao and Wang’s square conjecture](https://arxiv.org/abs/2607.01572v1) in the stated convention. [The Delannoy proof](../../Delannoy-square/README.md) addresses the other clause.

## Prior work and a correction

[Qihang Xie, aiXiv:2612.03519v2](https://aixiv.online/pdf/2612.03519v2), Part II, already claims the same theorem. See also the [28 November Zenodo record](https://doi.org/10.5281/zenodo.24630779). This project makes no priority claim. The argument uses earlier pole expansions and Xie’s idea of following successive transitions in two discrete coordinates.

**A transition assertion in that version fails at $n=331$.** Lemma 8.1(2) calls for a geometric test point with logarithm in $[\sqrt{.85 n\log n},\sqrt{.95 n\log n}]$. The proposed interval lies in $(40.2,42.75)$. For $\tau_j=\sqrt{c_{j-1}/c_{j+1}}$, with $c_j=[x^j]P_{331}(x)$, every $2\le j\le317$ gives $\log\tau_j<40.2$ and every $318\le j\le330$ gives $\log\tau_j>42.75$. The [rational checker](seam.py) verifies all these comparisons using Taylor bounds. [Output](seam.txt). Both row checkers confirm the root conclusion at this degree.

## How the proof covers all degrees

For $n\ge400$, evaluate at $x=-e^v$. The [previous sign argument](../../eulerian-expansion/README.md) covers $v\le0$. For $0\le v\le2.5\sqrt n$, conditioning the reversed factorial weights on a gamma variable bounds their variance explicitly. This limits the amplification from roots near the closest conjugate poles. The two closest poles then determine the sign at each integer phase level.

For $v\ge2\sqrt n$ a single argument treats all remaining magnitudes. The two discrete coordinates count distances from the leading coefficient in the two factors. Their transitions are separated within each coordinate. When transitions from different coordinates nearly coincide, one can choose an evaluation where the two normalized one-dimensional sums add to zero. The product is then nonpositive and the leading interaction has strictly negative sign. A sum over all remaining interactions bounds the error even when the two individual signs nearly cancel.

A cut in the overlap avoids both sets of transitions. A dominant monomial on a circle fixes the phase there and gives enough labels to complete the count. The proof uses no assumption that the two coordinates have equal transition rates or that a prescribed short interval contains a point of a particular form.

## Verification

Both implementations certify **79,800 distinct negative roots** through degree 400. The finite checks overlap the analytic argument at degree 400. The first uses the Eulerian recurrence and exact dyadic signs. The second uses finite differences and a separate evaluation with a proven rounding bound, switching to the reversed polynomial for large arguments. A separate reader reconstructed the analytic estimates and checked the transition obstruction. The unbounded result depends on the proof in the manuscript.

Run with a C++17 compiler, GMP with its C++ bindings, and Python 3.

```sh
g++ -std=c++17 -O3 certify.cpp -lgmpxx -lgmp -o certify
./certify > first.txt
diff -u verification.txt first.txt
g++ -std=c++17 -O3 echeck.cpp -lgmpxx -lgmp -o echeck
./echeck > second.txt
diff -u erun.txt second.txt
python3 -B seam.py > third.txt
diff -u seam.txt third.txt
```

[First implementation](certify.cpp) · [First output](verification.txt) · [Second implementation](echeck.cpp) · [Second output](erun.txt)

**Scope.** This is the ordinary matrix square. The stronger problem of all degrees for every positive weight remains a useful next target. For a weight that can vary with degree, the two transition coordinates need separate bounds and a new comparison at the cut.
