# Direct computation of the first decrease

[Generator](prefix.cpp) · [Computed rows](terms.txt) · [Run summary](prefix.txt)

For each $h$ from 1 through 246 the generator starts from $0,1$ and computes the next six terms. It reads no tables, formulas, proposed answers or carry lists. Its output agrees entry by entry with the rows checked by [the carry verifier](verify.cpp). The two methods share the signed collision criterion and the use of boxes. This is an implementation check of the finite result.

| Order | Seventh positive term |
|---:|---:|
| 244 | 14,245,232,861,549 |
| 245 | 14,981,306,408,989 |
| 246 | 14,962,890,868,513 |

The seventh column increases strictly through order 245. The decrease by 18,415,540,476 at the next order answers the strict monotonicity question in [O'Bryant, §7, p. 12](https://arxiv.org/pdf/2312.10910#page=12) negatively. A finite calculation alone says nothing about the frequency of later decreases.

## Reproduce the result

Use a C++17 compiler. The first run computes only the two rows needed to see the reversal. The second computes the entire prefix. Standard output gives $h$ followed by the seven positive terms. Diagnostics go to standard error.

~~~sh
g++ -std=c++17 -O3 prefix.cpp -o /tmp/greedy-prefix
/tmp/greedy-prefix --pair
/tmp/greedy-prefix > /tmp/terms.txt 2> /tmp/prefix.txt
diff -u terms.txt /tmp/terms.txt
diff -u prefix.txt /tmp/prefix.txt
~~~

## Why the search is exact

Number the positive weights already found $w_0=1,\ldots,w_k$. Adjoining $t>w_k$ fails precisely if for some $1\le m\le h$ and integer vector $d$ one has

$$
 mt=\sum_i d_i w_i,\qquad
 \sum_i (d_i)_+\le h,\qquad \sum_i(-d_i)_+\le h-m.
$$

Indeed, cancel common terms from two equal sums of $h$ members. The multiplicities of $t$ must differ by the preceding $B_h$ property after padding with zeros. Conversely, the two signed parts give equal sums with $m$ added copies of $t$ on one side. Zeros fill any unused positions. This is the collision test of [O'Bryant, §3](https://arxiv.org/pdf/2312.10910). Since $mt\le h w_k$, the initial upper bound $h w_k+1$ is admissible.

**Partition.** The procedure `partition` divides the candidate interval $[w_k+1,h w_k]$ into sets

$$
 x+\sum_i [0,a_i]w_i
$$

with integer coordinates. At weight $w_j$ write the remaining length $L=nw_j+r$ with $0\le r<w_j$. The offsets from zero through $L$ consist of $n$ full blocks with digit $0$ through $n-1$ and offsets $0$ through $w_j-1$, then one block with digit $n$ and offsets $0$ through $r$. Repeat on the remaining offsets. The last weight is one.

**Whole boxes.** Let $z=x+\sum_i a_iw_i$. A signed representation $d$ of $mx$ extends to every candidate in the box by adding $m$ times its digit vector. The negative budget is tightest at the bottom and the positive budget at the top. It therefore suffices to test $\sum_i(-d_i)_+\le h-m$ and $\sum_i(d_i+ma_i)_+\le h$.

**Signed recursion.** In `witness`, let $y,Z$ be the remaining bottom and top sums, initially $mx,mz$. Put $P=h,N=h-m$ at the start. At weight $w_j$ reject if $y<-Nw_j$ or $Z>Pw_j$. At $j=0$ this test is exact since $w_0=1$ and $Z-y=ma_0$. Otherwise enumerate every bottom coefficient $d$ satisfying

$$
 \max\left(-N,\left\lceil\frac{Z-ma_j w_j-Pw_{j-1}}{w_j}\right\rceil\right)
 \le d\le
 \min\left(P-ma_j,\left\lfloor\frac{y+Nw_{j-1}}{w_j}\right\rfloor\right).
$$

These bounds follow from the separate budgets and the largest remaining weight $w_{j-1}$. For each choice put $e=d+ma_j$. Subtract $dw_j$ from $y$ and $ew_j$ from $Z$, and reduce $N,P$ by $(-d)_+,(e)_+$ respectively. Recurse at $j-1$. This checks the entire range of possible coefficients.

**Finding the minimum.** The procedure `visit` tries $m=1,2$ on a nonsingleton box. If neither certifies it, bisect a longest digit range and search both halves. At a singleton try *every* multiplicity with $m\le h$ and $mx\le hw_k$. A singleton with no witness becomes the new best admissible candidate. Discarding a box whose minimum already reaches the best candidate cannot lose a smaller answer. The separate singleton test makes the search complete even if large multiplicities are needed.

**Arithmetic.** The bound $w_{j+1}\le h w_j+1$ gives $w_5\le904574952931$ and $w_6\le222525438421027$ at $h\le246$. Thus even $h w_6<5.5\cdot10^{16}$. The digit widths are at most $h$ by the same bound. In a signed recursion that passes its initial range test, the residuals are bounded in absolute value by $h w_j$, since $y\le Z$. The coefficients $d,e$ have absolute value at most $h$. These bounds leave room in signed 64-bit arithmetic for all products and intermediate sums. The smaller counters, widths and coefficients fit in signed 32-bit arithmetic.
