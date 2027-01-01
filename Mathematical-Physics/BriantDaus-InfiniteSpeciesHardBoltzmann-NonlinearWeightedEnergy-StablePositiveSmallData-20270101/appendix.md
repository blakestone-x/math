# Appendix P — uniform hard gain relative form bound and positivity of the infinite-species nonlinear energy solution

Blake Stone — 1 January 2027

This appendix is a required proof component of *Nonlinear hard-potential Boltzmann mixtures with infinitely many species: positive global small-data solutions in weighted Gaussian energy spaces*. Its model and notation are those of the main manuscript, in particular the compact mass bounds, uniform angular upper/overlap hypotheses, row \(L^2\) bound, \(d_*>0\), \(0<\gamma\le1\), spatial order \(r>3/2\), and energy class (8). It establishes positive physical densities for the constructed local and global small energy solutions. It does not use a bounded hard collision operator, nor does it assume pointwise positivity in the initial estimate of the collision loss.

## P.1. A uniform relative-form-small bound for the equilibrium gain

For a pair of species, either postcollision variable \(V'\in\{X',Y'\}\), and \(f,g\in H_\gamma(G)\), define the nonnegative integral
\[
 {\cal J}(f,g)=
 \int G(dX)G(dY)d\sigma(\omega')\,k_{s,t}(X,Y,\omega')\,
                     |g(X)f(V')|.
\tag{P1}
\]
Here \(k_{s,t}=\mu^{-\gamma/2}|W|^\gamma b_{s,t}(\omega\cdot\omega')\) is the exact weight (4) of the main source. This is the single-linear-gain pairing, with the other species factor identically 1. We prove for every \(\zeta>0\) the uniform estimate
\[
 {\cal J}(f,g)\le
   \zeta(\|f\|_\gamma^2+\|g\|_\gamma^2)
       +C_\zeta(\|f\|_0^2+\|g\|_0^2)
\tag{P2}
\]
with a finite constant depending only on the compact mass interval, B, \(\gamma,\zeta\), not on the species labels or angular profile. Norms on the right are single-fiber Gaussian weighted and unweighted norms. In particular no angular regularity or compact gain hypothesis is assumed.

We first recall two elementary estimates. Under the compact mass interval,
\[
 \int k_{s,t}(X,Y,\omega')|g(X)|^2\,dG(X)dG(Y)d\sigma
           \le C\|g\|_\gamma^2 .
\tag{P3}
\]
This follows from the Gaussian conditional bound
\(\int |bX-aY|^\gamma G(dY)\le C\langle X\rangle^\gamma\)
and upper bounds on the mass factor and angular profile. Pre/post balance for (3)–(4) gives the same bound for \(|f(V')|^2\) for either postcollision coordinate V'. The constant C is uniform. Hence (P1) is finite in the asserted weighted domain by Cauchy–Schwarz, and below we can restrict to measurable collision subsets.

**First region: angular endpoints.** Choose a small fixed angular cutoff \(\alpha\in(0,1)\), and write \(z=\omega\cdot\omega'\). On \(|z|>1-\alpha\), for each old X,Y the spherical probability is \(\alpha\) before angular weighting. Since the profile is bounded by B and \(|W|\) independent of the new angle, (P3) on this region improves to
\[
 \int_{|z|>1-\alpha} k_{s,t}|g(X)|^2\,dG(X)dG(Y)d\sigma
                \le C\alpha\|g\|_\gamma^2 .
\tag{P4}
\]
The same restricted estimate for \(f(V')\) follows by exact pre/post balance, because the event depends only on the old/new cosine, invariant under their interchange. Cauchy–Schwarz bounds the contribution to (P1) by \(C\alpha\|f\|_\gamma\|g\|_\gamma\). Choose \(\alpha\) sufficiently small that this is no greater than \((\zeta/3)(\|f\|_\gamma^2+\|g\|_\gamma^2)\). This choice uses only the uniform bounds.

On the remaining interior angular region \(|z|\le1-\alpha\), select a small \(\rho>0\) depending only on \(\alpha\) and the compact mass ratio bounds. Split according to whether \(|Y|>\rho|X|\) or not.

**Second region: large old partner.** On \(|Y|>\rho|X|\),
\(\mu^{-\gamma/2}|W|^\gamma\le C_\rho(1+|Y|^\gamma)\) since \(|X|\le|Y|/\rho\). Therefore the conditional integral in Y at each X, with the bounded angular profile, is bounded uniformly by a Gaussian moment:
\[
 \int_{|Y|>\rho|X|} k_{s,t}|g(X)|^2\,dG(X)dG(Y)d\sigma
                   \le C_\rho\|g\|_0^2 .
\tag{P5}
\]
We may retain the unrestricted weighted estimate (P3) for \(f(V')\). Applying Cauchy–Schwarz on this subset yields a bound \(C_\rho'\|g\|_0\|f\|_\gamma\). By Young's inequality this is at most \((\zeta/3)\|f\|_\gamma^2+C_\zeta'\|g\|_0^2\), with \(\rho\) fixed and chosen as below.

**Third region: middle angles and small old partner.** Here \(|Y|\le\rho|X|\) and \(|z|\le1-\alpha\). Uniformly on this region, for sufficiently small \(\rho\) there is a fixed \(r_0<1\) such that
\[
 |X'|\le r_0|X|,\qquad |Y'|\le r_0|X|.
\tag{P6}
\]
Here is the exact geometric argument. Write \(a=\sqrt{m/(m+n)},b=\sqrt{n/(m+n)}, x=a^2,y=b^2\); a,b and x,y are bounded away from zero. At \(Y=0\) and \(e=X/|X|\), the collision outputs divided by \(|X|\) are
\(xe+y\omega'\) and \(ab(e-\omega')\), of squared norms respectively
\[
 1-2xy(1-e\cdot\omega'),\qquad
 2xy(1-e\cdot\omega').
\tag{P7}
\]
If \(e\cdot\omega'\in[-1+\alpha/2,1-\alpha/2]\), the first norm squared is at most \(1-c\alpha\) with fixed \(c>0\), and the second at most \(1-\alpha/4\), since \(xy\le1/4\). For the actual event \(|Y|\le\rho |X|\), the relative vector \(W=bX-aY\) satisfies \(|W-bX|\le a\rho |X|\). For sufficiently small \(\rho\), \(W\ne0\) whenever X is nonzero, and \(|\widehat W-e|\le C\rho\) uniformly because b is bounded below. The actual cutoff \(|\widehat W\cdot\omega'|\le1-\alpha\) implies \(|e\cdot\omega'|\le1-\alpha/2\) once \(\rho\) is small. Also \(Z-aX=bY\) and \(||W|-b|X||\le a\rho|X|\); by (3) these show \(X'/|X|\) and \(Y'/|X|\) differ from the model vectors in (P7) by at most \(C'\rho\). Choose \(\rho\) small enough to preserve a fixed strict contraction factor \(r_0<1\) in (P7). This proves (P6) uniformly; the simultaneous zero X,Y is a Gaussian-null case. The estimate is for arbitrary new angular direction within the cutoff, not a Haar representation of nonuniform scattering.

Since \(|X'|^2+|Y'|^2=|X|^2+|Y|^2\), using the *other* inequality in (P6) gives in addition
\[
 |X'|\ge s_0 |X|,\qquad |Y'|\ge s_0 |X|,
 \qquad s_0=\sqrt{1-r_0^2}>0 .
\tag{P8}
\]
In particular, whichever variable is \(V'\), its new partner has norm at least \(s_0|V'|\), by (P6)–(P8). After the exact pre/post interchange this fact bounds the restricted square integral of f:
\[
 \int_{\{|z|\le1-\alpha,\ |Y|\le\rho|X|\}}
         k_{s,t}|f(V')|^2\,dG(X)dG(Y)d\sigma
      \le C_{\alpha,\rho}\|f\|_0^2 .
\tag{P9}
\]
Indeed relabel new coordinates as the old ones and keep only the condition \(|\text{partner}|\ge s_0|V'|\), discarding every other constraint. The relative radius and weight are preserved, and
\(\mu^{-\gamma/2}|W'|^\gamma\le C(1+|V'|^\gamma+|\text{partner}|^\gamma)\).
At fixed \(V'\), its partner is integrated against standard Gaussian probability; on the retained condition \(|V'|\le|\text{partner}|/s_0\) this conditional integral is uniformly bounded by a Gaussian moment. This proves (P9) without any unproved compactness estimate. Pair it with the unrestricted weighted bound for g in (P3). Cauchy–Schwarz and asymmetric Young now bound this region's contribution to (P1) by \((\zeta/3)\|g\|_\gamma^2+C_\zeta''\|f\|_0^2\). Combining the three regions proves (P2).

For a real species-velocity function z, the two equilibrium gain terms are \(Q^+(1,z)\) and \(Q^+(z,1)\). Their pairings with z use (P1) with \(g=z_s\) and \(f=z_t\) at \(Y'\) or \(f=z_s\) at \(X'\), respectively. Integrate (P2) with the symmetric w and use \(d(s)\le W_2\). For each prescribed \(\epsilon_1>0\), choose the pair tolerance \(\zeta\) small enough that their sum satisfies
\[
 \big|\langle Q^+(1,z)+Q^+(z,1),z\rangle_H\big|
 \le \epsilon_1\|z\|_{H_\gamma}^2+C_{\epsilon_1}\|z\|_H^2.
\tag{P10}
\]
Indeed the total coefficients of the weighted norm on integrating the two species fields are bounded by a fixed multiple of \(\zeta W_2\); the remaining terms analogously involve the unweighted norm. This is the required uniform relative-form-small estimate, not a claim of species-space compactness.

## P.2. Positive lower loss near equilibrium

For every pair in the compact mass interval,
\[
 \mu^{-\gamma/2}\int |bX-aY|^\gamma G(dY)
                  \ge c\langle X\rangle^\gamma
\tag{P11}
\]
uniformly in X. For large |X|, restrict to the event \(|Y|\le1\) of fixed positive Gaussian probability; then the difference has size at least a fixed multiple of |X| since b is bounded below and a≤1. On a fixed bounded X region, choose a fixed sufficiently large shell for Y so that \(a|Y|-b|X|\) is bounded below by a positive constant, using a bounded below; its probability is also fixed and positive. The compact mass-factor lower bound now gives (P11). The angular total \(c_{s,t}\) is at least \(\kappa\) on active pairs by (2); the total degree satisfies \(d_*>0\). From the exact formula (5) for the equilibrium loss,
\[
 L(1)_s(X)\ge \nu_*\,\langle X\rangle^\gamma
\tag{P12}
\]
with \(\nu_*>0\) uniform. The perturbation bound in the main manuscript (14), with the spatial sup embedding, implies for \(\|h\|_{\cal X}\) sufficiently small
\[
 L(1+h)_s(x,X)\ge(\nu_*/2)\langle X\rangle^\gamma
 \qquad\text{a.e.}
\tag{P13}
\]
This uses only an absolute bound on \(L(h)\) and does not presuppose \(1+h\ge0\).

## P.3. Energy solution positivity without bounded loss

Let \(f=1+h\) be a solution in the energy class of the main manuscript with nonnegative initial density and with \(\sup_{[0,T]}\|h(t)\|_{\cal X}\) sufficiently small for (P13) and the absorption below. This smallness follows for the constructed local solution from its bound (26) and is uniform on the global windows. We prove its full density is nonnegative; it is not enough that the Hilbert perturbation norm is small.

Use the interaction picture and the negative part in the unweighted spatial \(L^2_xH\) Hilbert space, with Gelfand triple \(L^2_xH_\gamma\subset L^2_xH\subset L^2_xH_{-\gamma}\). The exact free-transport mild identity (27) in the main manuscript implies
\[
 g(t)=U(-t)f(t),\qquad
 g'(t)=U(-t)Q(f(t),f(t))
             \ \in L^2([0,T];L^2_xH_{-\gamma}).
\tag{P14}
\]
Indeed multiplication by the unitary group \(U(-t)\) converts (27) into the direct time integral identity in the dual. The forcing is in the indicated L² space by the trilinear estimate and boundedness of \(\|f\|_{\cal X}\) on the interval. Also \(g\in C([0,T];L^2_xH)\cap L^2([0,T];L^2_xH_\gamma)\), because U preserves the weighted norms. This construction deliberately avoids pairing unbounded spatial transport against a negative part directly.

For a real function \(u\) write \(u_-=\max(-u,0)\). The negative-part map is Lipschitz in each weighted L² function norm, in particular in \(L^2_xH_\gamma\). The chain rule in the above Gelfand triple gives
\[
 \tfrac12\frac{d}{dt}\|g_-(t)\|_{L^2_xH}^2
                 =-\langle g'(t),g_-(t)\rangle ,
\tag{P15}
\]
with an absolutely continuous representative. For clarity this can be justified directly: on interior time subintervals mollify the path g in t, yielding smooth form-space paths which converge strongly in \(L^2_tL^2_xH_\gamma\), with derivative converging strongly in \(L^2_tL^2_xH_{-\gamma}\). In the middle unweighted real Hilbert space the function \(u\mapsto \frac12\|u_-\|^2\) is \(C^1\) with derivative \(-u_-\), by the scalar function \(\frac12(\max(-u,0))^2\) and its Lipschitz derivative. Thus the ordinary chain rule holds for the mollified paths and its derivative is precisely the same weighted-dual pairing. Negative parts converge in the weighted form space by the norm Lipschitz property; the pairings converge in time L¹ by the two L² convergences. The function values converge in time L¹ by the middle-space convergence, so the derivative identity passes in distributions. The pairing is integrable over the whole finite interval, and continuity in the middle norm identifies its absolutely continuous representative and initial endpoint. This proves (P15) without velocity or spatial derivatives of \(g_-\).

The free transport is spatial translation at fixed species and velocity, preserves positivity, commutes with pointwise negative part, and preserves the weighted dual pairing. Hence \(g_-(t)=U(-t)f_-(t)\). Write \(z=f_-\). Equations (P14)–(P15) become
\[
 \tfrac12\frac{d}{dt}\|z(t)\|_{L^2_xH}^2
   =-\langle Q(f,f),z\rangle_{L^2_x(H_{-\gamma},H_\gamma)}
       \quad\text{a.e.}
\tag{P16}
\]

Expand \(f=f_+-z\). The gain is a positive bilinear map, as justified by the integral estimates in the main manuscript, so the terms \(Q^+(f_+,f_+)\) and \(Q^+(z,z)\) paired with nonnegative z are nonnegative. Their contribution to the right side of (P16) is nonpositive. The only possibly positive gain contribution is bounded by the pairing of \(Q^+(f_+,z)+Q^+(z,f_+)\) with z. Meanwhile the loss term is exactly
\(\langle f L(f),z\rangle=-\int L(f)z^2\)
because on the support of z, f=−z. Under (P13) this is at most
\(-(\nu_*/2)\|z\|_{L^2_xH_\gamma}^2\).
All these pairings are meaningful as dual integrals: for the losses use (14) of the main manuscript and weighted Cauchy–Schwarz, for gain use its absolute trilinear estimate, and z belongs to the weighted form space since \(f\) does.

Write \(f_+=1+k_0\), \(k_0=h+z\). Since \(z=(1+h)_-\le |h|\) pointwise, for each x and a.e. time
\[
 \|k_0(x)\|_H\le2\|h(x)\|_H,\qquad
 \|k_0(x)\|_{H_\gamma}\le2\|h(x)\|_{H_\gamma}.
\tag{P17}
\]
There are now two linear gain terms \(Q^+(1,z)+Q^+(z,1)\) and two remaining mixed gain terms \(Q^+(k_0,z)+Q^+(z,k_0)\). For the linear terms, integrate (P10) in x with a tolerance \(\epsilon_1>0\) chosen sufficiently small compared with \(\nu_*\). Their upper pairing bound is thus
\(\epsilon_1\|z\|_{L^2_xH_\gamma}^2+C_{\epsilon_1}\|z\|_{L^2_xH}^2\).
For the remaining terms, (16) of the main manuscript in each spatial fiber bounds the absolute pairings together by
\[
 C\left(\|k_0(x)\|_H\,\|z(x)\|_{H_\gamma}^2
       +\|k_0(x)\|_{H_\gamma}\|z(x)\|_H\|z(x)\|_{H_\gamma}\right).
\tag{P18}
\]
The first is a small uniform coefficient times the weighted z norm squared, by (P17), spatial Sobolev embedding and smallness of \(\sup_t\|h(t)\|_{\cal X}\). For the second term apply Young with sufficiently small tolerance, leaving
\[
 \epsilon_2\|z(x)\|_{H_\gamma}^2
     +C_{\epsilon_2}\|k_0(x)\|_{H_\gamma}^2 \|z(x)\|_H^2 .
\]
By (P17) and the weighted spatial Sobolev embedding \(r>3/2\),
\(\operatorname{esssup}_x\|k_0(x)\|_{H_\gamma}^2
 \le C\|h(t)\|_{\cal Y}^2\) a.e. in time, an integrable coefficient. Choose the tolerances and small \({\cal X}\) bound so that all indicated weighted z-square terms are absorbed by the negative loss bound above. Equations (P16)–(P18) then give
\[
 \frac{d}{dt}\|z(t)\|_{L^2_xH}^2
    \le C\big(1+\|h(t)\|_{\cal Y}^2\big)
                             \|z(t)\|_{L^2_xH}^2 .
\tag{P19}
\]
The coefficient is integrable on every finite energy interval. Since \(z(0)=0\) for nonnegative initial f, Gronwall gives z=0 for all t using continuity in \(L^2\). Hence the local and global full relative densities f are nonnegative, as are their physical densities \(M_s f_s\).

The positivity argument used the actual hard speed law; it did not cap the hard loss or claim that a constant-shift Picard contraction works for it. The angular endpoint and Gaussian-partner decomposition in (P2) is needed to overcome the unbounded equilibrium gain when testing the negative part. The proof is uniform over the full compact mass interval and the species network because the pair estimates are uniform and the species row and minimal-degree assumptions supply (P10),(P12). No velocity or spatial pointwise regularity of f beyond its energy membership was required.

