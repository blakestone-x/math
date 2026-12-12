# Counting minimal preperiods and periods of integral Stirling transforms

**Scope.** For each fixed modulus $m$, consider the finite set of **distinct infinite sequences modulo $m$** obtained from
$$
\sum_{n\ge0} a_n t^n/n!=G(e^t-1),\qquad G\in\mathbb Z[[y]].
$$
We give every cell of the joint distribution of the *least* onset $M$ (indices start at 0) and *least* eventual period $P$. These two statistics are independent for the uniform law on this set. At $m=2^e$, $e\ge4$, exactly one quarter have both maximal onset and maximal period. At $m=p^e$ for fixed odd $p$, the corresponding proportion tends to
$(1-1/p)(1-p^{-(p-1)})$ as $e\to\infty$. We also give exact stabilized tails for both deficits.

**Prior work.** Peter Bala's July 2022 general conjecture appears at [A000670](https://oeis.org/A000670/internal) and [A354242](https://oeis.org/A354242/internal). The universal period bound is **already proved**. See [Benjamin Schreyer, JIS 28 (2025), Corollaries 10–11](https://cs.uwaterloo.ca/journals/JIS/VOL28/Schreyer/schreyer7.pdf) for Fubini numbers, [Payam Danesh, 2026](https://doi.org/10.33774/coe-2026-4d6jr) on weighted Stirling transforms and Bala's conjectures, and [Ahaan Kallat, arXiv:2609.07238](https://arxiv.org/abs/2609.07238) for the general Carmichael period and shifted Gauss congruences. The question here is enumeration, not a new claim to the period bound or to a specific OEIS sequence's minimal period. The Newton evaluation argument uses the classical idea of $p$-orderings; all required details are below. No priority claim is made.

## 1. The exact census

Use $v=v_p$, $f(i)=v_p(i!)$, $[x]_+=\max(x,0)$. Fix $p^e\Vert m$, integers $L\ge0$, $T\ge1$. Define
$$
 A=\sum_{i\ge0}[e-i-f(i)]_+,\qquad
 B=\sum_{i\ge0}[e-i-1-v(T)-f(i+r)]_+,
 \qquad r=\begin{cases}2&p=2,\ 2\mid T,\\1&\text{otherwise.}\end{cases}
$$
Define $Z(0)=A$. For $L>0$, compute $Z(L)$ by the following finite recursion:

* Start with the sorted list $D$ of $e$ copies of $e$. Let $U$ contain $p-1$ copies of each $i+f(i)$ for $0\le i<e$.
* Repeat $e$ times: let $b_0,\ldots,b_{e-1}$ be the smallest $e$ entries of the multiset union $U\uplus D$ in sorted order; replace $D_i$ by $\min(e,L+i+b_i)$ simultaneously.
* Set $Z(L)=\sum_{i=0}^{e-1}(e-D_i)$.

Then the number with $M\le L$ and $P\mid T$ is
$$
 C_m(L,T)=\prod_{p^e\Vert m}
 p^{A-Z(L)+\gcd(T,p-1)(A-B)}. \tag{1}
$$
The total count is $\prod p^{pA}$. For **exactly** $(L,T)$ take
$$
 \sum_{d\mid T}\mu(T/d)\big(C_m(L,d)-C_m(L-1,d)\big),
$$
where $C_m(-1,d)=0$. Only $0\le L\le R=\max_{p^e\Vert m} e$ and $T\mid\lambda(m)$ occur, and every such pair occurs. At $m=1$ use $R=0,\lambda(1)=1$.

## 2. From sequences to polynomial evaluations

Write $G(y)=\sum g_j y^j$. Since $a_n=\sum_{j\le n}g_j j! S(n,j)$ with $S$ the Stirling numbers of the second kind, terms with $m\mid j!$ vanish. Expanding $(e^t-1)^j$ shows that the family is exactly all sums $\sum_{x=0}^{m-1} c_x x^n$ over $\mathbb Z/m$ ($0^0=1$); conversely use $G(y)=\sum c_x(1+y)^x$. CRT makes the prime-power families independent, since any local polynomials may be combined coefficientwise.

The nonunits at $p^e$ vanish from index $e$ onward; the unit part is periodic from 0 with period dividing $\lambda(p^e)$. A shift $T$ agrees from $L$ iff $P\mid T$ and $M\le L$: any eventual shift preserves the unit part everywhere, and a finitely supported transient periodic from $L$ must vanish from $L$. This reasoning applies componentwise. For existence, take a unit $u$ of order $T$ modulo $m$ (in a finite abelian group, combine elements of maximal order at each prime by taking their prime-power parts and multiplying). Add to $u^n$ the transient $p^{e-L}p^n$ in just one component with $e=R$. The last nonzero transient term for $L>0$ is at $L-1$. In particular for $2^e$, $e\ge3$, use $u=5^{2^{e-2}/T}$ since $v_2(5^{2^k}-1)=k+2$ by squaring. Modulo 16, $5^n+2^n$ attains $(4,4)$.

Fix $q=p^e$ and write $F$ for the module of polynomial functions modulo $q$ on all residues. With $h(x)=x^L(x^T-1)$, the coefficient vectors $c$ giving an admissible sequence are precisely the orthogonal complement of $hF$: the shift equations pair $c$ with $h(x)x^j$ for every $j\ge0$. Two vectors give the same sequence iff their difference annihilates $F$. Hence the desired count is $|F|/|hF|$, since $|V^\perp|=q^q/|V|$ for a submodule of $(\mathbb Z/q)^q$ (sum the additive character $\exp(2\pi i\,c\cdot v/q)$ over both variables in either order).

Both function modules split across the $p$ residue classes modulo $p$: $1-(x-a)^{e\lambda(q)}$ is the indicator of $a\bmod p$. Thus cardinalities multiply over classes.

## 3. Weighted Newton rule and the unit classes

For a class $S$, greedily choose $x_i\in S$ minimizing
$$
 d_i=\min_{x\in S}\left(v(h(x))+\sum_{j<i}v(x-x_j)\right)
$$
using integer representatives, capping costs at $e$ and setting $v(0)=\infty$. Stop at cost $e$. The base-$p$ logarithm of the size of the restricted image $hF$ is $\sum_i[e-d_i]_+$. Indeed the weighted Newton columns $h(x)\prod_{j<i}(x-x_j)$ span by monicity before weighting, vanish at earlier points, and have order $p^{e-d_i}$ attained at $x_i$. Evaluating a relation successively at the chosen points forces every column's coefficient to be a multiple of its order. Subsequent columns after stopping vanish. One may replace the weight by any function with the same pointwise capped valuations.

For weight 1 on $a+p\mathbb Z$, choose $x_i=a+pi$. The costs are $i+f(i)$ because a product of $i$ consecutive integers is divisible by $i!$, with equality in valuation available at $i,i-1,\dots,1$. Thus each class contributes $A$ to $\log_p|F|$.

Among unit classes exactly $g=\gcd(T,p-1)$ satisfy $a^T=1\bmod p$ by cyclicity; the others have unchanged costs for $h$. On each good class for odd $p$, lift $a$ to $z$ with $z^{p-1}=1\bmod p^e$ by the simple-root lifting rule (the derivative is a unit, determining each next digit). Then $z^T=1\bmod p^e$ by uniqueness of the lift of 1 under $X^{p-1}-1$. Writing $x=z+py$, one gets, capped at $e$,
$$v(h(x))=1+v(T)+v(y).$$
Indeed, for $x^T-z^T$ raising units congruent modulo $p$ to an exponent prime to $p$ preserves their difference valuation by factoring; raising to $p$ adds one by binomial expansion for odd $p$. The same formula holds for $p=2$, $T$ odd, $z=1$. Take $y_i=i+1$; the valuation of $y(y-1)\cdots(y-i)$ is minimized there, giving $d_i=1+v(T)+i+f(i+1)$.

For $p=2$ and even $T$, write $x=1+2y$. The first squaring gives $x^2-1=4y(y+1)$, and each further squaring adds one to the valuation since odd squares are $1\bmod 8$. Hence
$$v(h(x))=1+v_2(T)+v_2(y(y+1)).$$
The same ordering now minimizes $(y+1)y(y-1)\cdots(y-i)$, giving $d_i=1+v_2(T)+i+f(i+2)$. Thus every good class contributes $B$ to the image logarithm, including the exceptional dyadic case.

## 4. The transient class and independence

On $p\mathbb Z$, $v(h(x))=L v(x)$ for $L>0$, and is zero for $L=0$. Put $x=py$. The $i$ previous choices contribute $i$ automatic factors of $p$, the weight contributes $L$ more, and the remaining minimization is on all $y$ with weight $y^L$. Across distinct residue classes of $y$, differences are units. The greedy costs are therefore the sorted merge of the separate costs: each class has a nondecreasing stream, and selecting one advances only its own stream. Unit classes give $U$; the zero class repeats the original problem. This gives precisely the recursion defining $Z$. Truncation to $e$ entries is valid since the outer cost is at least $i$; replacing depth $e$ by all $e$ does not affect capped outputs because each descent adds at least $L\ge1$ (equivalently, points divisible by $p^{e+1}$ already have zero weight modulo $p^e$).

Consequently $\log_p |hF|=Z+(p-1-g)A+gB$, proving (1). Dividing by the total count gives the product of the onset probability $p^{-Z}$ and the period-divisibility probability $p^{-(p-1-g)A-gB}$ locally. Taking differences and Möbius inversion proves independence for the minimal statistics, including after CRT.

## 5. Stabilized tails at prime powers

Here probability always refers to **uniform distinct sequences** modulo $p^e$. For $j\ge0$ with $2j\le e$,
$$
 \Pr(e-M\ge j)=p^{-\sum_{i\ge0}[j-i-k_i-f(k_i)]_+},\qquad k_i=\lfloor i/(p-1)\rfloor.
$$
Indeed $L=e-j$, and points divisible by $p^2$ have weight zero modulo $p^e$. Only the $p-1$ unit streams inside the recursion matter.

For odd $p$ and $0\le j\le e-1$,
$$
 \Pr(e-1-v_p(P)\ge j)=p^{-(p-1)\sum_{i\ge0}[j-i-f(i+1)]_+}.
$$
For $p=2$, $e\ge3$, $0\le j\le e-3$,
$$
 \Pr(e-2-v_2(P)\ge j)=2^{-\sum_{i\ge0}[j+1-i-f(i+2)]_+}.
$$
Both follow by substituting $T=\lambda(p^e)/p^j$. In particular $j=1$ gives the claimed dyadic joint fraction by independence. For odd $p$, failing to attain the full prime-to-$p$ factor requires $P\mid\lambda(p^e)/\ell$ for some prime $\ell\mid p-1$. Each such event has probability $p^{-((p-1)-(p-1)/\ell)A}$ by (1). Their sum tends to zero since $A\ge e$. Combining with $j=1$ gives the stated odd-prime limit.

## Replay

Run `python3 verify.py` (standard library). The direct enumeration uses the Stirling matrix with diagonal 1, so distinct tuples of $j!g_j\bmod m$ give distinct sequences. It detects the actual orbit without assuming the claimed onset. An independent matrix check diagonalizes $h(x)x^j$ modulo $p^e$ by minimum-valuation pivots. It suffices to take $0\le x,j<D$ for $D$ least with $p^e\mid D!$: the monic falling factorial of degree $D$ vanishes everywhere, reducing degrees before weighting, and polynomial values at the first $D$ integers determine all values by Newton differences even after weighting. Results in `replay.txt` are finite checks, not the proof.
