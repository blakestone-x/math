# The finite-length correction for dilute longest paths

**A proposed resolution of Stone III.** An unrooted path starts with many choices for its first vertex. In the critical range this contributes a positive length term that survives on the scale of the usual speed correction. The calculation predicts both the scale of the transition and the leading coefficient throughout it.

## 1. Statement

Fix a dimension $D\ge1$, a proper convex cone $K$ (closed, pointed, with interior), and $v$ in its interior. Write $x<y$ if $y-x$ is interior. Choose units with $|(0,v)|=1$, where $(0,v)$ is the open order interval. On $n$ independent uniform sites in this interval retain every strict forward pair independently with probability $p=p_n\to0$. Let $H$ count vertices in a longest path of retained edges, with arbitrary start and end. Define
$$
 a=\min_{\ell(v)=1,\ \ell\in\operatorname{int}K^*}
      \int_K e^{-D\ell(x)}dx,\quad U=\mathrm e\,a^{1/D},\quad
 L=\log(1/p),\quad t=U(np)^{1/D},\quad \kappa=\pi^2/2 .
$$
All logarithms are natural.

**Candidate theorem.** If $t/L^3\to c\in(0,\infty]$, then
$$
       L^2(1-H/t)\longrightarrow \kappa-\frac1{Dc}
                \quad\text{in probability and in }L^1,                \tag{1}
$$
with $1/\infty=0$. Equivalently in this regime,
$$
          H=t+L/D-\kappa t/L^2+o_{L^1}(t/L^2).
$$
Thus every finite positive $c$ gives a different answer from the infinite-length formula. One can realize such a $c$ by taking sample sizes $n=\lfloor e^j(c j^3/U)^D\rfloor$ at $p=e^{-j}$, or $p_n=(c/U)^D(\log n)^{3D}/n$ for large $n$. A negative right side in (1) is allowed. $t$ is an infinite-length normalization, not a finite-sample upper bound.

The proof below treats the fixed-cone regime directly, including arbitrarily large $t$. It uses the exponential tilt and the endpoint discount in [the preceding sparse-speed paper](../v5/weaklimit.md). Two changes matter. First, count the leftover steps exactly in the upper bound. Second, move a confinement interval along the path, accounting separately for every contiguous run of shared edges. This avoids paying for survival of the full path twice. The classical one-dimensional infinite-length term is due to [Mallein and Ramassamy](https://arxiv.org/abs/1610.04043). We make no priority claim.

## 2. Normalization and upper bound

The closed dual slice $\ell(v)=1$ is compact, by testing on a ball about $v$ in the cone. On its boundary a nonzero ray in $K$ has zero level. Adding the ray to a fixed ball in the interior shows the integral diverges there. Fatou’s lemma and finiteness in the interior give a minimizer. Fix a minimizer $\ell$, and write
$$
 f(x)=a^{-1}e^{-D\ell(x)}\mathbf1_K(x),\qquad
 \lambda_0=U^{-D}=e^{-D}/a .
$$
The level $s=\ell(x)$ under $f$ has gamma law of shape and rate $D$, by slicing. Given $s$, the increment is uniform on the level section with mean $sv$ by the first variation at the minimizer and scaling. For consecutive independent increments write $U_j=\sum_{i=1}^j(s_i-1)$, $U_0=0$.

Work at Poisson intensity $\lambda=\lambda_0/p$ in $(0,tv)$, with mean count $n$. Both tails transfer to $n$ fixed sites with a multiplicative factor at most three for large $n$. Couple all sample sizes by taking initial segments with common independent marks. The upper-tail probability at $n$ times the probability of count at least $n$ is at most the Poisson upper tail. Use count at most $n$ for the lower tail. Both count probabilities tend to one half. A dilation does not change the order.

For two inserted vertices $0,x$ write $q_m(x)$ for the probability of an actual $m$-edge path between them through intermediate Poisson sites. Given any $0<\delta<\kappa$, use $m=\lfloor TDW_+^2\rfloor$, $W_+=(1+\epsilon)L/D$, $\beta=D-u/W_+$ with fixed positive $u,T$ sufficiently large and $\epsilon$ sufficiently small. The endpoint estimate (U2) in [the endpoint appendix](endpoint.md) gives for large $L$
$$
 M_m=\lambda\int_K e^{-\beta(\ell(x)-m)}q_m(x)dx,
 \qquad -\log M_m\ge(\kappa-\delta)\beta m/L^2.                   \tag{2}
$$
Indeed the upper limit there is bounded by $C_{u,\eta}e^{-r_0^2 T/2}$, with $r_0\to\pi$ by taking $u$ large and $\eta$ small. Take these constants first, then $T$ large, and use $\beta m/L^2\to T(1+\epsilon)^2$. This step uses the finite endpoint estimate, without an interchange of the speed and sample limits.

For $h=rm+j$, $0\le j<m$, pick an unrooted witness before exposing the marks from an extra root at zero. Its initial site receives a root connection with probability $p$. On the rooted event count every $m$th vertex for $r$ blocks, then **all** the last $j$ steps. The inserted points separate the $m$-step connections into disjoint open intervals with independent interiors and independent marks. The discounted integral for the remainder, including its $j$ required bonds, is $\mathbb E\exp(uU_j/W_+)\le C_{u,T}$ by the gamma moment formula. The Poisson factorial integral therefore gives
$$
 \Pr(H\ge h)\le C_{u,T}\exp\{L+\beta(t-h)\}M_m^r
 \le C'\exp\{L+\beta(t-h)-(\kappa-\delta)\beta h/L^2\}.             \tag{3}
$$
The last constant absorbs $O(\beta m/L^2)=O(1)$. Rounding $h$ down to a multiple of $m$ in the term $\beta(t-h)$ would instead cost $O(L^2)$.

For any $\delta>0$ sufficiently small, at $h=\lceil t+L/D-(\kappa-2\delta)t/L^2\rceil$ the last exponent is at most $-c_\delta t/L^2$ for large $L$, since $\beta=D+O(L^{-1})$, $t/L^2\gtrsim L$ and $h/t\to1$. It decreases at least geometrically in the tail bound as $h$ increases. This controls the upper tail in probability and mean on the claimed scale.

## 3. A moving strip with localized endpoint

Fix $0<\epsilon<1/5$ and $\zeta>0$. Write
$$
   W=(1-\epsilon)L/D,\quad \nu=(\kappa+2\zeta)/(DW^2),\quad
   A=1-3\epsilon,\quad Z_j=D U_j-\nu j .
$$
Here $\nu$ is a slope in the centered level multiplied by $D$. For each integer $k$ satisfying $L^2(\log L)^3\le k\le 3L^4$, impose
$$
 -(1-2\epsilon)L\le Z_j\le\epsilon L\quad(0\le j\le k),
 \qquad |Z_k+A L|\le1.                                          \tag{4}
$$
The last target is inside the corridor by a margin of order $L$. Also require the final transverse displacement
$$
    \left|\sum_{j=1}^k(\xi_j-s_j v)\right|\le r_0'
$$
for a small fixed Euclidean radius $r_0'>0$ such that $v+y$ is interior for $|y|\le r_0'$. The $\xi_j$ have density $f$.

We use a more restrictive product of level events followed by this transverse test. Divide the path into consecutive blocks of lengths $b_i\sim TDW^2(\log L)^2$ uniformly, for fixed $T$ sufficiently large. This is possible by taking $\lfloor k/(TDW^2(\log L)^2)\rfloor$ blocks, with lengths differing by at most one. In each block start its local version of $Z$ from zero. Keep it in the corridor of (4) narrowed at each end by $\gamma L$ for a small fixed $0<\gamma<\epsilon/2$. End within $L^{-10}$ of zero, or of $-AL$ on the last block only. The sum of earlier endpoint errors is $o(1)$, so these independent events imply (4). Their probabilities $P_i$ satisfy
$$
                     P_i\ge e^{-(\kappa+\zeta)b_i/(DW^2)} .          \tag{5}
$$

Here are details for (5). In units $DW$ the narrowed interval has length $\alpha=1-2\gamma/(1-\epsilon)$, with zero and the last target a fixed distance inside it. Choose $\gamma$ so that $\kappa/\alpha^2<\kappa+\zeta/4$. Reserve a final subblock of $m'=\lfloor c' DW^2\rfloor$ steps with $c'>0$ small. Split the others as evenly as possible into $\lfloor(\log L)^2\rfloor$ pieces. Each has length asymptotic to $TDW^2$. On a piece the deterministic shift in units $DW$ is $O(1/L)$, and Donsker's theorem gives a standard Brownian limit on $[0,T]$. Require the scaled walk to stay inside the interval and return to a fixed small closed interval around zero in its interior. The killed Brownian sine expansion gives probability at least $c_1 e^{-\kappa T/\alpha^2}$ uniformly over those starts for large $T$. Use the open event with return in the interior and compactness of the starting interval to transfer a lower bound $e^{-(\kappa+\zeta/2)T}$ to each piece for large $L$.

For the reserved subblock the required sum of levels is $m'+O(L)$ with a window of width $2L^{-10}/D$. Its gamma density is bounded below by a constant times $1/L$ throughout that range by Stirling's formula, with constants allowed to depend on $c'$. Given this total the bridge about the straight interpolation stays within half the available margin with probability at least one half. Indeed before conditioning, the maximal inequality for centered level sums gives probability $O(c')$ of exceeding a fixed small multiple of $L$ in absolute value, choosing the multiple according to the margin. Otherwise the bridge is within twice that amount and the total is $m'+O(L)$. The bridge divided by the total is independent of the total by the gamma proportions formula. Rescaling to any required total costs at most a factor two in the bridge bound for large $L$. The linear deterministic drift cancels in this interpolation. The final cost is polynomial and its logarithm is $o((\log L)^2)$, proving (5).

For $D=1$ the transverse displacement is identically zero. For $D>1$, conditional on any allowed levels, the probability of the transverse test is at least $C k^{-(D-1)}$ for a fixed $C>0$. The sum has a centered log-concave density $g$ on $\ker\ell$ by log-concavity of uniform convex-body densities and closure under convolution. Its support is inside a ball of radius $C' k$ because every centered section is a scaled copy of a fixed bounded body and $\sum s_i=O(k)$. In dimension $d=D-1$ one has $g(0)\ge e^{-d}\sup g$. For a proof, write $g=M e^{-V}$ with $V$ convex, $\min V=0$. Scaling toward a minimizer gives $\int e^{-qV}\ge q^{-d}\int e^{-V}$ for $q>1$. Take the right derivative at one to get $\mathbb E_g V\le d$ and apply Jensen. Thus $g(\theta x)\ge e^{-d}g(x)$ for $0\le\theta\le1$. Integrate after scaling the support by $\theta=r_0'/(C'k)$. In what follows $P$ denotes the probability of all restrictions, so
$$
               P\ge C k^{-(D-1)}\prod_i P_i.                       \tag{6}
$$

## 4. Overlaps charged by shared runs

Assume $M$ distinct eligible starting sites at or below a reference origin, with all marks into the fresh future unexposed. Count in $N$ each choice of a starting site and a retained path to $k$ new points satisfying the restrictions above. The first displacement is measured from the reference, although the first bond is from the chosen starting site. The Poisson intensity times the mark probability is $\lambda_0$, so the factorial integral for the increments has density $e^{D U_k}$ against the product $f$ law. With $F=\nu k-AL$ this gives
$$
                   M e^{F-1}P\le\mathbb E N\le M e^{F+1}P .
$$
We claim the relative variance is smaller than every inverse power of $L$ under either of the following conditions.
    
- The free start has $M\ge c_2 e^L$ for some fixed $c_2>0$.
- The start is prepared from an earlier vertex, with $M\ge e^{(\log L)^3}$, and the final target $-AL$ is replaced by zero throughout, so $F=\nu k$. In this case use a one-sided corridor of the same width as explained below.

For the second case we refine the strip at the initial shared prefix below. The following counting argument handles all interior matches in both cases.

Pairs of paths without common new sites contribute exactly $(\mathbb E N)^2$ by the Poisson factorial formula, including those using the same starting site. Fix the first path and its starting site. List matched sites in increasing order on the second path. Group them into maximal runs of consecutive matches in which successive incoming bonds are identical on both paths. Each run is determined by its starting ranks in both paths and its length. All first bonds of runs are different from the corresponding first-path bonds except possibly a common prefix starting with the very same initial site and the same first vertex. The latter, if present, is the first run. Runs can be adjacent on one path and separated on the other.

Suppose a run starts at rank $i$ of the second path and has $l$ matched sites. For prescribed shared sites remove their Poisson density factors from the tilted second-path integral, refunding each shared bond factor. A matched step with a different incoming bond contributes $p f(y)/\lambda_0\le p e^D$, where $y$ is that step's displacement. An identical incoming bond contributes $f(y)/\lambda_0=e^{-D(\ell(y)-1)}$. There is no integration over a matched site. These rules follow by dividing $\lambda_0\,dy=\lambda p\,dy$ by $\lambda\,dy$ for a prescribed site and by $p$ only if the bond is shared. For private sites integrate their independent tilted increments starting at the preceding position. This change to private increments is triangular with unit Jacobian even when there are prescribed sites.

On the strip the $l-1$ shared steps after the first one telescope, so for a nonprefix run the product is at most
$$
     p e^D e^{-\nu(l-1)+Z_i-Z_{i+l-1}}
             \le \exp\{-\epsilon L+D+\nu-\nu l\}.                  \tag{7}
$$
For a shared prefix of length $l$ the product is $e^{-\nu l-Z_l}$. There is only one choice of second starting site in that case, so the normalized prefactor is $1/M$. This gives at most $C e^{-2\epsilon L-\nu l}$ in the free-start case.

Once these bounds and $e^{D U_k}\le e^{F+1}$ have been applied, drop the transverse test on the second path and keep every complete block of its level restrictions untouched by a matched site. These blocks involve only independent private increments. Their probabilities cancel the corresponding factors in (6) when dividing by $\mathbb E N$. All blocks touched by a run of length $l$ have total length at most $l+2\max_i b_i$ for that run. Hence their inverse probabilities cost at most
$$
         \exp\left\{\frac{(\kappa+\zeta)l}{DW^2}+O((\log L)^2)\right\}
$$
per run, by (5). The linear term in $l$ is smaller than $\nu l$. Integrate the first path with its full restrictions, contributing exactly its first moment. For $g$ runs there are at most $k^{3g}$ rank and length lists and two choices for whether there is a shared prefix. Summing the resulting geometric bound with the polynomial factor $C k^{D-1}$ from (6) proves the relative variance claim for the free start.

**Prepared starts.** The one-sided modification for the second case is as follows. Keep the standard width $(1-\epsilon)L$ and require
$$
                0\le Z_j\le (1-\epsilon)L,\qquad 0<Z_k\le1 .
$$
For each block separately use the construction of (5) in an interval centered at zero of width $(1-\epsilon)L-2\gamma L$, with final centered value in $[L^{-10}/2,L^{-10}]$. Rotate the block increments cyclically to start just after their minimum partial sum of $D(s_i-1)-\nu$. Because the total is positive, all resulting partial sums are nonnegative and bounded by the width plus $L^{-10}$. The independent increment law is invariant under cyclic permutations, so the probability cost of imposing this modified block event is at most a factor $b_i$ by a union bound. This logarithmic cost fits into (5) by starting there with a smaller $\zeta$ in the probability estimate, leaving the slope $\nu$ unchanged. All repeated block endpoints together add $o(1)$. The transverse probability bound (6) is unchanged. Thus (7) still holds and a shared prefix now costs at most $e^{-\nu l}/M$, sufficient since $\log M\ge(\log L)^3$. This proves the second case as well.

## 5. Fitting a finite interval

Choose a fixed integer $B\ge5$. On a fresh interval of axial length $s$ between $c_3 L^3$ and $2L^4$ with fixed $c_3>0$, reserve its first unit interval to provide the free starting sites. The count there has Poisson mean $\lambda_0 e^L$, hence is at least $\lambda_0 e^L/2$ except with probability smaller than every inverse power of $L$. Put the reference at the far end of this unit interval and use
$$
             k=\left\lfloor\frac{s+AL/D-B}{1+\nu/D}\right\rfloor .
$$
All counted paths fit before the far endpoint of the interval. The total level after the reference is at most $k+(\nu k-AL+1)/D$ and the transverse displacement is bounded by $r_0'$. The choice of radius and the reserve $B$ put this last site strictly before the endpoint in cone order. All earlier sites are then inside by transitivity. Chebyshev's inequality in Section 4 gives a path with at least $k$ vertices except with probability smaller than every inverse power of $L$. For any bounded range of $t/L^3$ away from zero take just one interval of length $s=t$. The lower bound gives
$$
      L^2(1-H/t)\le
       \frac{\kappa+2\zeta}{(1-\epsilon)^2}-\frac{A L^3}{Dt}+o(1).
$$
When $t/L^3\to\infty$ and $t\le 2L^4$ the same proof applies with vanishing second term.

For $t>2L^4$ divide the interval into $b=\lceil t/(2L^4)\rceil$ equal consecutive intervals of axial length $s=t/b\in[L^4,2L^4]$. Use the prepared-start version in each. Given the last reachable site below the start of an interval (an inserted root initially), spend $O((\log L)^3)$ axial length obtaining $M=\lceil e^{(\log L)^3}\rceil$ reachable eligible sites. Specifically, use $N_0=\lceil8\log_2 M\rceil$ successive subintervals of axial length $d_0=(32/\lambda_0)^{1/D}$. Given $m<M$ sites, the next subinterval contains a Poisson number of sites reached by at least one bond from the $m$, with mean $32(1-(1-p)^m)/p\ge16m$ eventually since $Mp\to0$. Double the set size up to $M$ using only new sites when possible and keep the old set otherwise. Conditional success probability is at least $3/4$ by a Poisson lower tail. The probability of failing to reach $M$ is at most $e^{-c_4 N_0}$ by binomial domination. Wait until the last reserved subinterval is finished even when the target is met early.

Use the remaining interval for a prepared-start path with
$$
          k=\left\lfloor\frac{s-N_0 d_0-B}{1+\nu/D}\right\rfloor .
$$
Its endpoint fits by the same transverse bound. Each success adds at least $k$ new vertices to a single connected path, without counting extra amplification vertices. On failure retain the earlier last site. No future marks have been exposed and each conditional failure probability is smaller than every inverse power of $L$. Markov's inequality makes the same true of the probability that a fraction larger than $L^{-4}$ of intervals fail, however large $b$ is. The inserted root can be removed. The fractional loss in length from the reserved subintervals and rounding is $O((\log L)^3/L^4)=o(L^{-2})$. This proves the required lower bound at arbitrarily large $t$.

All exceptional lower-tail probabilities remain negligible after the fixed-count transfer and multiplication by $L^2$, since $1-H/t\le1$. The upper-tail sum in (3) controls the opposite deviation. Send $\epsilon,\zeta,\delta$ to zero to obtain (1).

## 6. The rooted comparison and earlier questions

Suppose instead that a fixed root is inserted at zero, its outgoing bonds also have probability $p$, and only paths from that root are counted. Write $H^0$ for the number of new vertices, equivalently the number of edges. The proof gives
$$
  L^2(1-H^0/t)\longrightarrow\kappa\quad\text{in probability and in }L^1
  \qquad\text{if}\quad t/[L^2(\log L)^3]\to\infty.                 \tag{8}
$$
Indeed the upper bound (3) now has **no** $L$ term in the exponent because the path is already rooted. Use $h=\lceil t-(\kappa-2\delta)t/L^2\rceil$ and the same geometric tail. For the lower bound use the prepared-start construction also in the first interval, retaining the root. If $t\le 2L^4$ this is a single interval, with $k$ in the stated range of Section 3 since $t/[L^2(\log L)^3]\to\infty$. Its amplification cost $O((\log L)^3)$ is $o(t/L^2)$ and its failure probability is smaller than every inverse power of $L$. For larger $t$ the last part of Section 5 already uses a prepared start. The fixed-count transfer works with the same extra root at every sample size.

In one dimension $U=\mathrm e$. Sorting the points gives the Barak–Erdős directed random graph. The difference between counting all vertices on a path and counting its edges is one. For the unrooted problem, (1) gives the simultaneous limit anticipated in Remark 1.7 of the [Mallein–Ramassamy preprint, version 3](https://arxiv.org/pdf/1610.04043#page=6) when $np/(\log n)^3\to\infty$. It also predicts the extra $L$ term when $np\sim b(\log n)^3$, $0<b<\infty$. For the rooted problem use $n-1$ points plus the inserted first vertex. Equation (8) implies the asymptotic in part 2 of Conjecture 5.16 of the [published Foss–Konstantopoulos–Mallein–Ramassamy survey](https://pure.hw.ac.uk/ws/portalfiles/portal/141236438/24-PS28.pdf#page=57). See [the companion note](rooted.md) for the other regime. The distinction between the two start conditions is essential.

## 7. Limits of the claim

The time variable here is a normalization for an ordered random graph with independent bonds. The proof does not supply a physical origin of time. It does not address a pair with both endpoints prescribed or the strongest finite-sample thresholds in growing dimensions. The key new estimates to inspect are (7), cancellation of complete private blocks, and the polynomial cost of transverse localization. This is a candidate argument for independent review.
