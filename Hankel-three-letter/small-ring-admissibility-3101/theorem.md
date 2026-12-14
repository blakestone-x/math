# Three-letter Hankel words: a localization criterion and the small-ring threshold

For a word $w$ over a nonzero commutative ring $R$ with identity put
$$
 h_n(w;s)=\det(w_{s+i+j})_{0\le i,j<n},\qquad h_0(w;s)=1.
$$
Call $w$ admissible if $h_n(w;s)\ne0$ in $R$ for every order $n\ge1$ and shift $s\ge0$ for which the defining factor lies in the word. For an infinite word these quantifiers are unrestricted. **Nonzero does not mean invertible.**

**Conclusions.**

1. For every $\mathbb F_3$-algebra $R$, the alphabet $a+b\mathbb F_3$ supports an infinite admissible word if and only if $R[1/b]\ne0$ and $a/b$ is outside the prime field there. The necessity includes zero divisors and non-Noetherian rings.
2. The least cardinality of a ring supporting an infinite admissible word on at most three letters is **nine**. Among rings of order nine, the field, the split algebra and the dual numbers work, but $\mathbb Z/9$ does not. The successful alphabets are exactly the affine $\mathbb F_3$-lines avoiding zero with **unit** direction in those three algebras.
3. Every 55 consecutive entries of an integer word on at most three values contain a shifted Hankel determinant divisible by 9; the analogous sharp threshold for 8 is 37. These are divisibility results, **not** zero determinants over the integers. They exclude a single-modulus certificate at these moduli, not a combination of moduli or an integer solution.

## 1. One paperfolding pencil

Use the sequence of [C. Shallit and J. Shallit, Section 2 and Proposition 4](https://arxiv.org/pdf/2612.10148v2):
$$
 \lambda_{2j}=(-1)^j,\qquad \lambda_{2j+1}=\lambda_j,\qquad
 d_j=(\lambda_{j+1}+\lambda_{j+2})/2\in\{-1,0,1\}.
$$
At every shift and order the integer polynomial
$$
 P(X)=h_n(d+X;s)=A+B X
$$
has degree at most one: terms taking two columns from the constant part vanish. For each prime $p\equiv3\bmod4$, $A,B$ are **not both divisible by $p$**.

Here is the argument to identify the exact input. Shallit and Shallit's Lemma 3, based on [Adiceam–Badziahin, Theorems 1.1 and 2.2](https://arxiv.org/abs/2509.12826v3), states that for a nonzero polynomial $Q$ over $\mathbb F_p$ divisible by $X^2-1$, the sequence $Q(T)\lambda$ cannot vanish for $\deg Q$ consecutive terms starting at index at least 1, where $T$ is the forward shift. If the Hankel matrix $M$ of $d$ has a nonzero kernel vector $v$ of coordinate sum zero, apply this to
$$
 Q(X)=(1+X)\sum_{j=0}^{n-1}v_j X^j.
$$
It has degree at most $n$ and would give $n$ consecutive zeros starting at $s+1$. Thus no such vector exists. If $M$ is invertible, $P(0)\ne0$; otherwise choose a nonzero kernel vector $v$, which must have nonzero sum. Multiplying $(M+\mathbf1\mathbf1^{\mathsf T})u=0$ on the left by $v^{\mathsf T}$ forces $u$ to have sum zero, whence $Mu=0$ and $u=0$. Thus $P(1)\ne0$ in the singular case. This pencil property is already in the cited proof; it does not require a separate Dakota certificate.

For **any** integer sequence $u$, with $A,B$ now defined by the corresponding affine determinant, homogeneity gives in $R$
$$
 h_n(a+bu;s)=b^{n-1}(b A+a B). \tag{1}
$$
No division by $b$ was used.

**Sufficiency, including prime powers.** Suppose $p\equiv3\bmod4$ is prime, $p^e=0$ in $R$ for some $e\ge1$, $S=R[1/b]\ne0$, and $a/b$ is not in the image of $\mathbb Z$ in $S$. Use $u=d$. In $S$, the right side of (1) is $b^n(A+B a/b)$. If $p\nmid B$, then $B$ is a unit with inverse in the prime subring, so a zero would force $a/b$ into that subring. If $p\mid B$, then $A$ is a unit and $B a/b$ nilpotent, so their sum is a unit. Nonvanishing in $S$ implies nonvanishing in $R$.

## 2. Necessity in characteristic three

**Four-row lemma.** For every $\mathbb F_3$ word, every $m\ge1$ and every starting shift $s_0\ge0$, there is a zero among
$$
 m\le n\le m+3,\qquad s_0\le s\le s_0+2m+4,
$$
provided all those factors are defined.

Write $h_i(s)=h_i(w;s)$. Suppose all those entries are nonzero, and put $I=[s_0,s_0+2m+4]$ in integer coordinates. Desnanot–Jacobi gives
$$
 h_{j+1}(s)h_{j-1}(s+2)=h_j(s)h_j(s+2)-h_j(s+1)^2. \tag{2}
$$
Every nonzero element squares to 1. For $j=m+1,m+2$ the right side is nonzero, so $h_j(s+2)=-h_j(s)$ and the right side equals $-2=1$, whenever $s,s+2\in I$. Call this relation anti-periodicity on the interval. Taking $j=m+1$ gives $h_m(s+2)=h_{m+2}(s)$, so row $m$ is nonzero and anti-periodic on $[s_0+2,\max I]$.

Descend through $j=m,m-1,\ldots,2$. If rows $j+1,j$ are nonzero and anti-periodic on $[L,\max I]$, (2) gives $h_{j-1}(s+2)=h_{j+1}(s)$ throughout $L\le s\le\max I-2$. Hence rows $j,j-1$ have the same properties on $[L+2,\max I]$. Row 1 is therefore anti-periodic on the last five positions of $I$, while row 3 is nonzero there (given or obtained in the descent). At the first of those five positions the order-three Hankel matrix has opposite first and third rows, a contradiction.

**Localization theorem.** Let $R$ be an $\mathbb F_3$-algebra. Sufficiency was proved in Section 1. For necessity let $w_i=a+b u_i$ with arbitrary $u_i\in\mathbb F_3$, represented by integers. If $S=0$, then some $b^k=0$ and (1) gives a zero at order $k+1$. Otherwise, if $a/b=c\in\mathbb F_3$ in $S$, then for a single integer $k\ge0$,
$$
 b^k(a-cb)=0 \quad\text{in } R .
$$
Consequently (1) gives $h_n(w;s)=b^n h_n(c+u;s)$ **in the original ring** for all $n\ge k+1$ and all $s$. The scalar determinant on the right uses only $\mathbb F_3$. Take $m=k+1$ in the four-row lemma. This consumes the full torsion exponent; a zero merely after localization would not suffice.

The step $b$ need not be a unit for this theorem. For instance, in $\mathbb F_3[t]$ one may take $a=1,b=t$. In a ring of characteristic 9 with **unit** $b$, the same prime-subring test is necessary and sufficient: sufficiency is Section 1, and a scalar $a/b$ would reduce the whole question, by unit scaling, to the $\mathbb Z/9$ exclusion below. No general converse at higher prime powers is asserted.

## 3. Classification through order nine

In characteristic three and order nine the additive space has dimension two. An affine line $a+b\mathbb F_3$ with $b$ a unit is successful precisely when it avoids zero. For a nonunit direction, localization is zero in the dual numbers and is only $\mathbb F_3$ in the split algebra. The field has no nonzero nonunits. There are respectively $8,4,6$ successful triples in $\mathbb F_9,\mathbb F_3^2,\mathbb F_3[t]/(t^2)$: the number of unit directions is the number of units divided by two, and each gives two translates avoiding zero. In the exhaustive test, three distinct elements $x,y,z$ in dimension two are collinear precisely when $x+y+z=0$; a direction is $x-y$.

The remaining assertions use the finite exhaustion in Section 4. The maxima below refer to alphabets of at most three letters. For a ring with successful triples, the finite column refers only to **unsuccessful triples** of nonzero letters. A one- or two-element alphabet can always be enlarged to an unsuccessful triple there: extend a pair by a nonzero element off its unique affine line. Zero letters themselves are excluded by order one.

| Ring | Code | Finite maximum | Successful triples |
|---|---|---:|---:|
| $\mathbb F_2,\mathbb F_3$ | by hand | 2, 4 | 0 |
| $\mathbb Z/4$ | Z4 | 24 | 0 |
| $\mathbb F_4$ | F4 | 15 | 0 |
| $\mathbb F_2^2$ | F2^2 | 16 | 0 |
| $\mathbb F_2[t]/(t^2)$ | D4 | 21 | 0 |
| $\mathbb F_5,\mathbb Z/6,\mathbb F_7$ | Z5, Z6, Z7 | 17, 26, 27 | 0 |
| $\mathbb Z/8$ | Z8 | 36 | 0 |
| $\mathbb F_8$ | F8 | 35 | 0 |
| $\mathbb F_2[x,y]/(x,y)^2$ | N08 | 37 | 0 |
| $\mathbb F_2[t]/(t^3)$ | N18 | 58 | 0 |
| $(\mathbb Z/4)[t]/(2t,t^2)$ | R08 | 38 | 0 |
| $(\mathbb Z/4)[t]/(2t,t^2-2)$ | R18 | 38 | 0 |
| $\mathbb F_2^3$ | F2^3 | 47 | 0 |
| $\mathbb F_4\times\mathbb F_2$ | F4x2 | 47 | 0 |
| $\mathbb F_2[t]/(t^2)\times\mathbb F_2$ | D4x2 | 47 | 0 |
| $(\mathbb Z/4)\times\mathbb F_2$ | Z4x2 | 38 | 0 |
| $\mathbb Z/9$ | Z9 | 54 | 0 |
| $\mathbb F_3^2$ | F3^2 | 38 | 4 |
| $\mathbb F_3[t]/(t^2)$ | D9 | 49 | 6 |
| $\mathbb F_9$ | F9 | 40 | 8 |

For $\mathbb F_2$ every term must be 1, so length two is sharp. Over $\mathbb F_3$ the order-two condition forces $w_{s+2}=-w_s$ and thus length five fails; $1,1,-1,-1$ attains four.

**Why this list suffices.** The additive exponent is the characteristic, since $m1=0$ implies $mx=0$ for every $x$. A cyclic additive group therefore gives the corresponding integer residue ring. This covers prime orders and six. The other possibilities at orders four and nine are two-dimensional unital algebras over the prime field: adjoining a nonscalar gives a quadratic quotient, hence the field, split or dual algebra according to factorization.

At order eight and characteristic four the additive group is $C_4\times C_2$. Adjoin an order-two element $t$ outside the prime subring. Then $t^2$ is one of $0,2,t,t+2$. The first two cases are R08 and R18. In the last two, $t$ or $t+2$ is a nontrivial idempotent, yielding the product of orders four and two with characteristic four. Here a nontrivial idempotent $e$ gives the decomposition $R=eR\times(1-e)R$.

At order eight and characteristic two, a nontrivial idempotent again gives a product from the list. Otherwise an element of degree three presents the ring as a cubic quotient; the irreducible case is $\mathbb F_8$, coprime factors would give a product, and the remaining case is a cubed linear factor. If there is no element of degree three, each nonscalar has a quadratic minimal polynomial. An irreducible one would embed $\mathbb F_4$, impossible in dimension three over $\mathbb F_2$; two distinct roots would give a nontrivial idempotent. Hence every square lies in $\mathbb F_2$. The square map has a two-dimensional kernel. For a basis $x,y$ of that kernel write $xy=ux+vy$ there. Multiplying by $x$ and $y$ gives $vxy=uxy=0$, so $xy=0$. This is N08.

## 4. Reproducible exhaustion

Run in this directory with a C++17 compiler supporting unsigned 128-bit integers and with Python 3:

```sh
g++ -O3 -std=c++17 verify.cpp -o verify
./verify > result.txt
diff -u replay.txt result.txt
python3 check.py < result.txt
```

The last output should match [checks.txt](checks.txt). Optional single groups for the C++ executable are small, eight, products, z9, split, dual and field. The Python check expects the full transcript.

**Alphabets.** [verify.cpp](verify.cpp) goes through all three-element subsets of the nonzero elements. Only ring automorphisms and multiplication of every letter by the same **unit** are used to reduce the search. The former carry determinants to their images; the latter multiply order $n$ by a unit to the $n$th power. Automorphisms are obtained by testing all permutations fixing zero against both operation tables. Neither quotienting by a nonunit nor replacing nonzero by unit is allowed. The successful triples from Section 3 are marked infinite by proof, not by an unfinished search.

**Words.** Begin with all three one-letter words. Given the sorted list $A_n$ of admissible length-$n$ words over the triple, a length-$(n+1)$ candidate must have both its prefix and suffix in $A_n$. Conversely those two conditions cover every proper factor. Thus for even length no further test is needed, and for odd length only the determinant of the whole candidate is tested. Every candidate is generated once by matching the length-$(n-1)$ overlap. Specifically, with digits $0,1,2$ indexing the three letters, the suffix of a prefix of code $v$ and first digit $c$ has code $t=v-c3^{n-1}$. Match each code in $A_n$ between $3t$ and $3t+2$, and append its final digit to $v$. For each fixed $c$, the targets increase strictly, so a forward scan suffices. The lists are checked sorted and duplicate-free. An **empty next list** certifies the maximum. The program fails rather than truncating on its size guards; the guards permit at most 79 ternary digits, with $3^{79}<2^{128}$, and order at most 40.

**Determinants.** For product rings the determinant is nonzero exactly when some component determinant is nonzero. The listed local factors have the property that every product of three nonunits vanishes, also checked directly from the tables. Exchange rows and columns to pivot on any unit and clear below it, only scaling the determinant up to a unit. If no unit remains, a block of size at least three has zero determinant by the permutation expansion. Sizes two and one are evaluated directly. Thus the test never divides by a zero divisor. Reading digits in the reverse order reverses both axes of a Hankel matrix and leaves its determinant unchanged.

**Encodings and output.** Single residue rings use the natural digits except Z6, encoded as a product. Products use the first coordinate least significant, in the factor order in the code: $(2,3)$ for Z6, $(4,2)$ for F4x2, $(2,4)$ for D4x2 and Z4x2, and equal-size coordinates for the field powers. Polynomial bases use the constant coefficient least significant. Field moduli in orders $4,8,9$ are $t^2+t+1,t^3+t+1,t^2+1$, respectively. N08 uses bits for $1,x,y$, N18 for $1,t,t^2$, and R08/R18 for $1,t,2$.

Each finite row of [replay.txt](replay.txt) gives ring code, triple representative, orbit size, maximum length, number of words at that length for that representative, total admissible words for that representative including the empty word, and the first longest witness. There are 157 rows, 154 finite, with 122,264,035 admissible words counted across the finite representatives, including one empty word per representative. These are not distinct words across alphabets.

[check.py](check.py) separately evaluates **38,930** shifted determinants in the 154 displayed witnesses, without pivoting or division. If $M$ is a leading principal block, $v$ the bordering vector and $z$ the new diagonal, the next characteristic polynomial is the polynomial part of
$$
 \det(XI-M)\left(X-z-\sum_{j\ge0} v^{\mathsf T}M^jv\,X^{-j-1}\right).
$$
This is the block determinant identity over formal Laurent series in $1/X$, where $XI-M$ is invertible. For a block of size $k$, terms with $j\ge k$ cannot affect the polynomial part. The constant coefficient tests the determinant up to sign. This check establishes the displayed lower witnesses, not the upper bounds.

## Scope and sources

The finite integer alphabet question was solved by [C. Shallit and J. Shallit](https://arxiv.org/abs/2612.10148v2); their postscript gives a seven-letter example. The three-real-letter result is due to [Cavalcante using Lunnon's Dakota word](https://zenodo.org/records/21728308). The [finite-field result and prior small cutoffs](https://github.com/blakestone-x/math/blob/ded1c82125605eb3a54a8d094279fcb6fc2c16e7/Hankel-zero-avoiding/hankel-minimum-field-782.md) are existing project results. The present computation rechecks those field cases and extends the comparison to rings with zero divisors. Literature check: 14 December 2026; no priority assertion.

A ring homomorphism applied to ordinary integers lands in a cyclic subring. In particular the successful order-nine algebras do not provide a three-integer-letter construction by direct specialization: their scalar image has at most three values, where the prime-field obstruction applies. Nor does a vanishing residue imply integer vanishing. The simultaneous three-integer-letter problem remains outside these results.
