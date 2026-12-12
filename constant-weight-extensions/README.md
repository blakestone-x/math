# Upper bounds for 36 binary constant-weight codes

*Blake Stone math project · 12 December 2026 · AI-assisted proof draft awaiting independent review*

Two examples of the proposed bounds are **$A(28,10,13)\le 2429$** and **$A(32,12,11)\le 564$**. Each removes nine words from the upper limit in [Andries Brouwer's table](https://aeb.win.tue.nl/codes/Andw.html). The proof uses integer counts of words with specified patterns of bits. A single argument works for all 36 entries.

## Theorem and comparison

Write $A(N,d,w)$ for the largest number of $w$-subsets of an $N$-set such that any two distinct members have intersection at most $w-d/2$. This is the maximum size of a binary code with length $N$, constant weight $w$ and minimum Hamming distance at least $d$ for even $d$.

**Theorem.** The last column gives upper bounds for $A(N,d,w)$, in the order of the weights in each row. The comparison column records the upper bounds displayed in Brouwer's distance-10, 12 and 14 tables on 12 December 2026. The bounds do not settle the exact values. No claim of priority over other work is intended.

| Length $N$ | Distance $d$ | Weights $w$ | Table upper bounds | Upper bounds here |
|---:|---:|---|---|---|
| 23 | 10 | 10, 11 | 116, 135 | 115, 133 |
| 24 | 10 | 9, 10, 11 | 116, 170, 222 | 115, 168, 221 |
| 25 | 10 | 9, 10 | 157, 262 | 154, 260 |
| 26 | 10 | 9 | 213 | 212 |
| 28 | 10 | 12, 13, 14 | 1977, 2438, 2628 | 1969, 2429, 2624 |
| 29 | 10 | 11, 12 | 2036, 3091 | 2032, 3083 |
| 30 | 10 | 11 | 2924 | 2920 |
| 27 | 12 | 12, 13 | 139, 155 | 137, 154 |
| 28 | 12 | 11, 12, 14 | 147, 198, 264 | 146, 196, 263 |
| 29 | 12 | 10, 11, 12, 13 | 126, 197, 298, 441 | 125, 195, 297, 437 |
| 30 | 12 | 10, 11, 12 | 159, 268, 492 | 155, 266, 487 |
| 31 | 12 | 10, 11 | 197, 380 | 194, 379 |
| 32 | 12 | 10, 11 | 245, 573 | 240, 564 |
| 31 | 14 | 14, 15 | 167, 183 | 164, 180 |
| 32 | 14 | 13, 14, 15, 16 | 183, 233, 277, 295 | 181, 231, 275, 294 |

## Reproduce the checks

Run `python3 -B verify.py` in this directory with Python 3.10 or newer. The [verifier](verify.py) reads [integer certificates](certificates.py) and uses only the standard library. The [recorded output](verification.txt) gives the maximum rational coefficient and a maximizing overlap for each bound. The calculation checks 109 rows, 871 conditional counts including diagonals and 250 strict inequalities. Two entries improve further by shortening.

The first two output lines after the heading audit the [earlier length-32 proof](../constant-weight-32-12-neighbors/README.md). For those ten rows we independently count completions of both words, including every marked pattern with sign zero. All 20 final coefficients agree exactly with the [earlier output](../constant-weight-32-12-neighbors/verification.txt). These older bounds are separate from the 36 above.

## Proof

### Marking coordinates

Suppose a code of size $M$ exists. In [the data](certificates.py) each key gives $(N,d,w,\text{table upper bound},M)$. Each row under that key gives

$$
(a,b,((\ell_1,c_1),\ldots,(\ell_p,c_p)),\alpha,\beta,(A,B,C,D,E,F,G),\lambda).
$$

Choose $a+b+\sum_i\ell_i$ distinct coordinates uniformly in order. Let $n$ be the number of unused coordinates. For each word $X$ define $h_X$ by the following rules.

1. Require a one at each of the first $a$ marks and a zero at each of the next $b$. If this fails set $h_X=0$.
2. Split the remaining marks into the given blocks. A block $(\ell,c)$ accepts the string $1^c0^{\ell-c}$ with factor $(-1)^{\ell-1}$ and its bitwise complement with factor $1$. All other strings have factor zero. Multiply the factors, with empty product one.

For instance, $(3,1)$ accepts 100 and 011 with the same sign, while $(2,1)$ takes the difference of the two orientations 01 and 10. The earlier all-zero and all-one blocks correspond to $c=0$.

Over the unused coordinates define

$$
Z=\sum_X h_X,\qquad U_i=\sum_{X\ni i} h_X,\qquad
\bar U=\frac1n\sum_i U_i,\qquad V=\frac1n\sum_i(U_i-\bar U)^2.
$$

Set $z=Z-\alpha$ and $t=\bar U-\beta$. The quantity for the row is

$$
q=A+Bz+Ct+Dz^2+Ezt+Ft^2+GV.
$$

We prove that every $q$ is nonnegative but the sum of their expectations with positive multipliers $\lambda$ is negative.

### The integer restriction

Write $x_X$ for the number of unused ones in word $X$. For each marked string $u$ with nonzero sign this weight is $x_u=w-|u|$, where $|u|$ counts the ones in $u$. Take any such weight $k$ and put $g=\gcd_u(x_u-k)$ over these strings. Then

$$
j=nt=\sum_X h_X x_X-n\beta\equiv kZ-n\beta\pmod g.
$$

If $g=0$ this is equality. Let $r$ be the residue of $j$ modulo $n$ in $[0,n-1]$. The integers $U_i$ have sum $j+n\beta$, so $n^2V\ge r(n-r)$. Indeed, two integers differing by at least two can be moved one unit closer to each other to decrease their sum of squares. At minimum the entries take two consecutive values, or just one when $r=0$.

Since $G\ge0$, we need only check

$$
n^2(A+Bz+Dz^2)+n(C+Ez)j+Fj^2+Gr(n-r)\ge0.
$$

The verifier runs through $-M\le Z\le M$. For $g>0$ it separates the allowed $j$ by residue modulo $\operatorname{lcm}(n,g)$, fixing $r$. When $F>0$ the two integers of that progression bracketing the vertex suffice. When $F=0$ all supplied rows have $C=E=0$. Pure nonnegative multiples of $z^2$ are immediate. This proves nonnegativity for every marking.

### Direct pair count

Choose $X,Y$ independently and uniformly in the code, allowing equality. Write $x,y$ for their unused weights and $p$ for their unused overlap. Define

$$
z_X=Mh_X-\alpha,\qquad t_X=Mh_Xx/n-\beta,
$$

and define $z_Y,t_Y$ using $Y$. For fixed marks, averaging the following polynomial over the two words gives exactly $q$.

$$
P=A+Bz_X+Ct_X+Dz_Xz_Y+Ez_Xt_Y+Ft_Xt_Y
 +GM^2h_Xh_Y\left(\frac pn-\frac{xy}{n^2}\right).
$$

For the last term, the average of $M^2h_Xh_Yp/n$ is $n^{-1}\sum_i U_i^2$ and the average of $M^2h_Xh_Yxy/n^2$ is $\bar U^2$.

For a fixed ordered pair of overlap $s$, let $P_s$ be the average over random marks. Uniformly permuting the coordinates sends that pair uniformly to **all** ordered weight-$w$ pairs of overlap $s$, by transitivity. Thus we may fix the marks and count all such pairs in the ambient space. For their marked strings $u,v$, let $e$ count their common ones. On the unused coordinates, $p=s-e$, $x=w-|u|$ and $y=w-|v|$. The number of completions is

$$
\frac{n!}{p!\,(x-p)!\,(y-p)!\,(n-x-y+p)!},
$$

with value zero if any factorial argument is negative. The verifier weights $P$ by these integers and checks that their sum over $u,v$ is $\binom Nw\binom ws\binom{N-w}{w-s}$. The calculation includes the diagonal $s=w$.

As a cross-check, the verifier also fixes the pair and samples the marks without replacement. In terms containing $h_X h_Y$, each block uses one of the classes $11,10,01,00$ at its last $\ell-c$ marks and the opposite class at its first $c$ marks. If a class of size $m$ supplies $r$ specified positions, it contributes the falling factorial $(m)_r$ to the number of ordered samples. The terms with a single sign use just the two classes of one word. This second count agrees with the completion count for all 871 new conditional averages and 110 from the earlier two proofs.

Let $\pi_s$ denote the proportion of ordered **distinct** codeword pairs with overlap $s$. The chance of drawing the same word twice is $1/M$. Therefore, indexing rows by $i$,

$$
0\le \sum_i\lambda_i\mathbb E[q_i]
=\sum_{s=0}^{w-d/2}\pi_s H(s),\qquad
H(s)=\sum_i\lambda_i\frac{P_{i,w}+(M-1)P_{i,s}}{M}.
$$

Every recorded maximum of $H$ is strictly negative, a contradiction since the $\pi_s$ sum to one. Any larger code contains an $M$-word subcode. Thus each direct upper bound is $M-1$.

### Two further reductions

Averaging the numbers of words using each coordinate gives a coordinate contained in at least $Mw/N$ words. Keeping those words and deleting that coordinate preserves distance and reduces weight by one. The direct bounds 196 and 195 hence give

$$
A(29,12,13)\le\left\lfloor\frac{29\cdot196}{13}\right\rfloor=437,\qquad
A(30,12,12)\le\left\lfloor\frac{30\cdot195}{12}\right\rfloor=487.
$$

These supersede the direct bounds of 439 and 488 in the output, completing the proof.

## Worked example at distance 14

Take $N=32,w=16,M=295$. Only three rows are needed to exclude this size.

* Require two marked ones and take $z=Z-71$. The first quantity is $-26-62z+34z^2+225V$. Its part without $V$ can be negative only at $z=0,1,2$. Each surviving word has 14 ones left among 30 coordinates. At those three values $14Z$ has residue $4,18,2$ modulo 30, respectively. The variance term contributes at least $26,54,14$, precisely covering each deficit.
* Use two blocks $(2,0)$ and take $V$ itself.
* Use one block $(3,0)$ and take $t^2-t+V$ with $t=\bar U-33$. This is the average of the nonnegative integers $(U_i-33)(U_i-34)$.

Use respective multipliers $1,13493,6257$. The pair count gives, for $0\le s\le9$,

$$
50344H(s)=-3762242743944+1373514605925s
 -378213597699\binom{s}{2}+59717816361\binom{s}{3}.
$$

The largest value of this integer expression is $-2481513$ at $s=7$, proving $A(32,14,16)\le294$.

## Search and remaining question

The search used linear programming to choose the coefficients of the marked polynomials. It started with a subset of integer test points, added violated inequalities and converted candidate solutions to integers. The full lattice check matters. For $(24,10,9)$ an early candidate was negative on a lattice point away from the tested center. Adding further inequalities produced the valid replacement in the data. The proof relies only on the final integer certificates.

The search did not improve the previous bounds at length 32 and distance 12 for weights 14, 15 or 16. A concrete next target is to exclude 2,643 words at weight 16. Can a joint count for two overlapping choices of marks force stricter variance constraints than those available from either choice separately?
