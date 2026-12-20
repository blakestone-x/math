# Exact power frontiers for a bounded number of bands

## 1. The result, uniform in the band limit

Consider [the minimum-voltage design problem](uniform.md) with at most $N$ disjoint bounded intervals of unit transmission, zero elsewhere. Both lead potentials maximize power globally, including both polarities. At least one such maximum must have normalized voltage $w\ge W$. We ask for the largest power under this requirement. We keep the units, notation and hypotheses of that proof.

**Theorem.** There is a single $\epsilon>0$ such that for
$$
                     r_c<r<r_c+\epsilon,\qquad 2\le N<\infty ,
$$
the following classification holds. Let $W_N(r)$ be the normalized voltage ceiling at maximum power for $N$ bands.

* For $W\le w_d$ the supremum is the step power, approached by arbitrarily long single intervals and unattained in this bounded class.
* For $w_d<W\le w_\dagger(r)$ the unique optimal filter is the unrestricted single interval.
* For $w_\dagger(r)<W<W_N(r)$ the optimum is attained uniquely by a symmetric array using **exactly $N$ full bands**. Both polarities give tied power maxima at each interior site. The endpoint sites have inward-facing maxima with normalized voltage $W$.
* For $W\ge W_N(r)$ there is no qualifying positive power in this class.

Uniqueness here allows translation, reflection and changes on null sets. The ceiling $W_N(r)>w_0(r)$ is the same for the class of at most $N$ point masses. In this latter class it is attained by a unique symmetric array up to the same symmetries and rescaling of masses. For fixed $N$ this voltage statement is also in [the finite hierarchy](hierarchy.md). Here the neighborhood above $r_c$ is independent of $N$.


On the $N$-band branch we give analytic equations for a strictly decreasing function $W_{r,N}(p)$, $0\le p\le p_\dagger=\ell_\dagger^2$, with
$$
  W_{r,N}(0)=W_N,\qquad W_{r,N}(p_\dagger)=w_\dagger.
$$
The exact best power at $W=W_{r,N}(p)$, $0<p<p_\dagger$, is $\sqrt p\,j_r(p)$, where $j_r(p)$ is the isolated power per width of a full interval of width $\sqrt p$. Thus as $W\uparrow W_N$ at fixed permitted $r,N$ the optimal power is asymptotic to
$$
               \frac{j_r(0)}{\sqrt{-W_{r,N}'(0)}}\sqrt{W_N-W}.
$$
The prescribed bandwidths are part of the optimizer. They need not all be equal.

The obstacle to using the unrestricted proof directly is that the last band cannot support a positive-voltage peak tied with the others. A supporting function built from the active powers has the correct signs near that last band but fails in the far right tail. We temporarily replace the final negative-polarity test by its positive counterpart. The resulting inequality forces any competing filter of at most $N$ bands into small neighborhoods of all $N$ sites. The original supporting function then gives the exact bound there.

## 2. Truncated power equations

Use the [normalized construction](uniform.md), including its notation $p=d^2,\ell_i=d l_i$, center gaps $Q_i=Q u_i$, $u_1=1$, $H=Q^t$, $t=1/r-1$. Write $n=N-1$ and keep only sites $0,\ldots,n$. At $p=0$ normalized widths $l_i$ become masses. Use $\mathcal P_i^\pm$ for the local peak powers divided by $d$, with line powers at zero. Impose
$$
 \begin{aligned}
    \mathcal P_i^+&=j_r(p) &&(0\le i<n),\\
    \mathcal P_n^-&=j_r(p),\\
    (\mathcal P_i^+-\mathcal P_i^-)/Q&=0 &&(1\le i<n).
 \end{aligned}                                                     \tag{1}
$$


These equations have analytic solutions near $l_i=u_i=1$, with estimates independent of $N$. Here and in the rest of the proof the reference point is $r=r_c$, $p=Q=H=0$. To check uniformity use **unweighted** variation norms on the finite sequences, initial magnitude plus sum of absolute successive differences. Use the same norm for the first $n+1$ outputs after subtracting their common right side, and the sum of absolute entries for the last $n-1$ outputs. In the proof of (4) of the [array construction](array.md), extend widths constantly and the gaps by zero on both sides. The bound on translated and reflected differences now uses the variation plus both boundary jumps, with factor at most $C(1+|k|)$ at offset $k$. This is summable against $8^{-|k|}$. Changing the final power row to use negative polarity instead of positive affects one output by a bounded amount. Thus we have uniform analytic bounds on fixed complex neighborhoods in these norms. The triangular derivative is the same as in Section 2 of the normalized proof, with forward differences on $1\le i<n$ and first gap entry fixed. Its inverse has uniformly bounded norm by summation on this finite range. This includes $n=1$ where the gap equations are absent. The implicit function theorem is uniform, for example by Cauchy bounds on second derivatives and contraction with the inverse reference derivative.

The branch has $l_i=u_i=1$ at $Q=0$ even with small $H,r-r_c,p$. The first rows then reduce to the isolated equations, and the divided differences vanish at the constant arrays by symmetry of the two adjacent contributions at first order for interior sites. The designated peaks are global for small physical $Q$, exactly as in Section 2 of the normalized proof. Reflection about the extreme bands rules out the omitted orientations. At $n$ in particular,
$$
                 0<\mathcal P_n^--\mathcal P_n^+=O(Q)              \tag{2}
$$
uniformly, since both powers tend analytically to the same value at $Q=0$.


The solution is reflection symmetric on the physical curve. Indeed reversing the array gives the solution at first gap parameter $f(Q)=Q u_n(r,p,Q,Q^t)$ by the uniqueness in (1). The reversal preserves closeness in variation norm after dividing the reversed gap entries by $u_n$, and the physical relation for the cold tails is automatic. As $u_n=1+O(Q)$ analytically before imposing $H=Q^t$, $f'(Q)=1+O(Q)$ uniformly. Thus $f$ is locally an increasing involution and hence the identity. Reversing leaves the array unchanged.

## 3. The final multiplier

Use the first positive normalized voltage as output $\mathcal W(r,p,Q,H)$, as in the normalized proof. Use its supporting equations with the following changes.

1. Truncate at $n$ and use only the negative power at the last band. Thus in (5) of the array proof take $\lambda_n^+=0$ and use $\lambda_n^->0$ as an unknown.
2. Impose the first cancellation equation of (6) there and the remaining ones only for $1\le i<n$. There is no requirement of hot tail cancellation after the last band.
3. Keep both normalized endpoint conditions (2) of the normalized proof at all sites, including $n$.

These truncated equations have the same uniform analyticity in supremum norm with $Q=HT$ as before. The only altered reference block uses
$$
                 h_n=h_*=1/r_c,\qquad\lambda_n^-=\lambda_* ,
$$
using the limiting constants from Section 2 of the array proof. Indeed the value and first derivative at zero of the two reflected isolated power densities coincide. The derivative block at $n$ in $(h_n,\lambda_n^-)$ is
$$
                            \begin{pmatrix}
                                  -1 & \eta_c\\ 1&0
                            \end{pmatrix},
$$
invertible. The earlier blocks are unchanged and the reference inverse is uniformly bounded. Hence the analytic solution of Section 3 of the normalized proof continues uniformly here, with the same factorization $H=\delta F_1$ for $\delta=1-C_{\rm iso}(r,p)$. All $h_i$, all retained $\lambda_i^\pm$ and $\beta_i$ stay bounded above and below by positive constants.


The physical branch for $0\le p<p_\dagger$ therefore has
$$
         W_{r,N}(p)=\mathcal W(r,p,Q,H),\qquad
         W_{r,N}'(p)=-K\chi+o(1)                                  \tag{3}
$$
uniformly by the derivative argument of Section 4 there, and extends to $w_\dagger$ at $p=p_\dagger$. Denote its candidate maximum power by $P_*=\sqrt p\,j_r(p)$ for bands and $P_*=j_r(0)$ for the lines at zero. Write $\nu_*$ for the unscaled transmission measure in these conventions, using the primary positive maximum as origin of hot offsets $x$.

Let $M$ denote the resulting supporting function from (5) of the array proof. Its normalized expression at each site converges uniformly on compact sets with two derivatives to the corresponding reference function, with normalization $K_i$ there. At $i=0$ or $1\le i<n$ these limits have strict positive sign except at the double zero. At $i=n$ the limiting function uses solely the reflected profile,
$$
                 -h_* e^{-z}+e^{-z/r_c}+\lambda_* \Phi(-z)
$$
with $\Phi(z)=F(x_c+z)-F(y_c+z/r_c)$. At zero it has the same positive curvature as the two-polarity combination since reflection preserves the second derivative there. Thus in a common fixed neighborhood of every site, $M$ has the required strict signs for positive widths and the double zero with strict positivity elsewhere for lines. In particular $A_W-\Lambda$ of the normalized proof is strictly positive in the interval case and zero in the line case by integrating $M$ against $\nu_*$. Here $W=W_{r,N}(p)$. Furthermore $A_w$ is strictly increasing through $W\le w\le2$.


## 4. A temporary positive test at the last site

Take a competing spectral measure $\nu$ of the same class, achieving $P\ge P_*$ at a global maximum of normalized voltage $w\ge W$. Translate and orient it to hot potential zero and positive voltage. For point masses we may rescale so that $P=P_*$. We prove that **all** competitors satisfying these inequalities must be supported in the small neighborhoods of Section 3. Work along arbitrary sequences $r\downarrow r_c$, $0\le p<p_\dagger(r)$, allowing $N$ to vary.

Replace $s_n^-$ by $s_n^+$ in the definition of $M$, using the same weight, and call the result $\widetilde M$. Here $s_n^+$ uses the actual positive local optimum of the candidate near $X_n$, even though it is not global. These densities are powers divided by $V_c$ as in the normalized construction. Write $\mu_i^\pm=K_i\lambda_i^\pm/V_c$ for the weights, moving the last to the positive test in the temporary system. Their sum $\Lambda$ is unchanged. Let $P_i^\pm(\nu)$ denote the powers on the competitor using these candidate controls.

The same stationarity and monotonicity argument as in Section 6 of the array proof gives
$$
  \int\widetilde M\,d(\nu-\nu_*)+
         \sum_{i,\pm}\mu_i^\pm[P-P_i^\pm(\nu)]
                         \le C K_n Q P_* .                        \tag{4}
$$
Indeed $(A_w-\Lambda)P\ge(A_W-\Lambda)P_*$. The only lost equality on the candidate is the positive test at $n$, whose power deficit is $O(QP_*)$ by (2). The sum on the left is nonnegative.


Off the site neighborhoods the temporary function is strictly positive. More precisely, outside $|x-X_i|\le R$ for all $i$ with a sufficiently large fixed $R$, the signs in the gaps and at the left follow from Section 5 of the array proof, since only a future term changes there. At the far right, with $z=x-X_n\ge R$,
$$
   \widetilde M(X_n+z)/K_n
       =(-h_n+\lambda_n^- a_n^+)e^{-z}+O(e^{-z/r}),
$$
where $a_n^+=(V_n^+/V_c)e^{-x_n^+}$ is the positive hot coefficient before weighting, and $\lambda_n^-$ here denotes the weight originally assigned to the negative peak. The leading coefficient tends to $-h_*+\lambda_*e^{-x_c}>0$ because $m<1$ in the [single-line exponential comparison](../2026-12-20-optimal-bias/onset.md). This gives strict positivity after increasing $R$. On each fixed compact set of $z$ the same normalized function limits to
$$
              -h_* e^{-z}+e^{-z/r_c}+\lambda_* \Phi(z)
$$
strictly positive except at zero by that comparison. At every earlier site $i<n$ and $|z|\le R$ we have
$$
     |\widetilde M(X_i+z)-M(X_i+z)|
             \le C_R K_n e^{-(X_n-X_i)} .                         \tag{5}
$$
Thus the normalized limits there are unchanged, since the factors $K_i$ decrease geometrically.


## 5. Localization uniform in the number of sites

Use
$$
 m_\nu(h)=\int g(x-h)d\nu(x),\qquad
 T_0=\max\{P,\max_{0\le i\le n}m_\nu(X_i)\}.
$$
At any site the translated measures $d\nu(X_i+z)/T_0$ have mass on $[y,y+1]$ bounded by $C(1+y^2)$ for every $y$. Indeed apply the [local mass bound](infinite.md) to $\nu/P$ with maximum power one. It gives $C[m_\nu(X_i)+P y^2]$ before division by $T_0$. This argument uses only a test at small voltage and is uniform over the competitors. The candidate obeys the same bound since each band mass is $O(P_*)=O(T_0)$ with uniformly separated centers.

The integral in (4) has negative part, interpreted as the total negative contribution of the signed integrand, of size $o(K_n T_0)$. Here are the details.

* Outside the fixed radius $R$ neighborhoods the candidate measure vanishes and $\widetilde M>0$.
* On the earlier neighborhoods the original $M$ gives a nonnegative contribution pointwise. For intervals, the candidate fills exactly the region where $M<0$ in these neighborhoods, and the competitor's density is at most one. For atoms $M\ge0$ there with zero on the candidate. These facts follow by Section 3 and strict positivity of the limiting profiles away from zero. The change (5) costs at most $C_R K_n T_0\sum_{i<n}e^{-(X_n-X_i)}=o(K_n T_0)$ because the minimum spacing diverges.
* In the last neighborhood, $\widetilde M/K_n$ has a nonnegative limiting profile and the candidate collapses to its zero in relative coordinates. Uniform convergence on the fixed compact interval, together with the local mass bounds, gives the estimate there too.


Therefore both the positive part of that integral and the nonnegative sum in (4) are $o(K_n T_0)$. At every site, for each $0<\alpha<R'$ fixed,
$$
    \sup_{0\le i\le n}
       \frac{\nu\{x:\alpha\le|x-X_i|\le R'\}}{T_0}\longrightarrow0 .
                                                                    \tag{6}
$$
Indeed the candidate has no support in these annuli for large sequence index. The normalized $\widetilde M/K_i$ has a strictly positive uniform lower bound there, by the local limits, and $K_i\ge K_n$.

In fact $P/T_0$ stays bounded below by a positive constant. Otherwise take a sequence where it tends to zero and a site with $m_\nu(X_i)=T_0$. Relative to that site the competitor divided by $T_0$ converges locally to a mass $1/g(0)$ at zero by (6) and the polynomial tail bound applied to the $g$ integral. The candidate positive controls there give limiting power $V_c\Phi(0)/g(0)>0$ on the scaled competitor, contrary to maximal power tending to zero. This uses the uniform exponential tails of the test kernels in the relative coordinate.

Each site must now have competitor mass bounded below by a positive multiple of $T_0$ in any fixed small neighborhood, uniformly in the site. Indeed the primary earns $P$ at the competitor's own potential pair, whose voltage stays bounded and whose hot potential is zero at bounded distance from $X_0$. All other positive tests earn $P-o(T_0)$ since their weights are bounded below by a positive multiple of $K_n$ in (4). For each site the polynomial tail bound makes distant contributions uniformly small on division by $T_0$, and (6) handles the fixed annuli. Only the stated neighborhoods can earn the required powers.


This accounts for all $N$ permitted components. In the atomic case the conclusion is immediate. In the interval case each neighborhood contains part of a full band. A band meeting a smaller concentric neighborhood cannot extend beyond the chosen one, since that would fill a fixed segment in a forbidden annulus in (6). Indeed $T_0$ is bounded above since $f\le1$ gives $m_\nu\le1$ and power is bounded by the step limit. Thus all $N$ bands lie inside the prescribed neighborhoods. This proves the localization assertion. The sequential proof shows one neighborhood of $r_c$ suffices independently of $N$.

## 6. Returning to the true tests

Restore the negative test at the final site. Now every test is active on the candidate. Using its strict local signs from Section 3 and the support conclusion of Section 5 gives
$$
   (-A_w+\Lambda)P\ \ge\ \int M\,d\nu\
      \ge\ \int M\,d\nu_* =(-A_W+\Lambda)P_*.
$$
Since $P\ge P_*$, $A_W\ge\Lambda$ and $A_w$ increases strictly, all are equalities and $w=W$. For intervals this forces the same transmission almost everywhere. For atoms only the centers themselves can be occupied. All retained power tests have strictly positive weights and hence must tie, along with the primary. These powers fix the masses uniquely in the chosen normalization. The linear system of the primary power, positive powers at the interior sites and negative power at site $n$ has diagonal uniformly bounded below by a positive constant, and absolute off-diagonal row sums $O(Q)$ by separation and exponential tails. It is nonsingular.


Consequently (3) parametrizes the whole stated branch with exact power and the asserted line ceiling at $p=0$. As $p\downarrow0$ the band powers tend to zero, excluding any bounded $N$-band device with a qualifying voltage at or above that ceiling. Conversely the branch approaches it with $N$ bands. The two-interval construction of the [threshold proof](../2026-12-20-optimal-bias/voltage.md) gives $W_N>w_0$. The remaining targets follow from the [interval theorem](band-test.md) and the step limit. This completes the proof.

On the finite-array branch the same supremum holds if a unique power maximum is required, though the symmetric optimizer itself has ties. First increase the target slightly. Then lengthen the primary band at its right edge by an arbitrarily small amount. Its first positive peak gains a power bounded below per unit added length by a positive constant near threshold. All other tied peaks gain at most $o(1)$ per unit length uniformly in the threshold limit, since their centers recede. The finite device's strict gap away from its peak neighborhoods and their nondegeneracy persist under sufficiently small additions. Hence the adjustment selects that peak uniquely while meeting the original target. Letting the target increment tend to zero gives the assertion.
