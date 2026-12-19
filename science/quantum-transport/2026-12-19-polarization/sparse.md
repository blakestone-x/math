# The sharp sparse equivalent above the square-root scale

In the setting of [the limited-location theorem](transition.md), suppose that
$$
              k/\sqrt L\to\infty,\qquad k/L\to0,
              \qquad L=\log(1/\varepsilon).
$$
**Proposed theorem.** For a budget of $k$ distinct determinant poles, the least determinant degree satisfies
$$
 \boxed{\displaystyle d_k\sim \frac{kL}{4e}\exp(3L/k).}           \tag{1}
$$
The construction has peak proper delay $O(\varepsilon^{-1/2})$, keeps the ideal state fixed and restores all four probe moments and heat exactly. The lower bound allows variable states and the heat cap. The constant $1/e$ comes from the geometric mean of a linear attenuation target.

Write $R=3L/k$, $T=L/2$. We will use $R\to\infty$, $R=o(\sqrt L)$ and $k/R\to\infty$. A bounded number of extra sites is negligible even on the scale $k/R$ that controls the exponent.

## 1. The potential needed on a long interval

For the lower bound take any approaching subsequence with $d\le kL e^R$. Higher values already exceed (1). In particular $\log(d+k)=o(\sqrt L)$. Use the twelve disjoint cuts of [the degree theorem](../2026-12-19-directional-maximum/cost.md). At each cut form the list of sites $u_j$ and masses $w_j=m_j+1$ of Section 2 of [the limited-location theorem](transition.md), including the contraction of exceptional gaps. Write
$$
      F(u)=\sum_j w_j f(u-u_j),\qquad f(x)=\log\coth(|x|/2).
$$
Across all cuts the count is at most $k$ and total mass at most $d+k$. For a sufficiently large absolute $C$ we have
$$
 F(u)\ge 2u-C\sqrt L\ge u,
       \qquad C\sqrt L\le u\le T-C\sqrt L.                       \tag{2}
$$

Here are the changes needed because $d$ may now exceed every power of $L$. In Sections 2–4 of [the semicircle argument](../2026-12-19-repeated-poles/semicircle.md) use $A=\sqrt L$, $q=e^{-A/32}$. In place of the three powers $L^{-8},L^{-11},L^{-14}$ use $q,q^2,q^3$ respectively. Discarding the radial neighborhoods costs $O(kq)=o(1)$ of length. On the endpoint disks the pole factors differ from one in modulus by $O(q)$, so the product bound is $\exp(O(dq))=1+o(1)$. The short arcs change the probability by $O(q)$ by the Cauchy estimate. In the Poisson estimate the density bound becomes $O(q^{-3})$, leaving bad mass $O(q^{-3}e^{-A})$. The logarithmic cost in Jensen is $O(1+\log(d+1)+\log(1/q))=O(A)$. Thus the semicircle gives $F(u)\ge 2u-O(A)$ on the retained set for $2A\le u\le T-2A$, since sites outside the assigned disk contribute only $O((d+k)e^{-2A})=o(1)$. Contracting discarded gaps of total length $o(1)$ and increasing $C$ gives (2).

## 2. A count near the small end of the target

Fix $0<\delta<1/4$. At each cut let $n$ count sites in $[C\sqrt L,\delta T)$, retaining multiplicity only in the weights. We claim
$$
     \delta T\le 2Rn+O(\delta k\log(1/\delta))+o(k),               \tag{3}
$$
with an absolute constant in the $O$ term. This estimate saves us from using the very smallest value of the target over a whole macroscopic block. It is a localized version of the [uniform covering estimate](../2026-12-19-locations/uniform.md).

Move all outside sites to the nearest endpoint, multiplying their masses by the exponential of minus the distance moved. The potential inside only increases by $f(t+s)\le e^{-s} f(t)$ for $s,t\ge0$. This gives at most $N=n+2$ sites of total mass no more than $d+k$. If $N\ge\delta T/(2R)$ there is nothing further to prove, since $R=o(k)$. Assume $N<\delta k/12$.

Group the moved and retained sites in unit bins labeled by their integer left endpoint $b$. Let $m_b$ be the bin mass and put $M_b=\sum_j e^{-|j-b|}m_j$. Then $\sum_b M_b=O(d+k)$. Throughout the interval, (2) implies that for some occupied bin
$$
                    u e^{|u-b|}\le C_1(M_b+L).                    \tag{4}
$$
This is immediate within distance three of any occupied bin. Otherwise at least half the required potential comes from one side of $u$. Use the nearest occupied bin on that side and $f(x)\le C_2 e^{-|x|}$ for $|x|\ge1$ to get (4).

The set (4) is an interval since $u>1$. Cover consecutively, always going as far as possible with one bin from the current endpoint. This uses each bin at most once. Denote the segment endpoints by $t_0=C\sqrt L,\ldots,t_p=\delta T$ with $p\le N$. Multiplication of (4) at a segment's ends and the triangle inequality give
$$
 t_l-t_{l-1}\le 2R+
       2\log\frac{C_1(M_b+L)}{L e^R}
       +\log(L/t_{l-1})+\log(L/t_l).
$$
Take the last $j$ with $t_j\le t_0+2Rj$. The initial length through $j$ costs at most $2Rj$. For later segments, the positive parts of the mass terms sum to at most $2p\log(1+C_3 k/p)$ by concavity, using $d\le kL e^R$. The endpoint terms sum to at most $\log L+2\sum_{l=1}^p\log(k/l)$ since $t_l>2Rl$ for $l>j$. Both contributions are $O(\delta k\log(1/\delta))+o(k)$ by $p<\delta k/12$ and integration of the logarithm. Since $t_0+4R=o(k)$, this proves (3).

## 3. The sharp constant on the remaining intervals

In each $[\delta T,T-C\sqrt L]$ take a fixed number $J$ of consecutive blocks of nearly equal length, moving each internal division independently and uniformly by at most a quarter of the nominal block length. For each block use its sites and project all other sites on this cut to the nearest endpoint with the same exponential discount as above. Count sites exactly at divisions on just one side before projecting. Denote the resulting count and mass on block $b$ by $n_b,M_b$ and its length by $h_b$. Across all cuts,
$$
 \begin{aligned}
 N_*:=\sum_b n_b
   &\le (1-\delta)k+O(\delta\log(1/\delta) k/R)+o(k/R),\\
 \sum_b M_b &\le (1+o(1))(d+k) .
 \end{aligned}                                                     \tag{5}
$$
The count follows by summing (3) and allowing $24J=o(k/R)$ extra sites. For the mass, any site at $w$ pays at most its own weight once plus that weight times $\sum_y e^{-|w-y|}$ over internal divisions $y$. Indeed for a site outside the entire interval charge its nearest block first, and on either side of the charged block each subsequent block has an internal division as its nearer end. The expected extra factor is $O_{J,\delta}(1/L)$. Choose divisions attaining at most this expected extra mass. No randomness is needed thereafter.

Write
$$
     \rho_b=n_b/h_b,\qquad t_b=(2\inf b-C\sqrt L)/L .
$$
Periodizing each block with its assigned masses increases the potential. By (2) and the [weighted polarization theorem](lattice.md), $M_b\ge h_b L t_b G(\rho_b)$, where $G(\rho)=\rho/S(1/\rho)$ in that theorem. For all $\rho>0$,
$$
               G(\rho)\ge\tfrac14\rho e^{1/(2\rho)}-C_4\rho .
$$
Indeed $S(h)=4e^{-h/2}(1+O(e^{-h}))$ as $h\to\infty$ by the odd exponential series, and bounded $h$ only requires enlarging $C_4$. The subtracted terms cost at most $O(kL)=o(kLe^R)$ in total.

Let $H=\sum_b h_b=6(1-\delta)L-O(\sqrt L)$ and take averages $\langle\cdot\rangle$ weighted by $h_b/H$. For $\psi(x)=\log x+1/(2x)$ we have
$$
 \sum_b h_b t_b \rho_b e^{1/(2\rho_b)}
          \ge H\exp\left(\langle\log t_b\rangle+
                                 \langle\psi(\rho_b)\rangle\right).
$$
The function $\psi$ is decreasing on $(0,1/2]$, then increasing, and is convex on $(0,1/2]$. A tangent at any $0<x<1/2$ is therefore a global lower support. By (5) there is an upper bound $x_*$ for $N_*/H$ satisfying
$$
   x_*\sim\frac1{2R},\qquad
   \frac1{2x_*}\ge R-O(\delta\log(1/\delta))-o(1),
$$
since $R/\sqrt L\to0$. Apply the tangent at $x_*$ to obtain $\langle\psi(\rho_b)\rangle\ge\psi(x_*)$. Also
$$
 \langle\log t_b\rangle
    =\frac1{1-\delta}\int_\delta^1\log t\,dt
                  +O_\delta(1/J)+o(1)
$$
by the mesh bound. Combining with (5) and $H x_*\sim(1-\delta)k$ gives
$$
 \liminf\frac{d}{kLe^R}\ge
   \frac{1-\delta}{4}\exp\left(
     \frac1{1-\delta}\int_\delta^1\log t\,dt
      -O(\delta\log(1/\delta))-O_\delta(1/J)\right).
$$
Take $J\to\infty$ and then $\delta\downarrow0$ to obtain $1/(4e)$.

## 4. Equal multiplicity with variable spacing

Use the notation of [the rational synthesis](periodic.md), including $\ell=L+O(1)$, $a=e^{-\ell/2}$, $W=\ell^2$ and $V=\log(W/a)$. Fix $\eta>0$ and let $m$ be the least even integer at least $\ell e^{R+\eta}/(4e)$. We build the same pattern at all twelve cuts. The target of (3) there will be denoted by
$$
                 A(v)=2v+12\log(2+v)+B .
$$
Let $K=B+20$, with $B$ a large absolute constant as in that synthesis. Place the first site at $v_1=\log(m/K)>0$, of width $a e^{v_1}$. On $0\le v\le v_1$ its potential alone gives
$$
                  m f(v-v_1)\ge 2K e^v\ge A(v).
$$

Divide $[v_1,V]$ into $J$ equal subintervals with successive right ends $b_j$, $1\le j\le J$. On each put both endpoints and divide its length equally into the smallest number of gaps of length at most
$$
                  s_j=2\log(4m/A(b_j)).
$$
Keep each site just once, always with mass $m$. In a gap of length $s\le s_j$, at distance $y$ from its left end the two adjacent sites contribute at least
$$
     2m(e^{-y}+e^{y-s})\ge 4m e^{-s/2}\ge A(b_j).
$$
Thus the whole target holds. For fixed $J$, as $L\to\infty$,
$$
 s_j=2(R+\eta-1-\log(j/J)+o(1)),
$$
so all actual gap lengths tend to infinity. The reciprocal width sum weighted by multiplicities is $(1+o(1))K/a$ by the first site and a geometric tail. In particular it lies between $1/a$ and $2K/a$ independent of $J,\eta$ for sufficiently large $L$.

Let $N$ count these sites at one cut. Since $V-v_1=L/2+O(\log L+R)$, the ceilings cost at most $J+1$ sites and
$$
  12N\le k-\frac{k}{R}
   \left(\eta-1-\frac1J\sum_{j=1}^J\log(j/J)+o(1)\right).
$$
Here $O((\log L+R)/R)+O(J+1)=o(k/R)$ by the hypothesis on $k$. Choose $J$ large enough that the parentheses eventually exceed $\eta/2$, using $\int_0^1\log t\,dt=-1$. This reserves more than the twelve extra locations needed in the synthesis.

Sections 3–4 of [that synthesis](periodic.md) use only the potential bound, even multiplicities, $\gamma_j\ge a$ and the weighted reciprocal width bounds just proved. In selecting $B$ there one can use $2(B+20)$ as the bound on $aP$. The construction thus restores all moments with loss at most $\varepsilon$ for a fixed sufficiently small working loss multiplier. It uses at most $k$ locations, has the asserted delay bound and costs at most $km+O(L)$ degree. Let $\eta\downarrow0$ to prove the upper half of (1). The delay constant can be held fixed in this limit by diagonal selection.

This is an AI-assisted research proposal for independent review.
