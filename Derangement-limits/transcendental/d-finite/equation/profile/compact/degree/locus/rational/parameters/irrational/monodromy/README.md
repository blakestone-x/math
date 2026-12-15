# The 378 quadratic pairs and a rational height sieve

**14 December 2026 · AI-assisted proof proposal · External review, formal verification and priority confirmation pending**

[Thirteen-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Monodromy certificate](monodromy.txt) · [Prime census](masks.txt) · [All masks](residues.txt) · [Height certificate](sieve.txt) · [Residual fibers](finish.txt) · [Stress checks](stress.txt)

## How large would a rational exception have to be?

For the five-cell derangement series let $K=z^2+bz+c$ be a monic residual quadratic over $\mathbb Q$ with $c\ne0$. The [degree theorem](../../../../../README.md) gives optimal coefficient degree $623-\kappa-\delta$ at minimum lag span. For positive normalized defect the [rational exclusions](../../../README.md) and [prime-293 theorem](../README.md) already force $\kappa=0$, $\delta=1$, separability and a unique simple rational parameter $t$. Let $H$ be the maximum of the absolute numerator and denominator in lowest terms.

**Every rational exception has $H(t)>1\,000\,000$, $H(c)>1\,000\,000$ and $H(x)>1\,000\,000$ for each rational root $x$**. Each exclusion holds independently of the heights of the other coordinates. Clearing denominators and removing content, the largest absolute coefficient must exceed one million. For a split quadratic it must be at least **618,035,224,819**.

The existence question remains open. The previous primitive height threshold was 32,768. The split improvement uses $H(x)H(y)\le(1+\sqrt5)B(K)/2$ for the two roots and primitive height $B(K)$.

## Symmetry and local solutions

For generic $t$ the [collision construction](../../../../README.md) gives 378 quadratic pairs. On their 756 individual roots the **geometric and arithmetic Galois groups both equal $(C_2)^{378}\rtimes S_{378}$**. The [exact factor check](monodromy.py) recomputes four degree-756 fibers at the same prime $1\,000\,000\,009$. The first three degree patterns force transitivity. Determining which root orbits exchange partners is essential.

| Parameter | Pair cycles preserving each root after one circuit | Pair cycles exchanging roots | Pair sign | Root sign |
|---:|---|---|:---:|:---:|
| 100 | 2, 7, 97 | 272 | + | − |
| 101 | 8, 101 | 269 | − | − |
| 103 | 2, 23, 37, 87, 193 | 9, 27 | − | + |

A 193-cycle forces primitivity on pairs and a transposition gives the full symmetric group. A power at 100 flips exactly 272 pairs. Taking differences yields all even flips. Using one Frobenius lift over three transcendental parameters makes the sign differences geometric. Normality and the two independent signs give every flip and the full geometric group.

Write $\eta(u)=\sum_{j=1}^{378}(-1)^{j+1}u^j/j!$. As $p$ tends to infinity, the proportion of projective parameter residues admitting a quadratic over $\mathbb Q_p$ is $\eta(1)+O(p^{-1/2})$, about 63.21% asymptotically. Requiring a split quadratic, or requiring a nonsplit one, gives $\eta(1/2)+O(p^{-1/2})$, about 39.35% in either case. Outside a bounded number of residues the counts are the same for every lift. The two types may coexist.

The proof applies [Lang and Weil, Theorem 1](https://doi.org/10.2307/2372655) to geometrically irreducible covers of ordered lists of distinct pairs with selected roots marked. It uses [geometric irreducibility under reduction](https://stacks.math.columbia.edu/tag/0559). Section 7 proves a projective [larger sieve](https://doi.org/10.4064/aa-18-1-77-81) consequence. For either limiting proportion $\rho$, at most $O(Y^{2\rho})$ rational parameters of height at most $Y$ pass the corresponding local tests through $C Y^{2\rho}$ for sufficiently large constant $C$. This asymptotic supplies no numerical cutoff for the finite calculation.

## What the finite certificates cover

The [mask builder](masks.py) and [interior checker](interior.cpp) enumerate 12,029,803,890 triples $(t,b,c)$ with $c\ne0$ over 83 prime fields and retain 38,584. At 293 all 283 triples agree with the earlier census performed in the opposite elimination order. At finite parameters the boundary tests use normalized rows, first jets and the leading directions of endpoint evaluations. At a parameter of negative valuation both roots must reduce to symbol roots. In particular products from conjugate symbol roots must be included in the constant-term mask.

The [ordering script](project.py) and [fraction sieve](sieve.cpp) use those necessary residue sets, allowing every denominator divisible by the current prime. The [fiber checker](finish.py) removes the following survivors in combination with the previous symbol exclusions.

| Projection | Surviving reduced fractions of height at most one million |
|---|---|
| Parameter | The 18 endpoint centers and $8,11/2,65,135/2$ |
| Rational root | $0,-1,1,1/4$ |
| Constant term | $0,-1,1,-1/4,1/4,1/16$ |

At the four extra parameter values the first derivative can vanish at a double endpoint. Two consecutive leading orders still exclude every lift. For the five nonzero constants the test substitutes $y=c/x$ before comparing leading terms at parameter infinity. Taking only the symbol pair test would leave all five unresolved.

## Replay

Run here in Bash with Python 3.10 or later, assertions enabled, [python-flint 0.9.0](https://pypi.org/project/python-flint/0.9.0/), the [operator expansion inputs](../../../../../../README.md), GCC supporting C++17 and Tectonic. The full sieve can take several minutes or longer. The optional AVX-512 path is selected at compile time when available. Scalar code computes the same dot products.

~~~sh
set -euo pipefail
work=$(mktemp -d)
python3 -B ../../../../../../expand.py --export "$work/q.csv" | diff -u ../../../../../../expand.txt -
python3 -B monodromy.py "$work/q.csv" | diff -u monodromy.txt -
python3 -B finish.py "$work/q.csv" | diff -u finish.txt -
g++ -std=c++17 -O3 -march=native interior.cpp -o "$work/interior"
g++ -std=c++17 -O3 -march=native sieve.cpp -o "$work/sieve"
python3 -B masks.py "$work/q.csv" "$work/interior" "$work" 149 761 | diff -u masks.txt -
while read -r p rest; do
  echo "$p $(paste -sd' ' "$work/prime$p")"
done < masks.txt | diff -u residues.txt -
for i in 0 1 2; do
  python3 -B project.py masks.txt "$work" "$i" > "$work/f$i"
done
mkdir -p "$work/check"
python3 -B stress.py "$work/q.csv" "$work/interior" "$work/check" "$work/sieve" \
  "$work/f0" "$work/f1" "$work/f2" | diff -u stress.txt -
for i in 0 1 2; do
  "$work/sieve" 1000000 < "$work/f$i" > "$work/z$i" 2> "$work/h$i"
  echo "projection $i"
  cat "$work/h$i" "$work/z$i"
done | diff -u sieve.txt -
tectonic proof.tex
~~~

For a shorter test of the height sieve alone, the following command can replace the census and its comparison with the saved masks. This trusts the precomputed residue sets. The projection script checks each digest.

~~~sh
while read -r p t x c; do
  printf '%s\n' "$t" "$x" "$c" > "$work/prime$p"
done < residues.txt
~~~

The prime transcript gives $p$, interior hits, the sizes of the three residue sets in order, SHA-256 of the ordered interior triple stream and SHA-256 of the three binary masks. The sieve transcript gives each surviving numerator and positive denominator. The [stress checker](stress.py) verifies the 293 digest and compares the sieve against direct inversion with the prime order reversed at height 557. The same stress transcript passed on scalar and AVX-512 builds. The full prime census for this release was generated in two ranges, then joined in increasing order. The derivative and factor checks, parameter and constant fibers, and height sieves are exact computations subject to implementation review.

**Next question.** Can a rational parameter and rational constant term both of height above one million yield a monic rational quadratic with normalized defect one? Neither the symmetry theorem nor the congruences checked here prove global nonexistence.
