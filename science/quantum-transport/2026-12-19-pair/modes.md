# The mode cost of an untuned pair

Use [the prescribed pair model](pair.md), one mode per external lead, two distinct fixed positive inverse temperatures $b,c$ with $\mathcal J(b,c)\ne0$, and budgets of $N$ probes with $M\ge N$ total probe modes. Internal links are unrestricted and repeated probe states are allowed. Both heat conditions of that paper apply.

**Proposed theorem.** Uniformly as $N\to\infty$ the infimum power loss satisfies
$$
 \boxed{\displaystyle
 \Delta_{N,M}\asymp
 \begin{cases}
 (NM)^{-1/6},&N\le M\le N^5,\\
 \max\{N^{-2},[N(1+\log(M/N^5))]^{-1}\},& M\ge N^5.
 \end{cases}}                                                     \tag{1}
$$
Constants may depend on the two temperatures. In particular reaching order $N^{-2}$ at any untuned pair requires exponentially many modes, and exponentially many suffice. The tuned pair of the companion theorem reaches the same order with $O(N^3)$ modes.

## 1. A test whose error is confined to two cuts

The [fixed list bound](../2026-12-19-resource-rates/resources.md) already gives $\Delta\gtrsim N^{-2}$. For the remaining terms put
$$
 L=\begin{cases}
 (NM)^{1/6},&M\le N^5,\\
 N(1+\log(M/N^5)),&M>N^5.
 \end{cases}
$$
Assume $L\Delta\to0$, so the internal entropy $R=o(1/L)$. By the fixed list bound we may assume $L=o(N^2)$ on such a sequence.

Write $z_i=B_i(x-u_i)$ with $B_i\in\{b,c\}$, and $M_i$ for the mode count of probe $i$. Fix $A>1$, to be chosen sufficiently large depending only on the slopes. We will select $t\in[AL,2AL]$. Replace the smooth truncation of Section 5 of [the pair proof](pair.md) by the continuously differentiable function
$$
 P(u)=bc
 \begin{cases}
 u^2,& |u|\le t,\\
 2t|u|-t^2,& |u|>t,
 \end{cases}
 \qquad
 p_i(x)=P(u_i)-\frac{B_i-B_{\rm other}}{2bc}P'(u_i)z_i(x).
$$
The bounds on $P,P',P''$ used for external convergence in that proof hold uniformly, interpreting $P''$ almost everywhere. In particular $|p_i|\lesssim\min\{L(|x|+|z_i|),x^2+z_i^2\}$, and on bounded sets of energies and logits the test is eventually the exact quadratic pairing. Thus the external contact demand tested by $p_i$ tends to $\mathcal J(b,c)\ne0$.

On an internal edge put $D=z_i-z_j$, $H=|z_i|+|z_j|$, $C_{ij}=\min(M_i,M_j)$, $T_{ij}$ for aggregate transmission and $R_{ij}=\int |D|T_{ij}|F(z_i)-F(z_j)|dx$. If logits are not comparable with the same sign as in Section 5 of the pair proof, $|p_i-p_j|\lesssim L|D|$. Otherwise $|F(z_i)-F(z_j)|\le e^{-H/3}|D|$. The total contribution with comparable $H>L$ is $O(M e^{-c_0 L})$ for some $c_0>0$, by incident capacity and the bound $|p_i-p_j|\lesssim LH$. It tends to zero since $\log M=o(L)$ in both regimes.

For comparable $H\le L$ the equal-slope bound is still $O(L|D|)$. On different slopes the trapezoidal argument of Section 5 now gives
$$
 |p_i-p_j|\lesssim L|D|+H^2\mathbf1\{[u_i,u_j]\ \text{contains }t\text{ or }-t\},
$$
using the interval in either orientation. Indeed the price difference up to $O(L|D|)$ is the trapezoidal error on $[u_i,u_j]$ for $P'$. It vanishes when $P'$ is affine there, and its general bound is $C|u_i-u_j|^2$ by Lipschitz continuity. The first term costs $O(LR)=o(1)$.

For a link spanning a cut let $d_i=\operatorname{dist}(u_i,\{-t,t\})$ and similarly $d_j$. Then $d_i+d_j\le |u_i-u_j|\le C H$. With a constant $\sigma>0$ depending only on the pair, the remaining term on the link contributes at most
$$
 C e^{-\sigma(d_i+d_j)} C_{ij}^{1/3}R_{ij}^{2/3}.                  \tag{2}
$$
Indeed split at $|D|=\eta H^2$. The part above threshold costs at most $R_{ij}/\eta$. The other part on $n\le H<n+1$ has length at most $2\eta(n+1)^2/|b-c|$ and integrand at most $C_{ij}\eta(n+1)^4e^{-n/3}$. Sum from $n\ge (d_i+d_j)/C-1$, absorb polynomial factors and minimize over $\eta>0$.

Define
$$
 N_t=\sum_i e^{-\sigma d_i},\qquad M_t=\sum_i M_i e^{-\sigma d_i},
 \qquad R_t=\sum_{ij} e^{-\sigma(d_i+d_j)}R_{ij}.
$$
Hölder bounds the sum of (2) by $C(N_t M_t)^{1/3} R_t^{2/3}$ using $\sum_{ij} C_{ij}e^{-\sigma(d_i+d_j)}\le N_t M_t$.

## 2. Choosing the cuts

Exclude the $t$ within $h=AL/(8N)$ of any $|u_i|$. The excluded length is at most $AL/4$. Over the remaining interval integrate $N_t,M_t$ using
$$
 \int_{d_i\ge h}e^{-\sigma d_i}\,dt\le C e^{-\sigma h}
$$
for positive $t$. The integrated $R_t$ is at most $CR$ by the same estimate without the exponential improvement. Markov's inequality yields a common remaining $t$ with
$$
 N_t\lesssim (N/L)e^{-\sigma h},\qquad
 M_t\lesssim (M/L)e^{-\sigma h},\qquad R_t\lesssim R/L.
$$
Thus the cube of the total cut contribution is
$$
 O(NM e^{-2\sigma h}R^2/L^4)=o(NM e^{-2\sigma h}/L^6).
$$
For $M\le N^5$ the last ratio is bounded by one. Otherwise choose $A$ large enough that $2\sigma h\ge\log(M/N^5)$. The ratio is again bounded by one. The entire internal test therefore tends to zero, contradicting the external limit by balance. This proves the lower bounds in (1).

## 3. Stations of variable size

For the matching constructions we adapt Section 6 of [the pair proof](pair.md). Choose an integer $P\to\infty$, station spacing $d\ge1$, target reciprocal loss $S=Pd$, a baseline integer $k\ge1$ and mesh count
$$
 n=\max\{k,\lceil\sqrt S\rceil\}.
$$
We use only $1\le d\le P$, $k\le P^2$. All implied constants below depend only on the pair and the matched operating point. We claim that loss $O(1/S)$ uses
$$
 O(Pk+n)\ \text{probes},\qquad
 O(e^{C d}P^5/k)\ \text{modes}.                                   \tag{3}
$$

Prepare contacts with mesh parameter $n$ and reserve $\rho=D/S$ for a sufficiently large fixed $D>0$. Use the farther of the two slopes on the finitely many intervals of the companion construction. The four intercept shifts now have size $O(1/n+1/S)$. The external approximation loss is $O(n^{-2}+S^{-2})=O(1/S)$. As before the signed demands and the four pairings on each contact are $O(n^{-1}e^{-\delta |t_i|})$, where $t_i$ is its mesh center. There are $O(n)$ contacts with $|u_i|=O(\log n)$ and spacing at least $c_0/n$ in a bounded number of lists per slope. Their total quadratic pairing tends to $\mathcal J(b,c)$.

Use stations $a=-P,\dots,P$, in local coordinate $x-ad$. Assign a contact to $a=\lfloor u_i/d\rfloor$. These indices fit since $S\ge P$ and $n=O(P^2)$. If there are $n_a$ contacts at $a$ take
$$
 k_a=\left\lceil k+\sum_{s=-P}^P 2^{-|a-s|}n_s\right\rceil .
$$
Then $k_a\ge k+n_a$, $k_a=O(n)$, adjacent sizes differ by at most a fixed factor, and $\sum k_a=O(Pk+n)$. At each station use $k_a$ private triples of each slope and $k_a$ triples of slope $b$ shared with the next station, omitting the last interface. Base the private and outgoing shared triples at $ad$, with centers in three separated subintervals of $(ad,ad+1)$. Use equal spacings in these subintervals. All local intercepts are $O(1+d)$, and those on private and outgoing shared triples are bounded independently of $d$. Join the complete bipartite graph at each station.

The mean $h_a$ of $-(A_i+A_j)$ over the station's edges is $(b+c)ad+O(d)$ in the original coordinate. Choose $\eta_a=\rho(1+\alpha a/P)/(2P+1)$, $|\alpha|\le1/2$. Then
$$
 \sum h_a\eta_a=(b+c)D\alpha/3+O(D/P).
$$
Thus for large $P$ the same fixed $D$ and a suitable $\alpha$ attain the exact total quadratic pairing. Divide each $\eta_a$ equally over the station's edges. Their prescribed entropies satisfy
$$
 r_{ij}\asymp1/(P S k_a^2).
$$

## 4. Uniform bounds on the local loads

As in (7) of the companion proof assign the cumulative discrepancies of the four global coordinates to the shared triples, converting to the local energy $x-ad$. The resulting four-vector is $O((1+d)^2)$. In detail the first two global coordinates are bounded by $C e^{-\delta' d (|a|-1)_+}$, using the nearer end of the chain and the exponential contact tails. The third is $O(\rho+ e^{-\delta' d (|a|-1)_+})$, the fourth $O(1)$. The linear and quadratic translation terms are therefore $O((1+d)^2)$ since $|ad|\rho=O(1)$. Divide by $k_a$ among the shared triples and apply the bounded local right inverse. Translation to the next station increases each load by at most another factor $1+d$. A contact has local load $O((1+d)/n)$ by $|ad|\le |u_i|+d$ and the exponential estimate. Thus at every station the loads per probe are bounded by $C(1+d)^3/k_a$.

Apply the private-triple corrections of Section 6 of the companion proof in each station. Initial entropy currents cost $O(r_{ij})$. A nonprivate node uses two opposite private directions in each private triple, whose inverse bound for unit directions is $C(1+d)^2$ by the separated private intercepts and fixed slope difference. The remaining private block maps have uniformly bounded right inverses as their local intercepts are bounded and separated. Thus the final edge currents in local coordinates satisfy
$$
 |J_{ij}^{\rm loc}|\le C(1+d)^5/k_a^2 .
$$
The estimate includes shared probes coming from the left station, whose local intercepts can be of order $d$. No station uses both slopes on its shared interfaces.

At each edge crossing the ratio of particle current to crossing-relative moment is consequently $O((1+d)^5 P S)$. Use the two windows of the companion proof with width
$$
 h=\epsilon/[(1+d)^5P S].
$$
For sufficiently small fixed $\epsilon>0$ their moment ratios strictly bracket the desired one, and the windows are disjoint in each partner list by the crossing spacings $c_1/n$ and $n=O(P^2)$. The crossing logit has magnitude $O(1+d)$, so each window supplies crossing-relative moment of absolute size at least $c_2 e^{-C d} h^3$ at unit transmission. Therefore each required coefficient is at most
$$
 C e^{C' d} P^4/k_a^2,
$$
absorbing all powers of $d$ since $S=P d$. Split over that order of parallel modes per partner list. Rounding upwards contributes at most a fixed factor since $k_a=O(P^2)$. At each station allocate separate modes for the bounded number of lists and use separate modes at the other station of each shared probe. The total is $O(e^{C'd}P^4\sum_a 1/k_a)=O(e^{C'd}P^5/k)$. External contacts use $O(n)$ additional modes already within this bound. The ideal operations are reciprocal unitary blocks on finitely many intervals. This proves (3).

## 5. Setting the counts

For $N\le M\le N^5$ take $P=\lceil(NM)^{1/6}\rceil$, $d=1$ and $k=\lceil N/P\rceil$. Then $P\le N$ and $k\le P^2$. The probe count is $O(N)$ and the mode count $O(P^6/N)=O(M)$. This attains the first line of (1).

For $M\ge N^5$ put $P=N$, $k=1$ and
$$
 d=\min\{N,\ 1+\epsilon'\log(M/N^5)\}
$$
with $\epsilon'>0$ sufficiently small and fixed. Then $e^{C'd}=O(M/N^5)$ and $n\le N+1$. Formula (3) gives $O(N)$ probes with $O(M)$ modes and loss at the rate in the second line of (1). Finally reduce both input budgets by the same sufficiently large constant and round down. Both branches agree at the transition and change by at most fixed factors under this reduction. This proves the claimed rates.
