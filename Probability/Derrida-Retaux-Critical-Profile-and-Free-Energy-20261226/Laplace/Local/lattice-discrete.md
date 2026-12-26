# Poisson mixtures on separated supports

26 December 2026. Independent mathematical investigation. All rates below are for \(n\) independent observations from \(P_\mu(j)=\int e^{-x}x^j/j!\,d\mu(x)\), unless a deterministic modulus is specified. I use the costs \(d_\beta,W_\beta\) of the all-power Laplace manuscript, without taking a root, and the total variation norm \(\|\cdot\|_1\). Assume \(\mu([x,\infty))\le M x^{-q}\) for \(x\ge1\), \(q,M>0\), and that a known closed discrete set \(S\subset[0,\infty)\) contains the support. For lower bounds suppose \(0\in S\), or that \(S\) has an anchor \(s_0<1\) at which the residual probability can be placed. A positive lower bound on the gaps alone gives sharp class-wide upper bounds. Pointwise minimax lower bounds need some control of how many sites the support contains.

## Main conclusion for gaps below the square-root scale

Fix \(0\le\gamma<1/2\). Assume consecutive large sites \(x<x'\) of \(S\) satisfy
\[
             x'-x\ge c(1+x)^\gamma.
\]
Constants may depend on the support and the lower gap bound. Put \(L=\log n\), \(R_L=L^{1/(1-2\gamma)}\). Then the likelihood maximizer over laws on \(S\), without a tail constraint, has expected risks at most
\[
 \begin{array}{c|c}
 \mathrm{TV},\ d_\beta\ (\beta>0) & C R_L^{-q}\\
 W_\beta\ (q>\beta) & C R_L^{\gamma\beta-q}.
 \end{array}
\]
The same rates are minimax lower bounds if the following local abundance condition holds. For every sufficiently large \(R\), the set has at least \(c_1 R^{1-\gamma}\) sites in \([R,C_1R]\) for fixed \(c_1>0,C_1>1\). In particular, two-sided gaps comparable to \((1+x)^\gamma\) suffice. The abundance condition also follows from a lower counting bound \(c_2 R^{1-\gamma}\) on \([0,R]\) for every sufficiently large \(R\), by the upper counting bound from separation and taking \(C_1\) sufficiently large.

Thus for a uniformly separated support of positive lower asymptotic density the answer for **every** clipped power, total variation, and every finite full power with \(q>\beta\), is \((\log n)^{-q}\). In particular this includes an arbitrary perturbation or deletion of lattice sites retaining the two density and separation conditions. Even full transportation has this faster bound when observations are counts. For the sparse support \(S=\{j^a:j=0,1,\ldots\}\), \(1<a<2\), the same formulas apply with \(\gamma=1-1/a\). The TV rate is \((\log n)^{-a q/(2-a)}\). These different rates already rule out a support-independent matching lower order under uniform separation alone.

The estimates for this range of gaps also give the sharp deterministic modulus with \(L=\log(1/\delta)\) for data error \(\|P_\mu-P_\nu\|_1\le\delta\), or for error at most \(\delta\) in the supremum of the Laplace transform on the complex disk \(|1-r|\le1\). The TV and full transportation assertions for these deterministic observations use the common weak tail bound on both laws.

## Proof of the upper bounds

### Likelihood prediction and control of remote fitted mass

The case of a single site is trivial. For any support with a fixed \(\lambda_0>0\), the likelihood maximizer over \(S\) exists. For a finite observed list of counts the Poisson kernels at \(\lambda_0\) are all positive and dominate those at every sufficiently large rate. Moving all mass above that cutoff to \(\lambda_0\) improves every observed probability, leaving a compact finite convex hull. A choice for each sample is measurable by countability. Denote any such maximizer by \(\nu\), the empirical count distribution by \(\widehat p\), and the true count distribution by \(p\). The entropy comparison in npmle.tex needs only that the truth is feasible. Therefore
\[
 {\mathbb E}\|P_\mu-P_\nu\|_1\le C n^{-\zeta},
 \qquad \zeta=\frac{q}{2(1+q)}.
\]
In particular the same holds for the expected supremum of \(D=Q_\mu-Q_\nu\) on \(|1-r|\le1\) by the probability generating series. The score is at most one on \(S\), with equality \(\nu\)-almost everywhere. The posterior coupling in npmle.tex still holds. Its conditional generating inequality at \(z=1/2\) may fail because \(\lambda/2\) need not belong to \(S\). Here are two replacements.

First, uniformly for \(t\ge1\),
\[
 {\mathbb E}\nu([t,\infty))\le C(t^{-q}+n^{-\zeta}).
 \tag{1}
\]
Indeed for \(\lambda\ge t\) the conditional Poisson count exceeds or equals \(t/2\) with probability bounded below by an absolute constant by the exponential lower-tail bound. Compare the fitted count probability of this event with the true count probability, whose tail is \(O(t^{-q})\).

Second, uniformly for large \(t\), put \(u(t)=c_0 t/\log t\) with \(c_0>0\) small, depending only on \(\lambda_0\). For \(j<u(t)\) and \(\lambda\ge t\) one has
\[
 \frac{k_j(\lambda)}{k_j(\lambda_0)}
    =e^{-\lambda+\lambda_0}(\lambda/\lambda_0)^j\le e^{-t/2}.
\]
The supremum is at \(t\) because \(j<t\), and the exponent there is \(-t+O(1)+c_0 t(1+o(1))\). The score at \(\lambda_0\) is at most one, so the conditional mass of \(j<u(t)\) at a contact \(\lambda\ge t\) is at most \(e^{-t/2}\). Integrating gives
\[
 (1-e^{-t/2})\,\nu([t,\infty))\le\widehat p([u(t),\infty)),
 \qquad
 {\mathbb E}\nu([t,\infty))\le C t^{-q}(1+\log t)^q.
 \tag{2}
\]
In particular for \(q>\beta\) the expected tail integral of \(x^\beta\) above \(t\) is \(O(t^{\beta-q}(1+\log t)^q)\). The sharper (1) will be used at every scale up to a fixed polynomial in \(L\). This establishes tail control for the support-restricted likelihood without assumptions about holes in \(S\).

### Recovering all weights below the resolution threshold

If a set of sites has spacing at least \(h\), and \(A(\xi)=\sum a_x e^{-i\xi x}\) is absolutely convergent, then
\[
              \sup_x|a_x|\le 2\sup_{|\xi|\le C/h}|A(\xi)| .
 \tag{3}
\]
To prove this put \(\Omega=C/h\) and integrate \(e^{i\xi y}A(\xi)\) against the probability density \((1-|\xi|/\Omega)_+/\Omega\). The coefficient of \(a_y\) is one, and the others are \(\operatorname{sinc}^2(\Omega(y-x)/2)\). Their absolute sum is bounded by \(8\sum_{j\ge1}j^{-2}/C^2\), at most \(1/2\) with \(C\) fixed large. Taking the supremum proves (3). This argument does not require a lattice or any periodicity.

Write \(\Delta_x=\mu(\{x\})-\nu(\{x\})\). For \(\gamma=0\) apply (3) to \(a_x=e^{-x}\Delta_x\) on all of \(S\). The expected supremum of \(|D(1+i\xi)|\) on this fixed segment is \(O(e^{-cL})\). Indeed the slit-potential argument in upper.tex from \([1/2,1]\) works on any compact subset of the open right half-plane, including this segment, and Jensen gives the expected bound. Hence
\[
 {\mathbb E}\sum_{x\le c_2 L}|\Delta_x|\le C e^{-c_3L}
\]
for sufficiently small \(c_2>0\), by the upper counting bound. The same argument recovers the weights below any fixed cutoff if \(\gamma>0\).

For \(0<\gamma<1/2\), take dyadic scales \(R=2^j R_0\), with \(R_0\) a large fixed constant. The sites from \(R\) onward have spacing at least \(cR^\gamma\), so take \(\Omega=C/(cR^\gamma)\le1\) and \(r=\Omega^2\). The segment \(r+i[-\Omega,\Omega]\) is in \(|1-z|\le1\) because \((1-\Omega^2)^2+\Omega^2\le1\). In (3) subtract the contributions of \(x<R\) from the transform on this segment. For \(E(R)={\mathbb E}\sum_{x<R}|\Delta_x|\) this yields
\[
 E(2R)\le E(R)+C R e^{C R^{1-2\gamma}}
                  (n^{-\zeta}+E(R)).
\]
Here the exponential removes the tilt on \([R,2R)\). The polynomial prefactor follows already from the constant separation. Iterating uses
\[
 \sum_{R\le X}R^{1-2\gamma}\le C X^{1-2\gamma},
 \qquad \sum_{R\le X}\log(CR)=O((1+\log X)^2)
\]
over the dyadic scales. Thus for \(X=c_2 R_L\) with sufficiently small \(c_2>0\),
\[
       {\mathbb E}\sum_{x<X}|\Delta_x|\le C e^{-c_3L}.
 \tag{4}
\]
The constants also absorb rounding to the next dyadic endpoint. The deterministic disk-error statement follows by replacing \(n^{-\zeta}\) by \(\delta\). Neither estimate loses a power of \(\log L\).

### Transportation at tail scales

The total variation upper bound follows from (4), (1) and the true tail at \(X\). Every clipped cost is bounded by the unmatched mass. For the full cost remove the common mass on sites below \(X\) from both laws, to be coupled identically, obtaining subprobabilities \(\mu',\nu'\) of equal mass. Their transform difference is still \(D\). The expected sum of their masses below \(X\) is exponentially small by (4). Above \(X\) their combined expected mass is \(O(X^{-q})\).

Use the multiscale positive kernel of upper.tex with polynomial parameter \(m=\lfloor c_4 L\rfloor\) in place of its \(n\) and \(p>\beta+1\) fixed. Begin at \(H=\max\{2X,2(p+2)m\}\asymp X\), and stop at the first dyadic multiple \(R\ge L^D\) of \(H\), taking \(D\) so large that
\[
         D(q-\beta)> (q-\gamma\beta)/(1-2\gamma).
\]
The cutoff weights are the binomial \(F_H\), the differences \(F_A-F_{A/2}\) at \(A>H\), and \(1-F_R\) for residual output zero. All polynomial transform arguments lie in \([0,1]\). The common-mass coupling comparison extends to equal finite measures, by homogeneity. Its cost from unmatched output is bounded in expectation by
\[
 C R^\beta(1+\log R)e^{C_p m} n^{-\zeta},
\]
exponentially small for \(c_4\) small enough. On the initial scale the error below \(X\) is at most \(O(H^\beta e^{-c_3 L})\) by (4), and on \([X,H]\) it is \(O((H/m)^\beta X^{-q})\) by the Jackson kernel and the expected residual mass. On subsequent scales \(A\), the error on \([A/4,A]\) is \(O((A/m)^\beta(A^{-q}+n^{-\zeta}))\) by (1). On the other portions the binomial weights are exponentially small and the expected \(\beta\)-moments are uniformly bounded by (2). The residual cost of transfer to zero is \(O(e^{-c m}+R^{\beta-q}(1+\log R)^q)\) by (2), negligible by the choice of \(D\). Summing the geometric series gives
\[
 C L^{-\beta} X^{\beta-q}
          \asymp R_L^{\gamma\beta-q}
\]
because \(L=R_L^{1-2\gamma}\). This proves the simultaneous claim. The estimator does not need the cutoff, the exponents or the gap constants.

## Local lower bound by moment cancellation

A useful general obstruction is a set of \(k+1\) sites in \([u,u+B]\) with \(u>0\) and \(B^2/u\le k/(4e)\). On these sites choose a nonzero real signed vector \(a\) annihilating all polynomials of degree below \(k\), normalized by \(\sum |a_x|=2\). Its positive and negative parts are disjoint probability laws. One may take alternating barycentric weights \(a_x\) proportional to \(\prod_{y\ne x}(x-y)^{-1}\). With \(p_u\) the Poisson law at \(u\), direct summation gives
\[
 \begin{aligned}
 \sum_j \frac{(\sum_x a_x k_j(x))^2}{p_u(j)}
   &=\sum_{x,y}a_x a_y \exp((x-u)(y-u)/u)\\
   &=\sum_{\ell\ge k}\frac{(\sum_x a_x (x-u)^\ell)^2}{u^\ell\ell!}
     \le4\sum_{\ell\ge k}\frac{(B^2/u)^\ell}{\ell!}\le C4^{-k}.
 \end{aligned}
\]
By Cauchy–Schwarz the count laws differ in \(\ell^1\) by at most \(C2^{-k}\). This also bounds their transform discrepancy on the entire disk \(|1-r|\le1\).

Under the abundance assumption, choose \(R=A R_L\) and partition \([R,C_1R]\) into intervals of length at most \(B=\eta R^{1-\gamma}\), with \(\eta>0\) small and fixed. There are \(O(\eta^{-1}R^\gamma)\) intervals, so one contains \(k+1\) sites with \(k\ge c'\eta R^{1-2\gamma}\) for large \(R\). Its lower endpoint \(u\ge R\) has \(B^2/u\le\eta^2R^{1-2\gamma}\), which is at most \(k/(4e)\) by choosing \(\eta\) sufficiently small. Now choose the fixed \(A\) so large that \(n2^{-k}\to0\), or that \(C2^{-k}\le\delta\) in the deterministic problem.

Put a common mass \(1-\epsilon\) at the anchor \(s_0\) and mass \(\epsilon=c R^{-q}\) on the respective positive and negative parts of \(a\), with small fixed \(c\). Both laws satisfy the weak tail bound. Their difference has total variation \(2\epsilon\), clipped cost at least \(c'\epsilon\), and full cost at least \(c'\epsilon R^{\gamma\beta}\), since all the positive-part sites are at distance at least \(c'R^\gamma\) from the other law's support. The product observation laws differ by \(o(1)\) in variation, so integration over their common part proves the same lower bounds for minimax risk up to constants depending on \(\beta\). This produces alternatives with the same first \(k-1\) ordinary moments. If only a subsequence of intervals satisfies the abundance assumption, the proof gives the corresponding subsequential obstruction.

# The square-root threshold and the direct-observation regime

There is a second transition at gaps of order \(\sqrt{x}\). If
\[
          \inf_{x\ne y\in S}|2\sqrt{x}-2\sqrt{y}|>0,
 \tag{5}
\]
one can construct an unbiased linear decoder of the mixing masses, uniformly localized in the square-root coordinate. This gives the same rates as observing the latent sites directly on every support with gaps comparable to \((1+x)^\gamma\), \(1/2\le\gamma<1\). The detailed rates include the two distinct transitions for \(0<\beta<1/2\) and a squared logarithm at the intersection. The arguments use no NPMLE assertion in this regime.

## A decoder for arbitrary square-root separated supports

Write the support as \(x_i\), \(u_i=2\sqrt{x_i}\), and \(v_j=2\sqrt j\) for a count \(j\). For every fixed \(b>1\), there are real coefficients \(D_i(j)\) such that
\[
  \mathbb E_{Y\sim{\rm Pois}(x_l)}D_i(Y)={\bf1}_{i=l},
      \qquad |D_i(j)|\le C_b(1+|u_i-v_j|)^{-b}.
 \tag{6}
\]
A single construction works for all \(b\), as the proof below explains. The bound is allowed to depend on the support.

For a Poisson variable of mean \(x\), the centered variable \(V_x=2\sqrt Y-2\sqrt x\) has a uniform subgaussian tail. Indeed the Chernoff exponent \(z\log(z/x)-z+x\) is at least \((\sqrt z-\sqrt x)^2\), by the inequality \(t\log t-t+1\ge0\) at \(t=\sqrt{z/x}\). Thus \(\Pr(|V_x|\ge t)\le2e^{-t^2/4}\) for \(t>0\), including the degenerate case \(x=0\). Also \(V_x\Rightarrow N(0,1)\) as \(x\to\infty\) by the Poisson central limit theorem and
\[
       V_x=\frac{Y-x}{\sqrt{x}}\cdot\frac{2\sqrt{x}}{\sqrt Y+\sqrt{x}} .
\]

Choose a real even Schwartz function \(\psi\) with compact smooth Fourier transform and \(\psi(0)=1\). Let \(K(t)=\psi(A t)\) for a sufficiently large fixed \(A\). By (5) choose \(A\) so that the matrix \(K(u_l-u_i)-{\bf1}_{i=l}\) has absolute column sums at most \(1/4\). Let the real Schwartz function \(\phi\) have Fourier transform \(\widehat\phi(\xi)=e^{\xi^2/2}\widehat K(\xi)\), and define
\[
 \Phi_i(j)=\phi(v_j-u_i),\qquad
 B_{il}=\mathbb E_{x_l}\Phi_i(Y).
\]
By the subgaussian estimate, for every fixed \(b\), \(|B_{il}|\le C_b(1+|u_i-u_l|)^{-b}\). By the central limit theorem the entries tend to \(K(u_l-u_i)\) as \(l\to\infty\), uniformly in \(i\) with \(|u_l-u_i|\) bounded by any fixed constant. For uniformity use a finite net and the Lipschitz bound for \(\phi\). The subgaussian and Schwartz estimates and separation bound the remaining absolute column sums by \(o(1)\) as this constant increases. On a sufficiently late set of sites \(T\), with finite complement \(H\),
\[
         B_{TT}=I-E,\qquad \sup_l\sum_i |E_{il}|<1/2.
\]
Its inverse \(C=\sum_{j\ge0} E^j\) acts boundedly on \(\ell^1(T)\) and has finite weighted column sums \(\sup_l\sum_i(1+|u_i-u_l|)^b |C_{il}|\) for every \(b\ge1\). To see this, on a path of \(j\ge1\) factors use
\[
   (1+|u_i-u_l|)^b\le j^{b-1}
         \sum_{\text{edges }(v,w)}(1+|u_v-u_w|)^b.
\]
Summing over all paths gives the weighted column norm of \(E^j\) at most \(j^b 2^{1-j}\) times that of \(E\). This proves the simultaneous decay claim. The finite support case can instead use an ordinary finite inversion.

To remove the unknown finitely many initial masses, write \(P\) for the matrix of count probabilities, with columns \(P_H,P_T\) indexed by the two sets. For any signed \(\ell^1\) mass vector \(a\), the observation vector \(p=P a\) satisfies
\[
 a_T=C\Phi_T p-CB_{TH}a_H,\qquad
 (I-P_T C\Phi_T)p=(P_H-P_T C B_{TH})a_H .
\]
All products are bounded on the corresponding \(\ell^1\) spaces because the \(\Phi_T\) column sums are bounded by (5). The finitely many columns of \(P_H-P_T C B_{TH}\) are independent. A dependence would give a nonzero signed mass vector annihilated by \(P\), contrary to uniqueness of its Laplace transform on \([0,1]\) via the generating series. Hence restriction of those columns to some finite set \(J\) of count rows gives a square invertible matrix \(M\). With \(\Pi_J\) the restriction, define
\[
 D_H=M^{-1}\Pi_J(I-P_T C\Phi_T),\qquad
 D_T=C(\Phi_T-B_{TH}D_H).
\]
Then \(D P=I\). For each fixed \(j_0\in J\), the row \(P_{j_0,i}\) decays faster than every power of \(u_i\). By weighted column bounds on \(C\), the same is true of the row of \(P_T C\). Multiplication by \(\Phi_T\) preserves this decay in \(v_j\), since its columns have bounded weighted sums relative to \(v_j\). This proves (6) for \(D_H\). The entries of \(B_{TH}\) decay faster than every power in their tail row coordinate, so \(\Phi_T-B_{TH}D_H\) again has uniformly bounded weighted column sums about \(v_j\). Multiplication by \(C\) preserves these bounds by \(1+|x-z|\le(1+|x-y|)(1+|y-z|)\). This proves (6) on all sites.

In particular on any support satisfying (5) the deterministic count-to-mixing map is boundedly invertible in total variation on its range, with \(\|\mu-\nu\|_1\le C\|P_\mu-P_\nu\|_1\). Conversely, if the infimum in (5) vanishes, the two-point laws at arbitrary close square-root sites have mixing total variation two and count total variation tending to zero, by the Poisson affinity
\[
        \sum_j \sqrt{k_j(x)k_j(y)}
                   =\exp(-(\sqrt x-\sqrt y)^2/2).
\]
Thus (5) is exactly the criterion for this bounded inverse, even without a tail bound. This last converse is a statement on the full range, not on a fixed power-tail class.

## Statistical rates under regular gaps at or above the threshold

Assume two-sided gap bounds \(c(1+x)^\gamma\le x'-x\le C(1+x)^\gamma\) at all sufficiently large adjacent sites for \(1/2\le\gamma<1\). Put \(\theta=1-\gamma\in(0,1/2]\). For \(R\) a large dyadic scale the shell \([R,2R)\) contains \(\asymp R^\theta\) sites, and the sites in the shell have gaps \(\asymp R^\gamma\). Denote \(p_R=R^{-q}\). All comparisons in what follows allow fixed multiplicative constants.

The minimax TV norm and every clipped power cost have common order
\[
 \sum_R\min\{p_R,\sqrt{R^\theta p_R/n}\}
  \asymp
 \begin{cases}
 n^{-q/(q+\theta)},&q<\theta,\\
 n^{-1/2}\log n,&q=\theta,\\
 n^{-1/2},&q>\theta.
 \end{cases}
 \tag{7}
\]
For the full power cost, \(q>\beta>0\), put \(m_R=n p_R\) and define
\[
 \mathcal R_\beta(n)=
 \sum_{R=1,2,4,\ldots}
 R^{\beta-q}\!
 \sum_{0\le l\le\lfloor\log_2(R^\theta)\rfloor}
     2^{-l\beta}\min(1,\sqrt{2^l/m_R}).
 \tag{8}
\]
The minimax expected full cost is comparable to (8). For \(\beta>1/2\) this equals, up to constants,
\[
     \begin{cases}
        n^{-(q-\beta)/q},&\beta<q<2\beta,\\
        n^{-1/2}\log n,&q=2\beta,\\
        n^{-1/2},&q>2\beta.
     \end{cases}
 \tag{9}
\]
For \(\beta=1/2\) the same table holds with \((\log n)^2\) at \(q=1\) in place of the single logarithm. For \(0<\beta<1/2\), define \(q_1=\theta+2\gamma\beta\) and \(q_2=\beta/(1-\beta)\), so \(\beta<q_2<q_1\). Then the orders are
\[
 \begin{cases}
 n^{-(q-\beta)/q},&\beta<q<q_2,\\
 n^{-\beta}\log n,&q=q_2,\\
 n^{-(q-\gamma\beta)/(q+\theta)},&q_2<q<q_1,\\
 n^{-1/2}\log n,&q=q_1,\\
 n^{-1/2},&q>q_1 .
 \end{cases}
 \tag{10}
\]
These rates are also the oracle rates if the latent observations were available without Poisson noise.

### Upper proof

Take the unbiased signed estimates \(\widetilde p_i=n^{-1}\sum_{j=1}^n D_i(Y_j)\). They have finite absolute moments of all orders for each realized finite sample by (6). Consider any partition of \(S\cap[R,2R)\) into \(K\) bins \(B\), writing \(D_B(y)=\sum_{x_i\in B}D_i(y)\). For a count \(y\ge R/4\) the sum \(\sum_B|D_B(y)|\) is at most a constant by (6). For \(y<R/4\), all distances \(|u_i-v_y|\) on the shell exceed \(\sqrt R\). Separation and arbitrary polynomial decay give a bound \(O_A(R^{-A})\) for any fixed \(A\). The true count tail is \(O(R^{-q})\), so
\[
  \sum_B \mathbb E|D_B(Y)|+\sum_B\mathbb E|D_B(Y)|^2\le C R^{-q}.
\]
By the triangle inequality, or by variance and Cauchy–Schwarz, this gives
\[
     \mathbb E\sum_B|\widetilde p(B)-\mu(B)|
          \le C\min\{p_R,\sqrt{K p_R/n}\}.
 \tag{11}
\]
The finite initial interval contributes \(O(n^{-1/2})\) for any fixed partition.

For TV take all singleton bins, sum over shells and then project the resulting signed measure onto probability laws on \(S\) in absolute sum norm to within \(n^{-1}\) of the infimum. The true law is feasible, so projection costs at most a factor two and \(n^{-1}\). A choice for each possible sample is measurable by countability. This proves the TV and clipped upper bound (7).

For the full cost use dyadic subdivisions into \(2^l\) equal intervals at level \(l\) in each shell, down to singleton occupancy, reached by \(l=\lfloor\log_2(R^\theta)\rfloor+C_0\). Include the level zero shell and handle \([0,1)\) by a fixed finite subdivision. For any signed masses \(a\) define
\[
          \|a\|_{\rm tree}
            =\sum_{R,l}(R2^{-l})^\beta
                     \sum_{B\text{ at }(R,l)}|a(B)|
\]
with the bounded initial interval included as an extra shell of unit size. For two probability laws with finite \(\beta\)-moments, \(W_\beta(\mu,\nu)\le C_\beta\|\mu-\nu\|_{\rm tree}\). Indeed first match identical atoms, then match opposite residuals of the two child intervals inside each parent. The residual at a child has size the absolute mass difference there and the parent has twice the diameter. At the end only shell residuals remain. Pair them arbitrarily, charging each transfer to the sum of the two shell radii raised to power \(\beta\), with a fixed constant. This argument works in a countable set of shells by pairing the residual subprobabilities after making the within-shell matches separately.

Choose an approximate projection of the signed estimates onto probability laws with finite \(\beta\)-moment in this norm, again to within \(n^{-1}\). The estimate (11) with \(K\le 2^l\), summed with these weights, gives the upper bound in (8). A bounded number of extra levels changes the expression by at most a factor since increasing \(l\) by one multiplies the minimum by at most \(\sqrt2\). The estimators here require the support and the desired loss, with no need for the tail exponent.

### Lower proof by direct observation of the sites

A lower bound for direct observations of \(n\) latent rates applies to the Poisson problem by simulation. The following pairwise tests work for randomized estimators as well. In each sufficiently large dyadic shell choose pairs of sites, or blocks of sites as specified below, assigning the shell mass \(a_R=c R^{-q}\) with small \(c>0\), and put the remaining mass at the anchor. All the resulting laws satisfy the tail assumption since the sum over larger shells is geometric. It suffices to use a finite set of shells for each \(n\), then to take the supremum over finite initial segments of large shells. The omitted bounded shells contribute \(O(n^{-1/2})\), achieved already by one fixed two-point test.

For (7), choose \(k_R\asymp R^\theta\) disjoint pairs in the shell. Each pair has masses \(a_R/(2k_R)\pm\epsilon_R\), with independent signs and
\[
             \epsilon_R=c'\min\{a_R/k_R,\sqrt{a_R/(n k_R)}\}.
\]
For small enough \(c'>0\) the masses are positive and the relative entropy of two \(n\)-sample laws differing in just one sign is bounded by a small constant. Indeed the one-observation divergence is bounded by the sum of the squared differences divided by the smaller masses, \(O(k_R\epsilon_R^2/a_R)\). The common mass of each pair of product experiments is therefore bounded below, by Pinsker. With the uniform prior on all signs, the expected absolute error on one designated site in each pair is at least \(c''\epsilon_R\), by integrating the triangle inequality over this common mass. Summing gives (7). For an estimator supported off \(S\), project it to the nearest sites of \(S\), choosing a fixed rule for ties. Every displacement from a true site grows by at most a factor two. The clipped cost on the resulting discrete support dominates a constant times the absolute mass difference because of the positive minimum gap.

For \(\beta>1/2\), select two well-separated sites in the middle of each large shell, at distance comparable to \(R\) from each other and both boundaries. The two-sided gap bounds guarantee such sites. Use the same test with one pair per shell. On this sub-support any displacement from a site in that shell to another distinct site costs at least \(c R^\beta\) in either direction. Thus \(W_\beta\) dominates the sum of the singleton absolute errors weighted by \(R^\beta\), up to a constant, by counting mass departures and arrivals in any coupling. Project arbitrary estimated laws to this sub-support first, as before. This proves the lower bound by the coarse term \(l=0\) in (8), which dominates that sum up to a constant when \(\beta>1/2\).

For \(0<\beta\le1/2\) the following multiscale construction handles the logarithm at equality. In each large shell take \(K_R\asymp R^\theta\) consecutive sites in the middle half, with \(K_R\) a power of two. Their spacings are comparable to \(R/K_R\). Subdivide this list into \(2^l\) consecutive equal-size blocks at each level \(l\). For \(n a_R\ge1\), use every level
\[
 0\le l\le \min\{\log_2 K_R-1,\lfloor\log_2(n a_R)\rfloor\}.
\]
Start each site at mass \(a_R/K_R\). In each such block \(B\) add the same signed amount
\[
           \pm b_l,\qquad
      b_l=\epsilon \frac{a_R}{K_R}\sqrt{\frac{2^l}{n a_R}}
\]
on every site of its first half, subtracting it on the second half. All block signs are independent. At each site the sum of absolute changes is at most \(C\epsilon a_R/K_R\) by the geometric series, giving a common positive lower bound on the site masses as a fraction of the initial values. Flipping one block sign has \(n\)-sample relative entropy bounded by
\[
              C n(K_R/2^l)b_l^2 K_R/a_R \le C'\epsilon^2 .
\]
For \(n a_R<1\) use only the root block with \(b_0=\epsilon a_R/K_R\), giving the same bound.

For each block put a nonnegative tent function \(f_B\) of height at most one on its first half, zero at all other sites, with average at least a fixed positive constant over that half and Lipschitz norm at most \(C2^l/R\). Explicitly, form the interval around the first-half sites from the two exterior midpoints to adjacent sites, allowing half of a neighboring spacing beyond the first or last site of the list. The tent of height one on that interval with apex at its midpoint has the required average by the spacing bounds. For a singleton first half its unique site is separated from both endpoints by a fixed fraction of the interval length. The supports of tents of the same generation have disjoint interiors. The change of \(\int f_B\,d\mu\) on flipping this sign, with every other sign fixed, is at least \(c b_l K_R/2^l\).

For arbitrary signs \(\sigma_B\), the function
\[
               f=\sum_{R,l,B}\sigma_B(R2^{-l})^\beta f_B
\]
has \(\beta\)-Hölder seminorm bounded independently of the number of levels and shells. In a shell the contribution of level \(l\) to an increment at distance \(t\) is bounded by \(C (R2^{-l})^\beta\min(1,2^l t/R)\), using disjointness and the uniform Lipschitz bound within a generation. Sum at the split \(R2^{-l}\asymp t\), using \(0<\beta<1\). Each shell contribution extends by zero outside that shell with this same bound. A pair of points sees at most two shells. Consequently, for any estimator and true law,
\[
 W_\beta(\widehat\mu,\mu)\ge c\sum_{R,l,B}(R2^{-l})^\beta
                 \left|\int f_B\,d(\widehat\mu-\mu)\right|
\]
by choosing signs after the errors are realized and integrating the increment inequality against any coupling. One does not need orthogonality between different generations. Pairing alternative experiments one sign at a time and averaging as in the preceding lower bound gives
\[
    c\sum_{R,l}R^\beta 2^{-l\beta}
                   \min(a_R,\sqrt{2^l a_R/n})
\]
over the included levels. This is comparable to (8). When the level cutoff is determined by \(n a_R\), all excluded finer terms are bounded by the last one times a summable geometric series. When it is determined by \(K_R\), the omitted number of levels is bounded. Fixed multiplicative changes from \(a_R\) to \(p_R\) cost only constants.

### Summation of the regimes

For (7) split at \(R=n^{1/(q+\theta)}\). For (8), terms with \(R>R_2=n^{1/q}\) sum to order \(n^{-(q-\beta)/q}\). At smaller \(R\) the initial levels up to \(2^l\le\min(m_R,R^\theta)\) give the geometric sum with ratio \(2^{1/2-\beta}\), and the rest costs at most a constant times the last such term. When \(\beta>1/2\) this leaves the shell sum \(n^{-1/2}\sum_{R\le R_2} R^{\beta-q/2}\), giving (9). For \(\beta=1/2\) include a factor \(1+\log\min(nR^{-q},R^\theta)\) in this sum. At \(q>1\) it is bounded by \(C(1+\log R)\), and at \(q<1\) by \(C(1+\log(R_2/R))\), which do not change the order of the corresponding geometric sums. At \(q=1\), there are \(\asymp\log n\) shells with both logarithms comparable to \(\log n\), giving the squared logarithm.

For \(0<\beta<1/2\), the two shell sums below \(R_2\), with \(R_1=n^{1/(q+\theta)}\), are comparable to
\[
 n^{-1/2}\sum_{R\le R_1} R^{\beta-q/2+\theta(1/2-\beta)}
      +n^{-\beta}\sum_{R_1<R\le R_2} R^{\beta-q(1-\beta)} .
\]
Their exponents vanish at \(q_1\) and \(q_2\) respectively. As \(q_1-q_2=(1-2\beta)(\theta+\beta/(1-\beta))>0\), the five cases in (10) follow. The equality between the powers from both sums at \(R_1\) follows from \(n R_1^{-q}=R_1^\theta\).

If consecutive sites satisfy \(1<c\le x'/x\le C<\infty\) eventually, (5) still applies, each shell has a bounded number of sites and a geometric subsequence of shells with sites at well separated scales is available. In that case the TV and clipped rates are \(n^{-1/2}\). The full powers have the three orders in (9) for every \(\beta>0\). For the upper bound use singleton errors with weights \(R^\beta\). For the lower bound pair consecutive sufficiently separated sites in alternating blocks of a fixed number of sites, with masses comparable to the inverse \(q\)th power of the larger location. The selected radii have ratios bounded above and strictly above one, giving the same geometric sums as the dyadic proof. In particular the squared-log case requires a polynomially growing number of sites in the shells.

# Compact truncation and shrinking lattice spacing

The following two results describe different sides of the support-size transition. In the first, the support is a truncation of a fixed infinite sequence of sites. In the second, both the spacing and the compact cutoff can vary with sample size. The latter gives an asymptotic formula up to constants uniformly through the transition where the first recoverable part of the mixing law begins to shrink. The very narrow finite-dimensional crossover between the two results is discussed below.

## Truncating a fixed sequence, including smooth upper envelopes

Let \(0\le\gamma<1/2\), \(s=1-2\gamma\), and keep the lower gap and abundance hypotheses of the first result. Restrict the support to \(S\cap[0,B]\), \(B\) large. If \(B\ge C(\log n)^{1/s}\), the lower construction fits inside this interval and all the same logarithmic orders hold. If \(B\) is substantially smaller, the following exponential-scale comparison holds with constants allowed to depend on \(S\). Write \(r_{\rm TV}(n,B)\) for minimax expected TV error. Then
\[
 c\min\{B^{-q},\,B^{-q/2}e^{c B^s}/\sqrt n\}
 \ \le\ r_{\rm TV}(n,B)\ \le\
 \min\{C(\log n)^{-q/s},\, C e^{C B^s}/\sqrt n\}.
 \tag{12}
\]
The clipped costs have the same bounds up to constants. For full powers \(q>\beta\) the lower bound can be multiplied by \(B^{\gamma\beta}\), and the upper bound is the minimum of \(C(\log n)^{(\gamma\beta-q)/s}\) and \(C e^{C B^s}/\sqrt n\), enlarging \(C\) to absorb polynomial factors. Thus if \(B\to\infty\) and \(B^s=o(\log n)\), the logarithm of \(\sqrt n\) times each of these minimax risks is of order \(B^s\). For any fixed finite support with at least two usable sites the risks have order \(n^{-1/2}\).

To see the upper bound, for \(\gamma=0\) let the sites be \(x_1<\cdots<x_K\), minimum spacing \(h>0\). For the Lagrange polynomial \(P_i(z)=\prod_{l\ne i}(z-x_l)/(x_i-x_l)\), the coefficient \(D_i(j)=e^{x_i} j![z^j]P_i(z)\) is an unbiased decoder at that site. Indeed \(\mathbb E_xD_i(Y)=e^{x_i-x}P_i(x)\) on the finite support. Moreover
\[
 |D_i(j)|\le e^B j!\binom{K-1}{j}
      \frac{B^{K-1-j}}{h^{K-1}(i-1)!(K-i)!}
      \le e^{2B}\max(1,2/h)^{K-1}.
\]
Since \(K\le1+B/h\), the inverse from count norm to mixing norm costs \(e^{O(B)}\).

For \(\gamma>0\) the finite set of initial sites below \(R_0\) in the proof of (4) admits a linear inverse bounded independently of \(B\). Indeed the lower gap gives \(\sum_{x_i>0}1/x_i<\infty\) by dyadic counting. For each initial \(i\), split the above Lagrange product into finitely many fixed factors and a remaining product
\[
        \prod_{l>l_0}\frac{1-z/x_l}{1-x_i/x_l},
          \qquad \sum_{l>l_0}1/x_l<1/2 .
\]
The denominator stays bounded below uniformly over finite truncations, and the absolute coefficient of \(z^j\) in the numerator is at most \(2^{-j}/j!\) by expansion. Multiplication by the fixed polynomial preserves uniform boundedness after multiplication of the coefficient by \(j!\), since any fixed power of \(j\) is absorbed by \(2^{-j}\). This recovers the finitely many initial sites linearly at cost \(O(1)\). The dyadic proof of (4) then gives \(\|\mu-\nu\|_1\le C e^{C B^s}\|P_\mu-P_\nu\|_1\) all the way to \(B\), with no fractional exponent on the right. For observations with Poisson mean bounded by \(B\), the empirical count probabilities have expected absolute-sum error \(O(\sqrt{(1+B)/n})\) by summing the bounds \(\sqrt{p_j/n}\) up to \(2B\) using Cauchy–Schwarz, and summing the same bounds above \(2B\) using the exponential Poisson tail there. A minimum absolute-sum fit on the truncated support gives (12), absorbing polynomial factors into the exponential. For powers use the diameter \(B\). The other upper bounds follow from (4) and the transportation argument with a constrained minimum-distance fit on the weak-tail class, or by the support-restricted likelihood proof. For a finite truncation containing the fixed \(\lambda_0\), all constants of (1) and (2) are uniform in \(B\).

For the lower bound take a block of the preceding moment-cancellation proof at \(R\asymp B\), contained in \([0,B]\). Choose \(u\) to be the smallest site of the block and use \(k\ge c B^s\) cancelled moments. Put a common mixing mass \(w=c' B^{-q}\) at \(u\), masses \(\epsilon\) on the respective positive and negative parts, and the rest at the anchor. The count distributions both dominate \(w p_u\), so the one-sample relative entropy is at most \(C\epsilon^2 4^{-k}/w\) by the displayed squared-norm calculation. Take \(\epsilon=c''\min(w,2^k\sqrt{w/n})\) for small \(c''\), and use Pinsker on the product experiments. Even if \(u\) belongs to the support of one of the changes, the total net surplus is \(\epsilon\) on the positive sites, each displaced by at least \(c B^\gamma\) when leaving that site. This proves (12). More generally, any additional smoothly tapering tail envelope which permits a fixed multiple of \(B^{-q}\) on some comparable interior block gives the same lower bound. An envelope permitting only mass \(w(B)\) there gives the lower bound \(c\min(w(B),e^{c B^s}\sqrt{w(B)/n})\) by the identical construction, provided the anchor and both block perturbations are feasible. The constants in the exponent of (12) are not asserted to coincide.

## A uniform sharp theorem for fine regular grids

Let \(S=h\mathbb Z_{\ge0}\cap[0,B]\) with \(B\ge1\), possibly infinite. Write
\[
 B_0=\min(B,L),\quad
 K=\frac{L}{\log(e+L/B_0)},\qquad
 S_*=\max\{1,h^2 K^2/B_0\},\qquad L=\log n .
\]
Assume \(0<h\le c_0 B_0/K\) for a sufficiently small absolute constant \(c_0\). Constants can depend on the fixed exponents and \(M\), and the bounds below are uniform in \(B,h\). Then the sharp minimax rates are
\[
 \begin{aligned}
  {\rm TV}&\asymp S_*^{-q},\\
  d_\beta&\asymp (\sqrt{B_0}/K)^\beta
       \begin{cases}
          B_0^{\beta/2-q},&q<\beta/2,\\
          1+\log(B_0/S_*),&q=\beta/2,\\
          S_*^{\beta/2-q},&q>\beta/2 ,
       \end{cases}\\
  W_\beta&\asymp (\sqrt{B_0}/K)^\beta S_*^{\beta/2-q}
                         \qquad(q>\beta).
 \end{aligned}
 \tag{13}
\]
The upper bounds require only the lower gap \(h\). The construction for the lower bound uses actual grid points. The competing scales here are the support limit, the mesh, and the power envelope. For \(B\ge L\), \(K\asymp L\) and \(S_*\asymp 1\vee h^2 L\). In particular the boundary logarithm for clipped costs becomes \(1+\log(L/(1\vee h^2L))\) up to constants in this range. For fixed \(B\) and a sufficiently fine grid, the clipped and full power orders become \((\log\log n/\log n)^\beta\). Formula (13) includes the compact continuum class for these costs by setting \(S_*=1\) and allowing arbitrarily small meshes in the lower construction. Its TV risk is then of constant order.

### Upper bound in (13)

For this proof choose any law on the stipulated support and weak-tail class which fits the empirical count distribution within \(n^{-1}\) in absolute-sum norm of the best such fit. It exists as an approximate minimizer, with measurable choice by countability. The expected count error is \(O(n^{-\zeta})\) by the empirical entropy calculation, so all Laplace errors on \([0,1]\) are as small in expected supremum. Both laws have the weak tail bound. The proof is unchanged for deterministic real Laplace error \(e^{-L}\) on \([0,1]\). The lower examples will also have exponentially small count error, so the sharp rates apply in that deterministic problem as well.

First suppose \(B\le L\). Take an integer \(m=\lfloor c K\rfloor\), \(p\) sufficiently large, \(H=\max(B,pm)\), \(\rho=1-e^{-B/H}\), and define
\[
 X(\theta)=-H\log(1-\rho\sin^2(\theta/2)),\qquad
 \theta(x)=2\arcsin\sqrt{(1-e^{-x/H})/\rho}.
\]
These map the circle into \([0,B]\) and invert on the relevant branch. Use the probability kernel sending \(x\) to \(X(\theta(x)+U)\) for \(U\) from the Jackson kernel of degree \(p(m-1)\). Since \(H\rho\asymp B\) and \(\rho\le1-e^{-1}\), \(\sqrt{X/B}\) has uniformly bounded Lipschitz norm. For any fixed power \(r\) used below, taking \(p>r+1\) gives
\[
           \mathbb E_x|X(\theta(x)+U)-x|^r
               \le C_r \ell(x)^r,\qquad
       \ell(x)=\frac{\sqrt{Bx}}{m}+\frac{B}{m^2}.
 \tag{14}
\]
For bounded output tests of norm at most one, the conditional expectation is a polynomial in \(e^{-x/H}\) of degree at most \(pm\), with absolute coefficient sum at most
\[
        \exp(C_p m(1+\log^+(m/B))).
\]
Indeed substitute \(\cos\theta=1-2(1-e^{-x/H})/\rho\) into the cosine recurrence and use \(1/\rho\le C(1+pm/B)\). All Laplace arguments are in \([0,1]\), and the exponent is bounded by \(C'_p c L\) for sufficiently small fixed \(c\), since \(K\le L\). Thus the expected variation of the two outputs is exponentially small in \(L\), even after multiplication by \(B^\beta\).

Round the output to a nearest site of the known support, using a deterministic rule on ties. Rounding is included in the bounded output test, so costs nothing in the comparison of output laws. For a true input site \(x\), the rounded displacement is at most twice the original and vanishes for an original displacement below \(h/2\). Consequently the expected power cost from \(x\) is bounded by
\[
        C \min\{\ell(x)^\beta,h^{\beta-r}\ell(x)^r\}
\]
for \(r>\max(\beta,2q)\). For TV use \(C\min\{1,h^{-r}\ell(x)^r\}\) for the mismatch probability. As usual compare the two original laws by coupling their rounded outputs on their common mass. The cost of mismatched outputs is negligible by the preceding exponential estimate.

Put \(\tau=\sqrt{B_0}/K\), so on this range \(\ell(x)\le C\tau\sqrt{1+x}\) since \(\tau=O(L^{-1/2})\) uniformly in \(1\le B_0\le L\). On \(x\ge S_*\), shell summation of the first cost bound gives
\[
            C\tau^\beta \sum_{S_*\lesssim S\lesssim B_0}
                     S^{\beta/2-q}
\]
over dyadic scales, and TV costs \(O(S_*^{-q})\). If \(S_*>1\) then \(h=\tau\sqrt{S_*}\) and the integrated error on \(x<S_*\) from the second bound is at most \(C h^\beta S_*^{-q}\), since the truncated moment of order \(r/2>q\) costs \(O(S_*^{r/2-q})\). For TV replace \(h^\beta\) by one. At \(S_*=1\) use the first bound on \(x<1\), or the trivial TV bound. These estimates give the upper half of (13).

When \(B>L\), the one-scale kernel of upper.tex at \(H\asymp L\) with polynomial arguments in \([0,1]\) directly gives (14) up to \(x\le H\), with \(B\) there replaced by \(H\) and \(m\asymp L\). For clipped costs and TV simply use the truncated coordinate \(X_H\) with \(H\ge pm\), without a cutoff multiplier. Above \(H\) pay the tail probability \(O(L^{-q})\), within the asserted orders. For full powers use the multiscale kernel of upper.tex at \(a=0\), rounding all outputs to the support. Choose \(H=2(p+2)m\asymp L\), with \(p\) large and \(m=\lfloor c L\rfloor\) small as a fraction of \(L\). Stop at \(R\asymp L^D\) with \(D(q-\beta)>q\). For the first scale up to \(x\le H\), use (14) with rounding as just proved. For all larger scales the expected total errors of the unrounded construction are \(O(L^{-q})\) by the middle-shell sum \(C m^{-\beta}\sum_{A>H}A^{\beta-q}\), the exponential weight estimates and the residual tail bound \(O(R^{\beta-q})\). Rounding increases displacement from a site by at most a factor two throughout. The rounded output diameter is at most \(2R+O(1)\), since the smallest site is bounded by a constant from the weak tail assumption. This only affects the negligible unmatched output term. Since \(H\asymp B_0\) and \(K\asymp L\), the same shell summation proves (13). In using a fixed \(H/B_0\) smaller than one, split any missing shells between \(H\) and \(B_0\) into the \(O(L^{-q})\) term. This term lies below each claimed order even if \(S_*>H\).

### A finite polynomial with a boundary zero and a localized power

The lower bound on a compact grid requires exact moment cancellation. The core is a polynomial \(F_l\) of degree at most \(l\) for each sufficiently large integer \(l\), with
\[
 F_l(1)=0,\quad F_l(-1)=1,\quad |F_l(z)|\le1\ (|z|\le1),
 \qquad
 |\partial_t^j F_l(e^{it})|
          \le C_j l^{-1}(l^{-1}+|t|)^{-1-j}
            \quad(0<j,\ |t|\le\pi).
 \tag{15}
\]
Its coefficients are real. The low value of the derivatives away from the zero permits a high multiplicity without a large spatial displacement.

Here are details. Fix a smooth \(\chi\) on \([0,\infty)\) equal to one on \([0,1/3]\) and zero on \([2/3,\infty)\). Take a large fixed constant \(A\) and \(l\ge2A\), set \(\lambda=A/l\), \(p=e^{-\lambda}\), and use
\[
 T(z)=\frac{1-z}{1-pz},\qquad
 P(z)=(1-z)\sum_{j\ge0}p^j\chi(j/l)z^j .
\]
For any fixed integers \(b,D\ge0\), uniformly in \(A\ge1,l\ge2A\),
\[
  |\partial_t^b(P-T)(e^{it})|
      \le C_{b,D} e^{-A/6}l^b(1+l|t|)^{-D}.
 \tag{16}
\]
To verify this put \(f(y)=e^{-Ay}(\chi(y)-1)\) extended by zero on the negative axis. Every derivative of \(f\) is bounded by \(C_{j,E}e^{-A/6}(1+|y|)^{-E}\) for any fixed \(E\), by support in \(y\ge1/3\) and absorbing polynomial factors into the exponential. The coefficients of \(P-T\) are \(f(j/l)-f((j-1)/l)\). After multiplying by \(j^b\), their \(D\)th differences have absolute sum \(O(e^{-A/6}l^{b-D})\), by the integral formula for differences applied to \(y^b(f(y)-f(y-1/l))\) and its derivatives. Summation by parts on the circle gives (16), using also \(D=0\).

The squared modulus gap of \(T\) from its maximum at \(-1\) is
\[
 |T(-1)|^2-|T(e^{it})|^2=
 \frac{4(1-p)^2\cos^2(t/2)}
      {(1+p)^2((1-p)^2+4p\sin^2(t/2))}.
\]
On \(|t|\le\pi/2\) it is at least \(c(1+l|t|)^{-2}\), since \(1-p\asymp A/l\). By (16) the error in this comparison on replacing \(T\) by \(P\) is at most \(C e^{-A/6}(1+l|t|)^{-2}\). On \(\pi/2\le|t|\le\pi\) the gap is at least \(c l^{-2}(\pi-|t|)^2\). The function \(|P|^2-|T|^2\) has vanishing angular derivative at \(\pi\) by real coefficients, and on this interval its second derivative is bounded by \(C e^{-A/6}l^{-2}\) by (16) with \(D\ge4\) and bounded high-frequency derivatives of \(T\). Thus \(P\) also attains its maximum modulus at \(-1\) for all sufficiently large fixed \(A\), and \(P(-1)\) is bounded away from zero. Use \(F_l=P/P(-1)\). Its degree is at most \(l\) for large \(l\), it vanishes at one, and its modulus bound follows by the maximum principle. For \(j\ge1\), differentiating \(T=1/p+(1-1/p)/(1-pz)\) gives the desired bounds with \(\lambda\) in place of \(1/l\), and (16) with \(D=j+1\) suffices for the difference. This proves (15).

For an integer \(N\ge1\), let \(J=\lceil N/l\rceil\). Fix an integer \(b>q+2\), increasing it as needed below, and set
\[
 \begin{aligned}
 E_J(z)&=(-z)^J\left(\frac1J\sum_{a=0}^{J-1}(-z)^a\right)^2,\\
 P_{N,l}(z)&=E_J(z)\left(\frac{1-z}{2}\right)^{2b}F_l(z)^N
          =\sum_j t_j z^j .
 \end{aligned}
\]
All claims below are uniform in the integers \(N,l\), with \(l\) sufficiently large. The support is in \([J,\,3J+2b+Nl]\), the moment cancellations are \(\sum_j j^d t_j=0\) for \(d<N\), and \(\sum_j(-1)^j t_j=1\) by evaluation at \(-1\). Also
\[
           |t_j|\le C_b J^{-1}(1+j/J)^{-b}.
 \tag{17}
\]
Indeed by (15) each derivative of order \(s\ge1\) of the \(N\)th power on the circle is bounded by
\[
    C_s\sum_{r=1}^s (N/l)^r(l^{-1}+|t|)^{-r-s},
\]
where \(r\) counts the differentiated factors. Multiplication by \(((1-z)/2)^{2b}\) therefore yields a function with derivatives through each \(s\le b\) uniformly bounded by \(C_b J^s\). For a term with \(d\le s\) derivatives on the power, the other factor contributes \(O(|t|^{2b-s+d})\), enough to absorb every denominator of order at most \(2d\). For the envelope \(E_J\), the \(L^1\) norm of its \(s\)th angular derivative is \(O_s(J^{s-1})\), by Parseval and Cauchy–Schwarz on the two normalized sums, whose derivative norms in \(L^2\) are \(O_s(J^{s-1/2})\). The monomial shift costs at most the corresponding powers of \(J\). Fourier inversion directly and after \(b\) integrations by parts proves (17).

### Lower bound in (13)

Take \(N=\lceil A_1K\rceil\) for a sufficiently large fixed absolute \(A_1\). Any signed measure \(a\) of bounded total variation supported on \([0,B_0]\) with the first \(N\) moments vanishing, including mass, has count discrepancy bounded by
\[
       \|P_a\|_1
         \le\|a\|_1\sum_{j\ge N}(2B_0)^j/j!
         \le C\|a\|_1 e^{-3L}.
 \tag{18}
\]
For the first inequality expand \(e^{-x}\) in each count probability and collect terms of common degree. The second follows since \(N\log(N/(2eB_0))\ge3L\) throughout \(L/B_0\ge1\) for large enough \(A_1\). Indeed for \(t=L/B_0\) the quotient of this left side by \(L\) is at least \(A_1\log(A_1t/(2e\log(e+t)))/\log(e+t)\), uniformly large by taking \(A_1\) large. The first omitted summand dominates the tail up to a fixed factor.

Choose a small absolute \(c>0\), and set
\[
        S_{\min}=\max\{c/4,h^2N^2/B_0\}.
\]
Use dyadic multiples \(S\) of \(S_{\min}\) through \(cB_0\). For sufficiently small \(c_0\) in (13), \(S_{\min}\le cB_0/2\) and \(S_{\min}\asymp S_*\). At each chosen scale take a subgrid of step
\[
     h'=h\left\lceil\sqrt{B_0 S}/(Nh)\right\rceil,\qquad
     l=\left\lfloor B_0/(4Nh')\right\rfloor,\qquad
     J=\lceil N/l\rceil.
\]
Then \(h'\) lies between \(\sqrt{B_0S}/N\) and twice that value. Taking \(c\) sufficiently small gives \(l\asymp\sqrt{B_0/S}\) and \(l\) exceeds the fixed minimum in (15). Also \(N/\sqrt{B_0}\to\infty\) uniformly in \(B_0\), so \(J\asymp N/l\) and \(Jh'\asymp S\). The lattice signed mass \(a_S=\sum_j t_j\delta_{j h'}\) constructed above lies in \([c' S,B_0]\) for some absolute \(c'>0\). Indeed \(Nlh'\le B_0/4\), \(3Jh'\le C S\), and \(2bh'=o(S)\) uniformly, so the upper endpoint is within the support cutoff by the choice of \(c\). Equation (17) gives
\[
  \|a_S\|_1\le C_b,\qquad
    |a_S|([x,\infty))\le C_b(1+x/S)^{1-b},\qquad
    \int\cos(\pi x/h')\,da_S(x)=1.
 \tag{19}
\]
The last equality uses evaluation at \(-1\).

Use a common reference law \(\mu\) dominating \(\epsilon\sum_S S^{-q}|a_S|\), placing all remaining mass at zero. For signed choices \(\varepsilon_S=\pm1\), let
\[
       \nu_\varepsilon=\mu+\epsilon\sum_S S^{-q}\varepsilon_S a_S .
\]
Both are probabilities satisfying the required tail envelope for small fixed \(\epsilon>0\). Indeed \(S_{\min}\ge c/4\) gives bounded total mass before multiplication by \(\epsilon\), and summing the tails in (19) gives \(O(x^{-q})\) for \(x\ge1\) because \(b>q+1\). Every pair has count variation \(O(e^{-3L})\) by (18) and the same upper bound on transform discrepancy on \(|1-r|\le1\). Variation separation \(c S_*^{-q}\) follows already from using only the first shell, by the cosine test. The following argument uses all shells to yield the transport bound including its logarithm.

Multiply the cosine in (19) by a smooth cutoff supported on \([c'S/2,C S]\) and equal to one on \([c'S,C S/2]\), with sufficiently large fixed \(C\). Its derivative costs \(O(1/S)\). Call the result \(f_S\). Then \(\int f_S\,da_S\ge1/2\) by (19), \(|f_S|\le1\) and \(\operatorname{Lip}(f_S)\le C'/h'\), with \(h'\le1\) by the choices above. Under any coupling of \(\mu,\nu_\varepsilon\), the increment of \(f_S\) vanishes outside the event \(E_S\) that one coordinate lies in its support. This event has probability at most \(C'' S^{-q}\) by the tail bound including the bounded small shells. Each pair of coordinates belongs to at most a fixed number of events \(E_S\), since the scales are dyadic. Write \(D_S=|\int f_S\,d(\nu_\varepsilon-\mu)|\). For \(0<\beta\le1\), integrating \(\min(2,C'|x-y|/h')\) bounds
\[
       c h'^\beta D_S\le
         \mathbb E[\min(1,|X-Y|^\beta){\bf1}_{E_S}].
\]
For \(\beta>1\), the increment is bounded by \(C'h'^{-1}\min(1,|x-y|)\) on the event. Hölder gives the same display with left side \(c h'^\beta S^{q(\beta-1)}D_S^\beta\).

Choose independent symmetric signs. Conditional on every sign except \(\varepsilon_S\), the expectation of \(D_S\) is at least \(\epsilon S^{-q}/2\) by the scalar triangle inequality. For \(\beta>1\) also use Jensen. Sum the displayed lower costs and use bounded overlap. The mean over all signs of the resulting lower bound, which is independent of the particular coupling, is at least
\[
      c\sum_S S^{-q}h'^\beta
           \asymp (\sqrt{B_0}/K)^\beta
                          \sum_S S^{\beta/2-q}.
\]
Some deterministic sign choice attains this separation in clipped cost, hence also in the full cost. The dyadic sum from \(S_{\min}\asymp S_*\) up to a fixed fraction of \(B_0\) gives exactly (13), using \(q>\beta\) for the full power. The two count experiments have product variation tending to zero, so the two-point risk bound proves the claim.

The sharp cutoff theorem (13) addresses a dense-grid regime \(B_0/h\ge C K\). Estimate (12) describes the exponential scale below the effective site count for fixed separated grids. Neither argument identifies a universal limiting constant in the finite-dimensional crossover \(B_0/h\asymp K\) when the proportionality constant is unrestricted. Unknown, arbitrarily spaced sets and a common known set are distinct observation models in these statements.

# Simplifications after comparison with the other Laplace drafts

The arguments above were developed independently. The following shortcuts use two ingredients already recorded by this team, the gamma randomization in the companion literature review and the score averaging in Local/pois.tex.

1. In (1)–(2) the support-constrained likelihood actually has \(\mathbb E\nu([t,\infty))\le C t^{-q}\) at every scale. Indeed integrate its score against the truth. For each observed count \(j\) this gives \(\widehat p_j/P_\nu(j)\le1/p_j\). The posterior coupling mass on \(\lambda\ge t,j<t/2\) at this one count is at most \(e^{-ct}/p_j\), while its expected value is also at most \(p_j\). Hence its expectation is bounded by \(e^{-ct/2}\). Sum over \(O(t)\) counts and use the true count tail on the rest. This is the argument in Local/pois.tex and works regardless of gaps. In particular (13) also holds for the support-restricted likelihood maximizer by using the expected version of the uniform tail proof.

2. Formula (6) admits a shorter proof and a quantitative bound in terms of the minimum square-root gap. Given a Poisson count \(j\), draw \(Z=2\sqrt{G}\) with \(G\) gamma of shape \(j+1/2\), rate one. Then conditionally on the latent \(x\), \(Z\) is distributed as \(|2\sqrt x+\mathcal N(0,2)|\), by the squared normal Laplace transform. For \(h_0=\min(1,\inf_{i\ne l}|u_i-u_l|)\), fix a real even nonnegative Schwartz function \(K_0\) with compact smooth Fourier transform and \(K_0(0)=1\). Obtain one by squaring a Schwartz function of the same Fourier support type. Put \(K(t)=K_0(A t/h_0)\) for large absolute \(A\). Use the real even inverse Fourier transform \(\phi\) of \(e^{\xi^2}\widehat K(\xi)\). Set
\[
     \Phi_i(j)=\mathbb E[\phi(Z-u_i)+\phi(Z+u_i)\mid j].
\]
Then
\[
     B_{il}=\mathbb E_{x_l}\Phi_i(Y)=K(u_l-u_i)+K(u_l+u_i).
\]
The diagonal lies between one and two, including at zero, and the sum of the absolute off-diagonal entries in each column is at most \(1/4\) for sufficiently large fixed \(A\), since \(u_i+u_l\ge|u_i-u_l|\) and sites are \(h_0\)-separated. Thus invert by a Neumann series after normalizing columns by their diagonal. The weighted argument above applies directly on the whole support, avoiding the initial finite block. The gamma Chernoff exponent \(a(t-1-\log t)\ge a(\sqrt t-1)^2\) at \(G=at,\ a=j+1/2\) implies uniform subgaussian tails for \(Z-2\sqrt{j}\) by bounding the fixed shift from \(2\sqrt a\). Consequently the columns of \(\Phi\) have every fixed weighted absolute sum bounded about \(v_j\), and \(D=B^{-1}\Phi\) gives (6).

Quantitatively the unweighted column sums of \(D\) are at most \(C\exp(C/h_0^2)\). Indeed integration by parts in the inverse Fourier representation on \(|\xi|\le C/h_0\) bounds \((1+t^2)|\phi(t)|\) by a polynomial in \(1/h_0\) times \(\exp(C/h_0^2)\), and summing over separated sites adds \(O(1/h_0)\). This proves a dimension-free-in-cardinality bound on the total variation inverse for every separated square-root support. On the truncation in (12) the minimum square-root gap is bounded below by \(c (1+B)^{\gamma-1/2}\), giving its upper bound immediately as an alternative to the Lagrange argument. The exponential scale is necessary in general by the cancellation block. In higher dimension the gamma argument also works with product kernels, sums over all \(2^d\) reflections, and a packing bound for Euclidean-separated square-root sites. The diagonal is then between one and \(2^d\) with all terms nonnegative. A close pair excludes bounded invertibility by the product affinity.

# Exact finite-support crossover on a bounded interval

A sharper calculation removes ambiguity in (12) for bounded \(B\). Let \(0\le x_0<\cdots<x_m=B\) with \(m\ge1\), \(B\) in a fixed compact subinterval of \((0,\infty)\), \(x_0<1\). Put
\[
 \mathcal A=\sqrt{m!}\,B^{m/2}
       \sum_{i=0}^m\left(\prod_{l\ne i}|x_i-x_l|\right)^{-1},
 \qquad \tau=\min(1,\mathcal A/\sqrt n).
\]
The TV minimax norm risk is comparable to \(\tau\), uniformly in all distinct sites. If their minimum gap is at least \(cB/m\) for a fixed \(c>0\), the clipped and full power risks for each fixed \(\beta>0\) are comparable to
\[
              \tau \left(\max\{1/m,\log\log n/\log n\}\right)^\beta .
 \tag{20}
\]
This upper bound holds without a gap assumption. At equal spacing \(h=B/m\), \(\mathcal A=(2m/\sqrt B)^m/\sqrt{m!}\). These are sampling statements.

Let \(t_i=(B-x_i)/\sqrt B\), \(c_*=(\sum_i t_i)/(m+1)\), \(s_i=t_i-c_*\), \(d_i=\exp(c_*s_i+c_*^2/2)\). Under \(p_B={\rm Pois}(B)\), likelihood ratios \(k_j(x_i)/k_j(B)\) have Gram matrix \(V_{il}=e^{t_it_l}=d_i d_l e^{s_is_l}\). The features \(d_i s_i^k/\sqrt{k!}\), \(0\le k\le m\), span by Vandermonde. For any complex list \(f_i\) the minimum squared norm under \(p_B\) of a decoder \(D_f\) with \(\mathbb E_{x_i}D_f=f_i\) is \(f^*V^{-1}f\), attained by a linear combination of likelihood ratios, linear in \(f\). This is at most \(\sum_k k! |[z^k]P|^2\) for any polynomial interpolating \(P(s_i)=f_i/d_i\), by the feature expansion. Its squared norm under any allowed observation law increases by at most \(e^B\) since each likelihood ratio is bounded by that.

Write \(w_i=\prod_{l\ne i}(s_i-s_l)^{-1}\). For the singleton at \(i\), take \(P=d_i^{-1}w_i\prod_{l\ne i}(z-s_l)\). The weighted squared coefficient norm of the monic numerator is \(O_B(m!)\). Indeed
\[
 \left|\prod_{l\ne i}(1-zs_l)\right|
       \le \exp(\sqrt B|z|+mB |z|^2/2)
\]
by \(1+u\le e^u\) on the squared absolute values and \(\sum_{l\ne i}s_l=-s_i\). Taking \(|z|=\sqrt{k/m}\) bounds the squared coefficient of \(z^k\) by \(C_B(e^B m/k)^k\). Since \((m-k)!/m!\le(e/m)^k\), these bounds after weighting by \((m-k)!/m!\) are summable uniformly. Thus the signed empirical decoder vector has expected absolute-sum error at most \(C_B\sqrt{m!/n}\sum_i|w_i|=C_B\mathcal A/\sqrt n\). Projection to probabilities gives the upper TV bound.

For the converse put \(a_i=w_i/d_i\). Then
\[
 a^\top V a =\sum_{k\ge0}
            \frac{|\sum_i w_i s_i^k|^2}{k!}\le C_B/m! .
\]
Indeed the sums vanish for \(k<m\) and for \(k=m+j\) are the coefficients of \(z^j\) in \(\prod_i(1-zs_i)^{-1}\), by partial fractions with zero nodes by continuity. When \(m\ge16B\), on \(|z|=2/\sqrt m\) this product is bounded by \(e^{C B}\) by expanding its logarithm since \(\sum s_i=0\) and \(|zs_i|\le1/2\). The coefficient bounds then give a geometric sum after multiplication by \(m!/(m+j)!\). For bounded exceptional \(m\), use \(\binom{m+j}{j}B^{j/2}\) and factorial convergence. Correct the total by subtracting \(\sum_i a_i\) at site \(B\). This is an orthogonal projection in the \(V\)-norm since the last column is one. The remaining absolute sum is at least \(\sum_{i\ne m}|w_i|/d_i\ge c_B\sum_i|w_i|\) since \(\sum_i w_i=0\). Normalize total variation to two. The resulting signed count law has squared norm with denominator \(p_B\) at most \(C_B/\mathcal A^2\). Place a fixed small common mass at \(B\), add mass \(c'\tau\) on the respective positive and negative parts and put the remainder at the anchor. Small constants accommodate the weak tail condition. Product relative entropy is small by comparison with the common atom. This proves the TV lower bound. The minimum gap implies both transport costs are at least \(c' m^{-\beta}\tau\) up to constants. If \(m\ge2m'\) for \(m'=\lceil 3\log n/\log\log n\rceil\), use instead the subset of indices \(\lfloor jm/m'\rfloor\), \(0\le j\le m'\). Its minimum gap is at least \(cB/(2m')\), and \(\sqrt{m'!}B^{-m'/2}\gg\sqrt n\), giving (20) from below.

For the upper bound in (20) use the compact continuum bound from (14) without rounding when \(\tau=1\). For \(\tau<1\) it suffices to show \(O(m^{-\beta}\mathcal A/\sqrt n)\). For \(|t|\le c_1 m\), put \(f_i=e^{itx_i}\). Then
\[
               (f^*V^{-1}f)^{1/2}\le C e^{-c_2m}\mathcal A .
\]
Indeed interpolate \(g(z)=\exp(it(B-\sqrt B(z+c_*))-c_*z-c_*^2/2)\) at the \(s_i\) by the Newton polynomial. Its divided differences of order \(j\) are bounded by \(C_B(C_B(1+|t|))^j/j!\) by applying the derivative bound to real and imaginary parts. Each monic Newton basis polynomial of degree \(j\) has weighted coefficient norm at most \(\sqrt{j!}(1+\sqrt B)^j\). Thus the interpolant norm is at most \(C_B\sum_{j=0}^m(C'_B(1+|t|))^j/\sqrt{j!}\). For sufficiently large \(m\) replace the numerator base by \(2C'_B c_1 m>2\sqrt m\) so the sum is at most twice its last term. Compare with \(\mathcal A\ge\sqrt{m!}B^{-m/2}\) and \(m!\ge(m/e)^m\). Taking \(c_1\) small proves the estimate, enlarging the constant for bounded \(m\).

Project the same signed empirical decoder onto feasible laws minimizing the discrepancy
\[
     \|a\|_1+ e^{c_2 m/2} m^{-1}
       \int_{-c_1m}^{c_1m}
          \left|\sum_i a_i e^{it x_i}\right|dt .
\]
The preceding two decoder bounds and triangle inequality give expected norm \(O(\mathcal A/\sqrt n)\) for the projected error. Remove its common mass with the true law. The expected residual mass is \(O(\mathcal A/\sqrt n)\). Smooth both residuals by adding a variable with Schwartz density of scale \(1/m\) and Fourier transform supported on \([-c_1m,c_1m]\), using a fixed rescaled kernel. The expected cost of smoothing is \(O(m^{-\beta}\mathcal A/\sqrt n)\). The smoothed difference has expected supremum density at most \(C m e^{-c_2m/2}\mathcal A/\sqrt n\) by inversion. Outside \([-1,B+1]\) the expected absolute mass is \(O_D(m^{-D}\mathcal A/\sqrt n)\) for every fixed \(D\). Clip outputs to \([0,B]\), decreasing costs from original sites. The expected variation of the clipped outputs is therefore \(O(m^{-\beta}\mathcal A/\sqrt n)\), and coupling the common part proves the upper bound.

## Literature and verification status

The papers identified by the other reviewers are relevant. Miao, Kong, Vinayak, Sun and Han (arXiv:2106.03022, Theorems 6.1–6.2 in v1) give a compact interval Wasserstein-one benchmark, and Jiao, Han and Weissman (arXiv:1705.00807, Lemma 32) a local Poisson moment-matching inequality. Baringhaus and Grübel (arXiv:2206.10236) record the noncentral chi-square identity used in the shorter proof of (6). The primary paper Local Poisson Deconvolution for Discrete Signals (arXiv:2508.00824, §1) concerns binned Poisson observations of convolution of a finite uniform atomic signal. Its observation law differs from independent mixed Poisson counts. I checked the bivariate latent proportion article arXiv:2611.26047 in the local literature collection, which targets a scalar functional with bounded intensity. A targeted arXiv title and abstract search for separated, lattice or discrete support, mixed Poisson and discrete Wasserstein estimation gave no direct match to the whole phase diagram. One known-support query timed out. This is an initial search only. There is no claim of priority, and these arguments require independent verification.
