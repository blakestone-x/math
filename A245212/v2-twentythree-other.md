# Dyadic exponent twenty-three: exact complement of \(p=b=23\)

**Theorem.** No integer \(8388608p^bq^cr^d\) with distinct odd primes \(p<q<r\), positive \(b,c,d\), and \((p,b)\ne(23,23)\) belongs to [A245212](https://oeis.org/A245212). The omitted top row is [proved separately](v2-twentythree-top.md).

Use \(A=24,\ t=16777216,\ G=385875969,\ J=16777215,\ U(2^{23})=201326592\) and \(\alpha=G/t\) in the [usual normalized notation and ordered support theorem](three-odd-prime.md). The dyadic factor in the candidate integer is \(2^{23}\), not \(t\). The strict vertex sign \(\alpha L_pL_qL_r>A\) leaves \(p\le67\), since at the next ordered triple \((71,73,79)\) the product is \(52666538879611/2198486384640<24\). There is no resonance \(p=A=24\).

The individual condition \(\alpha h_p(b)<24\) excludes \(p=3,5,7,11\), limits \(p=13\) to \(b=1\), \(p=17\) to \(b\le2\), \(p=19\) to \(b\le3\), and \(p=23\) to \(b\le23\). At the first excluded exponents the exact ratios are, respectively,
\[
 900377261/33554432,\quad4244635659/167772160,\quad
 5788139535/234881024,\quad8875147287/369098752,\quad34342961241/1417674752,\quad
 3965647333413/164852924416,\quad262458556702947/10932117831680,\quad
 4834712085897963339757970549010989934328653/201431770043358422725889939500922463846400 .
\]
Each exceeds 24. For a prescribed \(p,b\), the strict support condition with \(\lambda=\alpha h_p(b),\ \nu=(J/t)S_p(b),\ D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\) is \((\lambda+\nu/D_0)L_q^2>A\). The exact caps are found by binary search, with a common sieve through 600,000 for these rows, excluding the separate top row:

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Prime count |
|---:|---:|---:|---:|---:|
| 13 | 1 | 5 | 6,239 | 805 |
| 17 | 1 | 4 | 249 | 46 |
| 17 | 2 | 5 | 69,365 | 6,877 |
| 19 | 1 | 4 | 181 | 34 |
| 19 | 2 | 4 | 571 | 97 |
| 19 | 3 | 5 | 7,235 | 916 |
| 23 | 1 | 4 | 129 | 22 |
| 23 | 2 | 4 | 205 | 37 |
| 23 | 3 | 4 | 293 | 53 |
| 23 | 4 | 4 | 395 | 68 |
| 23 | 5 | 4 | 513 | 88 |
| 23 | 6 | 4 | 653 | 110 |
| 23 | 7 | 4 | 819 | 132 |
| 23 | 8 | 4 | 1,021 | 163 |
| 23 | 9 | 4 | 1,271 | 196 |
| 23 | 10 | 4 | 1,591 | 241 |
| 23 | 11 | 4 | 2,011 | 296 |
| 23 | 12 | 4 | 2,591 | 368 |
| 23 | 13 | 4 | 3,441 | 472 |
| 23 | 14 | 4 | 4,805 | 638 |
| 23 | 15 | 4 | 7,359 | 928 |
| 23 | 16 | 4 | 13,857 | 1,627 |
| 23 | 17 | 4 | 64,339 | 6,433 |
| 23 | 18 | 5 | 45,043 | 4,668 |
| 23 | 19 | 6 | 99,577 | 9,546 |
| 23 | 20 | 8 | 130,119 | 12,161 |
| 23 | 21 | 12 | 180,431 | 16,369 |
| 23 | 22 | 23 | 534,703 | 44,172 |

## Mixed-limit partition

For \(p\ge29\), \(\alpha L_p<A\), so \(\alpha L_pL_q^2>A\) bounds the second prime. If \(\alpha L_pL_q<A\), the ordered vertex sign bounds \(r\); if it exceeds \(A\), a doubled \(E_0\) with \(\alpha h_p(E_0)h_q(E_0)>A\) forces \(b<E_0\) or \(c<E_0\). Equality in the mixed limit is impossible by the odd numerator \(Gpq\) and the even target \(At(p-1)(q-1)\).

The five positive pairs with \(E_0>64\) use the [binary mixed endpoints](v2-twentyone-three-odd-prime.md) and [doubly frozen comparison](v2-eighteen-near.md). The exact sign split for each oriented fixed first exponent is monotone. The positive-gap free exponent bound comes from its first endpoint; the bounded-negative last-prime cap comes from its last endpoint. The slope check for the latter only needs the first prefix because \(H/\sigma\) increases with exponent. If an exceptional last prime divides \(2U_0\) it must divide the fixed exponent factor, and \(H_0/\sigma_0\) exceeds that factor, preserving the nonvanishing step. The resulting envelopes yield the following exact signed two-tail exclusions at \(b\ge b_0,c\ge c_0\). Their remainder contains 519 thin prefixes.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+,C_+,D_+\) | Bit lengths of \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 29,127 | 50,43 | 128 | 139; 6,336; 6,433 | 243,233 |
| 29,131 | 55,46 | 256 | 1,155; 16,631; 16,816 | 257,249 |
| 31,97 | 50,43 | 128 | 128; 1,296; 1,400 | 227,220 |
| 31,101 | 55,46 | 256 | 17,054; 28,949; 29,148 | 268,264 |
| 43,53 | 80,61 | 4,096 | 10,688,752; 8,633,222; 10,693,088 | 333,333 |

Use the [endpoint-spaced negative theorem](v2-twenty-negative.md) for the three negative pairs below. Its first-factor envelope comes from the exact vertex spacing at the given \(R\), and the comparison for smaller retained \(r^d\) uses the smaller exponent cap \(D_T\).

| \(p,q\) | Integer ceiling \(R\) | Excluded quadrant \(b\ge b_*,c\ge c_*\) | \(U_0\) | Retained \(D_T\) |
|---|---:|---:|---:|---:|
| 29,137 | 7,030 | 93,63 | 547,778,693 | 41 |
| 31,103 | 73,453 | 97,72 | 17,211,780,626 | 47 |
| 37,67 | 8,146 | 85,73 | 453,057,599 | 47 |

The 477 remaining prefixes are tested using \(R\) in the uniform last-two bound, not by scanning \(r\). In both signs the [affine ceiling-run inverse](v2-sixteen-p17.md) may use [surrogate weights](surrogate-ceiling.md) and reconstructs the true cofactor before an inverse or terminal equality check.

## Exact replay

Run [the complement checker](verify_v2_twentythree_other.js) under Node.js 18+ with `lower`, `upper`, `near`, `negative`. It follows the [ordinary mixed and fixed-support procedures](v2-five-three-odd-prime.md) including the [positive prefix tail cut](v2-eighteen-other.md). The exact assertions include:

| Scope | Coverage | Ordinary mixed pairs | Ordinary late pairs | Bounded ceiling runs | Terminal checks |
|---|---:|---:|---:|---:|---:|
| Lower regular | 107,563 prescribed low prefixes | 612,721 | 9,168,006 | 1,573,476 | 357 |
| Upper regular | 4,316 fully fixed supports plus ordinary positive pairs | 965,846 | 0 | 286,203 | 1,313 |
| Positive near | 519 thin prefixes | 1,074,651 | 0 | 2,126,936 | 742 |
| Negative thin | 477 thin prefixes | 0 | 0 | 4,379,740 | 1,088 |
| **Total** | Entire complement of the top row | **2,653,218** | **9,168,006** | **8,366,355** | **3,500** |

The affine intervals contain 11,828,994 last-exponent values. The terminal total consists of 915 fully fixed, 108 ordinary mixed and 2,477 bounded inverse tests. All fail.
