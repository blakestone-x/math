# Independent audit of absolute errors for irregular real windows, 26 December 2026

I reviewed the 385-line [realcorrection.tex](realcorrection.tex) draft against [realcriterion.tex](realcriterion.tex), [transverse-general.tex](transverse-general.tex), [phase.tex](phase.tex), [renewal.tex](renewal.tex) and the restarted cone estimates of [zero.tex](zero.tex). I checked in particular the status of atoms on endpoint cuts, the use of bounded Borel tests, the effect of an unbounded scaled early term and the ordinary survival sum. I found no substantive gap. This is internal review, conditional on the earlier macroscopic phase, cumulative, product and two-mark estimates.

## The product estimates

The elementary factors $\beta_i$ are positive with uniformly positive atoms $\alpha_i=\phi'(p_i)/m$ at zero. Dividing by the product of these atoms makes the convolution products increase as measures. Bounded mass on each bounded interval gives a locally finite limit and total variation convergence on that interval, since the differences of normalized products are positive. The original normalization converges to a positive number at criticality. In the changing window one needs only the uniform lower bound through its early cutoff.

For a difference from index $k$, mark one positive choice from an index $i\ge k$. Omitting this factor from the normalized product decreases the measure, because it has unit mass at zero. The sum of the resulting marked unit masses is $O(1/(k+1))$ by the time-summed unit bound for the single positive terms and $O((i+1)^{-2})$ for the higher terms. Convolution with the remaining mass through $h+1$ gives $O(b(h+1)/(k+1))$. The normalization change costs the same. This is a total variation estimate, hence valid on arbitrary subsets of unit intervals and against bounded Borel tests even if the underlying measure has atoms.

For the differentiated product, write $a_i=\phi''(p_i)/\phi'(p_i)$ and denote the product omitting $i$ by $R^{(i)}$. The signed error is the sum of
$$
  \big[Y(\beta_i^+-a_i\alpha_i f_i)
                  -a_i(Y f_i)*\beta_i^+\big]*R^{(i)} .
$$
The first term is nonnegative, $a_iY f_i\le Y\beta_i/\alpha_i$, and $R^{(i)}\le\mathcal R/\alpha_i$. These give exactly the error majorant in the draft. Each of the two errors has at least two positive factors at this same index. At a fixed large dyadic block each tuple of shifted labels lies in the specified closed sum interval at most once, because successive lower endpoints differ by $d\ge2$. The two estimates from the envelope give a sum of order $x^{-1}$ for $l>x$ and $O(x^{-\eta})$ for $l\le x$ by the geometric sum of $l^{\eta-1}$, $0<\eta<1$. The finitely many small blocks require only the stated moment. Thus the convolution error is $o(b(N))$ away from zero by splitting the second coordinate within $\gamma N$ of $x$ and using the unit bound there.

## Phase testing and bulk cancellation

In the sum defining $\mathcal B$, the mesh intervals $(x+i,x+i+1]$ are consecutive and disjoint. With mesh width less than half the limiting $x/N$, they lie above the right time endpoint. Freezing the increasing shifted measures at both endpoints therefore brackets the positive phase integral. The shift leaves the phase unchanged. The factor $\phi''(p_i)/\phi'(p_i)$ tends to $A$, which cancels the $1/A$ in the scaled mass limit. The coordinate factor contributes precisely $u=x/N$ in the limit. This proves the integrated kernel formula with the two time cutoffs, whose removal is justified by the dyadic estimates. At criticality $u\int_0^\infty t^{-2} V_r(u/t)\,dt=r$.

The extracted measure $\zeta$ has no atom at zero by the partial product bound and has bounded density on compact sets separated from zero by the unit bound. The limiting convolution against $B$ is continuous for positive arguments, even if a value for $B(0)$ has not been assigned. Only the endpoint $v=u$ could then cause a jump in the integrand and $\zeta$ has no atom there. The early profile estimate gives uniform boundedness of $B$ on bounded positive ranges. Passing from $Y\mathcal R$ to $\mathcal R$ on $(x,x+1]$ costs a relative coordinate error bounded by $1/x$ in the positive majorant.

All translated continuous test estimates can first be proved in the uniform norm since translations form a compact family. For a fixed bounded Borel test with Haar-null discontinuity set on the actual phase group, pass along a sequence of translations converging in the compact group. The translated positive phase measures converge weakly to the same Haar multiple, and the fixed Borel test integrates to its limit by the almost-everywhere continuity criterion for weak convergence. This handles uniformity over translations even when the approximating measures are atomic. It does not assert uniformity over all bounded Borel functions. Both $f_0$ and $f_{\rm ref}$ are supported on $G$, so every translation in the bulk comparison is permitted. In the later two-input integral the product Haar measure gives a Haar-distributed sum, again placing zero mass on the discontinuity set. Half-open positional cuts have null boundaries for the limiting spatial densities.

The initial scaling $N b(N)$ is correct for both measures. After exchanging the order of integration the bulk unit estimate for the product is $O(b(N)/N)$. Its residual after multiplying by $N^2$ and integrating on the compact positive input range vanishes by uniformity. Each endpoint strip has $o(1/(N b(N)))$ input mass because the scaled input measures have a continuous limiting density. This is valid also for moving endpoints. The two bulk limits cancel on every subsequence without uniqueness of the limiting product in the varying window.

## Why irregular spikes do not amplify these errors

* Keep the actual $p$-dependent positive input and product in the early term. A vanishing relative change on a scaled atom does not in general imply a vanishing absolute change. For example, the geometric-scale spikes $K^{-1-r}/\log K$ for $0<r<1$ can be added to an inverse-power tilted tail without changing the truncated third-moment equivalent, while $K^2$ times their sizes diverges. An error of relative size $K^{-r}$ on those terms alone could be problematic when $r<1/2$. The proof avoids this replacement.
* On $S\le k$ every largest-input weight equals one for sufficiently small fixed $\epsilon$. The exact single-label representation therefore includes atoms and ties without an approximation. For $K/N\to z_0>0$ the variation cost after changing from $\mathcal R_k$ to $\mathcal R_J$ is bounded by
$$
 C N^2 \frac{b(k+1)}{k+1} f_0([K-k,K+1]).
$$
At fixed $\epsilon$, the input mass multiplied by $N b(N)$ has limsup at most $C_{z_0}\epsilon$. Thus the whole cost has limsup $O_{z_0}(\epsilon^r)$, including the factor $\epsilon^{-1}$ in the displayed estimate. This order of limits allows isolated spikes anywhere inside. The reference mass for $s\le k$ costs $O_{z_0}(\epsilon^r)$ separately. For $k<S<K/2$ the denominator $K-z$ is at least $k-1$, and the limiting density integral gives the logarithm of $1/\epsilon$ at fixed $\epsilon$. The prefactor is $O_{z_0}(\epsilon^r)$. The two-mark estimate handles $S\ge K/2$.
* In the later contribution one may have $N^2 f_k((K-k,K-k+1])$ unbounded. The replacement of $C_n/C_k$ by one is nevertheless valid since its error is $O_\epsilon(1/N)$, and the mass of that interval is $o_\epsilon(1/N)$ by the uniform atomless cumulative limit. The improved product error follows by summing the ordinary weights over the held envelope within the cone and the exponentially small ordinary tail outside. An error only known to be $o(1)$ in the product would not suffice.
* Every held strip used in the mesh has mass at most the left-time strip mass plus all new increments in the block. This gives $O_\epsilon(\gamma/N)+o(1/N)$ for fixed mesh width $\gamma$ without any pointwise unit bound. Both coordinates are constrained to such strips in the omitted binary edge region. Summing over the mesh and using the uniqueness of each binary tuple gives vanishing scaled error. Bounding by the same positive brackets handles complex tests.

## Ordinary survival and the reference constant

The phase test on $(0,1]$ assigns $m^{-1}$ at phase zero. In the dense case the discontinuity is Haar-null and in the discrete case the group is finite. The interval $(j,j+1]$ contributes its phase integral times $m^{-j}$, so the profile coefficient is
$$
 \frac{\pi\psi}{1-m^{-1}}=c_G.
$$
The uniform absolute errors in the local formula are summable with this geometric weight.

For clarity, the omitted ordinary upper tail through $y>N$ can be controlled even if the total tilted mass has already diverged. Split at $RN$ for a sufficiently large fixed $R$. Up to $RN$ the cumulative cone bound gives $O_R(m^{-N}/N)$ for the probability. Above $RN$ use the restarted ordinary-tail recursion with the cone cutoff chosen with an extra $N$ of margin. Indeed iterating the mean-tail estimate in the proof for zero critical probability costs at most a polynomial in $N$ times $(\mathbb E D^2)^{T'N}m^{-RN+T'N}$, with $T'$ larger than the compact terminal times. Taking $R>2+(1+\log_m\mathbb E D^2)T'$ gives $O(m^{-N})$. I suggested making this justification explicit.

After changing the correction cutoff from $(n+j)/2$ to $n/2$, the magnitude of the difference at scale $N^2$ before the geometric weight is at most
$$
 C N b(N)(f_0+f_{\rm ref})([n/2+j/2,n/2+j+1]).
$$
Indeed exchange the integrals and use the unit bound for the product at $s$ comparable to $N$. The right side is uniformly bounded for $0\le j<N$ and tends to zero at fixed $j$, since the endpoints then coalesce on the scaled axis. This proves the cutoff replacement by geometric summability even when the main scaled terms are unbounded. With common cutoff $n/2$, the intervals in $z$ are consecutive and disjoint. The exact geometric factor becomes $m^{n-z-s}$ on each, and the sum is over $z>n-s$. The cost of extending this sum beyond $j=N-1$ is at most $C N^2 b(N)m^{-N}$ by the partial mass estimate and the bounded masses of both initial measures.

Finally, in the critical Laplace argument the derivative of $\log(\phi'(z)/m)$ at one is $A$, canceling the same normalization as in the kernel proof. The early and late tails in the comparison with $\mathcal P_N$ are controlled by first moments and the summed unit estimate, respectively. Thus the earlier Bessel evaluation yields $\zeta(du)=D_r u^{r-1}du$. Every interval of length one contains exactly one representative per phase in the discrete subgroup when taken half-open, with weight $d$ per representative. Together with the Haar invariance in the continuous case this gives the stated reference integral uniformly in $s\le K/2$. Its spatial factor integrates to $1/r+1/(r+1)$ by $u\mapsto u/(1-u)$. No correction to the constant is required.
