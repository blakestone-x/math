# Independent review of the electrical reduction

26 December 2026. This review covers the arc and vertex identities, the edge test and partial forgetting. It assumes a connected finite simple graph of minimum degree two with a vertex of degree at least three. The scope excludes cycles, which would defeat the uniform arc estimate in the small-forgetting limit.

## Stochastic and electrical equations

The orientation convention is consistent. An outgoing arc $ij$ records the vertex $i$ at the current clock tick. Grounding all arcs with tail $t$ gives the physical hitting time, and grounding head $t$ would require extra attention to that clock. Conditional transition through $j$ gives continuation $H_j-q_j x_{ji}$. The forcing equation and the antisymmetric current $f_{ij}=g_{ij}-g_{ji}$ give $(1+q_i)x_{ij}=b_{ij}-f_{ij}$. Summing at each tail gives the divergence. Eliminating $x$ gives the displayed voltage equation. The centered inverse exists also for a periodic irreducible chain.

For tail forcing, the shifted potential is $H_i-\alpha_i b_i$. The energy pairing uses $D b$ as divergence, explaining the factor $1/N$ and local term $\sum_i\pi_i\alpha_i b_i^2$. With $b=1-e_t/\pi_t$ the centered quadratic pairing is $(AZJ)_{tt}/\pi_t$. The target modification $q_t=0$, followed by the scalar shift $H_t=0$, gives the first-step equations on all non-target tails. On a departing target arc its first return mean is $1/\pi_t+h_{tj}$, including the first step. These checks justify the sign and time convention in the star formula.

## Arc trace

Let $Q=I-JA$ and let $L$ act on arcs by multiplication by $\alpha$ at the tail. A basis-free check gives
$$QZQ=(I-L)(I+B^\top CBL)Q.$$
Indeed the input has zero outgoing sums, so the current is a circulation and the gradient part drops when tested against $Y$. For the second term one can remove the rightmost $Q$ because $LJ=J\operatorname{diag}(\alpha)$ and $Y^\top BJ=0$. Its range has zero outgoing sums since $B^\top$ lifts a circulation with opposite signs. In the first term $Q$ has diagonal $1-1/d_i$ on the tail $i$. Taking traces verifies both summands, including their positive sign and the absence of an extra factor two.

## Uniform bound with partial forgetting

Even site-dependent probabilities $s_i\in[0,1]$ are allowed for the reduction. The mixture is uniform with probability $s_i$ and excludes reversal otherwise, so
$$q_i=\frac{1-s_i}{d_i-1},\quad \alpha_i=\frac{1-s_i}{d_i-s_i},\quad
x_i=\frac{s_i}{2-s_i},\quad w_i=\frac12-\alpha_i
=\frac{d_i-2+d_i x_i}{2(d_i+(d_i-2)x_i)}.$$
In particular $0\le\alpha_i\le1/d_i$. The same trace identities hold with $r_{ij}=w_i+w_j$ and the corresponding $C$. A target change adds $d_t\alpha_t V_t$ to the weighted objective. Its coefficient lies between zero and one. Thus
$$K_{\rm tr}=K_R+\sum_i\alpha_i(1-\pi_i),\qquad
0\le K_{\rm hit}-K_{\rm tr}\le n.$$
Positive edges can now have arbitrarily small resistance, so a positive-edge lower bound alone does not suffice. Instead consider the entire maximal corridor containing the edge, including its two ends at vertices of degree at least three. A direct edge is a corridor with no interior, and a returning corridor has the same endpoint twice. Conservation propagates the same absolute current throughout. The end contributions total at least $1/3$, since each end contributes at least $1/6$. Thus $0\le C_{ee}\le3$ uniformly. This improves the constant six in the basic case as well. As $\sum_i d_i\alpha_i(1-\alpha_i)\le n$, one gets the stronger explicit estimate
$$-n\le K_{\rm arc}-K_R-(N-n)
=-\sum_i(d_i-2+\pi_i)\alpha_i+
  \sum_{ij\in E}[\alpha_i(1-\alpha_i)+\alpha_j(1-\alpha_j)]C_{ij,ij}\le3n.$$
All three clocks therefore agree with $K_R$ to order $O(n^2)$ uniformly in the forgetting probabilities. No uniform aperiodicity or positive lower bound on the forgetting rate is required.

## Edgewise return test

For the ordinary nonbacktracking walk the proposed test is correct. The premise $p_{ij}=u_i+u_j-2/N$, with $u_i=1/d_i$, rules out shorts since it would give $1-2/N$ there. Subtracting the two potential drops for targets $i,j$ cancels the common mixed entry by reciprocity. This yields
$$2r_{ij} B'_{ij}=G_{ii}-G_{jj}-r_{ij}(u_i-u_j).$$
The last term is a vertex difference precisely as used in the manuscript because $r_{ij}=1-u_i-u_j$. Summing against the zero-divergence $B'$ and using positive resistances forces $B'=0$.

For a common $0<s<1$, the uniform-inflow test by itself remains valid. The displayed edge condition together with zero circulation of the data $r_{ij}(u_i-u_j)$ around every cycle is necessary and sufficient, by the same proof. The immediate telescoping argument for the edge condition alone should be confined to $s=0$ unless separately justified. At $s=1$ the two vertex clocks agree automatically, even for nonuniform conditional returns.

## Independent checks

The companion script constructs the arc matrix by mixing the two transition rules and grounds outgoing target states. Independently it uses an oriented cycle basis and an incidence-constrained inverse on the original graph. It checks the full linear transformation on all centered inputs, the compression, both traces, energy and stationarity, the star inequality and equality conditions, the edge certificate at zero forgetting, and both deterministic endpoints of the parameter range. These are exact finite checks and do not establish the universal bounds.
