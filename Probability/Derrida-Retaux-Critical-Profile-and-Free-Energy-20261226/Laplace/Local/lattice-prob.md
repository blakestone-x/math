# Independent test of the separated-support claim

26 December 2026. I obtained all the proposed orders under the stated hypotheses without using a proposed proof of this extension. In particular the reciprocal sequence lower bound survives arbitrarily nonuniform gaps and arbitrarily close transform nodes. There is a short elementary determinant argument for that step. The statistical upper estimates hold simultaneously for likelihood maximization over all probability laws **supported on the known set**, without specifying the power-tail parameters. Unrestricted maximization over the entire half-line would require a different argument, especially in TV.

Use \(h=\inf_{s\ne t\in S}|s-t|>0\), and fixed positive \(c,M,q,\beta\) as in the question. All constants below may depend on the set and fixed parameters. Write \(L=\log(1/\delta)\), \(T=L\) for interval data and \(T=L/\log L\) for reciprocal sequence data. The power cost is unrooted. The TV norm is twice the coupling mismatch probability, hence it and the clipped cost are comparable between two laws supported on \(S\), with constants depending on \(h,\beta\).

## Upper bounds from a short Fourier interval

Write \(D(z)=\sum_{s\in S}u_s e^{-zs}\), \(u_s=\mu_s-\nu_s\). The propagation argument of (eq:prop) in the Laplace draft works identically for a fixed compact subset of the open right half-plane since the potential has a positive minimum there. In particular
\[
   \mathbb E\sup_{|t|\le B}|D(1+it)|\le C_B e^{-\gamma_B T}
\]
for every fixed \(B\). The expectation formulation uses only expected transform error and expected tails. For \(E=[a,1]\) use the fixed interval \([1/2,1]\), uniformly in \(a\).

Choose a nonnegative smooth probability density \(\psi\) supported in \([-1,1]\). For each \(s\) the integral of \(D(1+iBt)e^{iBts}\psi(t)\) equals \(u_s e^{-s}\) plus off-diagonal terms bounded by
\[
  \sup_j |u_j|e^{-j}\,\cdot 2C\sum_{\ell\ge1}(1+B h\ell)^{-2}
\]
where the supremum is over \(j\in S\), and the first factor means \(\sup_{j\in S}(|u_j|e^{-j})\). This follows by ordering neighbours to either side and using two integrations by parts in the transform of \(\psi\). Choose \(B\) fixed making the sum with its prefactor at most \(1/2\). Taking the supremum gives
\[
 \sup_{s\in S}|u_s| e^{-s}\le 2\sup_{|t|\le B}|D(1+it)|.
\]
Thus for some fixed \(b,\eta>0\),
\[
 \mathbb E\sum_{s\le bT}|u_s|\le C e^{-\eta T}.
\]
Only the spacing assumption enters. This is a direct almost-orthogonality estimate of the type used in Ingham inequalities for separated exponentials. Its multivariate analogue for uniformly separated sets uses a smooth bump on a fixed frequency box and Fourier decay faster than the packing growth.

Matching the common mass to itself and using the expected tails on the rest gives TV and clipped upper bounds \(O(T^{-q})\). For \(q>\beta\) the power cost is at most \(C_\beta\sum_s s^\beta |u_s|\), hence \(O(T^{\beta-q})\) away from zero.

### Uniform \(E=[a,1]\) for \(q>\beta\)

The last bound suffices if \(a\) exceeds a fixed positive constant. Otherwise use the several-scale probability kernel of the Laplace proof with \(n=\lfloor c_2 L\rfloor\) and \(H=2(p+2)n\). Reduce \(c_2\) to ensure \(H<bL\). Match the common part exactly. Apply the kernel argument to the two remaining subprobabilities of equal mass, without dividing by the mass. They have the same transform difference, the same upper tail bounds and exponentially small expected mass on \([0,H]\). Equation (eq:couple) applies verbatim to equal finite masses by homogeneity.

Choose \(D_0>\max(1,q/(q-\beta))\) in the final cutoff \(R\asymp\min(n^{D_0},n/a)\). At \(H\) the entire cost on \([0,H]\) is \(O(H^\beta e^{-\eta L})\), and on \((H,\infty)\) the acceptance probability is exponentially small. The larger scales in the previous proof already sum to \(O(n^{-q})\), using
\(\sum_{A>H}(A/n)^\beta A^{-q}\lesssim n^{-q}\).
The remaining mass sent to zero costs \(O(R^{\beta-q}+e^{-cn})\), giving the claimed \(O(L^{-q}+(a/L)^{q-\beta})\). The same reasoning works for random priors under expected tail and expected transform bounds. No restriction on estimator support beyond membership of the two laws in the same \(S\) was used.

## A common reference law

There is \(A>2\) and \(c_1>0\) such that every sufficiently large \(U\) has at least \(c_1 U\) sites in \([U,AU]\). Indeed subtract the packing upper bound \(1+U/h\) from the assumed lower count up to \(AU\) and take \(A\) large. Use a fixed law \(\pi\) with masses \(\epsilon_0(1+s)^{-1-q}\) for \(s>0\) and the balance at zero, choosing \(\epsilon_0>0\) sufficiently small for a factor of two of slack in the tail bound and mass at zero at least \(1/2\). The mass of every such block is comparable to \(U^{-q}\), uniformly in \(U\) with \(A\) fixed. Every point of \(S\) has positive mass. All nonnegative integer moments of order strictly less than \(q\) are finite and all of order at least \(q\) diverge, by summing over disjoint geometric blocks. Below, alternatives may be taken within any prescribed fixed small relative tolerance of this same reference law. Finite extra linear constraints on their difference can be imposed as specified.

## Exponentially close count laws with separated priors

Take the block \(S\cap[U,AU]\) with \(N\ge c_1 U\) sites and choose \(m=\lfloor c_1 U/3\rfloor\). On that block choose \(v_s=\pi_s z_s\) where \(|z_s|\le1\) and
\[
                    \sum_s v_s s^j=0 \quad(0\le j<m).
\]
One may also impose a fixed number of further homogeneous real linear constraints, such as exact derivatives at fixed positive sites. At an extreme point of this nonempty compact polytope all but at most \(m+O(1)\) coordinates are saturated. Otherwise a nonzero direction in the kernel supported on the unsaturated coordinates makes the point nonextreme. Consequently \(\|v\|_{\rm TV}\gtrsim U^{-q}\). The moment of order zero vanishes. Use \(\pi\) and \(\pi+\epsilon v\), with \(\epsilon\) a fixed positive sufficiently small constant.

Set \(D_v(r)=\sum v_s e^{-rs}\). For \(|z|\le1\), \(r=1-z\) has \(\Re r\ge |r|^2/2\). If \(|r|\le c_2\) then Taylor's integral remainder along the segment from 0 to \(r\) gives
\[
 |D_v(r)|\le \|v\|_{\rm TV}(c_2 AU)^m/m!\le e^{-c_3 U}
\]
by taking \(c_2\) sufficiently small. For \(|r|>c_2\), direct damping gives \(e^{-c_2^2 U/2}\) times the norm. These arguments apply to any fixed number of derivatives too, by reducing \(m\) by that number and absorbing polynomial factors. Cauchy's coefficient bound gives \(O(e^{-c_4U})\) per count probability difference. There are \(O(U)\) counts up to \(2AU\), and above this threshold the respective contributions of the signed block are exponentially small by the Poisson Chernoff bound. Thus the count pmf norm is \(O(e^{-c_5 U})\). Taking \(U=C\log n\) with \(C\) large gives asymptotically indistinguishable product laws. Their prior separation in each of TV, clipped and power cost is at least a constant times \(U^{-q}\). For general estimators possibly outputting laws outside \(S\), use the triangle inequality for the cost to the power \(1/\max(1,\beta)\) before returning to the original power. The prior pair also proves the \(L^{-q}\) term for every \(a\) and every loss with \(U=CL\).

## The reciprocal sequence lower bound

### Interpolation by low sites with a remote displacement

Take \(k\) distinct sites \(0\le x_1<\cdots<x_k\le C_0 k\), possible by the counting hypothesis. Take \(k\) distinct positive transform sites \(r_1,\ldots,r_k\ge r_0>0\), with no assumption on their mutual spacings. For \(y>C_0 k\) solve
\[
       \sum_{j=1}^k b_j(y)e^{-r_i x_j}=e^{-r_i y},\qquad 1\le i\le k.
\]
The key estimate is
\[
   |b_j(y)|\le e^{-r_0(y-x_j)}
             \prod_{\ell\ne j}\frac{|y-x_\ell|}{|x_j-x_\ell|}.
   \tag{1}
\]
There is no Vandermonde conditioning penalty in the \(r_i\). Here are elementary details to avoid requiring a group integral formula.

For \(t_1<\cdots<t_k\) real and distinct \(x_i\), write
\[
   H_k(x;t)=\frac{\det(e^{x_i t_j})}{\Delta(x)\Delta(t)},\qquad
        \Delta(x)=\prod_{i<j}(x_j-x_i).
\]
This quotient is symmetric in the \(x_i\). Factor \(e^{x_k t_j}\) from column \(j\), subtract the preceding column from each column \(j>1\) in decreasing order, expand along the last row, and integrate the remaining entry differences. The result is
\[
 H_k(x;t)=\int_{\prod_{j=1}^{k-1}[t_j,t_{j+1}]}
   e^{x_k(\sum t_j-\sum u_j)}
    H_{k-1}(x_{<k};u)\frac{\Delta(u)}{\Delta(t)}\,du .
\]
The factor \(\prod_{i<k}(x_i-x_k)\) from the differences combines with the cofactor sign exactly to cancel the corresponding Vandermonde factors. The integrand is positive almost everywhere by induction with \(H_1=e^{x_1 t_1}\). Also \(\sum t_j-\sum u_j\in[t_1,t_k]\). Raising any one \(x_j\) to \(y>x_j\) multiplies \(H_k\) by at most \(\exp(t_k(y-x_j))\), by symmetry and this formula. Use \(t\) the increasing rearrangement of \(-r_i\). Cramer's rule now gives (1).

The same estimate holds with repeated transform arguments interpreted as successive derivatives of orders \(0,\ldots,d-1\) at a multiplicity \(d\) site. Approximate each cluster by distinct sites and take successive row divided differences. For each fixed \(k\) the limiting determinant is nonzero, since \(\Delta(t)\) divided by the within-cluster Vandermondes has a positive limit, and \(H_k\) is bounded below on bounded \(t\). The latter follows by comparing one coordinate of \(x\) at a time to any fixed distinct vector and taking that vector to zero by continuity. More explicitly, for \(x_i\ge0\) recursion gives
\(H_k(x;t)\ge e^{t_1\sum x_i}/\prod_{j=0}^{k-1} j!\).
Indeed the recursion can be iterated and the total weight at \(x=0\) equals \(1/\prod_{j=0}^{k-1} j!\) by the lowest terms in the exponential determinant power series. Thus the divided-difference linear systems have nonsingular limits. For a general multiplicity statement all constants here may depend on the prescribed orders.

If \(y\in[Bk,C_1 Bk]\) with \(C_1\) fixed, then the denominator in (1) is at least \(h^{k-1}(j-1)!(k-j)!\). The product ratio is at most \((C_2 C_1 B/h)^{k-1}\) by the binomial bound and Stirling. Hence, taking \(B\) sufficiently large after all fixed constants,
\[
                         \sum_j|b_j(y)|\le e^{-c k}.
\]
This is the step where a direct inversion norm estimate could lose a factor exponential in \(k\log k\).

### Corrected block laws

For the basic assertion without moment constraints, two remote sites \(y,z\) separated by order \(k\) suffice. The signed measures \(\delta_y-\sum b_j(y)\delta_{x_j}\) and the analogous expression at \(z\) each have mass \(1+O(e^{-ck})\). Divide by those masses, subtract, and scale by a small multiple of \(k^{-q}\). The two Jordan parts, completed by a common atom at zero, give the claim.

For the stronger fixed-reference version, choose \(J\) disjoint blocks of the type \([U_i,AU_i]\) with \(U_i=(2A)^{i-1}Bk\), taking \(J\) a fixed integer larger than the number of ordinary moment constraints including mass. Thus \(C_1\) above can be fixed before \(B\). For each block take the restriction of \(\pi\) to that block, corrected by subtracting the combination of \(\delta_{x_j}\) with coefficients \(\sum_{y\ \mathrm{in\ block}}\pi_y b_j(y)\). Each corrected block vanishes at the chosen \(k\) transform sites, and the total correction norm is \(O(k^{-q}e^{-ck})\), exponentially smaller than the least reference mass at a low site. Take a real linear combination \(v\) of these corrected blocks satisfying the ordinary moment constraints, normalizing the largest absolute multiplier to one. Such a nonzero combination exists by the dimension count since the high blocks are disjoint. One can match any fixed list of moments, in particular all finite integer moments. By optionally changing sign, one block gets coefficient \(+1\). The alternatives \(\pi\) and \(\pi+\epsilon v\) are within the requested fixed relative tolerance, satisfy the weak bound, and have TV difference \(\gtrsim k^{-q}\).

To check \(\gtrsim k^{\beta-q}\) power-cost separation in the fixed-reference construction, let \(I\) be the whole interval of the selected positive block. The alternative gives it extra mass at least \(c_6\epsilon k^{-q}\). By separation and the bound on individual reference masses, the reference mass within distance \(\rho k\) of its two exterior edges, excluding \(I\), is at most \(C(\rho+k^{-1})k^{-q}\) for sufficiently small fixed \(\rho\). Choose \(\rho\) small after \(\epsilon\). Thus any coupling must send at least \(c_6\epsilon k^{-q}/2\) mass into \(I\) from distance at least \(\rho k\). This avoids any difficulty with relaying mass via reference sites for \(\beta>1\).

### Values between and beyond nodes

Use the first \(k\) sequence nodes. For a signed measure of bounded norm whose transform vanishes there, bounded analyticity in the right half-plane gives
\[
      |D_v(r)|\le C\prod_{i=1}^k
                  \left|\frac{r-r_i}{r+r_i}\right|.
\]
This follows by the disk Schwarz lemma iterated after removing each zero by its Blaschke factor. At all subsequent nodes the factors are bounded by \(C'/i\), by \(r_i-r_*\le C/i\) and \(r_*>0\). Consequently the error there is \(\le C(C')^k/k!\). Take \(k=\lceil A_1 L/\log L\rceil\) for any fixed \(A_1>1\) and all sufficiently large \(L\). This proves the sequence lower bounds.

To impose derivatives through a fixed order \(d\), use \(d+1\) repeats at each of the first \(k\) nodes in the interpolation system, so its size is \((d+1)k\) plus any fixed list of additional sites and orders. On the circle of radius \(1/k\) around any later node each of the first \(k\) factors is still \(\le C''/i\) for large \(k\). Cauchy's inequalities cost only a fixed power of \(k\), leaving the same rate. Extra positive prescribed sites merely change the fixed lower bound \(r_0\) in (1).

## Moving left endpoint and fixed intervals

For an interval bounded away from zero, use the same separated high blocks with \(U=C L\), omit the transform-node corrections and impose mass and any fixed extra exact conditions by the finite-dimensional linear combination. Uniform damping gives \(O(e^{-cU})\). For \([a,1]\), \(a>0\), take instead \(U=C L/a\). The same construction gives \(U^{\beta-q}\asymp(a/L)^{q-\beta}\) and uniform error at most \(O(e^{-aU})\). If derivatives through a fixed order are required, there may be a factor polynomial in \(U\). This is harmless in the only regime where this term is needed, namely \( (a/L)^{q-\beta}\ge L^{-q}\), which implies \(a\ge L^{-\beta/(q-\beta)}\). Otherwise use the count block construction for \(L^{-q}\). No constant degenerates as \(a\downarrow0\).

## Likelihood on the known support

The unrestricted-on-\(S\) MLE exists. It suffices to optimize over \(S\) up to the smallest site at or above the largest count, since masses beyond it can be projected there. The countable sample space gives measurable choices. The count-pmf KL comparison against the truth and the dyadic tail calculation in the Laplace draft remain unchanged, giving a polynomially small expected transform error. The score satisfies \(G(t)\le1\) for \(t\in S\), with equality almost surely under the fitted prior. The posterior coupling remains valid. A potential mistake is to apply \(G(\lambda/2)\le1\) when \(\lambda/2\notin S\).

For every sufficiently large \(\lambda\in S\), pick \(t\in S\cap[\lambda/(2A),\lambda/2]\), possible by the block-count property above. For \(j\le b\lambda\) with \(b=(4\log(2A))^{-1}\),
\[
        k_j(\lambda)/k_j(t)
          = e^{-(\lambda-t)}(\lambda/t)^j
          \le e^{-\lambda/4}.
\]
It follows that the posterior coupling satisfies
\(\Pr_\pi(Y\le b\lambda\mid\lambda)\le e^{-\lambda/4}G(t)\le e^{-\lambda/4}\).
Thus \((1-e^{-x/4})\widehat G([x,\infty))\le \widehat p([bx,\infty))\) for large \(x\), proving the fitted weak tail in expectation. The deterministic random-measure estimates now apply with \(a=0\). This also gives adaptation to \(q,M,\beta\). For minimax upper bounds alone one could instead use a count-pmf minimum-distance estimator constrained to the known class.

## Prior art and limits of the search

I checked additional arXiv title and abstract combinations involving Poisson mixtures, integer or integral rates, lattice means, separated parameters, discrete mixing, population recovery, parameter learning and decompounding, and Crossref bibliographic searches. This supplements the broader search in poisson-literature.md.

* Akshay Krishnamurthy, Arya Mazumdar, Andrew McGregor and Soumyabrata Pal. [Algebraic and Analytic Approaches for Parameter Learning in Mixture Models](https://arxiv.org/abs/2001.06776), ALT 2020. Theorem 2 gives exact recovery of a uniform mixture on distinct integers in \([0,N]\) from \(\exp(O(N^{1/3}))\) samples. Section 2.4 discusses nonuniform weights under a polynomial-precision restriction. This is a genuine antecedent for integer Poisson rates, and the smaller sample size is consistent with our lower construction because the coefficient differences are unrestricted real numbers. In particular an exponentially small signed difference at some sites is permitted even when every underlying atom has polynomially large positive mass. A polynomial lower bound on each original weight is different from a polynomial precision assumption on differences of admissible weights.
* Yan Zhang and Stanislav Volgushev, [Adaptivity of the NPMLE to finitely discrete mixing distributions in Gaussian/Poisson mixtures](https://arxiv.org/abs/2604.12087), Corollary 2.3, give a finite-support adaptation result on a fixed compact parameter set. The constants depend on the true prior. This does not treat the growing number of sites and arbitrarily fine weight perturbations above.
* Denis Belomestny, Ekaterina Morozova and Vladimir Panov, [Decompounding under general mixing distributions](https://arxiv.org/abs/2405.05419), explicitly assume the law of the random number of summands known and recover a summand density. On \(S=\mathbb N_0\), Poisson-rate demixing recovers the count of summands when their common law is known Poisson of mean one. The two targets differ. Arnoud den Boer and Michel Mandjes, [Convergence rates of Laplace-transform based estimators](https://arxiv.org/abs/1409.7187), study fixed cdf values from functional relations between transforms under regularity conditions. Uniform loss for the entire prior at remote sites is a different issue.
* The deterministic argument (1) is a specific use of the classical positive normalized exponential determinant, also represented by the Harish-Chandra–Itzykson–Zuber integral. It should be presented as an elementary consequence of this structure. The off-diagonal Fourier upper bound is classical separated-exponential estimation. I found no explicit antecedent covering the combined arbitrary separated set, full weak-tail minimax and reciprocal-grid statements. This is a limited search and cannot settle worldwide priority.
