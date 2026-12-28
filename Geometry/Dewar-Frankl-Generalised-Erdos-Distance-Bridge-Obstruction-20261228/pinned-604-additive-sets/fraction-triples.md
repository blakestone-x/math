# Affine triples of fractions and changes of angular origin

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Rotation lists](chord-lists.md) · [Consecutive chords](arcs.md) · [Exact checks](check_fraction_triples.py) · [Output](fraction-triples-results.txt)

## 1. Two height obstructions

Use $n$ distinct planar sites, $D_x$ positive distances at $x$ and
$$
          \rho=n^{-2}\sum_x D_x,\qquad N=1/\rho.
$$
Choose a uniform ordered pair $x,y$ of distinct sites. On the circle about $x$ through $y$ choose $z$ uniformly or take the next site counterclockwise. Ignore $z=y$ and write
$$
      u=\frac{z-x}{y-x},\qquad t=i\frac{1+u}{1-u},\qquad
                         \ell=\operatorname{bis}(y,z).
$$
For rational $t$ let $H(t)$ be the maximum of the absolute numerator and positive denominator in lowest terms. Also write $\mathcal P(B)$ for the rational projective line of height at most $B$, including $\infty$ for $B\ge1$. Its elements have primitive representatives $(p,q)$ with $\max(|p|,|q|)\le B$, up to sign.

**Proposed bounds.** As $N\to\infty$, for each fixed $\epsilon>0$ the events below have probability $o(1)$, with the exponent $a$ chosen from the table.

| Event | Uniform $z$ | Consecutive $z$ |
|---|---:|---:|
| $t\in\mathbb Q$ and $H(t)\le N^{a-\epsilon}$ | $a=4/3$ | $a=7/3$ |
| $t\in F_\ell(\mathcal P(N^{a-\epsilon}))$ | $a=5/4$ | $a=11/6$ |
| Same, with $F_\ell$ induced by a unit multiplier | $a=5/4$ | $a=7/3$ |
| Same, with a unit multiplier outside $\mathbb Q(i)$ | $a=3/2$ | $a=5/2$ |

Here $F_\ell$ is **any real fractional linear bijection** of the projective line, chosen separately for each bisector, with uniform bounds over the choices. In particular one may multiply the list of Gaussian rational rotations by an arbitrary unit complex number depending on $\ell$. More precisely multiplying by $e^{2i\phi}$ acts by the matrix
$$
                  \begin{pmatrix}\cos\phi&\sin\phi\\
                           -\sin\phi&\cos\phi\end{pmatrix}
$$
on projective coordinates for $t$, with the identity rotation represented by $\infty$. The pole is irrational precisely when $e^{2i\phi}\notin\mathbb Q(i)$ since the preimage of the identity then lies outside $\mathbb Q(i)$. The first row improves the exponents $9/7,16/7$ in [Rotation lists §1](chord-lists.md). It uses the same half-angle parameter.

In the window of [Rotation lists (3)](chord-lists.md), for integer $1\le j\le N$ consider all steps from $j$ to $2j-1$ on circles with at least $2j$ sites. The four tests with respective cutoffs
$$
                  N^{7/3-\epsilon}/j,\quad
                  N^{11/6-\epsilon}/j^{7/12},\quad
                  N^{7/3-\epsilon}/j^{13/12},\quad N^{5/2-\epsilon}/j        \tag{1}
$$
each hold on $o(n^2j)$ comparisons, uniformly in $j$. These are necessary conditions on a low-distance configuration. They do not force any test to succeed.

## 2. Two counts for a fixed ratio

For a finite real set $A$ let $t_A(r)$ count ordered triples of distinct elements such that
$$
                    (x_1-x_2)/(x_1-x_3)=r.
$$
For a reduced rational $r=a/b\ne0,1$ with $b>0$, use
$$
            c=(b-a,-b,a),\quad R=\max(|a|,b),\quad J=|c_1c_2c_3| .
$$
The entries of $c$ are pairwise coprime and nonzero. The relation is $\sum c_i x_i=0$. We prove the following bounds, with $\eta>0$ arbitrary.

1. For $A=\{p/q:|p|\le U,\ 1\le q\le V,\ (p,q)=1\}$ with $U,V\ge1$, $U\ge\sqrt V$,
$$
                t_A(r)\ll_\eta (UV)^\eta(U^2V/R+UV).                    \tag{2}
$$
2. For $A=F(\mathcal P(B))\setminus\{\infty\}$, $B\ge1$, if the pole of $F$ is rational or $\infty$, then
$$
                t_A(r)\ll_\eta B^\eta(B^3/J^{1/4}+B^2).                 \tag{3}
$$
Only rational ratios can arise in either bound. If the pole is irrational, $t_A(r)\ll B^2$ for **all** real ratios.

### Projective coordinates and the pole

For the second assertion take distinct primitive integer columns $X_i$ representing three distinct projective inputs. Write $F$ using two rows, with denominator row $\ell_0$. Their image ratio is
$$
            \frac{\det(X_1,X_2)\ell_0 X_3}
                 {\det(X_1,X_3)\ell_0 X_2}.                              \tag{4}
$$
If the pole is irrational then for a fixed second input and fixed ratio there is at most one third input. Otherwise two values of $\ell_0 X_3$ from distinct inputs would have rational ratio, giving a rational direction in the kernel. The first input is then fixed, proving the claim.

For a rational pole, including infinity, take $\ell_0$ primitive integral with maximum entry magnitude $D$, and complete it to an integral matrix of determinant one with first row $m_0$. Changing the first row of the fractional linear map in this way only changes the outputs by a common invertible affine map, preserving ratios. Thus we can work with reduced fractions $m_0 X_i/(\ell_0 X_i)$.

We can assume $D\ll B^6$. Indeed (4) as a function of the projective row $\ell_0$ determines the ordered triple of projective inputs. Its zero and pole determine $X_3,X_2$, then the ratio of the two determinants determines $X_1$. If a ratio occurs twice, cross multiplication for the two triples gives a nonzero homogeneous quadratic in the row entries with coefficients $O(B^6)$. The rational root theorem gives the bound on $D$, including the coordinate-axis cases. A ratio occurring once already satisfies (3).

### Denominator data

For (2) take $X_i=(p_i,q_i)^{\mathsf T}$, $\ell_0=(0,1)$, $m_0=(1,0)$. In either problem choose signs with $q_i=\ell_0 X_i>0$ and write $p_i=m_0 X_i$. Define parameters $Y,T$ by
$$
  (Y,T)=(V,2U)\quad\text{in (2)},\qquad
  (Y,T)=(2BD,2B/D)\quad\text{in (3)} .
$$
Then $q_i\le Y$. At fixed $q_i$, the possible numerators $p_i$ lie in an interval of length at most $T$. For (3), two columns of that denominator differ by a multiple of a primitive kernel vector of maximum entry magnitude $D$, and $m_0$ takes value $\pm1$ on that vector. This argument does not require the interval to be centered at zero.

Throughout, factors from a fixed number of divisor bounds and logarithms are absorbed in $(UV)^\eta$ or $B^\eta$ by using smaller exponents. All integers factored below have polynomial size in the respective parameters. In particular $R\le2UV^2$ in (2), and $R\ll B^3 D$ in (3) by (4). We omit these arbitrarily small power losses in §§3–4.

For a denominator triple occurring in a match put
$$
 g_i=\gcd(c_i,q_i),\quad d_i=c_i/g_i,\quad l_i=q_i/g_i,\quad
 L=\operatorname{lcm}(l_1,l_2,l_3),\quad s_i=L/l_i .
$$
The integral vector $C_i=L c_i/q_i=d_i s_i$ is primitive. At each prime the largest order of $q_i$ minus the order of $c_i$ over the three indices is nonnegative and equals the order of $L$. At an attaining index $C_i$ is a unit there. If the order of $L$ is positive, at least two indices attain this maximum. Otherwise $\sum C_i p_i=0$ fails modulo that prime, since the single unit $C_i$ has $p_i$ also a unit by reduction. Thus the $s_i$ are **pairwise coprime**, $L^2\mid l_1l_2l_3$ and $L\le Y^{3/2}$. In particular for a positive integer $k$,
$$
              L=k s_1s_2s_3,\qquad
              q_i=g_i k s_j s_l\qquad(\{i,j,l\}=\{1,2,3\}).              \tag{5}
$$
The useful relation on the original columns is
$$
                          \sum_i C_i X_i=0,                               \tag{6}
$$
because it holds in both the numerator and the denominator coordinate.

## 3. Several triples at the same denominator data

Fix the denominator triple. Consider the possible numerator vectors in the affine box of side lengths at most $T$ and in the plane $C^\perp$. Separate them according to the dimension of their affine span. We first handle dimensions two and one.

In dimension two triangulate the convex hull using all these points. Each nondegenerate triangle has area at least $\|C\|/2$ by the integer cross product and primitivity. Each point belongs to some triangle and the hull has area $O(T^2)$. Since $\|C\|\ge RL/Y$ the cost is $O(T^2Y/(RL))$. For fixed $L$ there are only divisor losses in the number of denominator triples by $q_i\mid L c_i$. Summation therefore costs
$$
                              \ll T^2Y/R .                               \tag{7}
$$

In dimension one all differences are integer multiples of a primitive vector $v$ with $\sum_i C_i v_i=0$. Use dyadic $W\le\max |v_i|<2W$, $1\le W\le T$. The count per denominator triple is $O(T/W)$. If some $v_i=0$, the other two entries are nonzero. The corresponding two denominators have a fixed ratio for that $v$, but the remaining one can vary. We bound this case as follows. In terms of (5) the equation fixes $s_j/s_l$ for the two nonzero entries. Since $s_j,s_l$ are coprime this determines both for fixed $g_1,g_2,g_3,v$. The remaining choices satisfy
$$
                      k s_i\le Y/\max(s_j,s_l).
$$
Combine this with a count over all zero-entry vectors together. For each choice of $g_1,g_2,g_3$ and dyadic ranges for the $s$'s, the number of denominator triples is $O(Y S_{\min})$ where $S_i\le s_i<2S_i$ and $S_{\min}=\min S_i$, by (5). At fixed $v$ with one zero entry the preceding bound gives $O(Y/S_{\min})$ choices up to logarithms. There are $O(W^2)$ such $v$. Thus the contribution after multiplication by $T/W$ is at most
$$
              \ll TY\min(S_{\min}/W,W/S_{\min})\le TY .                 \tag{8}
$$

Now assume all $v_i\ne0$. Fix the $g_i$ (each divides $c_i$), the dyadic ranges $S_i$ and the vector $v$. Then $s=(s_1,s_2,s_3)$ satisfies
$$
                         \sum_i d_i v_i s_i=0 .
$$
If the admissible $s$ span at most a line through zero, there is at most one since they are primitive and positive. There are $O(W^3)$ possible $v$ and $O(Y/S_{\min}^2)$ choices of $k$ by (5). As in (8), the total contribution in this case is
$$
              \ll TY\min(S_{\min}/W,W^2/S_{\min}^2)\le TY .             \tag{9}
$$

Otherwise put $G=\gcd_i(d_i v_i)$ and choose $i$ with $|c_i|\ge R$. Project the $s$'s and zero to coordinates $j,l$ complementary to $i$. The projection on their plane is invertible, and every nondegenerate triangle has projected area at least $|d_i v_i|/(2G)$ by the same cross product argument. Triangulating gives
$$
         \#\{s\}\ll S_j S_l G/|d_i v_i|,\qquad
         \#\{(s,k)\}\ll YG/|c_i v_i|
$$
using $k\le Y/(g_i S_j S_l)$. For these $v$ we have
$$
               \sum_{v\text{ primitive},\ 0<|v_a|<2W\ (1\le a\le3)}\frac{G}{|v_i|}\ll W^2               \tag{10}
$$
with the same suppressed losses and the chosen index fixed. Indeed $G\mid |d_1d_2d_3|$ since $v$ is primitive and the $d_i$ pairwise coprime. For a possible value $G=G_1G_2G_3$ with $G_a\mid |d_a|$, we have $G/G_a\mid v_a$. Summing $1/|v_i|$ on its nonzero multiples and counting choices for the other two coordinates gives $O(W^2\log(2W)/G^2)$ before multiplying by $G$. Sum over the divisors to get (10).

Multiplying by $T/W$ and summing $W\le T$ gives $\ll T^2Y/R$ for this last case. In view of (7)–(9) the total in positive dimension is
$$
                         \ll T^2Y/R+TY .
$$
This is within (2) and (3), since $T^2Y\ll B^3$ in (3) and $J^{1/4}\ll R$.

## 4. One triple per denominator profile

The remaining denominator triples each carry just one numerator vector. In (2) there are $\ll V^{3/2}$ such profiles by the bound on $L$ and the divisibility $q_i\mid L c_i$. Since $U\ge\sqrt V$ this proves (2).

In (3) fix the $g_i$ and dyadic ranges $k\asymp K$, $s_i\asymp S_i$ with lower endpoints $K,S_i$. Put $S=S_1S_2S_3$. The profile count is trivially $O(KS)$. We obtain a second bound from the original columns of height at most $B$.

Take distinct indices $i,j,l$. The signed two-by-two minors of the three columns in (6) give a nonzero integer multiple of the primitive $C$. Each minor is divisible by $k$ since $k$ divides all denominators and the coordinate change is unimodular. By primitivity the common multiplier is divisible by $k$. In particular
$$
                k s_i d_i\mid \det(X_l,X_j),\qquad
                k s_i g_j\mid \ell_0 X_j .                               \tag{11}
$$
Fix $X_l$. There are only divisor losses in the choices of $k,s_i,s_j$ by $q_l=g_l k s_i s_j$. Conditions (11) put $X_j$ in a sublattice of $\mathbb Z^2$ of index exactly $k s_i |d_i|g_j$. Indeed in unimodular coordinates sending $X_l$ to $(1,0)$, the row $\ell_0$ becomes $(q_l,\beta)$ with $\gcd(q_l,\beta)=1$. Write $X_j=(x,k s_i d_i y)$ in these coordinates by the first condition. The second is
$$
                         g_j\mid g_l s_j x+\beta d_i y .
$$
Its index is $g_j$ because $g_j,d_i$ are coprime and $g_l s_j\mid q_l$.

In the original box the number of primitive columns in a lattice of index $D_0$ is $O(1+B^2/D_0)$. If they lie on a line through zero there are at most two. Otherwise include zero and triangulate, using the minimum triangle area $D_0/2$. Once $X_l,X_j$ are chosen, the specified ratio determines the remaining projective point uniquely. Thus the count for this range is
$$
                    \ll B^2+B^4/(K S_i |d_i|g_j).
$$
Choose $(i,j)$ maximizing $S_i|d_i|g_j$ among cyclic ordered pairs. Their product is $S J$, so the maximum is at least $(S J)^{1/3}$. Combining with the profile count, and using $KS^{1/3}\ge(KS)^{1/3}$, gives
$$
     \ll B^2+\min\left(KS,\frac{B^4}{(KSJ)^{1/3}}\right)
                 \ll B^2+B^3/J^{1/4}.
$$
Restoring the arbitrarily small power losses proves (3).

### A thin strip for angular multipliers

Suppose the map is induced by a unit multiplier, and retain only inputs giving $|1-u|\le 2\theta$ on the output rotation, $0<\theta\le1$. Let $A$ be the resulting finite list of half-angle parameters. With $w$ the unit denominator row in the matrix of §1, the restriction is
$$
                     |w X|\le \theta\|X\|\le \sqrt 2 B\theta,
$$
since $|1-u|=2/\sqrt{1+t^2}$. Thus all input columns lie in a centered strip intersected with the box. Its area is $O(B^2\theta)$. Assume $B^2\theta\ge1$. For an irrational pole the proof using (4) now gives $t_A(r)\ll B^2\theta$ for every real ratio, by counting primitive points in this strip as in the proof of (11).

For a rational pole we have the strengthened version
$$
      t_A(r)\ll_\eta B^\eta\big(B^3\theta/R+
                    B^3\theta^{3/2}/J^{1/4}+B^2\theta\big).
$$
Indeed in §3 use $Y=2BD\theta$ since $\ell_0$ is proportional to $w$, retaining $T=2B/D$. This gives $T^2Y\ll B^3\theta$ and $TY\ll B^2\theta$. If $Y<1$ there is no retained fraction. In §4 the first column $X_l$ costs $O(B^2\theta)$ and the second costs $O(1+B^2\theta/D_0)$ in a lattice of index $D_0$, by the same triangulation in the strip. Thus the second bound on profiles is now $O(B^2\theta+B^4\theta^2/(KSJ)^{1/3})$ up to divisor losses. Combining with $KS$ proves the displayed estimate. The divisor bounds and number of dyadic ranges stay uniform in $\theta$.

## 5. Matching triples of pins to the lists

On one bisector use a direct similarity making it the real axis. Let $X$ be its $h$ real pin coordinates. By [Rotation lists (4)](chord-lists.md) any ordered chord $a+ib,a-ib$ reflected in the axis gives the parameter $(a-x)/b$ at pin $x$, a different invertible affine map for each ordered chord. For a list $A$ common to that line, let $s_{yz}$ count pins giving hits on chord $(y,z)$ in any selected family. Then
$$
              \sum_{s_{yz}\ge m} s_{yz}
                    \ll m^{-2}\sum_r t_X(r)t_A(r)\qquad(m\ge4).            \tag{12}
$$
Indeed each such chord supplies $s_{yz}(s_{yz}-1)(s_{yz}-2)$ ordered matches and no two chords share one.

Recall $\sum_r t_X(r)\le h^3$ and $\sum_r t_X(r)^2\ll h^4\log(2h)$, the latter by counting collinear triples in $X^2$ using Szemerédi–Trotter as in [Rotation lists §4](chord-lists.md). In (2) the relevant rational ratios have $R\le2UV^2$, so $\sum_r R^{-2}\ll\log(2UV)$ over this range. Cauchy–Schwarz gives
$$
            \sum_r t_X(r)t_A(r)
             \ll_\eta(hUV)^\eta\big(U^2 Vh^2+UVh^3\big).                 \tag{13}
$$

For (3), the number of ratios with $J\le Z$ is $O(Z^{2/3})$ for $Z\ge1$. To see this let the largest magnitude among $a,b,b-a$ be dyadically $D_1$. The second largest is at least half the largest. The remaining entry has magnitude $O(\min(D_1,Z/D_1^2))$. Any two entries determine the ratio, so the count in the range is $O(\min(D_1^2,Z/D_1))$. Sum at the split $Z^{1/3}$. Hence $\sum_{J\le h^3} J^{-1/2}\ll h^{1/2}$ by dyadic summation. On this range use Cauchy–Schwarz against $t_X$, and above it use $J^{-1/4}\le h^{-3/4}$. We obtain
$$
            \sum_r t_X(r)t_A(r)
             \ll_\eta(hB)^\eta\big(B^3 h^{9/4}+B^2 h^3\big).             \tag{14}
$$
This also covers the irrational pole by the bound for all real ratios in §2.

For the angular restriction of §4 combine the same two sums, using the $R$ term as in (13), since $R\ll B^3D\ll B^9$ for repeated ratios. If $D$ is larger than this argument allows, every ratio occurs at most once and the last term suffices. The result is
$$
     \sum_r t_X(r)t_A(r)
       \ll_\eta (hB)^\eta\big(B^3\theta h^2+B^3\theta^{3/2}h^{9/4}
                                             +B^2\theta h^3\big).         \tag{15}
$$
For an irrational pole the last term alone suffices.

## 6. Summing the lines

Here are the details of the transfer from [Rotation lists §§2–5](chord-lists.md), abbreviated CL. Suppose a fixed fraction $\delta>0$ succeeds along a subsequence. In a window this means at least $\delta n^2j$ comparisons. In the uniform experiment write $j=N$ as an accounting parameter only. We may decrease $\epsilon$ to be less than $1/10$.

* Lines with $h>\sqrt n$ have negligible cost by CL (9). In the uniform experiment discard circles with fewer than $cN$ sites at probability cost at most $2c$, using the mean reciprocal occupancy. Each remaining triple has mass $O_\delta(1/(n^2N))$ for sufficiently small fixed $c$. Thus in either setting there remain $\gg_\delta n^2j$ hits.
* For the first test put $U=N^{7/3-\epsilon}/j$. In a window discard $|1-u|>Cj/N$ for sufficiently large $C=C(\delta)$, keeping $\gg_\delta n^2 j$ hits by the angular sum in CL §5. The formula $|1-u|=2q/\sqrt{p^2+q^2}$ for $t=p/q$ gives $V=C'jU/N$ as a denominator bound. This also suffices with $j=N$ in the uniform case. Here $U\ge\sqrt V$ for large $N$. For the second test take $B=N^{11/6-\epsilon}/j^{7/12}$, with no angular restriction. For both unit multiplier tests take $B$ as in (1) and apply the first test's angular restriction with $\theta=\min(1,Cj/(2N))\asymp_\delta j/N$, taking $C\ge2$. In the uniform experiment this means $\theta=1$. At both thresholds $B^2\theta\ge1$ for large $N$.
* Discard bases with fewer than $m=c' N^2/j$ retained hits for small $c'=c'(\delta)>0$. In the uniform experiment their total is at most $n^2m=c'n^2j$. In the window use [Consecutive chords (3)](arcs.md), giving cost $O(n^2j(c'+(c')^{1/3}))$ since $N^2\ll n$. All lists have size $O_\delta(N^5)$. Lines with $N^9<h\le\sqrt n$ therefore give $o(n^2j)$ further cost by CL (7) using $m\gg_\delta N$.

For $m\le h\le\min(N^9,\sqrt n)$, Szemerédi–Trotter gives $\sum h^a\ll n^2 m^{a-3}$ at $a=2,9/4$ and $\sum h^3\ll n^2\log(2N)$. Apply (12) and (13)–(15), sum over these lines and divide by $n^2j$. For any fixed $\xi>0$ the losses can be bounded by $O_{\delta,\xi}(N^\xi)$ by choosing $\eta$ small enough. For the first two tests the remaining factors are respectively
$$
 \begin{aligned}
  \frac{U^2 V}{jm^3}+\frac{UV}{jm^2}
     &\ll_\delta \frac{(jU)^3}{N^7}+\frac{(jU)^2}{N^5}
         = N^{-3\epsilon}+N^{-1/3-2\epsilon},\\
  \frac{B^3}{jm^{11/4}}+\frac{B^2}{jm^2}
     &\ll_\delta \frac{B^3 j^{7/4}}{N^{11/2}}+\frac{B^2j}{N^4}
         = N^{-3\epsilon}+N^{-1/3-2\epsilon}j^{-1/6}.
 \end{aligned}
$$
For a unit multiplier the factors from (15) are
$$
      \frac{B^3\theta}{jm^3}+\frac{B^3\theta^{3/2}}{jm^{11/4}}
                      +\frac{B^2\theta}{jm^2}
        \ll_\delta \frac{B^3j^3}{N^7}+\frac{B^3 j^{13/4}}{N^7}
                      +\frac{B^2j^2}{N^5}.
$$
At $B=N^{7/3-\epsilon}/j^{13/12}$ the first two terms are at most $N^{-3\epsilon}$ each and the last is at most $N^{-1/3-2\epsilon}$. With an irrational pole only the last term is needed and at $B=N^{5/2-\epsilon}/j$ it is $N^{-2\epsilon}$.

Taking $\xi=\epsilon$ contradicts retention of $\gg_\delta n^2j$ hits. This proves §1.

[Exact checks](check_fraction_triples.py) with [saved output](fraction-triples-results.txt) test the denominator decomposition, both levels of affine dimension, the lattice indices, the dependence on the pole and the exponent substitutions. They are finite diagnostics only. Neither a low-height description nor a suitable projective list is known to capture a positive fraction in a hypothetical unrestricted failure of [Erdős 604](https://www.erdosproblems.com/604).
