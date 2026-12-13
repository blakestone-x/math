# Rational lines and the ten coordinates of a tree tie

13 December 2026 · AI-assisted proof proposal for specialist review

[Thirteen-page paper](proof.pdf) · [Editable source](proof.tex) · [Proof checks](check.py) and [output](check.txt) · [Line equations](lines.py) and [88 witnesses](lines.txt) · [Sieve](sieve.cpp) and [full transcript](sieve.txt) · [Diagnostic](verify.txt) · [Audit and sources](AUDIT.md)

**Only $(n,i)=(27,4),(86,7)$ tie through order $2^{100\,000\,000}$.** Every comparison on $2^{260}\le n\le2^{100\,000\,000}$ has score difference of magnitude greater than $2^{-27}\sqrt n$. The full list at unbounded orders remains open.

## The comparison

Transmission is the sum of distances from one vertex. The score $\mathcal A$ sums absolute transmission differences over unordered vertex pairs. For $n=2m+e\ge5$, $e\in\{0,1\}$, compare the trees with arm lengths in edges at a common centre

$$
B_n=(1,1,\lfloor(n-3)/2\rfloor,\lceil(n-3)/2\rceil),\qquad
T_i=(1,m-1-i,m-1+e+i),\quad 0\le i\le m-2.
$$

Put $D=\mathcal A(T_i)-\mathcal A(B_n)$ and $U=\max(1,|D|)$. Round $\sqrt v$ to the nearest member $w(v)$ of $\mathbb Z+e/2$, breaking midpoint ties upwards. Set $k=i+e/2$ and

$$
p=w(n-1+(1-e)/4),\qquad u\pm d/2=w(n-2+(k\pm1/2)^2),\qquad
(K,J,N)=(2k,2p,2u).
$$

A relation is a nonzero integer polynomial of degree at most two vanishing at $(K,J,N)$. Its height $H$ is the largest absolute coefficient.

## Effective score bounds

Every further tie requires both $H>2^{1\,622\,483}$ and $H>K^{50/1541}$ for **every** relation. For all admissible pairs on any relation,

$$
                 K\le 2^{1\,750\,430}H^{25614/833} U^{32/5}.
$$

Retaining separate estimates for the two possible degrees of the intersection curve gives these stronger implications for $K>2^{50\,000\,000}$.

| Height of some relation | Lower bound on the score difference |
|---|---|
| $H\le K^{1/31}$ | $\lvert D\rvert>K^{1/2600}$ |
| $H\le K^{1/32}$ | $\lvert D\rvert>K^{1/180}$ |
| $H\le K^{1/100}$ | $\lvert D\rvert>K^{1/10}$ |

The [previous result](../README.md) gave exponent $1/34000$ in the first row. The new proof bounds every integral score admitting a rational line on **any** of the 88 shifted cubic surfaces by $|D|<2^{93000}$, independently of the graph cutoffs. Each line direction is $(v:1:w)$ with $w$ of rational height below $2^{15699}$. The proof constructs two polynomial identities on a curve in $(w,D)$ of bidegree $(27,4)$. The first transfers height between coordinates. The second uses distinct factors at infinity and integrality of $D$ to bound the height in the other direction. The Jacobian estimate on the remaining quintic improves the slope cost from $W^{240}$ to $W^{90}$.

## Why the ten-coordinate step resists compression

The [finiteness proof](../../../../../../../proof.pdf) used ten quadratic coordinates and the exact score equation. Theorem 3 shows that a power saving on the real zero-score branches requires all ten in this approach. For any fixed proper rational subspace of quadratic polynomials and any basis after scalar extension, the product of absolute values has nonnegative growth exponent outside finitely many values of the free offset. This includes every fixed projection to fewer than ten coordinates. The proof uses the actual cubic remainder at all 88 shifts and eight explicit linear maps.

This obstruction concerns the real branches with strict rounding inequalities. It leaves open arguments using the integral lattice, coefficients depending on the point, or higher-degree constructions. The new lower height bound is necessary. No upper height bound for a covering family has been proved.

## Reproduction

Use a 64-bit Linux system, a C++17 compiler with signed and unsigned 128-bit integers, GMP with its C++ interface, Python 3.10 or later with SymPy, and Tectonic. Keep assertions enabled. Run from this directory with the [parent geometry module](../geometry.py) in place.

~~~bash
set -eo pipefail
python3 -B lines.py | diff -u lines.txt -
python3 -B check.py | diff -u check.txt -
g++ -std=c++17 -O3 -Wall -Wextra sieve.cpp -o /tmp/tree-lines -lgmpxx -lgmp
/tmp/tree-lines | diff -u sieve.txt -
g++ -std=c++17 -O2 -Wall -Wextra -DLAST=4096 -DVERIFY \
  -fsanitize=undefined -fno-sanitize-recover=all \
  sieve.cpp -o /tmp/tree-lines-verify -lgmpxx -lgmp
/tmp/tree-lines-verify | diff -u verify.txt -
tectonic proof.tex
~~~

The full single-process run took about 326 seconds in the authoring environment. It tested 9,855,581,085 coefficient pairs, retained 501,178,460 and needed 24 high-precision refinements. The diagnostic forces both precisions for all 39,841 retained pairs in its shorter range and checks them against exact integer scores.

**Next question.** Can integrality on the zero-score cubic force one relation of height at most $K^{50/1541}$ at every remaining tie? An affirmative answer would exclude all further ties.
