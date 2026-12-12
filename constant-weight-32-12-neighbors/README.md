# Two upper bounds for binary constant-weight codes of length 32

**12 December 2026.** The [extension to 36 parameters](../constant-weight-extensions/README.md) includes the upper bound 564 at length 32, distance 12 and weight 11. It supplies integer certificates and a separate verification method.

*Blake Stone math project · 12 December 2026 · AI-assisted proof draft awaiting independent review*

**Theorem.** A family of 14-subsets of a 32-set in which distinct members meet in at most 8 points has size at most **2,132**. A family of 16-subsets in which distinct members meet in at most 10 points has size at most **2,643**.

For two weight-$w$ words the Hamming distance is $2w-2s$, where $s$ is the intersection size of their supports. In coding notation the bounds compare as follows.

| Parameter | [Brouwer's table](https://aeb.win.tue.nl/codes/Andw.html) | Upper bound here | Reduction |
|---|---:|---:|---:|
| $A(32,12,14)$ | 900–2,140 | 2,132 | 8 |
| $A(32,12,16)$ | 1,144–2,652 | 2,643 | 9 |

The comparison uses the $d=12$, $n=32$ row consulted on 12 December 2026. These are improvements over the displayed entries. Neither exact value nor priority over every other source is claimed. The proof adapts the [weight-15 coordinate argument](../constant-weight-32-12-15/README.md) to two other weights. It leaves the weight-15 bound unchanged.

## Verification

Run `python3 verify.py` in this directory with Python 3.10 or later. [The verifier](verify.py) contains all ten rows of integer certificate data. It checks each inequality with integer arithmetic and prints every rational value used in the final comparison. It needs no packages, network, solver or input files. Compare with the [recorded output](verification.txt).

| Weight $w$ | Excluded size $M$ | Largest $H(s)$ | Maximizing $s$ |
|---:|---:|---:|---:|
| 14 | 2,133 | $-600002607/62930$ | 8 |
| 16 | 2,644 | $-189602233867/184070250$ | 4 |

## Proof

Suppose a code of the indicated size $M$ exists. Each certificate has five rows. Each row defines a nonnegative random quantity $q$. We show that a positive linear combination of their expectations would have to be negative.

### Choosing coordinates

A row in `CERTIFICATES` gives $(a,b,(d_1,\ldots,d_p),\alpha,\beta,(A,B,C,D,E,F,G),\lambda)$. Choose a uniformly random ordered list of $a+b+\sum d_i$ distinct coordinates, leaving $n=32-a-b-\sum d_i$ unused. For a word $X$, define a sign $h_X$ as follows.

* Require ones at the first $a$ coordinates and zeros at the next $b$. Failure gives $h_X=0$.
* Divide the rest of the list into blocks of the indicated sizes. A full block contributes $1$, an empty block contributes $(-1)^{d_i-1}$ and any mixed block contributes zero. Multiply these factors to get $h_X$, using $1$ for the empty product.

For each unused coordinate $i$, let $U_i=\sum_X h_X 1_{i\in X}$. Set

$$
Z=\sum_X h_X,\qquad
\bar U=\frac{1}{n}\sum_i U_i,\qquad
V=\frac{1}{n}\sum_i (U_i-\bar U)^2.
$$

With $z=Z-\alpha$ and $t=\bar U-\beta$, the quantity to check is

$$
q=A+Bz+Ct+Dz^2+Ezt+Ft^2+GV.
$$

### Why each row is nonnegative

The $U_i$ are integers. Write $j=nt$ and $r=j\bmod n$ with $0\le r<n$. For fixed sum, the minimum variance occurs when the entries differ by at most one. Indeed, replacing two integers differing by at least two by integers one step closer together strictly decreases their sum of squares. Thus $n^2 V\ge r(n-r)$.

Every contributing word occupies whole blocks, so

$$
j\equiv (w-a)Z-n\beta \pmod{g},\qquad g=\gcd(d_1,\ldots,d_p).
$$

Without blocks this is equality. Since $G\ge0$, a lower bound on $n^2q$ is

$$
n^2(A+Bz+Dz^2)+n(C+Ez)j+Fj^2+Gr(n-r).
$$

The function `check_lattice` takes all integers $-M\le Z\le M$. With blocks, it checks the admissible residue classes of $j$ modulo $\operatorname{lcm}(n,g)$, on each of which $r$ is fixed. For $F>0$ it suffices to check the two successive representatives bracketing the quadratic's vertex. If $F=0$, the verifier checks that $C=E=0$. Without blocks it uses the single possible $j$. The minimum of this lower bound is zero for each of the ten rows.

### Evaluating the expectation

For a word $X$, write $x$ for the fraction of unused coordinates it occupies. For a pair $X,Y$, write $x,y$ for the two fractions and $u$ for the fraction occupied by both. Define

$$
m_0=M\mathbb E[h_X],\qquad m_1=M\mathbb E[h_X x],
$$

$$
K(s)=\mathbb E\big[h_X h_Y\big(D+Ey+Fxy+G(u-xy)\big)\big],
\qquad s=|X\cap Y|.
$$

Uniform sampling makes $m_0,m_1$ independent of the word and makes $K$ depend only on $s$. Expanding the polynomial and using $V=n^{-1}\sum_i U_i^2-\bar U^2$ gives $\mathbb E[q]=L+\sum_{X,Y}K(|X\cap Y|)$, summing over ordered pairs, with

$$
\begin{aligned}
L={}&A+B(m_0-\alpha)+C(m_1-\beta)+D\alpha(\alpha-2m_0)\\
&+E(\alpha\beta-\alpha m_1-\beta m_0)+F\beta(\beta-2m_1).
\end{aligned}
$$

Here is the counting rule implemented by `moments`. Partition the coordinates into classes $11,10,01,00$ according to membership in $X,Y$. Their sizes are $(s,w-s,w-s,32-2w+s)$. The first $a$ positions must be in class $11$, the next $b$ in class $00$. Assign every complete block to one class. These are exactly the assignments for which $h_Xh_Y\ne0$. A block in either mixed class contributes sign $(-1)^{d_i-1}$ to this product. If $v_k$ positions use class $k$ of size $N_k$, the assignment has probability

$$
\frac{\prod_k (N_k)_{v_k}}{(32)_{32-n}},
$$

where $(m)_v$ is the falling factorial, zero for $v>m$. The residual class sizes give $x,y,u$ directly. The same rule with just two classes, of sizes $w,32-w$, gives the two single-word means.

### Final contradiction

Write $p_s$ for the proportion of ordered **distinct** pairs of overlap $s$. Separating the diagonal pairs gives

$$
0\le \sum_i \lambda_i\mathbb E[q_i]
=\sum_{s=0}^{w-6} p_s H(s),\qquad
H(s)=\sum_i \lambda_i\big[L_i+M K_i(w)+M(M-1)K_i(s)\big].
$$

The exact maxima in the verification table are strictly negative. The $p_s$ form a probability distribution, so the right side is strictly negative. This rules out each specified $M$. A larger code would contain a subcode of size $M$, proving both bounds.

### How the certificates were found

The search used linear programming over the coefficients of the row polynomials, absorbing each positive multiplier into its coefficients. For a trial size, each integer test point gives a linear inequality, as does each overlap in the final comparison. The search considered marks of cost $a+b+\sum_i(d_i-1)=4$. The resulting rows were rescaled to small integers and checked again from scratch. The proof uses only the explicit certificates and finite checks above.
