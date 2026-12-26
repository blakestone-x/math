# Adversarial check of the smallest usable cutoff

26 December 2026. I checked the replacement of \(f/r\ge16\kappa/(\kappa-1)\) by **all integers \(f\ge r\)** for fixed \(\kappa>1\), with \(N>2f\) on the grid and \(H\ge f\) (also \(H\le N\) on the grid). The upper estimates and polynomial algorithms survive this replacement. Two qualifications matter.

* At \(f=r\) the exponent \(2r\) is necessary if the guarantee covers all unrestricted positive residual minimizers. A specific choice of minimizer attains \(2r-1\) at this endpoint. The proof in sr-tie.tex also gives a quantitative Lipschitz choice of positive representative on the entire moment cone.
* The condition \(f\ge r\) is necessary for uniform noiseless identifiability as soon as there is an unobserved frequency. At \(N=2f+1\) the full grid is measured, and the count restriction is unnecessary. When \(f<r\), failure for high loss concerns \(H>f\).

## Lift for \(\kappa/T\le1\)

Write \(T=f/r,\ \rho=(1-\kappa^{-1})/8\). Set
\[
         L=r\left\lceil\frac2{\rho f}\right\rceil,\qquad
         \widetilde f=Lf,\quad \widetilde N=LN .
\]
Then \(\widetilde T=LT=f\lceil2/(\rho f)\rceil\ge2/\rho\) and \(L\le r+2/\rho\). Lift every atom at \(x\) to equal shares at \((x+j)/L,\ 0\le j<L\), extending to diffuse measures by integration. Use the original multiplicity r in the lifted theorem. The lifted grid is still in the regime \(\widetilde N>2\widetilde f\). If the support has q sites then \(Lq\) is divisible by r, so cyclic coloring by rank modulo r is consistent across the cut. Across r consecutive steps the clockwise length is at least \(\kappa/(LT)\). Otherwise those \(r+1\) sites would project injectively to a subarc of length strictly less than \(\kappa/T\le1\), violating the original count. Half-open endpoint conventions suffice. If there is only one occurrence of each color then its spacing condition is automatic. For a support already split into r separated colors, lifting each color separately also suffices here. At length exactly one the singleton proof below is available as well.

Fourier coefficients of the lift vanish except at multiples of L and there coincide with the corresponding original coefficients. Consequently flat observations and arbitrary additive grid noise may both be lifted directly. The noise norm changes by \(L^{-1/p'}\) and summing over each fiber on return costs at most \(L^{1/p'}\). For continuous low \(L^1\) data, \(Q_{Lf}\widetilde\sigma(t)=Q_f\sigma(Lt)\) and the integral norms coincide. For the weak low norm the test pullback
\[
        \widetilde g\longmapsto g(x)=L^{-1}\sum_{j=0}^{L-1}
                             \widetilde g((x+j)/L)
\]
has norm at most one and divides surviving frequencies by L. The same argument applies to the strict subband.

The raw triangular response does not commute with the lift. Preprocess the original data by the cutoff inverse equal to \(1/(1-|j|/(f+1))\) through \((1-\rho)f\), tapering the numerator to zero by \((1-\rho/2)f\). The bounded norm proof is unchanged for every integer \(f\ge1\). For \(f\le2/\rho\) one may simply bound the sum of the absolute coefficients by \((2f+1)(f+1)=O_\kappa(1)\). The lifted preprocessed data reproduce every required test through \((1-\rho)Lf\). This is precisely the input identity used in the algorithm. For the positive one-sided theorem use its strict-subband test proof followed by the same inverse on the original circle or grid. One should not preprocess these already flattened lifted data a second time using a triangular inverse.

For high output use \(\widetilde H=L(H+1)-1\). The ratio \(\widetilde H/\widetilde f\le2H/f\) and the high Fejér kernel obeys the exact push identity. The gains at multiples \(Lk\) are \(1-|k|/(H+1)\) for surviving indices before aliases. With aliases,
\[
  \sum_l\left(1-\frac{|Lk+lLN|}{L(H+1)}\right)_+
        =\sum_l\left(1-\frac{|k+lN|}{H+1}\right)_+.
\]
This works for \(H<N\) or continuously, including intermediate cutoffs near Nyquist. For \(H=N\) use direct error after lifting and the original grid operator norm at most \(1+2/(N+1)\). The ratio for direct error is unchanged. The argument is valid for one-sided positive comparisons with an arbitrary positive competitor, for signed comparisons in the same class and for the actual LP output. Positivity and exact summation of mass are preserved by the lift and by projection. For transport couplings the distance under projection is at most L times lifted distance, so the clipped cost at f is bounded by the corresponding lifted cost at \(Lf\).

For bit complexity replace any upper bound \(rN\) on the working dimension by \(LN\), or by \((r+\lceil 2/\rho\rceil)N\). The original exact-data branch still uses the original f and N. The total true support is at most f by integration of the count bound. The bit budget for the lifted algorithm remains polynomial of absolute degree, also in the formerly excluded low range.

## Singleton regime \(\kappa/T\ge1\)

Now \(1\le T\le\kappa\), so \(r\le f\le\kappa r\). Every admissible support has at most r sites. The basic construction uses this fact alone. I recommend setting the working scale \(T_0=1\) and the effective cutoff to r in the interpolation lemmas. This makes the constants in that part absolute, even for very large \(\kappa\). If instead keeping T and the exact constants of operators.tex, enlarge K to dominate \(\kappa\) in this branch. Otherwise the single-factor lower slope in units T need not be as large as the stated \(K^{-8}\) for arbitrarily large \(\kappa\), since the original \(10^6/\rho\) stays bounded as \(\kappa\) tends to infinity.

For a singleton \(x_i\) in slot \(1\le i\le r\) put
\[
      q_i(t)=\frac{1-e((-1)^i(t-x_i))}{2},
      \qquad B_i(h)(t)=h(x_i) .
\]
Empty slots use \(q_i=1,\ B_i=0\). The product of the first j factors has both positive and negative frequencies of magnitude at most \(\lceil j/2\rceil\), even if some slots are empty. Thus the final annihilator has degree at most \(d=\lceil r/2\rceil\) and the sum of successive interpolants has degree at most \(m=\lceil(r-1)/2\rceil=\lfloor r/2\rfloor\), with \(d+m=r\) and \(m=0\) allowed at \(r=1\). The equation involving the product of tests only needs degree \(d+m\). Keep the separate low fit even if \(m=0\). There is no need to impose \(d\le m\).

On the real circle \(|q_i|\le1\) and for \(z=t+iv\), \(|v|\le1\),
\[
 |q_i(z)|=e^{-\pi(-1)^i v}
   \sqrt{\sin^2(\pi(t-x_i))+\sinh^2(\pi v)}
   \ge 2e^{-\pi}\sqrt{d(t,x_i)^2+v^2}.
\]
Here \(d(t,x_i)\) denotes circular distance. Each zero is simple. Constants interpolate values with norm one. All hypotheses used in the short-list division proof of operators.tex now hold at scale \(T_0=1\) with unit weight. The discretization is \(D_j=(\gamma N)^j\Delta^j/j!\) for \(0\le j<r\). The maximum consecutive span is \(r/N<1/2\). Take, for example, any one of the large numerical K choices in that proof and the same \(\eta,\gamma,\lambda\) as functions of K. Division of a smooth high test uses \(u=H/r\), the initial strip cost is \(e^{2\pi\lambda r}\), and each quotient costs \(Cu\) by the reciprocal bound. Thus the normalized high error is \(C^r(H/r)^{2r-1}\), with the same r-derivative bookkeeping as in the main theorem.

One unweighted block controls all p in this branch. Use the flat data unchanged. With triangular data invert only \(|j|\le r\) and set the other coefficients to zero, at norm cost at most \((2r+1)(r+1)\) for every p because the retained gains are at least \(1/(r+1)\). Write \(s=2r-1\). By testing with the full high kernel and then a single grid summand, the same output satisfies
\[
    \|A_H(\nu-\mu)\|_1\le C_\kappa^r(H/f)^s\|z\|_1,\qquad
    \|A_H(\nu-\mu)\|_\infty\le C_\kappa^r(H/N)(H/f)^s\|z\|_1.
\]
For the second bound the input test \(K_H(x-\cdot)/N\) has supremum at most \(2H/N\). The conversion \((H/r)^s=(H/f)^s T^s\) costs at most \(\kappa^{2r}\). Interpolation of the output and \(\|z\|_1\le N^{1/p'}\|z\|_p\) supply a factor \(H^{1/p'}=(H/f)^{1/p'} f^{1/p'}\). The last factor is bounded by \(\kappa r\) and absorbed into \(C_\kappa^r\). For direct loss the identity kernel \(K_{N-1}\) gives the same argument. This is a simultaneous guarantee for one output. The finite-precision proof still applies. The new rows of D have sup-operator size at most \((2N)^r\), and the observed test products use only \(|j|\le r\le f\).

## Positive one-sided proof in the singleton regime

Here is a direct independent argument giving \(C_\kappa^r\) without a strip iteration. Let \(\mu\) be supported on \(a\le r\) sites, \(\nu\ge0\) arbitrary, \(\sigma=\mu-\nu,\ R=H/r\), and \(g\) be an arbitrary degree-H trigonometric test of supremum at most one. The empty-support case follows from the constant moment and positivity. Write \(g(t)=G(e(t))\) and \(F(z)=z^aG(z)\). List each site on the unit circle twice, writing the resulting \(2a\) points as \(\zeta_i\). Use Newton–Hermite interpolation J of F of degree \(<2a\) at this doubled list. For any list of unit-circle points, including repetitions, one has
\[
      |[z_0,\ldots,z_j] F|\le C^r R^j,\qquad 0\le j\le2r .
\]
To see this, integrate \(F(z)/\prod_{i=0}^j(z-z_i)\) on the oriented boundary of the annulus \(e^{-1/R}<|z|<e^{1/R}\), divided by \(2\pi i\), and use continuity for repetitions. There \(|F|\le e^{2r}\) by exponential growth of Laurent polynomials. For \(j\ge1\) bound \(j-1\) reciprocal factors by \(CR\), and the final two by Cauchy–Schwarz since on each boundary circle
\[
          \int_{|z|=b}\frac{|dz|}{|z-\zeta|^2}
                  =\frac{2\pi b}{|b^2-1|}\le\pi R,\qquad |\zeta|=1 .
\]
The case \(j=0\) is evaluation on the unit circle.

The test \(p(t)=e(-at)J(e(t))\) has degree at most a and supremum at most \(C^r R^{2a-1}\), by Newton expansion and the factor bound two. The interpolation remainder satisfies
\[
       |g(t)-p(t)|\le C^r R^{2a}\,U(t),\qquad
       U(t)=\prod_{x\in\operatorname{supp}\mu}\sin^2(\pi(t-x)).
\]
The nonnegative polynomial U has degree a and supremum at most one. It vanishes on \(\mu\), so \(\int U\,d\nu\le\mathcal E_r(\sigma)\). Thus
\[
          \mathcal E_H(\sigma)\le C^r R^{2r}\mathcal E_r(\sigma).
\]
For two arbitrary signed measures each on at most r sites, instead interpolate \(z^r G(z)\) on their distinct union of at most \(2r\) sites, multiply back by \(e(-rt)\), and use the supremum bound \(C^r R^{2r-1}\). No remainder is needed. Both inequalities cover the full continuous and grid conventions. For the grid the high dual tests have continuous sup at most three and the identity test at \(K_{N-1}\) has sup one. The same low reproduction and full inversion apply as above. Since \(T\le\kappa\), conversion from \(H/r\) to \(H/f\) preserves the specified constant dependence.

Alternatively, in the positive proof one can use \(p_i=\sin^2(\pi(t-x_i))\) and the degree-one Hermite interpolant \(h(x_i)+h'(x_i)\sin(2\pi(t-x_i))/(2\pi)\) in each occupied slot. Each product term then has degree at most r. The doubled zero and the fixed slope of the corresponding simple factor give the same estimates by the original strip method at \(T_0=1\).

## Necessity for smaller f

If \(f<r\), the singleton interpretation applies for every \(\kappa>1\). Take any \(2f+2\) distinct sites \(t_0<\cdots<t_{2f+1}\) on the circle or on a grid with \(N\ge2f+2\), and set
\[
       z_j=e(t_j),\qquad P(z)=\prod_{j=0}^{2f+1}(z-z_j),\qquad
       w_j=\frac{(-1)^j}{\prod_{l\ne j}|\sin(\pi(t_j-t_l))|}.
\]
The sine product formula shows that \(w_j\) is a nonzero common scalar times \(z_j^f/P'(z_j)\). The sign factor in the latter is \((-1)^{2f+1-j}\), and the remaining phase is common because the exponential in \(P'(z_j)\) is \(e(ft_j+\sum_l t_l/2)\). By the barycentric formula for the leading coefficient of a polynomial interpolant,
\[
        \sum_j z_j^k w_j=0\quad (|k|\le f),\qquad
        \sum_j z_j^{f+1}w_j\ne0.
\]
Indeed the exponents after multiplying by \(z_j^f\) range from 0 through \(2f\), with the extra exponent \(2f+1\) giving one before the common scalar. The positive and negative parts have \(f+1\le r\) sites each and equal mass. They can be normalized to probabilities. Their low data agree exactly for both observations, but any high cutoff \(H\ge f+1\) distinguishes them, including all grid aliases because the multiplier is positive at this frequency. Direct recovery also fails. This gives the obstruction on **every** undersampled grid, without a divisibility hypothesis. If \(N=2f+1\) there is no unobserved frequency, the flat projector is the identity and the low triangle is invertible. Its elementary inverse-norm bound \((2f+1)(f+1)\) is within \(C^r\) when \(f<r\).

## Sharpness and the endpoint tie issue

For \(r+1\le f\le\kappa r\), the simple alternating differences of orders \(2r-1\) and \(2r\) give the sharp powers. For \(H/f\ge4\), take step \(\lceil N/H\rceil/N\) on the grid or \(1/H\) on the circle. The span is less than one and the low modes are bounded by \(C^r(f/H)^j\) for order j. Summing \(2f+1\le2\kappa r+1\) modes costs an admissible factor. The high coefficient at any integer in \([H/8,H/4]\) is at least \((2\sin(\pi/8))^j\) before the positive triangular gain. In the even example the positive fit has \(r+1\le f\) sites and is forced by the nonnegative zero polynomial, so every tie rule incurs the claimed power on those data. The odd example applies to minimax estimation. For bounded ratios one point mass and zero give a uniform lower bound after adjusting exponential constants. The all-powers lower examples in consequences.tex use the same frequency count and extend to the smaller f values. For small \(H/f\) use the same point-mass argument instead of requiring the difference block to fit on the grid. In particular no claim that a block of length \(4r/H\) fits automatically is justified once \(f\ge16r\) is dropped.

At \(f=r\), the even difference still supplies a bad residual minimizer but has \(r+1>f\) sites. Its uniqueness no longer follows. In fact a better tie rule exists. The optional TeX supplement sr-tie.tex proves that, among all unrestricted positive residual minimizers, maximizing the removable uniform component attains the minimax exponent \(2r-1\). On the grid this maximizes the smallest coordinate, a second linear objective for real absolute-error data. On the circle it maximizes the removable multiple of Haar probability. This justifies distinguishing a uniform guarantee over all minimizers from a claim about every rule selecting one minimizer.

The supplement gives a stronger statement on the entire moment cone. For every feasible degree-r moment vector the representative maximizing the removable uniform mass is unique. Any two such representatives obey
\[
          \mathcal E_H(\sigma)
               \le C^r(H/r)^{2r-1}\mathcal E_r(\sigma)
\]
for their difference, even if both have a diffuse uniform component. On the circle the underlying representation is related to the classical Carathéodory–Fejér and Pisarenko decompositions. The quantitative comparison, including the sampled-grid cone whose boundary can have \(2r\) sites, is the part to compare separately against prior work before any novelty claim. I did not establish priority. I checked the TeX as a standalone inclusion under the main super-resolution paper preamble with two runs of pdflatex. The build returned three pages with no warnings.

### Additional low-cutoff details

The single-block argument above works over the **entire** newly included range \(r\le f<16\kappa r/(\kappa-1)\) since \(f=O_\kappa(r)\) and the truth only needs r singleton colors. For \(H/f<4\) the high point mass estimate \(\|A_H\delta_0\|_p\gtrsim(H/N)^{1/p'}\) follows from its nonnegative kernel, first norm at most three, maximum at most \(2H/N\), and squared second norm \(\gtrsim H/N\) by the Fourier coefficients through \(H/2\). These facts cover even \(H=1,2,3\) where \([H/8,H/4]\) may contain no integer. For the odd difference at \(H/f\ge4\), the frequency interval contains a fixed positive fraction of H integers and gives the same all-powers high estimate up to \(c^r\), exactly as in consequences.tex.

If also extending the transport corollary, the univariate rescaled length \(8f/r\) can fall below 20 at the newly admitted cutoffs. Use \(32f/r\) throughout, retaining the chart geometry and the required occupancy bound. In the singleton regime the degree-one Hermite interpolation or simple-factor division at working scale one gives the smooth test bounds with constants depending on \(r,\kappa\), adequate for this corollary.

### Small exhaustive check of the cyclic sign argument

The following Python 3 check ran over every sign pattern on grids of sizes 3 through 11. It requires only the necessary zero-block conditions proved in the TeX. It does not assume moment cone software or use floating point. For each pattern both signs have an intrinsic minimum r from their block lengths. A larger r only relaxes the transition bound and cannot give a new equality case. In the run 256348 patterns qualified, including 27684 with exactly \(2r\) sign changes. All satisfied the stated transition count and midpoint separation estimate. The analytic proof covers arbitrary grids.

```python
from itertools import product

def block_cost(v, sign):
    n=len(v)
    if all(x==sign for x in v):
        return n
    i=next(i for i in range(n) if v[i]!=sign)
    cost=0
    run=0
    for j in range(1,n+1):
        if v[(i+j)%n]==sign:
            run+=1
        else:
            cost+=(run+1)//2
            run=0
    return cost

cases=extreme=0
for N in range(3,12):
    for v in product((-1,0,1),repeat=N):
        if 1 not in v or -1 not in v:
            continue
        r=max(block_cost(v,1),block_cost(v,-1))
        if N<=2*r:
            continue
        I=[i for i,x in enumerate(v) if x]
        gaps=[(j-i)%N for i,j in zip(I,I[1:]+I[:1]) if v[i]!=v[j]]
        assert len(gaps)<=2*r
        cases+=1
        if len(gaps)==2*r:
            assert 4*r*max(gaps)>=N
            extreme+=1
print(cases,extreme)
```
