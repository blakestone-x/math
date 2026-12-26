# Separated Poisson mixing laws

Internal proof and literature note, 26 December 2026. Costs and variation have the conventions of the Laplace manuscript. All powers are unrooted. Write $|x|=\|x\|_1$ for $x\in[0,\infty)^k$. The observations are $n$ independent copies of $Y$ having independent Poisson components given the latent vector $X$, with means $X_i$. Suppose
\[
             \Pr\{|X|\ge x\}\le M x^{-q}\qquad(x\ge1),
             \quad q,M>0,
\]
in fixed dimension $k$.

## Conclusions

1. On the known lattice $\mathbb Z_{\ge0}^k$ the sharp minimax expected risk is
   \[
                      (\log n)^{-q}
   \]
   up to fixed factors for each of total variation, $d_\beta$ for every $\beta>0$, and $W_\beta$ for every $0<\beta<q$. The same likelihood estimator, maximizing over all laws on the lattice, attains all these rates without knowing $q,M,\beta$. The lower alternatives can be relative perturbations of a single full-support law agreeing in all finite nonnegative integer moments.
2. The upper bounds hold on **any known uniformly separated set** $\Lambda\subset[0,\infty)^k$ with the likelihood maximized over laws on $\Lambda$. They are sharp whenever $\Lambda$ has positive lower $k$-dimensional density in the sense $\#(\Lambda\cap[0,R]^k)\ge c R^k$ for all sufficiently large $R$, provided the tail class on $\Lambda$ is nonempty. They are also sharp if there are sufficiently many points along one coordinate axis, so full dimension is only a sufficient condition. A matching lower rate for every separated set would be false. For two fixed sites the count probabilities identify the Bernoulli weight with $O(n^{-1/2})$ risk by one empirical event on which the two Poisson laws differ.
3. For **unknown sites** separated within each law by at least a fixed $h>0$, the sharp $d_\beta,W_\beta$ risks are still $(\log n)^{-q}$ in the indicated ranges. The estimator below knows neither the sites nor $h,q,M,\beta$. It simultaneously attains the manuscript's general continuous rates in the absence of a separation assumption. Its construction is statistical and makes no claim of computational efficiency. The minimax variation risk for unknown sites is of constant order, even for point masses in $(0,1)$ in one dimension. Two distinct sites arbitrarily close give variation two for the priors and arbitrarily small variation of the $n$-fold count experiments by continuity.
4. A deterministic consequence for known separated support is the upper bound $O(T^{-q})$ on total variation and every clipped cost under the interval and sequence designs of Theorem 1. For $[a,1]$, $0\le a\le 1/2$, the upper bound on $W_\beta$ improves to
   \[
                    C\{L^{-q}+(a/L)^{q-\beta}\}.
   \]
   The clipped and transportation upper bounds apply also when each of two supports is $h$-separated but the supports may differ. On the fixed integer lattice all these deterministic orders are sharp. For Theorem 1 designs the untruncated order there is $T^{\beta-q}$. Constructions are given below.

## Tail control under arbitrary known support constraints

Let $\Lambda$ be any closed subset of the orthant, not necessarily closed under scaling. The likelihood maximizer over laws on $\Lambda$ exists on every sample admitting a positive likelihood. This suffices almost surely under the model. For the finite vector of observed coordinates, the product Poisson kernel curve can be compactified by adding its zero limit as $|\lambda|\to\infty$. Its convex hull is compact. At a maximum of finite log likelihood any mass placed at this extra zero vector could be removed and renormalized to increase all observed probabilities. Thus a maximizing law exists without mass there. Countability of the sample space permits a measurable choice. On samples impossible under the model one can use any fixed law on the support.

Write $p=P_\mu$ for the true count law, $b$ for the empirical law, $v=P_\nu$ for the fitted law. The score inequality toward the truth gives
\[
                        \sum_{j:b_j>0} b_j p_j/v_j\le1.
\]
Moreover the joint masses $b_j k_j(\lambda)d\nu(\lambda)/v_j$ on the observed counts couple $b$ and $\nu$ by the score inequality on $\Lambda$ and its equality on $\nu$ almost everywhere. Here $k_j$ denotes the product Poisson mass. The generating function comparison from the unrestricted proof is unavailable at sites outside $\Lambda$. Instead, for $|j|<R/2$ and $p_j>0$, the contribution of count $j$ to the fitted tail is at most
\[
 \frac{b_j}{v_j}\int_{|\lambda|\ge R} k_j(\lambda)\,d\nu(\lambda)
        \le \min\{b_j,e^{-cR}/p_j\}.
\]
Interpret absent terms as zero. The exponential uses the Poisson lower tail for the sum conditional on $\lambda$. Upon taking expectations the right side is bounded by $\min(p_j,e^{-cR}/p_j)\le e^{-cR/2}$. Only $O_k((1+R)^k)$ small indices occur. The high indices contribute at most $b\{|Y|\ge R/2\}$, whose expectation is $O(R^{-q})$ by the truth's tail and the upper Poisson deviation estimate. Thus uniformly
\[
                   \mathbb E \nu\{|\lambda|\ge R\}\le C R^{-q}
                         \qquad (R\ge1).
\]
This argument uses only the truth and the support of the fit as admissible directions, so it avoids any assumption about gaps at high intensities.

The size-biased Jensen and likelihood comparison in npmle.tex use only feasibility of the truth. On the integer count vectors group by $R\le |j|<2R$, with $O_k(R^k)$ cells. Then $\mathbb E\|P_\nu-P_\mu\|_1^2\le C n^{-q/(q+k)}$ by taking the cutoff $J=\lceil n^{1/(q+k)}\rceil$.
The same bound holds for the expected squared uniform discrepancy of $Q_\nu,Q_\mu$ on $[0,1]^k$ by the count generating function. Hence with probability $1-O(n^{-c})$ that discrepancy is at most $n^{-c}$ for some fixed $c>0$. The estimated law need not satisfy an almost sure tail condition.

## Low intensities from a bounded box of Fourier observations

Here and below assume each support is separated by a fixed $h>0$. We work with an equivalent Euclidean separation when proving the Fourier estimate. Put $D=Q_\mu-Q_\nu$. On any fixed frequency cube,
\[
 \sup_{t\in[-B,B]^k}|D(\mathbf 1+i t)|\le C_B e^{-c_B T}
\]
from deterministic data as in Theorem 1, or $T=L$ for $[a,1]^k$, $a\le1/2$. The slit potential proof works on every compact set in the right half-plane, including vertical segments. Apply it coordinate by coordinate after the same product interpolation in the sequence case. For data on $[a,1]^k$ only $[1/2,1]^k$ is needed. On the high probability event above one can take $T=\log n$, with new constants.

For the common integer lattice there is a shortcut. Fourier inversion on $[-\pi,\pi]^k$ gives
\[
            |p_x^{\rm lat}-q_x^{\rm lat}|\le C e^{|x|-cT}
\]
for the two mixing masses at each $x$. Summing through $|x|\le c'T$ gives an exponentially small total for $c'<c$. The remaining tails give the $O(T^{-q})$ variation bound. In the random case integrate this split and use the expected tail bound, adding at most twice the exceptional probability. This proof of the variation upper bound only needs bounded data around a positive argument. It does not by itself give the sharp untruncated transportation bound.

Here is a direct replacement for arbitrary separated supports, accounting for near-coincident sites of the two laws. Write $\|\cdot\|$ for Euclidean norm in the next argument and reduce $h$ so it bounds Euclidean separation from below. Pair a site $x$ of the first law with $y$ of the second when $\|x-y\|<h/4$.
Pairs are disjoint and points in distinct clusters have distance at least $h/4$. Let $a_x=e^{-|x|}\mu(\{x\})$ and $b_y=e^{-|y|}\nu(\{y\})$. For a sufficiently large but fixed $B=B(k,h)$ the following holds, writing $m_z$ for the corresponding damped mass of a single site:
\[
 \sum_{\rm singles}m_z^2+
 \sum_{\rm pairs}\left[(a_x-b_y)^2+
       b_y^2\min(1,B\|x-y\|)^2\right]
    \le C\sup_{[-B,B]^k}|D(\mathbf 1+i t)|^2.                 \tag{1}
\]
For a proof fix an even nonnegative smooth probability density $w$ supported in the unit cube and positive near zero. Use the functions $e_x(u)=e^{-iB u\cdot x}$ in $L^2(w(u)\,du)$. A single site uses one function of norm one. A distinct pair uses
\[
                 e_x,\qquad (e_x-e_y)/d,\quad
                 d=\min(1,B\|x-y\|).
\]
A coincident pair uses just $e_x$. The two-function Gram block has determinant
$(1-|\widehat w(B(x-y))|^2)/d^2$, bounded below by a positive constant. Use the positive-definite covariance of $w$ near zero, strict modulus below one off zero, and decay at infinity. Its trace is bounded above since $1-\widehat w(\xi)=O(\|\xi\|^2)$ at zero. Thus all diagonal blocks have a common positive spectral lower bound.

For two different clusters choose one point in each as center, and let $\ell$ be the distance between the centers. All cross entries are at most $C_H(1+B\ell)^{-H}$ for any fixed $H$. Indeed unnormalized entries are values of $\widehat w$ at scaled differences. If $d=1$ use ordinary subtraction. If $d<1$ use the integral formula for a directional derivative on the short segment between the scaled points. Two short differences use second derivatives. Endpoints in different clusters are at distance at least $h/4$ and at least $\ell-h/2$ in the original variables.
The scaled separation along the short segments decreases by at most two. For $Bh$ sufficiently large the remaining separation is at least $c B\ell$. The required estimates follow from Schwartz decay. Packing the centers in dyadic shells starting at $h/4$ bounds every off-block row sum by $C_{H,k}(Bh)^{-H}$ for $H>k$. Take $B$ large enough that this lies below half the diagonal block lower bound. Apply this quadratic form estimate to the expansion
$a_x e_x-b_y e_y=(a_x-b_y)e_x+b_y d(e_x-e_y)/d$ on each pair. The series passes from finite subsets of clusters to the full set by absolute summability of the masses. This proves (1).

Consequently, at all clusters with at least one endpoint of norm at most $2H_0$, where $H_0=c_0 T$ for a sufficiently small constant $c_0$, we have exponentially small **total** error in the following quantities:
* single masses,
* absolute differences of the two undamped masses in each pair,
* second mass times distance within each pair.

Indeed the two endpoints have norms at most $2H_0+C_h$, and for a pair the last two quantities are bounded by $C_h e^{2H_0+C_h}(|a_x-b_y|+b_y d)$. The number of these clusters is $O_{k,h}((1+H_0)^k)$ by packing. For any fixed $\beta>0$ the cost of moving matched mass across these pairs is still exponentially small. For $\beta\ge1$ use the fixed upper bound on pair distances. For $\beta<1$ use concavity with weights the moved masses and total mass at most one. If the two laws are supported in the same given separated set, every pair is coincident, so this proves the low-intensity part for variation as well. Without common sites, it gives the clipped estimate by moving matched mass inside the pairs and using the trivial cost one on the rest. The remaining unpaired mass is bounded by the exponentially small errors and the mass beyond $H_0$ under the two laws.

## Eliminating the continuous low-intensity smoothing error

Suppose $q>\beta$. For interval and sequence data away from zero, the low-pair comparison gives $O(T^{\beta-q})$ directly. Couple the matched mass, then couple the residual marginals arbitrarily. The latter cost is bounded by $C_\beta$ times the sum of their $\beta$ moments. On the low range these cost only a fixed power of $T$ times the exponentially small mass, and above $H_0$ they cost $O(T^{\beta-q})$ by the tail bound. This also proves the $[a,1]$ result for $a$ bounded below.

For $[a,1]^k$ with $0\le a<1/(4(p+2))$, take the Jackson integer $p>\beta+1$ and let $m=\lfloor c_2 L\rfloor$, $H=2(p+2)m$. Choose $c_2$ sufficiently small that $H\le H_0$. In the statistical proof use $L=\log n$, on the event of transform error at most $n^{-c}$ for some fixed $c>0$; take $a=0$ or $a=1/n$. Use the weights and product probability kernels of upper.tex and multivariate.tex with degree parameter $m$, input norm $|x|$, scales $A=H,2H,\ldots,R$ and final scale the largest such with
\[
                  R\le \min(m^D,m/(2a)),\qquad
                  D>\max(1,q/(q-\beta)).
\]
Omit the second restriction for $a=0$. Set $F_A(x)=\Pr\{\operatorname{Bin}(m,e^{-|x|/A})\ge m/2\}$. Keep all the higher-scale contributions $(F_A-F_{A/2})K_A$ and the residual $(1-F_R)\delta_0$. At scale $H$ change only the output. Use the identity $\delta_x$ with weight $F_H(x)$ if $|x|\le H$, and otherwise send this weight to zero. The output norm is bounded by $kR$.

The low-scale displacement now costs zero on $|x|\le H$ and at most $e^{-c'm}|x|^\beta$ elsewhere.
At each $A>H$ the displacement costs $O((A/m)^\beta)$ in the middle region $A/4<|x|\le A$, against a mass of order at most $A^{-q}$. The sum costs $O(m^{-q})$. Outside those regions the cutoff weights give exponential savings as in the continuous proof. Sending the residual to zero costs at most
\[
                 C(e^{-c'm}+R^{\beta-q})
                     \le C'(m^{-q}+(a/m)^{q-\beta}).
\]
These estimates only need expected tail bounds if the laws are random.

For the comparison of outputs, take the high-scale contributions together with the entire residual at zero. Their variation difference is exponentially small. Indeed for each bounded Borel test of norm at most one the high-scale terms are polynomials in $(e^{-x_i/A})_i$ with coefficient norm at most $e^{C_{p,k}m}$ and every coordinate rate between $m/(2A)$ and $(p+2)m/A$. The residual is a constant plus a polynomial with the same property at $R$. Multiply the transform bound by this coefficient cost and the number of scales, choosing $c_2$ small. The extra low-scale output at zero coming from $|x|>H$ is exponentially small in mass as well.

For the identity outputs, couple the common amount of the weighted masses in each pair. The absolute weight discrepancy is bounded by the discrepancy of the masses plus $C b\|x-y\|$ where $b$ is the undamped second mass, because $F_H$ is Lipschitz with constant at most $m/H$ in the sum metric. This follows by coupling the $m$ Bernoulli draws with common uniforms. A pair straddling the discontinuity at $H$ also contributes only exponentially small mass. Both its coordinates have norm at least $H-C_h$, where $F_H\le e^{-c'm}$ by the same binomial deviation estimate. The low-pair bounds therefore give exponentially small unmatched mass and moving cost. Match the common part of the other outputs on the diagonal and couple the leftover masses arbitrarily. Their cost is still exponentially small because $R$ is polynomial in $m$. Gluing to the original input-output couplings gives the claim.

For exceptional events of probability $O(n^{-c})$, use $d_\beta\le1$ and variation at most two. For $W_\beta$, choose $\beta<s<q$ and use the independent coupling cost bound $C_\beta\int |x|^\beta d(\mu+\nu)$ followed by Hölder on the joint sample and latent measure. Its expectation restricted to an exceptional event is at most $C\Pr(\mathrm{exception})^{1-\beta/s}$ since the expected $s$-moments are bounded. This is negligible. The choices of the smoothing scales are used only in the bound, not by the estimator.

## An estimator adaptive to unknown sites and isolation

The following also applies if the truth has no separation and all its points are unknown. Put $G_n(r)=n^{-1}\sum_{i=1}^n\prod_j(1-r_j)^{Y_{ij}}$ on $[1/n,1]^k$. Write $b$ for the empirical count law. Consider candidate laws $\eta$ supported on at most $n$ points of the orthant satisfying
\[
 \sup_{[1/n,1]^k}|Q_\eta-G_n|\le 3n^{-1/4},\qquad
 \eta\{|x|\ge u\}\le C_0\left(b\{|Y|\ge u/2\}
                   +n^{-1/4}\mathbf 1_{\{u<C_1\log n\}}\right)
 \quad(u=1,2,4,\ldots).
\]
Here $C_0,C_1$ are sufficiently large absolute constants. For instance use $C_0=32$, $C_1=64$. Let the score of a candidate be the minimum of one and the distance of its closest pair of distinct support points, with score one for a point mass. Choose any feasible candidate with at least half the supremal score, or $\delta_0$ if none is feasible. Countability of the sample space gives a measurable selection.

With probability $1-O_k(n^{-3})$, the empirical law of the unobserved latent rates is a feasible candidate, and the truth itself satisfies the transform condition. Indeed the empirical latent transform and $G_n$ each have expectation $Q_\mu$.
Their partial derivatives in each coordinate have absolute value at most $n$ on this box. Use $x e^{-x/n}\le n$ and $j(1-r)^{j-1}\le1/r$ for $j\ge1$. Apply Hoeffding's inequality to a grid of mesh at most $n^{-3}$ and use the derivative bounds for interpolation. Each discrepancy from the expectation is at most $n^{-1/4}$ except on an event of probability $O_k(n^{-3})$. For the dyadic thresholds below $C_1\log n$, apply Hoeffding to the latent and observed tails and use
\[
       \mu\{|x|\ge u\}\le (1-e^{-a_0})^{-1}P_\mu\{|Y|\ge u/2\},
                     \quad a_0=(1-\log2)/2,\quad u\ge1 .
\]
There are only $O(\log\log n)$ such thresholds. For the higher thresholds, all latent samples of norm at least $C_1\log n$ produce count sums at least half their latent norm except with probability at most $n e^{-a_0 C_1\log n}$.

The selected candidate always obeys the empirical tail inequalities, including the fallback. Taking expectations gives a uniform expected weak tail bound since $n^{-1/4}\mathbf 1_{\{u<C_1\log n\}}\le C_q u^{-q}$, and dyadic thresholds suffice. When the truth is $h$-separated the empirical latent law has score at least $\min(1,h)$, so on the good event both laws have separation at least $\min(1,h)/2$. The good event also gives polynomially small transform discrepancy. The preceding arguments with $a=1/n$ prove both transport risks of order at most $(\log n)^{-q}$. For general laws use the continuous upper proof directly, since the expected transform error on the box is polynomially small. Thus the same procedure adapts to both types of support. This is an existence theorem for an estimator, without a computational complexity guarantee.

## Lattice lower bounds for the experiment

In one dimension put
\[
  D_N(z)=N^{-q} z^N\left(\frac{1-z}{2}\right)^N
                     \left(\frac1N\sum_{r=0}^{N-1} z^{2r}\right)
        =\sum_j t_j z^j .
\]
The coefficients are supported on $[N,4N]$, sum to zero and have absolute sum exactly $N^{-q}$. Indeed all shifts are even, so signs at any one degree agree. Every coefficient has modulus at most $N^{-1-q}$ by summing the binomial masses. Start with probabilities $p_j=c j^{-1-q}$ for $j\ge1$, putting the remaining mass at zero, with $c$ small enough to leave a strict margin in the tail bound. Perturb by $\epsilon t_j$ with small fixed $\epsilon>0$. The relative changes can be made arbitrarily small. Every moment of degree less than $N$ has zero signed variation. Variation separation is $\epsilon N^{-q}$. Every coupling must move at least half that mass a distance at least one, proving the corresponding lower separations in both costs.

The count generating function difference is $\epsilon D_N(e^{w-1})$. On $|w|\le1$ the number $z=e^{w-1}$ has positive real part and modulus at most one. In particular $|1-z|/2\le1/\sqrt 2$. By continuity there is a fixed $b>0$ so that
\[
                  e^{3b}\sup_{|w|\le1+b}|1-e^{w-1}|/2<1 .
\]
On this larger disk the count generating function difference is $O(e^{-c'N})$. The sum of absolute coefficients is therefore $O(e^{-c'N})$ by Cauchy's inequalities. Taking $N=\lceil C\log n\rceil$ makes the $n$-sample variation tend to zero, proving the minimax lower bounds. The same examples are uniformly exponentially close in Laplace transform for every nonnegative real argument. This gives the deterministic clipped and variation lower bounds on intervals and the first term for $W_\beta$ on $[a,1]$.
For the second term on $[a,1]$, $a>0$, apply the two-point tail example of the manuscript with $R=\lceil2L/a\rceil$.

In several coordinates take independent copies of the base law, changing only the first. Scale $c$ so that the coordinate tail condition holds with constant $Mk^{-q-1}$ even at $x\ge1/k$. This gives the sum tail bound by a union bound. Projection retains separation, and the extra count coordinates do not alter statistical variation. For a prescribed separation $h>1$ in the unknown-site class use sites spaced by a fixed integer $d\ge h$. In the generating function replace $e^{w-1}$ by $e^{d(w-1)}$. The strict maximum of $|1-e^{d(w-1)}|/2$ on $|w|\le1$ is still less than one, because modulus one for the exponential forces $w=1$. Choose the enlarged disk depending on $d$. Reduce the tail constant in the base law accordingly. This proves the lower bounds even if the unknown separation is stronger than the unit lattice gap.

## Lower bounds for a known separated set of positive lower density

Suppose $\#(\Lambda\cap[0,R]^k)\ge c_0R^k$ for all large $R$. By packing, for sufficiently small fixed $a>0$, there are at least $c_0R^k/2$ sites in $[aR,R]^k$. Indeed sites with a coordinate below $aR$ number at most $C_{h,k}(1+aR)(1+R)^{k-1}$ by separation. At these interior sites impose all monomial constraints through total degree $m=\lfloor c_1 R\rfloor$, with $c_1>0$ sufficiently small. The number $\binom{m+k}{k}$ of constraints is smaller than the number of sites. A nonzero real null vector has zero sum. Split into positive and negative parts with common mass normalized to one, yielding two disjointly supported measures $H_1,H_2$ with all these moments equal.

On the complex polydisk $|w_i|\le1+b$ the count generating function difference is the integral of $\exp(\sum_i x_i(w_i-1))$ against $H_1-H_2$. First choose $t>0$ small depending on $c_1,k$. If $\max |w_i-1|\le t$, the Taylor polynomial through degree $m$ integrates to zero. The remainder is bounded by $2e^{kRt}(ekRt/(m+1))^{m+1}$, exponentially small in $R$ for small $t$. If a coordinate satisfies $|w_i-1|>t$ then
\[
      \Re(w_i-1)\le b+b^2/2-t^2/2 .
\]
Choose $b$ much smaller than $a t^2/k$. The corresponding coordinate $x_i\ge aR$ ensures $\Re\sum x_i(w_i-1)\le-c_2 R$, since the other real parts are at most $b$. This proves the same exponential estimate throughout the polydisk. Product Cauchy estimates bound the count variation by $C e^{-c_3 R}$.

Take a site of smallest norm as a common anchor and give mass $\epsilon=c_4 R^{-q}$ to $H_i$ in each alternative, with the balance on the anchor. Nonemptiness of the tail class ensures the anchor alone satisfies the tail bound. For $x$ above the anchor norm up to $kR$, choose $c_4\le M k^{-q}$. This proves admissibility. Disjoint supports and the common site gap imply separation at least a fixed multiple of $\epsilon$ in all three losses. Now take $R=C\log n$. The same proof works on a coordinate axis having positive lower point density by applying the one-dimensional version there and placing the common remaining mass at the anchor. Thus a known lattice can be perturbed by bounded, irregular site displacements without changing the rates if separation and nonnegativity are retained.

## Additional deterministic lower bound on the integer lattice

The sequence with a strictly positive accumulation point changes the logarithmic order even for a lattice. The following argument also covers an interval away from zero. Put $z=e^{-r}$, $z_*=e^{-r_*}$ and $z_j=e^{-r_j}$ in the sequence case. Use the disk factors $b_a(z)=(z-a)/(1-az)$.
Take $H_N=b_{z_*}^N\prod_{j=1}^N b_{z_j}^h$ in that case, or $H_N=b_{1/2}^N$ for the interval. Here $h$ is a positive integer exceeding the prescribed observational derivative order. One may also multiply by fixed such factors for exact finite-site agreement. Fix an integer $b>q$ and nonnegative nonzero $\phi\in C_c^\infty((1,2))$. Take the signed probability-generating-function change
\[
      D_N(z)=N^{-q} H_N(z)(1-z^N)^b
                     \frac1N\sum_j\phi(j/N)z^j .
\]
All sites used in the factors stay a fixed distance below one. On $|z|=e^{1/N}$ every factor has modulus at most $1+C/N$ by its bounded derivative on a common neighborhood of the unit circle. The full product is bounded there. The smooth sum including the normalization $1/N$ on this circle is at most $C(1+N|\arg z|)^{-2}$ by two finite differences applied to the compactly supported function $u\mapsto e^u\phi(u)$. Cauchy integration therefore gives
\[
     |[z^j]D_N|\le C N^{-1-q}e^{-j/N},\qquad [z^j]D_N=0
                                                       \quad(j<N).
\]
This is dominated by $C'j^{-1-q}$ on the affected sites. Thus small fixed multiples give positive relative perturbations around the same heavy reference, preserving all finite integer moments by the zero at one. For $j\le N$ the sequence constraints are exact. At the remaining sites the distinguished factor to power $N$ is bounded by $(C/N)^N$, valid also on disks of radius $c/N$ in the argument. On an interval the bound is $C e^{-cN}$ on a neighborhood. These estimates persist with adjusted constants after any prescribed finite number of derivatives.

At $z=e^{-1/N}$ every factor has modulus at least $1-C/N$, and the smooth sum converges to a positive integral. Hence $|D_N(e^{-1/N})|\gtrsim N^{-q}$. The test $f_N(x)=\exp(-\max(1,x/N))$ integrates against this signed change to exactly that transform value. Since its increments vanish unless a coordinate exceeds $N$, and are bounded by $\min(1,|x-y|/N)$, Hölder on that event for $\beta>1$, or the direct power inequality for $\beta\le1$, gives lower bounds $cN^{\beta-q}$ on $W_\beta$ and $cN^{-q}$ on the clipped cost. For the latter use distances at least one when unequal and the variation lower bound. Taking $N=\lceil C T\rceil$ finishes the deterministic claims.
## Stronger result. The unrestricted likelihood adapts to unknown separation

This strengthens the unknown-site conclusion above. In **both deterministic transportation upper bounds only one of the laws needs separated support**. The second law can be an arbitrary positive probability law under the same tail condition. As a consequence the **unrestricted NPMLE itself** attains the sharp separated-prior clipped and untruncated rates without knowing that the true prior is discrete, without knowing the sites or their separation and without any lower bound on the masses. The auxiliary adaptive estimator and the close-pair argument elsewhere in this report can both be omitted if using this proof.

Here is the needed low-range replacement. Assume $\mu$ has Euclidean support separation $h>0$ and $\nu$ is arbitrary. The transform comparison on any fixed frequency box as above gives
\[
           \sup_{t\in[-B,B]^k}|D(\mathbf1+i t)|
                           \le C_B e^{-c_B T}.
\]
Choose a finite set $S$ consisting of all sites of $\mu$ with $|x|\le T$. This is nonempty for large $T$ by the weak tail condition, and has cardinality $O_{k,h}((1+T)^k)$. The proof will use $B$ depending on $k,h$ only.

### A nonnegative test with quadratic zeros on the true sites

Take a radial smooth probability density $w$ compactly supported on the unit ball in $\mathbb R^k$ and positive near zero. Write $\phi(z)=\int e^{i u\cdot z}w(u)\,du$. It is real Schwartz, $\phi(0)=1$, $\nabla\phi(0)=0$ and $\nabla^2\phi(0)=-\sigma^2 I$ with $\sigma>0$. Its supremum outside any fixed neighborhood of zero is strictly below one. Set
\[
            \psi_0=\phi,\qquad \psi_j=-\partial_j\phi/\sigma^2,
                      \quad 1\le j\le k.
\]
The value and gradient of these $k+1$ functions at zero are the coordinate basis vectors in $\mathbb R^{k+1}$.
For $x_i\in S$, put $z_i=B x_i$. Seek
\[
                F_0(z)=\sum_{i,j} c_{ij}\psi_j(z-z_i)
\]
with value one and zero gradient at every $z_i$. The interpolation matrix has identity diagonal blocks. Its off-block row sums are at most $C_{k,m}(Bh)^{-m}$ for fixed $m>k$ and $Bh\ge1$, by packing in dyadic shells and Schwartz decay of the functions and their derivatives. The Neumann series gives a solution with $\max_{i,j}|c_{ij}-\mathbf1_{\{j=0\}}|$ arbitrarily small by fixing $B$ sufficiently large. The bound is independent of the cardinality and location of $S$.

For any $z$ choose a nearest $z_i$. The other points are at distance at least $Bh/2$ from $z$. The same packing estimate, now through two derivatives, implies that the value and Hessian of $F_0$ there differ from those of $\phi(z-z_i)$ by arbitrarily small uniform errors. Fix $r_0>0$ so that $\nabla^2\phi\le-\sigma^2 I/2$ on $\|z\|\le r_0$. Within this radius of $z_i$ the Hessian of $F_0$ is bounded above by $-\sigma^2 I/4$, so the imposed value and gradient at $z_i$ give a quadratic upper drop. At larger distance use the strict gap of $\phi$ below one outside radius $r_0$. These choices can be made in that order, taking $B$ large after $r_0$ is fixed. Consequently $F(x)=F_0(Bx)$ satisfies
\[
   F(x_i)=1,\qquad
   1-F(x)\ge c\min(1,\operatorname{dist}(x,S)^2),\qquad
   \|F\|_\infty\le C.
\]
Here and below distance to $S$ uses Euclidean norm. Also $F$ is an integral of $e^{it\cdot x}$ over $[-B,B]^k$ with coefficient measure of total variation at most $C\#S$, by the displayed Fourier representation of $\phi$ and its derivatives.

### Recovery of individual masses and control of displacement

Put $w_0(x)=e^{-|x|}$ and $d(x)=\operatorname{dist}(x,S)$. The damped integral of $1-F$ against $\mu$ is at most $Ce^{-T}$ since it vanishes on $S$. Its integral against the signed difference is bounded by $C(1+\#S)e^{-c_B T}$. It follows that
\[
                 \int w_0(x)\min(1,d(x)^2)\,d\nu(x)
                              \le C e^{-c T}.                    \tag{2}
\]
Let $\pi(x)$ be a nearest point in $S$ with ties resolved by a fixed ordering. For each $i$ let
\[
 a_i=w_0(x_i)\mu(\{x_i\}),\qquad
 c_i=\int_{\pi(x)=x_i}w_0(x)\,d\nu(x).
\]
The trigonometric sum $\sum_i(a_i-c_i)e^{-it\cdot x_i}$ is exponentially small throughout the same cube. The error in replacing the damped transform difference by this sum is bounded by $e^{-T}+C_{k,B}\int w_0\min(1,d)\,d\nu$, exponentially small by (2) and Cauchy–Schwarz. Now integrate this sum at $t=B u$ against $w(u)e^{i B u\cdot x_j}du$ for each $j$. The resulting system has matrix $(\phi(B(x_j-x_i)))_{ji}$, again uniformly diagonally dominant. Thus $\max_i|a_i-c_i|\le C e^{-c'T}$.

Choose $r=\min(h/4,1)$, and let $V_i=\{x:\|x-x_i\|<r\}$. For $|x_i|\le 2H_0$ with $H_0=c_0 T$ sufficiently small, replacing the full nearest-site cell defining $c_i$ by $V_i$ changes the sum of damped masses by at most $C_r e^{-cT}$ by (2). On these balls $|x|\le2H_0+\sqrt k$ and $|1-w_0(x)/w_0(x_i)|\le C_k\|x-x_i\|$.
Using (2), with Jensen for powers below two, gives for each fixed $\beta>0$
\[
 \begin{split}
   &\sum_{|x_i|\le2H_0}\left(
      |\mu(\{x_i\})-\nu(V_i)|
        +\int_{V_i}(\|x-x_i\|+\|x-x_i\|^\beta)\,d\nu(x)\right)\\
   &\hspace{15mm}
     +\nu\{|x|\le H_0,\ d(x)\ge r\}\le C e^{-c''T}.
 \end{split}                                                     \tag{3}
\]
Indeed all factors from undoing the damping are at most $e^{2H_0+\sqrt k}$, absorbed by choosing $c_0$ small after $c,c',\beta$ are fixed. The polynomial cardinality of $S$ causes no difficulty.

Use (3) instead of the comparison of pairs. For each low mass of $\mu$, couple its common amount with $\nu|_{V_i}$, restricting the latter proportionally if necessary. For the weighted low identity outputs, the relevant discrepancies are bounded by (3) times a constant using the Lipschitz bound on $F_H$ in the smoothing construction. At the discontinuity $|x|=H$ of the identity outputs the weight is exponentially small throughout the fixed-width neighborhood $||x|-H|\le\sqrt k$. Every fitted point with $|x|\le H$ not in one of the balls about sites of norm at most $2H_0$ satisfies $d(x)\ge r$, for large $T$. Its mass is covered by (3). The higher scale and residual estimates are unchanged.

The unrestricted likelihood estimator has polynomially small count error and the required expected tail by the manuscript's proposition and its several-coordinate version. Thus the random argument applies to it directly. For a known permitted set, rounding this unrestricted estimator to the nearest permitted site in sum norm also gives the sharp variation bound, since every mismatch relative to a true site requires displacement at least half the site separation before rounding. By the triangle inequality this rounding increases untruncated and clipped transportation costs by at most $2^\beta$. For unknown sites the impossibility of variation consistency still applies.

## Prior work and scope

- Krishnamurthy, Mazumdar, McGregor and Pal, *Algebraic and Analytic Approaches for Parameter Learning in Mixture Models*, [arXiv:2001.06776](https://arxiv.org/abs/2001.06776), Theorem 2, recover distinct integral Poisson rates from a **uniform** finite mixture on $\{0,\ldots,N\}$ using $\exp(O(N^{1/3}))$ samples. The restriction on weights is substantial. The signed binomial perturbations here rely on arbitrary real weights, including exponentially small changes. There is no contradiction with the shorter support resolution scale $\log n$ for the larger class here.
- Candès and Fernandez-Granda, *Towards a Mathematical Theory of Super-Resolution*, [arXiv:1203.5871](https://arxiv.org/abs/1203.5871), Proposition 2.1, Lemmas 2.2–2.4 and Appendix C, construct Fourier-limited certificates by interpolating values and zero derivatives using translates of a kernel and its derivatives. See also Fernandez-Granda, *Support detection in super-resolution*, [arXiv:1302.3921](https://arxiv.org/abs/1302.3921), for stability estimates on localized masses. The strong one-sided argument above draws on this established method. The additional issue here is the unbounded orthant, exponential damping of high sites, and transport at all the remaining tail scales.
- Hockmann and Kunis, *Sparse super resolution is Lipschitz continuous*, [arXiv:2108.11925](https://arxiv.org/abs/2108.11925), Theorems 3.14 and 3.18, give a closely related bound on paired separated sites in the torus problem, including squared mass errors and weighted movement. The Gram calculation (1) is an elementary continuous-frequency variant. Diab and Batenkov, [arXiv:2610.24670](https://arxiv.org/abs/2610.24670), also treat multivariate Vandermonde spectra of clusters.
- Polyanskiy, Suresh and Wu, *Sample complexity of population recovery*, [arXiv:1702.05574](https://arxiv.org/abs/1702.05574), use generating function arguments for distribution learning through noisy and erasure channels. Their latent space consists of finite binary strings. Zhang and Volgushev, [arXiv:2604.12087](https://arxiv.org/abs/2604.12087), Corollary 2.3, prove adaptation to finitely discrete mixtures on compact parameter sets, including Poisson. Nguyen, Le, Bariletto and Ho, [arXiv:2612.13478](https://arxiv.org/abs/2612.13478), address local recovery of separated features in compactly supported Gaussian location mixtures. The last two are relevant context for adaptation even when the fitted law is permitted to be unrestricted.
- This was a targeted arXiv search of combinations of Poisson mixtures with integer inputs, discrete and separated supports, mixing distributions, lattice deconvolution, population recovery, Vandermonde and sparse super-resolution. I found no direct statement of the unbounded weak-tail, arbitrary-weight minimax classification on the integer lattice. This cannot establish priority. In particular the underlying Fourier interpolation operations have substantial precedents.
