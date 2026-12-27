# Exact complex Hilbert subquotient

**Claim.** Every separable complex Hilbert space is complex linearly isometric to a subquotient of \(C[0,\omega^\omega]\). The infinite-dimensional case thus has the same sharp ordinal as over the reals.

## A phase estimate with countable labels

Let \(X=\ell_2(\mathbb C)\) and \(b\in S_{X^*}\). Write \(t=t_b\) for the unique unit vector with \(b(t)=1\). Let \(\phi(z)=z/|z|\) for nonzero z, with \(\phi(0)=0\), and \(\psi(z)=z/\max(1/2,|z|)\). In particular \(\psi\) is 2-Lipschitz. For \(x\in B_X\), \(g=1-|b(x)|\), \(\zeta=\phi(b(x))\), if \(g<1\) then
\[
 \|x-\zeta t\|\le \sqrt{2g}=:d.
\]

We prove the following estimate. There exists a fixed \(D\in(0,1/100)\) such that for every sufficiently small \(\eta>0\) there is a countable compact metric space L of Cantor–Bendixson height at most 3, functions \(h(x)\in B_{C(L)}\) for \(x\in B_X\), and for each b a complex discrete measure \(\mu_b\) on L of total variation 1, such that
\[
 |\mu_b(L)-1|\le 10\eta,\qquad
 |\mu_b(h(x))-\zeta|\le g/16
       \quad\text{if }g\le D^2/16 .
 \tag{1}
\]
Only evaluation on x is concerned. No linearity in x or b is assumed.

First we record a finite discretization. For a finite coordinate subspace of \(X^*\) and a tolerance \(0<\rho<1/20\), there is a finite list of v in the subspace with the following property, simultaneously for all t in the unit sphere of X and all functionals w of that subspace of norm at most \(3/2\) with \(|w(t)|\ge 3/4\). Some probability weights on \(\|v-w\|\le\rho\) satisfy
\[
   \mathbb E\frac{v}{v(t)}=\frac{w}{w(t)}.
\]

Indeed take a \(\rho/1000\)-net of the radius-two ball. For any a of that subspace with \(a(t)=0\) and \(\|a\|\le \rho/4\), approximate \(w+w(t)a\) by a net vector v. Then \(\|v-w\|\le\rho\), and
\[
 \left\|\frac{v}{v(t)}-\frac{w}{w(t)}-a\right\|
 \le \frac{\rho}{1000}\frac{1+\|w/w(t)+a\|}{|v(t)|}
 <\rho/8.
\]
By real linear separation on the tangent space \(\{a:a(t)=0\}\), the convex hull of the finite list of normalized differences contains 0. This proves the claim also when that tangent space is zero.

### The probabilities and phases

For explicit constants put
\[
 \kappa=10^{-6},\quad \sigma=\sqrt{1-\kappa^2},\quad
 B=(1-\sqrt\sigma)^{-1},\quad D=10^{-7}/B,\quad
 D_m=D\sigma^m,\qquad
 \pi_m=B^{-1}\sigma^{(m-1)/2}\quad(m\ge1).
\]
We may take \(0<\eta\le10^{-8}\). For \(m\ge0\) let \(N_m\) be the smallest positive integer with \(\|b_{>N_m}\|\le D_m\), using subscripts for restriction to coordinates. Then
\[
 \|b_{\ge N_m}\|>D_m,\qquad N_{m+1}\ge N_m .
\]
Put
\[
 u=b_{\le N_0},\quad U=\|u\|^2,\qquad
 z_m=b_{(N_{m-1},N_m]},\quad
 L_m=U+\frac{\|z_m\|^2}{\pi_m}\quad(m\ge1).
\]
By Hilbert space duality \(u(t)=U,\ z_m(t)=\|z_m\|^2\). The numbers \(\beta_m=\pi_m L_m\) are probabilities since \(u+\sum z_m=b\) is orthogonal and \(\sum\pi_m=1\). We have \(1-D^2\le U\le L_m\le1+10^{-7}D\), using
\[
 \|z_m\|/\pi_m\le D_{m-1}/\pi_m
      =10^{-7}\sigma^{(m-1)/2}.
 \tag{2}
\]

Use the finite discretization with \(w=u,\rho=\eta\) in the first \(N_0\) coordinates to choose a random \(v_0\). Independently choose m with probabilities \(\beta_m\). Given \(v_0,m\), use the discretization on the first \(N_m\) coordinates with
\[
  w_m=v_0+\frac{v_0(t)}{U\pi_m}z_m,\qquad \rho_m=\eta D_m^2
\]
to choose v. In fact \(w_m(t)=v_0(t)L_m/U\) and (2) ensures the norm and evaluation bounds. Every possible outcome has
\[
 \begin{split}
 \|v_0-u\|&\le\eta,\qquad
 \|v-v_0\|\le2\cdot10^{-7}\sigma^{(m-1)/2}+\rho_m,\\
 |\phi(v(t))-1|&\le10\eta,\qquad
 \left\|\frac{v}{v(t)}-b\right\|<10^{-5}.
 \end{split}
\]
For the phase bound one uses that \(L_m/U\) is real positive, \(|v_0(t)-U|\le\eta\) and \(|v(t)-w_m(t)|\le\rho_m\). For the final bound one uses \(\|u-b\|\le D\) in addition. Crucially the average normalized functional is **exactly** b. Indeed
\[
 \mathbb E\left[\frac{v}{v(t)}\Bigm|m,v_0\right]
 =\frac{U}{L_m}\frac{v_0}{v_0(t)}+\frac{z_m}{\pi_m L_m},
 \qquad
 \mathbb E\frac{v}{v(t)}=\sum_{m\ge1}(\pi_m u+z_m)=b.
 \tag{3}
\]
On each outcome take the measure coefficient equal to its probability multiplied by \(\overline{\phi(v(t))}\), with all the chosen labels retained. This gives total variation 1 and the first estimate of (1).

If \(g\le D^2/16\), then \(\psi(v(x))=\phi(v(x))\), and the same holds for \(v_0\), since both functionals are within \(10^{-5}\) of b. Set \(a=v/v(t)-b\). Since \(a(t)=0\), \(|a(x)|\le 10^{-5} d\).
Taylor's formula for the real two-dimensional map \(\phi\) on the segment from \(b(x)\) to \(b(x)+a(x)\), using (3) and the bound \(6/|z|^2\) for the second derivative, gives
\[
 \left|\mathbb E\ \overline{\phi(v(t))}\psi(v(x))-\zeta\right|
 \le 12\cdot10^{-10} d^2.
 \tag{4}
\]
Here the segment stays outside the disk of radius \(1/2\). The raw values in (4) will be changed to make the parameter space compact and continuous.

### The topology and the cutoff

The finite lists only involve the coordinate length and the prescribed tolerance, never the unknown b. A head label is \((N_0,v_0)\) drawn from all such finite lists, over the positive integers \(N_0\). To each head attach as isolated children all labels
\[
 (m,N_1,\ldots,N_m,v)
\]
with \(N_0\le N_1\le\cdots\le N_m\), v from the finite list for \((N_m,\rho_m)\), satisfying the displayed upper bound for \(\|v-v_0\|\). Every outcome above is included. Add the head as the point at infinity of this discrete family. Take the one-point compactification of the disjoint sum over the heads, using isolated added points for finite families when needed. This gives L as required.

For fixed x, give the final added point value zero. If \(\|x_{\ge N_0}\|\le\kappa D\), give the head and all its children value zero. Otherwise give the head value \(\psi(v_0(x))\), and each child value
\[
 h(x)(m,N_1,\ldots,N_m,v)=
 \begin{cases}
  \psi(v(x)), & \|x_{\ge N_i}\|>\kappa D_i\text{ for every }1\le i\le m,\\
  \psi(v_0(x)),&\text{otherwise}.
 \end{cases}
\]
There are only finitely many nonzero heads or head families at fixed x. At a fixed head, the difference from the head value tends uniformly to zero for \(m\to\infty\) by the bound on \(\|v-v_0\|\). At bounded m the difference vanishes for all sufficiently large \(N_m\), and bounded m and \(N_m\) leave only finitely many children. Thus \(h(x)\in B_{C(L)}\).

We check the cost of this modification. For the actual labels of b and \(g\le D^2/16\), the head is never set to zero by the tail condition, since \(\|x_{\ge N_0}\|\ge\|b_{\ge N_0}\|-d>D-d>\kappa D\). If the child test ever fails, let i be the first index with \(\|x_{\ge N_i}\|\le\kappa D_i\). The discarded outputs correspond exactly to \(m\ge i\), regardless of the random v or \(v_0\). Necessarily \(d\ge(1-\kappa)D_i\), so \(D_{i-1}\le1.01d\). By (2), the definition of \(w_m\), and the Lipschitz bound for \(\psi\), the change in the average has modulus at most
\[
 \sum_{m\ge i}2\pi_m\left(2\rho_m+
                    4|z_m(x)|/\pi_m\right)
 \le4\eta D_i^2+8\sum_{m\ge i}|z_m(x)|.
\]
The portions supported on coordinates \(\ge N_i\) contribute at most \(\kappa D_{i-1}D_i\) to the last sum by Cauchy–Schwarz on the disjoint blocks. The only remaining portion is on \((N_{i-1},N_i)\). If nonempty, the norm of b there is at most
\[
 (D_{i-1}^2-D_i^2)^{1/2}=\kappa D_{i-1}
\]
by minimality of \(N_i\), and that of x is at most \(D_{i-1}+d\). Thus the sum is bounded by \(6\kappa d^2\). This works also with repeated \(N_m\), in which case empty blocks contribute nothing. The change plus (4) is less than \(g/16\) for \(g>0\). For \(g=0\) no test fails and (4) is exact. This proves (1).

## Reconstruction

Use countably many layers j with \(j\ge1\). On the j-th layer \(K_j\) of finite Cantor–Bendixson height we will have outputs \(H_j(x)\in B_{C(K_j)}\) and complex measures \(\nu_{j,b}\) of total variation 1. Put
\[
 r_0(b,x)=b(x),\qquad
 r_j(b,x)=2r_{j-1}(b,x)-\nu_{j,b}(H_j(x)).
\]

For each j write \(\tau=D^2/32,\ T_j=\tau2^{-j},\ e_j=T_j/1000,\ \eta_j=e_j/10\). Apply the single-accuracy lemma in the ordinal manuscript to obtain compact finite-height label spaces providing approximations of \(b(x)\) and of \(r_{j-1}(b,x)\), each to accuracy \(e_j\) simultaneously on \(B_X\), with the two selected labels depending only on b. Denote the corresponding outputs by \(a(x),R(x)\). These are continuous in their labels at fixed x.

To justify this for the residual, use
\[
 Z=X\oplus_\infty(\bigoplus_{i<j} C(K_i))_{\ell_\infty},
 \qquad z_x=(x,H_1(x),\ldots,H_{j-1}(x))\in B_Z ,
\]
where the sum is finite. The residual is a bounded linear functional of \(z_x\) with norm at most \(2^j\). Apply the lemma on \(B_{Z^*}\) with tolerance \(e_j/2^j\) and rescale. The space Z has Szlenk index at most ω. Indeed each countable compact C(K) of finite height is finite dimensional or isomorphic to \(c_0\) by the ordinal classification, and Z is isomorphic to an ℓ₂-sum of a Hilbert space and a c₀ space. In the dual, an ℓ₂-sum of ℓ₂ and ℓ₁, a ball of radius A has ε-derivative contained in the ball of squared radius \(A^2-(\epsilon/2)^2\), or empty if negative. Finite-coordinate projections and complementary tails have squared norms summing to at most the squared whole norm. A fixed head near the given point then forces a strict tail bound below \(\epsilon/2\) whenever the asserted inequality on that point fails. This proves the bound by iteration.

At layer j take the phase space L and estimate (1) with \(\eta=\eta_j\). Form the product of the two approximant spaces with L. For each b place \(\nu_{j,b}\) at its two selected approximant labels and use \(\mu_b\) on L. Restrict the product to the closure of the union of the atoms used for all b. This defines \(K_j\), still of finite height. The restriction ensures bounds verified on all the used labels extend to the full space by continuity.

Choose a continuous scalar cutoff \(\chi\in[0,1]\) equal to 1 through 1 and zero from \(6/5\) on, and define at all labels
\[
 s=\chi((1-|a(x)|)/T_j),\qquad
 H_j(x)=s h(x)+(1-s)\operatorname{clip}(2R(x))
\]
with \(h(x)\) as in (1), evaluated at the third label. Clipping is projection to the closed complex unit disk. These are continuous functions of the labels for each x, of norm at most 1.

At the selected labels of b, s is constant over the third label. If \(s>0\), then \(g\le1.3T_j\), so (1) applies. If \(s<1\), then \(g\ge0.9T_j\). Thus for fixed b and x, all indices before a first non-full phase step have \(s=1\), and after that step all have \(s=0\). Indeed \(0.9T_j>1.3T_{j+1}\). On the clipped branch the averaged output differs from \(\operatorname{clip}(2r_{j-1})\) by at most \(10\eta_j+2e_j=3e_j\), using the mass bound in (1) and nonexpansiveness.

On any initial run \(s=1\), iteration of (1) gives
\[
  |r_j-\zeta(1-2^j g)|\le(2^j-1)g/16 .
\]
In particular \(2^jg\le1.3\tau\) on that run. When \(s<1\) for the first time, \(2^{j-1}g\ge0.45\tau\). Therefore the previous residual has modulus at most \(1-0.4\tau\) by the last display, or directly if \(j=1\). For that step the clipped branch produces modulus at most
\[
       (2|r_{j-1}|-1)_++3e_j\le1-0.7\tau .
\]
If there is a positive phase fraction at this step, the phase branch alone obeys the initial-run bound through j and thus has residual modulus at most \(1-0.7\tau\) too. The actual residual, a convex combination of the two, obeys the same bound.

The subsequent pure clipping steps satisfy \(|r_j|\le (2|r_{j-1}|-1)_++3e_j\). The gap to 1 grows by a factor at least \(3/2\) in the regime above \(3/4\) and the residual decays to zero after leaving it. For every fixed \(\|x\|<1\) these bounds give uniform convergence over b because \(g\ge1-\|x\|\) uniformly bounds the duration of the initial regime. In particular all used labels eventually have \(s=0\), and all their \(R(x)\) tend uniformly to zero. By continuity on each layer and the choice of closure, \(\|H_j(x)\|_\infty\to0\).

Consequently setting \(H(x)|_{K_j}=H_j(x)\) and \(H(x)(\infty)=0\) on the one-point compactification K of the sum of the layers gives \(H(x)\in B_{C(K)}\) whenever \(\|x\|<1\). The contraction
\[
  (Af)(b)=\sum_{j\ge1}2^{-j}\nu_{j,b}(f|_{K_j})
\]
takes \(H(x)\) exactly to the evaluation vector of x on \(S_{X^*}\). Taking the preimage of the evaluation copy of X and quotienting by the kernel gives an isometric subquotient by the open-ball argument. The compactum K has at most one point in its ω-th derivative, so \(C(K)\) embeds isometrically into \(C[0,\omega^\omega]\). This proves the claim.
