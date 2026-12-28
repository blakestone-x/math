# Cleaner strengthened Hatcher counterexample: affine warp, all dimensions and every closed connected fiber, plus global hot-spot criterion

Internally audited counterexample: two independent cold mathematical reviews passed; direct priority gates found no matching result, historical priority provisional. This is a substantially simpler strengthened replacement of exact8339B companion (smooth-step counterexample). Source current Hatcher arXiv:2508.18054v2 January7 2026 https://arxiv.org/html/2508.18054, Introduction lines63–64 and Example4.3, conjectures no hot spots in the radial/angular tied second-eigenvalue case for monotone nonconstant warp. The proof below gives a strict global counterexample for even an affine increasing warp and any fixed closed connected positive-dimensional fiber after constant metric rescaling. No Euclidean domain claim.

## Theorem

Let (M,h) be any smooth closed connected Riemannian manifold of dimension m≥1, with first positive Laplace eigenvalue ν_M>0. There exist constants c_ε>0, depending smoothly on small ε>0, so that

([0,1]×M, dr²+(1+εr)² c_ε² h)

has a second Neumann eigenfunction all of whose global maxima are in its interior. This holds for all sufficiently small ε>0. Thus the source conjecture removing simplicity is false for all these fibers and in all total dimensions m+1≥2, arbitrarily close to the product metric with the appropriately tuned fiber scale. For a circle it is locally flat (Gaussian curvature −f''/f=0), but globally a cone-annular quotient, not an assertion about planar Euclidean domains.

## Proof

Choose f=1+εr and tune the scaled fiber first positive eigenvalue ν=ν_M/c². Separation of variables gives scalar Neumann operators

L_{ε,η}w=−f^{-m}(f^m w')'+η f^{-2}w,

where η runs over the scaled fiber spectrum. Let λ_rad(ε) be the first positive eigenvalue in η=0, with a_ε(0)=1, and λ_ang(ε,ν) the ground eigenvalue for η=ν, with b(0)=1. At ε=0, λ_rad=π², a_0=cosπr, λ_ang=ν, b=1. Both are simple scalar Sturm eigenvalues; shooting ODE parameter dependence gives analytic eigenvalues and normalized eigenfunctions in C² locally. More explicitly, solve w(0)=1,w'(0)=0; the equation w'(1;λ,ε,η)=0 has simple λ root, since differentiating the ODE and integrating the Sturm identity gives a nonzero multiple of ∫f^m w². This yields the usual analytic implicit function argument independent of operator-domain conventions.

Since ∂_ν λ_ang(0,π²)=1, choose analytic ν_ε near π² with λ_ang(ε,ν_ε)=λ_rad(ε)=λ_ε, and set c_ε=sqrt(ν_M/ν_ε). The actual second Neumann eigenvalue of the product is exactly λ_ε: all other radial positive levels exceed λ_rad; all higher positive fiber eigenvalues η>ν have ground energy strictly larger than λ_ang by the positive multiplication (η−ν)f^{-2}; higher scalar excitations in any angular sector exceed its ground. Any multiplicity of ν is harmless, each angular factor is the same positive b_ε. Choose a first positive fiber eigenfunction ψ normalized max_M ψ=1 (its integral is zero, so positive max exists).

Expand λ_ε=π²+εℓ+O(ε²), ν_ε=π²+ε n_1+O(ε²), b_ε=1+ε B+O(ε²) in C², with B(0)=B'(0)=B'(1)=0. From

−b''−m(f'/f)b'+ν_ε f^{-2}b=λ_ε b

at first order, the term involving m vanishes because the unperturbed b is constant. Hence B''=n_1−ℓ−2π²r. Integrating and using Neumann endpoints gives n_1−ℓ=π². Thus exactly

B(r)=π²(r²/2−r³/3).

In particular B(0)=0, B(1)=π²/6 and B(1/4)=5π²/192.

The genuine second eigenfunction

u_ε(r,x)=a_ε(r)+[12/(π² ε)] b_ε(r) ψ(x)

has radial maximum envelope U_ε(r)=a_ε(r)+[12/(π² ε)] b_ε(r), since b_ε>0 and max ψ=1. Subtract the same constant 12/(π² ε) from envelope values for comparison only. Uniformly,

U_ε(r)−12/(π² ε)→F(r)=cosπr+6r²−4r³.

Now F(0)=F(1)=1, but F(1/4)=√2/2+5/16>1, because √2/2>11/16 (square both positive numbers: 1/2>121/256). Therefore for every sufficiently small ε>0, U_ε(1/4)>max(U_ε(0),U_ε(1)). Every boundary point's eigenfunction value is at most its corresponding envelope, and the envelope at 1/4 is achieved by a fiber maximum. Thus all global maxima of u_ε lie strictly inside 0<r<1. Changing sign produces an eigenfunction with all global minima interior. This proves the negative answer with a strict endpoint gap, not simply an interior stationary point.

## Exact mixed-tie global criterion for arbitrary nonconstant weakly increasing warp

For completeness this also identifies the scalar geometry behind the counterexample. In the source mixed radial/angular tie let a be radial second eigenfunction oriented strictly decreasing, and b>0 angular ground factor strictly increasing; these monotonicity conclusions are already proved by Hatcher Lemmas in §3, also follow immediately for a from Sturm and for b from the ODE with nonincreasing potential. Choose any positive radial coefficient and divide by it, so all mixed eigenfunctions are u=a(r)+b(r)ψ(x), with ψ in the first positive fiber eigenspace, allowing arbitrary scaling. For ψ nonzero let c=max ψ>0, d=min ψ<0. The upper radial envelope is a+c b and lower envelope a+d b. The latter has strictly negative derivative everywhere inside, hence every global minimum is at r=1; changing the sign of the radial coefficient exchanges max/min. At an interior local minimum, necessarily ψ is a local minimum on the fiber and ψ≤0 by its eigenfunction equation Δψ=−νψ, which also makes ∂_r u=a'+b'ψ<0. Thus only the maximum side can fail when radial coefficient is oriented positive.

Write A(b(r))=a(r), a continuous strictly decreasing function on [b(0),b(1)]. Since all positive c are realized by scaling one fiber eigenfunction with positive maximum, existence of an interior global maximum for some mixture is equivalent to existence of c>0 for which A(z)+cz has a maximum at some interior z. More explicitly:
- If A(z)<L(z) for every interior z, where L is the affine chord between the two endpoint values of A, then every linear objective A(z)+cz has its maxima only at endpoints (the strict chord inequality is preserved under adding cz). Thus all mixtures have global maxima/minima only on the boundary.
- If A(z)≥L(z) at some interior z, take c=−(a(1)−a(0))/(b(1)−b(0))>0, the negative chord slope. The endpoints' values of A+cz are equal. If any strict excess occurs, all maxima interior; if only equality at one or more interior points and no excess, those points are global maxima tied with boundary. Hence the exact all-mixtures strict-boundary hot-spots criterion is the strict chord inequality stated above. The weaker condition that every mixture attains a maximum *somewhere* on the boundary corresponds to non-strict A≤L.

Pure radial and pure angular eigenfunctions separately satisfy the source strict boundary result and do not obstruct the criterion. This is a global criterion only; no general necessary/sufficient classification of *all* local extrema is claimed here. Our affine near-product example violates the chord inequality explicitly through the limiting envelope F.

## Source and priority

Original paper current v2 retains its explicit conjecture and already constructs mixed interior critical points, but could not decide whether extrema. We credit this mixed-mode idea, scalar Sturm theory/IFT, and prior general hot-spots counterexamples; our sign computation resolves the precise missing global-extremum issue. The earlier exact8339B candidate used a smooth approximated step, superseded by this simpler affine construction for all fibers/dimensions. Current original source and author page verified; conventional source-ID/title/mixed tie searches gave no matching counterexample, repo exact2508.18054 zero. Direct live WRS/Diderot source-ID/warped-product/hot-spots searches and current author page found no same result. No claim about simple second eigenvalues, general Euclidean planar hot-spots conjecture, or physical devices.
