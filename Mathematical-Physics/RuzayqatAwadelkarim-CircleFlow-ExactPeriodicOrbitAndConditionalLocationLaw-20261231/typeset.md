# Exact limiting periodic-orbit law and joint conditional fixed locations for smooth elliptic circle flows

Blake Stone — 31 December 2026

## Abstract

We sharpen the long-time fixed-map count law for a smooth uniformly elliptic stochastic flow on the circle. In the nonrotation case let \(m\) denote the order of the common finite translation-symmetry group in the constant-Itô-drift coordinate. The minimal symmetry quotient of the time-\(T\) map has exactly one attracting and one repelling fixed point with probability tending to one. We prove that the common lift displacement residue of its fixed points tends to a uniform variable in \(\mathbb{Z}/m\mathbb{Z}\), independently of their joint limiting locations. Consequently for each divisor \(d\mid m\), with limiting probability \(\varphi(d)/m\) the full circle time map has exactly \(2m/d\) periodic orbits, all of least period \(d\), half attracting and half repelling. The full conditional fixed-set distribution is thereby identified as well. This concerns ordinary periodic orbits of the sampled long diffeomorphism, not random invariant periodic cycles in a driving-noise skew product.

## 1. Setting and precise statement

Use the assumptions and notation of the companion *The exact long-time fixed-point count law for smooth elliptic stochastic flows on the circle* [Companion, C]: a smooth time-homogeneous Stratonovich SDE on a circle with uniformly positive one-point diffusion coefficient. Work in the normalized coordinate \(y=h(x)\in\mathbb{R}/\mathbb{Z}\) constructed there, where the transformed Itô equation has constant drift \(c\) and smooth periodic noise vector \(s(y)\). The real lift \(F_T\) is increasing and satisfies \(F_T(y+1)=F_T(y)+1\). In this note assume \(s\) is nonconstant. Its common rotation-period group is finite cyclic of order \(m\ge1\). Put \(l=1/m\), so that \(F_T(y+l)=F_T(y)+l\). Let \(\pi_1,\pi_l\) be the invariant point-diffusion probability measures on the full circle and on the minimal quotient \(\mathbb{T}_l=\mathbb{R}/l\mathbb{Z}\), respectively. Write \(u_l\) for uniform length probability on the quotient.

Let \(E_T\) be the event that the quotient time map has exactly two fixed points. By [C] their derivatives are almost surely not one at every deterministic \(T>0\), \(P(E_T)\to1\), and on \(E_T\) there is one attracting point \(S_T\) and one repelling point \(U_T\). Also [C] shows that \(F_T(y)-y=k_T l\) at every quotient fixed point, for a single integer \(k_T\) independent of representative of the point. Define \(K_T=k_T\bmod m\) on \(E_T\), and choose any conventions for \((K_T,S_T,U_T)\) on its complement.

**Theorem.** As \(T\to\infty\),
\[
 (K_T,S_T,U_T)\Longrightarrow
 \operatorname{Unif}(\mathbb{Z}/m\mathbb{Z})\otimes\pi_l\otimes u_l .
 \tag{1}
\]
In particular the original-map fixed-count law \(0,2m\) of [C] is asymptotically independent of the quotient fixed locations. On the event \(E_T\) put \(D_T=m/\gcd(m,k_T)\), using \(\gcd(m,0)=m\). The original map has exactly \(2m/D_T\) distinct periodic orbits, with \(m/D_T\) attracting and \(m/D_T\) repelling, all of least period \(D_T\). It has no other periodic points. Thus for every \(d\mid m\),
\[
 P\{\text{exactly }2m/d\text{ periodic orbits, all of least period }d,
               \text{ half attracting and half repelling}\}
 \longrightarrow \frac{\varphi(d)}m .
 \tag{2}
\]
The limit in (1) also describes the conditional quotient fixed locations given any one of these periodic-orbit configurations of nonzero limiting probability. On the original circle, the sets of attracting and repelling periodic points are precisely the full \(m\)-fold preimages of \(S_T,U_T\), respectively, on \(E_T\). Their joint conditional limiting distribution is the lift of the independent product \(\pi_l\otimes u_l\). For \(d=1\) this is the conditional joint distribution of the full attracting and repelling **fixed-point sets**, given the original map has \(2m\) fixed points. The fixed-set law is stated in the normalized coordinate; the inverse \(h^{-1}\) gives it in the original coordinate.

In the constant-noise rotation case, separately, the increment at each deterministic time is nondegenerate Gaussian modulo one, so it is irrational modulo one almost surely. Thus there are no periodic points of any integer period almost surely at each deterministic \(T>0\).

## 2. Two-half construction and branch identification

We use only the following facts already proved in [C]. For two deterministic initial points \(x,y\) on the minimal quotient, their distance under the same flow tends to zero in probability. On the real lift the length of an oriented arc under the flow is a bounded martingale, because the two endpoint Itô drifts cancel. The transition density at times tending to infinity converges uniformly to the invariant density on either the quotient or full circle (smooth compact uniformly elliptic point diffusion).

Split the map at \(T/2\) as \(F_T=g_T\circ f_T\) with independent lift increments. Fix a grid of \(n\ge3\) equally spaced points \(x_i=il/n\), \(0\le i<n\), and extend it periodically to the lift by \(x_n=l\). Write \(I_i=[x_i,x_{i+1}]\) for input cells on the quotient. Let \(i_T\) select the largest image arc \(f_T(I_i)\) (resolve ties deterministically). By pairwise synchronization, as recorded and proved in [C, §§5–6], its length tends to \(l\) in probability. The other image arcs have total length tending to zero in expectation. Thus
\[
 P(i_T=i)\to1/n\quad(0\le i<n),
 \tag{3}
\]
because each arc length has expectation \(l/n\), and their vector is within vanishing mean error of the one-hot length vector with largest entry \(l\). The arc \(C_T=f_T(\mathbb{T}_l\setminus \operatorname{int}I_{i_T})\) has length tending to zero in expectation. Put \(A_T=g_T(C_T)\). Conditional future arc-length martingale preservation gives \(E|A_T|=E|C_T|\to0\).

Let \(Y_T=F_T(0)\bmod1\) be the full-circle endpoint, and \(y_T=Y_T\bmod l\) its quotient representative in \([0,l)\). The endpoint is in \(A_T\) on the quotient. We will use the stronger full-circle conditional mixing fact
\[
 \sup_{f_T}\|\mathcal{L}(Y_T\mid f_T)-\pi_1\|_{\rm TV}
 \longrightarrow0 .
 \tag{4}
\]
Here the supremum simply means a uniform bound over its initial position \(f_T(0)\bmod1\); it follows by the uniform transition-kernel convergence of the independent second half. In particular the joint law of \((Y_T,i_T)\) differs in total variation by \(o(1)\) from \(\pi_1\otimes\mathcal{L}(i_T)\).

The invariant \(\pi_1\) is unchanged by translation by \(l\), since the point generator commutes with it and the invariant probability is unique. It is positive and smooth, and its quotient pushforward is \(\pi_l\). Write
\[
 B_T=\lfloor Y_T/l\rfloor\in\{0,\ldots,m-1\},
 \qquad Y_T=y_T+B_T l
 \tag{5}
\]
using the representative \(Y_T\in[0,1)\). Under the reference law \(\pi_1\), \(B_T\) is uniform and independent of \(y_T\) (the density on each period is the same, and endpoints have probability zero). By (4) and (3), for fixed \(n\), \((B_T,y_T,i_T)\) tends in total variation to the independent product of uniform \(\{0,\ldots,m-1\}\), \(\pi_l\), and uniform \(\{0,\ldots,n-1\}\). This statement uses total variation for the actual endpoint and finite grid index, not for the eventual continuous pair of fixed locations.

Fix \(0<\delta<l/(4n)\). Consider the event on which \(E_T\) holds, \(|A_T|<\delta\), \(y_T\) is farther than \(2\delta\) from every grid vertex on \(\mathbb{T}_l\), and the cell containing \(y_T\) is not \(I_{i_T}\). Denote it by \(G_{T,n,\delta}\). Compact ellipticity bounds the conditional density of \(y_T\) uniformly for \(T/2\ge1\), irrespective of the first half. Hence for a constant \(C_l<\infty\) independent of fixed \(n,\delta\),
\[
 \limsup_{T\to\infty}P(G_{T,n,\delta}^{\,c})
 \le C_l(l/n+4n\delta).
 \tag{6}
\]
Indeed the first two failures have probability tending to zero, the exceptional cell has length \(l/n\) conditional on \(f_T\), and the vertex neighborhoods have total length at most \(4n\delta\).

On the good event \(A_T\) lies inside one nonexceptional grid cell. As in [C, §§5–6], the full quotient map sends the closed complement of the exceptional input cell into \(A_T\). The nonexceptional cell has its two endpoint displacements pointing inward, so it contains a fixed point. Because it is a downward crossing of the displacement and the total number of simple fixed points is two, precisely one is in this cell, the attracting point \(S_T\), and the repeller \(U_T\) lies in the interior of \(I_{i_T}\). In particular, with \(c_i\) the midpoint of \(I_i\),
\[
 \operatorname{dist}(S_T,y_T)\le |A_T|,
 \qquad \operatorname{dist}(U_T,c_{i_T})\le l/n .
 \tag{7}
\]

We now recover the lift residue on the same event. If \(i=i_T\), use the real closed interval
\[
 J_i=[x_{i+1},x_i+l] .
\]
It represents precisely the complement of the open exceptional cell in the quotient. It contains the representative \(l\) of the grid point \(0\), including at an endpoint when \(i=0\) or \(i=n-1\). The real image \(F_T(J_i)\) has length \(|A_T|<\delta\): it is the image of this oriented arc under the two increasing real lifts. Let \(s\in[0,l)\) represent \(S_T\); the good event ensures \(s\) is outside the exceptional cell and away from all grid boundaries. Its unique representative \(s^*\in J_i\) is
\[
 s^*=s+\gamma_i(s)l,\qquad
 \gamma_i(s)=
 \begin{cases}
 1,&0<s<x_i,\\
 0,&x_{i+1}<s<l .
 \end{cases}
 \tag{8}
\]
Empty ranges for the endpoint grid cells cause no issue. Both \(s^*\) and \(l\) belong to \(J_i\), so
\[
 |F_T(l)-F_T(s^*)|\le |A_T|<\delta.
\]
Since \(F_T(l)=F_T(0)+l\) and \(F_T(s^*)=s^*+k_Tl\), this gives
\[
 |F_T(0)-[s+(\gamma_i(s)+k_T-1)l]|<\delta .
 \tag{9}
\]
Reducing modulo one, \(Y_T\) is within \(\delta\) of the point with quotient coordinate \(s\) and branch \(\gamma_i(s)+k_T-1\bmod m\). Because \(s\) is farther than \(\delta\) from 0 modulo \(l\), this comparison cannot cross a branch boundary. Thus
\[
 K_T=B_T+1-\gamma_{i_T}(y_T)\pmod m
 \quad\text{on } G_{T,n,\delta}.
 \tag{10}
\]
We used that \(s\) and \(y_T\) belong to the interior of the same nonexceptional grid cell, so their \(\gamma_i\) values coincide. This argument identifies the residue without assuming any conditional equidistribution of a full random flow given its quotient map.

## 3. Joint limit

Extend \(\gamma_i(z)\) arbitrarily to the exceptional cell and grid boundaries as a measurable \(\{0,1\}\)-valued function. For fixed \(n\) define
\[
 \widetilde K_T=B_T+1-\gamma_{i_T}(y_T)\pmod m .
\]
By (4), (3), and (5), the triple \((\widetilde K_T,y_T,c_{i_T})\) tends in total variation to
\[
 \operatorname{Unif}(\mathbb{Z}/m\mathbb{Z})
    \otimes\pi_l\otimes
        \left(\frac1n\sum_{i=0}^{n-1}\delta_{c_i}\right).
 \tag{11}
\]
Indeed adding any deterministic residue depending on \(y_T,i_T\) to an independent uniform branch preserves its conditional uniform law. Applying the corresponding measurable map to the total variation approximation proves (11), with no continuity requirement on \(\gamma_i\).

Take any bounded Lipschitz function on the product of the finite residue group and the two compact circles, giving the finite group the discrete metric. On the good event, (10)–(7) bound the difference of its values at \((K_T,S_T,U_T)\) and \((\widetilde K_T,y_T,c_{i_T})\) by its Lipschitz constant times \(|A_T|+l/n\). On the complement bound by twice its supremum norm. By (6), (11), and \(E|A_T|\to0\), first \(T\to\infty\) then \(\delta\downarrow0\) bound the limsup expectation difference to the law in (11) by a constant times \(1/n\). Finally \(n\to\infty\) gives the uniform length law in the last coordinate and proves (1). The arbitrary definitions off \(E_T\) do not affect the result because \(P(E_T^c)\to0\).

## 4. Periodic orbit count and conditional distributions

On \(E_T\), the quotient increasing circle map fixes its two points. An orientation-preserving circle homeomorphism that has a fixed point has no periodic point besides its fixed points: choose a lift with displacement zero at a fixed point, consider its restriction to the interval between consecutive lifts of that point, and note that a strictly increasing homeomorphism of an interval cannot have periodic points of period greater than one. More explicitly, if \(q(x)>x\), strict monotonicity makes \(q^j(x)\) strictly increasing in \(j\), and analogously if \(q(x)<x\); the preserved interval prevents additional winding. Thus every original-map periodic point on \(E_T\) must belong to the preimage of one of its two quotient fixed points.

For either fixed quotient point \(z\) choose a real representative. Its \(m\) distinct full-circle lifts are \(z+jl\bmod1\) for \(0\le j<m\). The original map acts on their indices by \(j\mapsto j+k_T\bmod m\), so they split into exactly \(\gcd(m,k_T)=m/D_T\) cycles of length \(D_T\). Here \(D_T=m/\gcd(m,k_T)\) is the least positive order of \(K_T\) in the cyclic group (including \(D_T=1\) for residue zero). The same residue acts on both fibers. By the period relation of the real lift, all derivatives along the attracting fiber equal \(F'_T(S_T)\), and all along the repelling fiber equal \(F'_T(U_T)\). Thus the multiplier of a full-map cycle of length \(D_T\) is the respective derivative to the power \(D_T\), and is strictly below one for attracting cycles and strictly above one for repelling cycles. This establishes the deterministic orbit classification on \(E_T\).

There are exactly \(\varphi(d)\) residues of order \(d\) in the cyclic group of order \(m\) (with \(\varphi(1)=1\)). Equation (1) and \(P(E_T^c)\to0\) therefore prove (2), since on \(E_T\) the configuration in (2) is equivalent to \(D_T=d\). The event difference off \(E_T\) has probability \(o(1)\), regardless of how many other periods may occur there. In particular, the probability that any nonlisted configuration occurs tends to zero; this is a probability statement, not a moment claim on the number of all periodic points.

For each \(d\mid m\) the limiting probability \(\varphi(d)/m\) is positive. By (1), restricting the residue to the finite set of order-\(d\) residues and dividing by that probability gives the same independent limiting quotient pair \(\pi_l\otimes u_l\). Conditioning instead on the original-map configuration in (2) changes the conditional test-function integrals by \(o(1)\), since the event difference has vanishing probability and the denominator converges to a positive constant. The map from a quotient point to its unordered \(m\)-element preimage in the original circle is continuous in the Hausdorff metric on compact sets (translate the equally spaced set by a small change in quotient coordinate). Hence the continuous mapping theorem gives the stated conditional full-fiber distributions, including the full fixed-set distribution for \(d=1\). Inverse coordinate change \(h^{-1}\), a continuous circle diffeomorphism, transports these statements to the initial physical circle.

## 5. Prior and scope

[C] Blake Stone, *The exact long-time fixed-point count law for smooth elliptic stochastic flows on the circle* (31 December 2026), companion research note. Its exact smooth elliptic assumptions, constant-Itô-drift coordinate, minimal symmetry quotient, Rice and long-time count analysis, and arc-grid geometry are direct prerequisites.

The classical Antonov-type synchronization / finite rotation factor / common isometry trichotomy is already established in the random-circle setting, e.g. Katrin Gelfert and Örjan Stenflo, *Random iterations of homeomorphisms on the circle*, arXiv:1710.00565v2, Corollary 1; Dominique Malicet, *Random walks on Homeo(S1)*, arXiv:1412.8618. These are direct conceptual antecedents. Related recent work Zixu Li and Simon Lloyd, *Periodicity and Rotation Number for Random Circle Homeomorphisms*, arXiv:2603.18617, concerns random periodic cycles under the stochastic base shift and rotation number, not the ordinary periodic orbit counts of a sampled long flow map. Hamza Ruzayqat and Elsiddig Awadelkarim, arXiv:2612.48303v1 (30 December 2026), provide the Rice theory used in [C]. The proposed exact extension here is the uniform lift residue independent of limiting locations, and its concrete cyclic-order probabilities and conditional set laws. We make no claim of novelty for the abstract synchronization trichotomy, classical rotation-number theory, or the order formula for a cyclic group; no multidimensional or nonelliptic extension is asserted.
