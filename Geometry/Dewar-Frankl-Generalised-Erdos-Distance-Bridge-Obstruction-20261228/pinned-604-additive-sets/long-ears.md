# Longer paths and cycles via powers of the equal-distance matrix

**28 December 2026 · AI-assisted proposed proof for independent review**

[Plane guide](README.md) · [Short ears](quantitative-graphs.md) · [Pin moment](quantitative-pins.md) · [Operator manuscript](../beyond-bridgeless/operator.tex) · [Checks](check_long_ears.py) · [Output](long-ears-results.txt)

## 1. Proposed improvement

Use the conventions and assumptions of [Quantitative graphs](quantitative-graphs.md) (QG), including the proposed pin moment and the [operator manuscript](../beyond-bridgeless/operator.tex) (OP). For any $n$ distinct planar points put $L=\log(2n)$. Let $M_k$ count injections with the same labeled lengths as a uniform random injection of a path or cycle on $k$ vertices, including the original injection. Require the two endpoint sites of a path or the site of vertex zero of a cycle to agree as well. There are absolute $\theta,C>0$ such that
$$
      \boxed{(\mathbb E M_k^\theta)^{1/\theta}
             \le C^k (1+L^k/n),\qquad 3\le k\le n.}           \tag{1}
$$
In particular QG (8) and **all the graph bounds** QG (2)–(5) hold with the ear size condition increased to
$$
                         k\le \frac{L}{\log L}                         \tag{2}
$$
with absolute constants. Indeed then $L^k/n\le2$, so the assembly in QG §§4–5 applies unchanged. For an open path, even the bound $C^k$ through (2) here does not need the short-path geometry of QG. For cycles we use the short-cycle proof through $c_1\sqrt L$.

The problem with extending the original argument is that its search for all competing prefixes can grow too large. Instead of bounding the search, count walks in the equal-distance matrix with prescribed starting and ending conditions. After weighting the edges, the comparison has a better bound on powers applied to vectors with small support. This is a bound of independent interest.


## 2. A power estimate from a small support

Let $A$ on ordered pairs of sites have entries $\mathbf1_{\{|x-y|=|x'-y'|\}}$ at row $(x,x')$ and column $(y,y')$. For sufficiently large $n$ set
$$
            \tau=1/\log L,\qquad \lambda=\tau^2/16 .
$$
Take any entrywise $0\le H\le A$ with row and column sums at most $n^{1+\lambda}$, without assuming symmetry. For any vector $f$ and integer $j\ge0$,
$$
             \|(H/n)^j f\|_2
                \le C^j(\|f\|_2+n^{-1+5\tau}L^j\|f\|_1).                 \tag{3}
$$
The constant is absolute. We use only OP for (3). It suffices to work with nonnegative inputs by domination.

Order the entries after each step and separate off the largest $\lfloor n^{2-2\tau}\rfloor$. On such supports we control the Euclidean norm with an absolute constant per step. A stronger estimate with rank weights ensures the discarded vector has small Euclidean norm. It can then pay the full OP norm $O(L)$ per subsequent step with the displayed power saving.

### Intersections between sets of different sizes

We need three facts from OP §§1–3, also used in [the paths supplement](paths.md).

* $\|A\|_{2\to2}\ll nL$ with counting measure.
* For a set of $s$ lines inside one of size $m$ in the ordered-pair line model of OP, there are $O(m\sqrt s+ns)$ incidences of the latter with the intersection points of distinct lines involving at least one selected line. Distinct-line intersections are exactly the positive comparisons. At any point the total multiplicity is at most $C n$.
* For any $h$ of the lines the number of points with multiplicity at least $u\ge u_0$ is $O(h^{3/2}/u^2+nh/u^3+h/u)$ for an absolute $u_0\ge2$.

For arbitrary row and column sets, write $s\le m$ for their sizes in increasing order. If $s\le n^{2-2\tau}$ we claim that their total $H$-mass is
$$
                 \ll n\sqrt{sm}\,(s/m)^{1/2-\tau}\log(2m/s).                          \tag{4}
$$
The constant is absolute. Suppose $s>0$ and put $R=m/s$. For $R\ge n^{\tau/8}$ the cap on row and column sums gives $n^{1+\lambda}s\le nsR^\tau$.

For $R<n^{\tau/8}$ use $A$ itself. Enlarge the larger family to the union, of size $M\le2m\le2n^{2-\tau}$. Diagonal terms cost at most $s$. Write $r_s,r_M$ for the point multiplicities. By the rich-point estimate summed over dyadic thresholds,
$$
   \sum_{r_a\ge u_0}r_a^2\ll La^{3/2}+na\ll na
                                 \qquad(a=s,M).
$$
Put $z=u_0 R^2$, so $z^2<n$ eventually.

* At $1\le r_s<z$ split into dyadic ranges $t\le r_s<2t$. Randomly select each of the $s$ lines independently with probability $1/t$, keeping the family of size $M$ fixed. Any intersection here of distinct lines has probability at least $1-e^{-1}$ of still involving a selected line. Thus the sum of $r_M$ on this range is $O(m\sqrt{s/t}+ns/t)$, by the incidence bound and Jensen. Multiplying by $2t$ costs $O(ns)$ per range since $R\sqrt{st}/n\le \sqrt{u_0}R^2 n^{-\tau}\ll1$.

* At $z\le r_s<n/z$ the same rich-point summation on this shorter range gives $\sum r_s^2\ll Ls^{3/2}+ns/z\ll ns/z$. The $ns/u^3$ term uses the lower cutoff, the $s/u$ term the upper cutoff. Cauchy–Schwarz with the $r_M^2$ estimate gives $O(n\sqrt{sm/z})=O(ns)$.
* At $r_s\ge n/z$ use $r_M\ll n$. Each dyadic range $t\le r_s<2t$ starting at $t=n/z$ or above costs $O(ns(\sqrt s/t+n/t^2+1))=O(ns)$ by the rich-point count, since $\sqrt s\le n^{1-\tau}$.

There are $O(\log(2R))$ dyadic ranges in the first and last parts together. This proves (4).

### Iteration with decreasing rearrangements

For decreasingly ordered absolute entries $g^*(r)$ put
$$
           N_h(g)^2=\sum_{r=1}^{n^2} r^{2h}g^*(r)^2 .
$$
Set $B=H/n$ and $h_*=1/2-2\tau$. If $g$ has support at most $n^{2-2\tau}$, then
$$
              N_h(Bg)\le C_h N_h(g),\qquad
              C_0=O(1),\qquad C_{h_*}=O(\tau^{-2}).                       \tag{5}
$$

To check this, order the input by rank and take blocks $s\le r<2s$ for dyadic $s$. Put $a_s=s^{1/2+h}g^*(s)$. Then $\sum_s a_s^2\ll N_h(g)^2$ by charging to the preceding block for $s>1$. At each dyadic $m$ bound $(Bg)^*(m)$ by the average on the top $m$ output ranks. From (4),
$$
   m^{1/2+h}(Bg)^*(m)\ll
     \sum_s a_s(m/s)^h\min(s/m,m/s)^{1/2-\tau}
                     (1+|\log(m/s)|).
$$
One can pad the input block to its nominal size for this upper estimate. The right side is a convolution in dyadic indices, with sum of coefficients $O(1)$ for $h=0$ and $O(\tau^{-2})$ for $h=h_*$. Taking the Euclidean norm proves (5), since each left side squared controls the corresponding output block.

Starting with $g_0$ the largest $\lfloor n^{2-2\tau}\rfloor$ entries of $f$ and $b_0=f-g_0$, define $g_i$ by the same truncation of $Bg_{i-1}$, and denote the discarded vector by $b_i$. By (5) at zero we have $\|g_i\|_2\le C^i\|f\|_2$. At $h=h_*$ use $N_h(f)\le\|f\|_1$ by $r f^*(r)\le\|f\|_1$. The discarded Euclidean norm at step $i\ge0$ is bounded by
$$
    \|b_i\|_2\le n^{-(2-2\tau)h} (C\tau^{-2})^i \|f\|_1 .
$$

Indeed every discarded entry had rank greater than $n^{2-2\tau}$ and truncation cannot increase $N_h$. Now
$$
               B^j f=g_j+\sum_{i=0}^j B^{j-i}b_i .
$$
Dominating by $A/n$ gives $\|B\|_{2\to2}\ll L$ by OP. Since $\tau^{-2}\le L$ eventually, the sum costs at most $(CL)^j n^{-1+5\tau}\|f\|_1$, using $(2-2\tau)h\ge1-5\tau$. This proves (3).

### Splitting a walk in half

Suppose also that $H$ is symmetric and $0\le f\le1$, $\|f\|_1\le nD$ for $1\le D\le\exp(C_1\sqrt L)$ and fixed $C_1$. Then for $j\ge1$
$$
                f^{\mathsf T}B^j f\le C^j nD(1+L^j/n)                    \tag{6}
$$
where $C$ can depend on $C_1$. Indeed apply (3) at $\lfloor j/2\rfloor,\lceil j/2\rceil$ and use Cauchy–Schwarz. After extracting $C^j nD$ the remaining factor is at most
$$
                       2(1+n^{-1+10\tau}D L^{j+1}).
$$
For $j\le L/(2\log L)$ the second term inside the parentheses is bounded. Otherwise $n^{10\tau}DL\le\exp(O_{C_1}(j))$, absorbed into the constant per step. This uses the absolute bound at $h=0$ in (5). Paying $O(\tau^{-2})$ at *every* retained step would introduce an extra growing factor.


## 3. Applying the estimate to full class sizes

Use the positive moment of [Quantitative pins](quantitative-pins.md) in QG (1), with exponent $0<c_0\le1$ and constant $C_0$. Set $D=e^{(C_0/c_0)\sqrt L}$. On every pair of distinct sites put
$$
                r(x,y)=\max(1,k(x,y)/D,k(y,x)/D).
$$
Then $\mathbb E r^{c_0}\le3$ on uniform distinct ordered pairs. For a drawing $X$ let $F(X)$ be the product of the $r$ on its edges. QG (6), with at most two edge factors meeting any label, gives
$$
                   \mathbb E F(X)^\beta\le C^k,\qquad \beta=c_0/2.       \tag{7}
$$
Use the symmetric matrix
$$
   H_{(x,x'),(y,y')}=
         \frac{\mathbf1_{\{|x-y|=|x'-y'|>0\}}}{r(x,y)r(x',y')}
$$
with zero entry for a zero length. Its row sums are at most $nD$ since for each $y\ne x$ all matching $y'$ have the same $k(x',y')$, which is their number. Thus $nD\le n^{1+\lambda}$ eventually. We may assume $n$ sufficiently large throughout by increasing the absolute constant in (1).

For every local record $R$ let $m_R$ be its number of drawings and $Z_R=\sum_{X\in R}1/F(X)$. Squaring and summing $Z_R$ counts pairs of matching drawings with product weights. We upper bound this by allowing repetitions at nonadjacent vertices in both copies.


* For an open path use the diagonal vector $f(x,x')=\mathbf1_{\{x=x'\}}$ at both ends of the walk. Equation (6) with the input mass parameter there equal to one gives
$$
              \sum_R Z_R^2\le f^{\mathsf T}H^{k-1} f
                                \le C^k n^k(1+L^{k-1}/n).
$$
* For the cycle fix the pinned site $a$ and use $f_a(x,x')=H_{(a,a),(x,x')}$. Then $0\le f_a\le1$ and $\|f_a\|_1\le nD$. By (6),
$$
              \sum_R Z_R^2\le\sum_a f_a^{\mathsf T}H^{k-2} f_a
                                \le C^k n^k D(1+L^{k-2}/n).
$$
  For $k\ge c_1\sqrt L$, with $c_1$ from QG, $D$ can be absorbed in $C^k$. For smaller cycles use QG (8) directly.

For completeness take $t=2\theta/(1-\theta)\le\beta$ with $0<\theta<1$. Then
$$
 \begin{aligned}
   \sum_R m_R^{1+\theta}
    &\le \left(\sum_R Z_R^2\right)^\theta
          \left(\sum_R m_R(m_R/Z_R)^t\right)^{1-\theta}\\
    &\le \left(\sum_R Z_R^2\right)^\theta
          \left(\sum_X F(X)^t\right)^{1-\theta}
 \end{aligned}
$$
by Hölder and the power mean bound as in QG §5. Divide by $(n)_k\ge e^{-k} n^k$, apply (7) and take the $1/\theta$ power. Decreasing $\theta$ also to meet QG (8) proves (1). For paths the displayed $L^{k-1}$ in place of $L^k$ is valid throughout.


## 4. Paying once per long ear in arbitrary graphs

In fact the bounds of QG extend to **all** connected simple graphs as follows. Put
$$
                     T_k=1+L^k/n .
$$
For each block multiply $T_k$ over its chosen ears, using their numbers $k$ of distinct vertices. If two constructions from the two terminals of a block are used in QG §5, take the larger of the two products. Multiply the results over blocks to get $T$. Then multiply the class-size upper bounds QG (2), (4), (5) by $T$ and divide the record lower bounds by $T$, with absolute constants adjusted. Use the constructions needed for the particular bound. When all ears satisfy (2), $T\le3^v$.

For QG §4 this follows directly from (1) and QG (6), since powering each factor by the common exponent $\alpha$ in that argument incurs $\alpha\log T_k$ in the log moment. Here $\alpha$ can be decreased absolutely.

For QG §5, let $f_i$ be the product of the local factors at one block $i$ from QG §4, including its incoming bridge for a block off the chosen paths. In a path block use the maximum of the products from the two constructions, including no bridge. Use weights $w_i=f_i^{-1/2}$. Their **squares** sum to at most one on any given local record with one prescribed terminal site, for either terminal used in the construction. For an attached block prescribe the parent site and include the incoming bridge length in its record. These assertions follow from generation as in QG (7).

For two given terminal sites, one in each copy, the sum of product weights over matching records is at most $n^{w-1}$ for a path block on $w$ vertices. Indeed, on each record in each copy the weight sum is bounded by the square root of the number of drawings with the prescribed site. Use Cauchy–Schwarz over records. This holds at both ends, giving the required row and column bounds in QG §5. The same argument with the two parent sites prescribed gives $n^w$ for an attached block. Thus QG (17) holds with these weights.


For every ear factor $M_k$ put $G_k=\max(1,M_k/T_k)$. By (1) its $\theta$ moment is bounded by $1+C^{k\theta}$. Consequently
$$
        \prod_i f_i\le T\prod_{\text{all constructions, all ears}} G_k
                      \prod_{\text{parent bridges}} k(x,y).
$$
This upper bound uses both constructions on path blocks since the normalized factors are at least one. Each vertex appears at most $2\Delta$ times, and the total step size is $O(v)$. For $f=\prod_i\sqrt{f_i}$ the product estimate QG (6) gives
$$
                  (\mathbb E f^t)^{2/t}
                \le T\exp(Cv+C(b+1-q-s)\sqrt L)
$$
for $0<t\le c'/\Delta$ and $b,q,s$ as in QG (5). Applying the final Hölder estimate of QG §5 proves the claimed single factor of $T$.

## 5. Checks and limitations

[The diagnostic](check_long_ears.py) and [output](long-ears-results.txt) compare matrix products with direct weighted counts for paths and cycles, check the contribution of all successive truncations, and test sampling at intersections. They do not check asymptotic constants, the incidence inputs, or the pin moment.

[The grid lower bound](ear-lower.md) shows why one cannot extend a $C^k$ moment bound to arbitrarily large multiples of $L/\log L$. The question remains how far beyond (2) one can go by controlling the contribution from walks that reach sets of nearly full size. In particular the above uses the untrimmed $O(nL)$ operator norm on this part, even when the aim is a much smaller positive moment.
