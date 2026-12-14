# The isolated 173-adic quadratic is irrational

**14 December 2026 · AI-assisted proof proposal · External specialist review, formal verification and priority confirmation pending**

[Eleven-page proof](proof.pdf) · [Editable manuscript](proof.tex) · [Exact census](certify.py) · [Transcript](certify.txt) · [Independent derivative check](falsify.py) · [Witnesses](falsify.txt)

**Every monic quadratic $K=z^2+bz+c$ over $\mathbb Q_{293}$ with $c\ne0$ has normalized defect $\delta\le1$.** The bound is sharp. For integral $b$, unit $c$ and integral parameter $t$, exactly 283 residue triples give solutions. In each triple, every lift of $c$ determines exactly one lift of $(t,b)$.

For the five-cell derangement series the [degree theorem](../../../../README.md) gives optimal coefficient degree $623-\kappa-\delta$ at minimum span for a residual quadratic, with $\kappa$ measuring overlap with the leading symbol. The [rational exclusions](../../README.md) imply that every positive rational defect requires a separable filter coprime to that symbol with primitive height above 32,768. The new theorem forces **one simple rational parameter and optimum degree 622** for every such exception.

## The coefficient field

The [previously isolated monic quadratic](../README.md) $K_*=z^2+b_*z+c_*$ over $\mathbb Q_{173}$ has defect two and is algebraic over $\mathbb Q$. Our calculation also reconstructs its local uniqueness. Its reduction is $z^2+157z+49$ and its normalized parameter gcd reduces to $t^2+154t+29$.

Gcd degree survives field embeddings. Consequently $L=\mathbb Q(b_*,c_*)$ has one embedding in $\mathbb Q_{173}$ and none in $\mathbb Q_{293}$. It is nontrivial and has trivial automorphism group, so $[L:\mathbb Q]\ge3$. In a finite nilpotent Galois extension every proper subgroup has strictly larger normalizer, by the upper central series. A nonidentity normalizer coset would induce a nontrivial automorphism of $L$. Hence **no finite nilpotent Galois extension of $\mathbb Q$ contains the pair**. At least one of the coefficients lies outside all such extensions, since composita of two such extensions still have nilpotent Galois group. The proof does not decide which coefficient or exclude all solvable extensions.

## What the check covers

Each row counts classes over the indicated prime. Symbol pairs are included in the interior rows. The three entries in a gcd column count degrees zero, one and two.

| Prime | Interior | Adjacent gcd | With outer determinant | Fully normalized gcd |
|---:|---:|---:|---:|---:|
| 293 | 85,556 | 84,993 / 557 / 6 | 85,272 / 283 / 1 | 85,273 / 283 / 0 |
| 173 | 29,756 | 29,389 / 365 / 2 | 29,584 / 171 / 1 | 29,584 / 171 / 1 |

At $(b,c)=(160,82)$ modulo 293 the two adjacent tests and the outer determinant all vanish at $t=-31,-32$. The middle row and $G(t)G(t-1)$ vanish at both. Treating these necessary tests as sufficient would leave a false candidate. The first normalized minor reduces to $134t+233$ modulo $(t+31)(t+32)$ and is nonzero at both roots. A separate standard-library calculation differentiates the original rows at their simple common zeros and gives nonzero witnesses 269 and 220 in the order $-32,-31$.

| Prime | All projective classes | Distinct endpoint pairs, bound 0 / 1 | Double endpoints | Symbol pairs | Tangent gcd degrees 0 / 1 / 2 |
|---:|---:|---:|---:|---:|---:|
| 293 | 86,143 | 569 / 16 | 2 | 26 | 9,276 / 77 / 1 |
| 173 | 30,103 | 322 / 23 | 2 | 16 | 3,416 / 35 / 1 |

Both double endpoints allow at most one parameter. The proof partitions all valuation ratios in the two symmetric root coordinates and compares the next coefficients when residues coincide. At parameter infinity only symbol pairs can contribute. Their finite bound is zero. Cubic terms separate the two directions of the unique quadratic tangent gcd at each prime. The valuation arguments count roots with multiplicity, including parameters in ramified extensions.

## Sources and replay

The [operator expansion](../../../../../expand.py) and [compact filter theorem](../../../../../README.md) supply $q(t,z)$. The [normalization](../../../../proof.pdf), [defect geometry](../../../README.md), [rational tests](../../proof.pdf) and [prior local method](../proof.pdf) are the mathematical inputs. The new scripts read only the regenerated operator. They do not import any prior checker. The main check recomputes the integer divisibilities, runs the local proof at both primes and differentiates the four lifting equations independently of the previous high-precision calculation. Its transcript includes the complete endpoint hit lists, every higher adjacent gcd, and hashes of the ordered positive interior rows.

Run here in Bash with Python 3.10 or later, assertions enabled, [python-flint 0.9.0](https://pypi.org/project/python-flint/0.9.0/) and Tectonic.

~~~sh
set -euo pipefail
python3 -m pip install python-flint==0.9.0
work=$(mktemp -d)
python3 -B ../../../../../expand.py --export "$work/q.csv" | diff -u ../../../../../expand.txt -
python3 -B certify.py "$work/q.csv" | diff -u certify.txt -
python3 -B falsify.py "$work/q.csv" | diff -u falsify.txt -
tectonic proof.tex
~~~

## Next question

Does any rational quadratic of height above 32,768 have normalized defect one? The 283 families prove local existence in the indicated chart. They provide no rational point by themselves. The least rational residual degree admitting positive defect remains in $[2,20]$.
