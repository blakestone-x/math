# The global endpoint twist for proper fixed-area minor circular arcs

**Theorem.** Let \(K\) have a \(C^2\) convex wall, parametrized counterclockwise by arclength \(X(u)\), and fix an area \(a\). Take ordered endpoints \(P=X(u),Q=X(v)\) in a lift, orient the chord \(P\) to \(Q\), and use the wall interval \(u\) to \(v\) as the occupied wall side. On any open endpoint set for which the area-\(a\) minor circular arc is a proper transverse crosscut, let \(\ell(u,v)\) denote its length. Write \(d=|Q-P|\), \(\beta=\arg(Q-P)\), and \(\alpha_P,\alpha_Q\) for the wall tangent angles relative to \(\beta\). The arc has signed half-turn \(z\in(-\pi/2,\pi/2)\), with endpoint free tangent angles \(\beta+z,\beta-z\). Then
\[
 \ell_{uv}=-\frac{z-\sin z\cos z}{d(\sin z-z\cos z)}
       \sin(z-\alpha_P)\sin(z+\alpha_Q)<0.
\]
At zero half-turn the prefactor has limit \(2/d\). This is a global two-point differential identity on the proper-arc domain: no condition of orthogonality, stationarity, or minimality is imposed.

**Consequence (global across a proper rectangle).** Suppose \(u_1<u_2<v_1<v_2\) and both \((u_1,v_2)\), \((u_2,v_1)\) are minimizing caps of area \(a\). There must be a failure of existence, minor-arc range, or proper transverse containment somewhere in their closed endpoint rectangle. Indeed an entirely proper rectangle would give
\[
 \ell(u_1,v_1)+\ell(u_2,v_2)
 <\ell(u_1,v_2)+\ell(u_2,v_1)=2I_K(a)
\]
by integrating the exact negative mixed derivative, while both left terms are admissible. This is a no-nesting result under a checkable rectangle condition, not a claim of global properness for arbitrary endpoints.

## Proof

For \(B\) the wall-chord Green area the fixed area condition is \(a=B+S(d,z)\), with
\[
 S(d,z)=\frac{d^2(z-\sin z\cos z)}{4\sin^2 z},\quad
 S_z=\frac{d^2(\sin z-z\cos z)}{2\sin^3 z}>0,\quad
 S_d=\frac{d(z-\sin z\cos z)}{2\sin^2 z}.
\]
The value at zero and all needed derivatives are obtained by continuous expansion; \(S_z(d,0)=d^2/6\). The implicit function theorem gives the smooth arc parameter on the fixed-area domain. Orthogonal endpoint angles are not used in these formulas.

Fixed-wall area-preserving first variation gives \(\ell_u=-\cos(z-\alpha_P)\). To see the endpoint sign directly, differentiate free arc length under the arclength endpoint variation at \(P\): the boundary term is \(-\tau_P\cdot T_P\), and the interior term is constant curvature times the area variation; closure along the fixed wall contributes no normal flux or uncancelled endpoint area term. Then
\[
 \ell_{uv}=\sin(z-\alpha_P)(\beta_v+z_v),\quad
 \beta_v=\frac{\sin\alpha_Q}{d},\quad
 d_v=\cos\alpha_Q,\quad B_v=\frac d2\sin\alpha_Q.
\]
Implicit differentiation yields
\[
 \beta_v+z_v
 =\frac{\sin\alpha_Q}{d}
 -\frac{d\sin\alpha_Q/2+S_d\cos\alpha_Q}{S_z}
 =-\frac{z-\sin z\cos z}{d(\sin z-z\cos z)}
       \sin(z+\alpha_Q).
\]
In the final equality use \(\sin z-z\cos z-\sin^3z=-\cos z(z-\sin z\cos z)\). Both numerator and denominator scalar odd expressions are positive for \(0<z<\pi/2\) and negative for \(-\pi/2<z<0\); the quotient is positive and approaches \(2\) at zero before division by \(d\). Proper entry at \(P\) and exit at \(Q\) put the two displayed sine factors strictly above zero, since the convex body lies to the left of its counterclockwise wall. This proves strict twist.

## A geometric certificate removing the existence and endpoint-angle issues

For the nested minimizing pair above, assume the outer wall interval has total normal turn at most \(\pi/2\), the arcs are strictly curved minor caps, and \(K\) contains the tangent-triangle apex for each intermediate endpoint pair. The last condition is a geometric test specified below, not automatic. The area-\(a\) formal arc exists throughout the rectangle, with \(0<z<\pi/2\) and strictly proper endpoint angles. Indeed convexity and the normal turn bound imply \(-\pi/2\le\alpha_P\le0\) and \(0\le\alpha_Q\le\pi/2\) by viewing the chord as the integral of wall tangent vectors. On passage outward from the innermost interval to any intermediate one, \(B\) and \(d\) are nondecreasing: \(B_v=d\sin\alpha_Q/2\), \(B_u=d\sin\alpha_P/2\), \(d_v=\cos\alpha_Q\), \(d_u=-\cos\alpha_P\). For all intervals \(B\le B_{\rm outer}<a\), and \(B+\pi d^2/8\ge B_{\rm inner}+\pi d_{\rm inner}^2/8>a\). Thus the arc parameter is strictly inside its positive minor range. These angles plus the minor bound give the strict sine inequalities everywhere. In addition, \(z\le z_{\rm inner}\), since \(B\) and \(d\) are nondecreasing outward and \(S(d,z)\) is increasing in both arguments when \(z>0\).

The apex is
\[
 W_*(u,v)=\tfrac12(P+Q)+\tfrac d2\tan z\,J(Q-P)/d,
\]
where \(J\) rotates by \(+\pi/2\). The circular graph over chord coordinates is strictly between its chord and its endpoint tangent triangle, except at endpoints. If \(W_*\in K\), the triangle lies in \(K\) by convexity, and the arc interior lies strictly in the body interior (the triangle is nondegenerate). Consequently the proper-rectangle obstruction applies under the apex test. Cruder sufficient test: for every pair, the closed ball about its midpoint of radius \(d_{\rm outer}\tan(z_{\rm inner})/2\) lies in \(K\).

**Unresolved mechanism.** Proper entry/exit alone does not assert global containment; an intermediate circular arc can in principle encounter the opposite wall away from its endpoints. Proving that no such opposite-wall encounter occurs for the rectangle of two putative nested minimizers, or excluding such encounters at the relevant low length sublevel, would promote this calculation to global nonnesting and is not established here.

**Relation to prior source.** This extends the mixed entry of the exact orthogonal endpoint Hessian of [3694](https://github.com/blakestone-x/math/blob/1a4da515e5547dc3f986d6093dc8bbcfb4c8015d/Square-Partitions/fence-endpoint-hessian-rolling-radius-3694/theorem.md), recovered by substituting both sines equal to one. Classical area/length formulas are not claimed new. Formal prior context [Wang–Wang](https://arxiv.org/abs/2104.04954) and [Esposito et al.](https://arxiv.org/abs/1011.6248). No claim of unconditional global successor existence.

## Rolling disks give a nonnesting regime without an added apex hypothesis

**Lemma.** Suppose \(K\) has an inward tangent disk of radius \(r>0\) at every wall point. Let a formal positive minor circular arc have endpoints \(P,Q\), with wall normal turn at most \(\pi/2\) along the occupied counterclockwise wall interval. If its chord length \(d<2r\) and its arc length \(\ell<4r\), it is a proper interior crosscut.

For any arc point \(U\) different from the endpoints, choose a nearest point \(W\) on the compact occupied wall interval. If \(W\) is an interior point of the interval, then \(U-W\) is perpendicular to its tangent. It points inward: the wall interval is on or below the chord, \(U\) is strictly above it, and all outward normals of the interval have nonpositive projection on the chord's left normal because the tangent angles differ from the chord by at most \(\pi/2\). Also \(|U-W|\le\min(|U-P|,|U-Q|)\le\ell/2<2r\), so \(U\) is strictly inside the tangent disk at \(W\).

If \(W=P\), put \(\delta=\arg(U-P)-\theta_P\) in the lift determined by the positive minor arc, and \(\delta_*=\beta+z-\theta_P=z-\alpha_P\). Then the arc formula gives \(\delta_*-\delta\in(0,z)\) and \( |U-P|=2\rho\sin(\delta_*-\delta)\), where \(\rho=d/(2\sin z)\). One-sided nearest-point stationarity yields \((U-P)\cdot T_P\le0\). Thus \(\pi/2\le\delta<\delta_*<\pi\), and
\[
 \frac{|U-P|}{2\sin\delta}
 =\rho[\sin\delta_*\cot\delta-\cos\delta_*]
 \le-\rho\cos\delta_*\le\rho\sin z=d/2<r.
\]
The last inequality uses \(-\alpha_P\le\pi/2\). The left side is exactly the least radius of an inward tangent disk at \(P\) containing \(U\), by expanding the squared distance to its center \(P+rJ T_P\). It follows \(U\in\operatorname{int}K\). At \(Q\) use the reflected/reversed argument. The positive sines at both endpoints were already guaranteed by the normal turn and minor-angle bounds, so the arc is a proper transverse crosscut, as asserted.

**Corollary.** A convex local fence extremizer with the rolling radius \(r=L/3\) of 3694 cannot have two nested minimizing (positive minor) caps if the outer chord length is less than \(2L/3\). For such an outer cap, \(d/L=\sin z/z<2/3\) implies \(z>\pi/4\); hence its normal turn is less than \(\pi/2\). The formal arc throughout the nested rectangle therefore exists and is endpoint-transverse as proved above. The mixed derivative formula depends only on this local geometric endpoint first variation and the area formula; it still holds for the *formal* length even if a formal arc might fail containment elsewhere. For explicit justification of its use, regard the wall-plus-arc loop as a formal **signed** area curve, use its exact differentiable Green formula \(B+S\), and derive the same first variation algebraically: 
\[
 \ell_u=\ell_d(-\cos\alpha_P)+\frac{\ell_z}{S_z}(- B_u - S_d(-\cos\alpha_P))
       =-\cos(z-\alpha_P),
\]
where \(\ell_d=z/\sin z\), \(\ell_z/S_z=2\sin z/d\), \(B_u=d\sin\alpha_P/2\). This requires no containment. Integrating strict twist forces at least one uncrossed corner to have formal length \(<L\). Its chord is at most the outer chord by normal angle monotonicity, so the lemma (with \(r=L/3\)) makes that shorter arc a genuine competitor, contradiction.

Numerically the threshold \(d/L<2/3\) is a normal turn less than about \(0.1500\) radians (\(8.60^\circ\)); the exact statement is the unique \(z_0\in(0,\pi/2)\) with \(\sin z_0/z_0=2/3\) and normal turn less than \(\pi-2z_0\). More generally the same conclusion holds with any stronger verified global rolling radius \(r\) if the outer normal turn is at most \(\pi/2\), \(d_{\rm outer}<2r\), and \(L\le4r\). This is a rigorous global nonnesting regime but not a proof of global nonnesting or orientation coverage for arbitrary shares.

## Main refinement: no nested minimizing contacts with outer normal turn ≤ π/2

**Theorem.** For a \(C^2\) strictly convex local fence extremizer of the proper smaller-share problem with the \(L/3\) rolling disk theorem of 3694, two proper curved minimizing caps cannot have strictly nested occupied wall intervals if the outer cap has normal turn at most \(\pi/2\). Consequently, in this regime actual outgoing partners with distinct targets cannot be decreasing in consistently comparable forward lifts. This statement makes no additional claim for equal targets and does not supply missing outgoing contacts.

Proof: retain the same notation \(u_1<u_2<v_1<v_2\), outer minimizing corner \((u_1,v_2)\), inner minimizing corner \((u_2,v_1)\), and \(\tau\le\pi/2\) the outer normal turn. As above, every endpoint pair in the rectangle gives a formal positive minor arc with proper endpoint angles, whether or not fully inside \(K\). All formal lengths and first/mixed derivatives are valid on this rectangle by the signed Green area calculation. Strict twist forces at least one of the uncrossed corners to have formal length \(<L\).

At \((u_1,v_1)\), strict twist gives \(\ell_v(u_1,v_1)>\ell_v(u_2,v_1)=0\) (the latter is a minimizing orthogonal arc). Since \(\ell_v=\cos(z+\alpha_Q)\) and \(0<z+\alpha_Q<\pi\), the endpoint angle at \(Q\) is acute. Every chord to \(Q\) from a point on the free arc turns by no more than this angle from the tangent direction pointing back along the wall, so \(Q\) cannot be the nearest point of the occupied wall interval (the one-sided minimization derivative would have the wrong sign). The potentially backward-facing endpoint is only \(P=X(u_1)\), shared with the outer minimizing pair. Along the fixed-\(u_1\) family \(\beta_v=\sin\alpha_Q/d\ge0\), hence \(-\alpha_P=\beta(u_1,v_1)-\theta_P\le\beta(u_1,v_2)-\theta_P=\tau/2\) by outer orthogonality. At \((u_2,v_2)\) the same argument reverses: \(\ell_u(u_2,v_2)<\ell_u(u_2,v_1)=0\) gives acute entry at \(P\), while the outer endpoint \(Q=X(v_2)\) satisfies \(\alpha_Q\le\tau/2\) by \(\beta_u=-\sin\alpha_P/d\ge0\).

Now choose the strictly shorter corner. For a nearest interior wall point, its distance is at most \(\ell/2 < L/2 <2r\), with the inward normal conclusion as in the lemma. For a nearest endpoint, only the potentially backward outer one is possible. Its angle bound improves the disk estimate to
\[
 \frac{|U-P|}{2\sin\delta}
 \le \rho[-\cos(z+\tau/2)]_+
 \le \frac d2\sin(\tau/2)
 \le\frac{d_{\rm outer}}2\sin(\tau/2)
 \le\frac L\pi < \frac L3=r .
\]
Indeed \(-\cos(z+\tau/2)/\sin z=\sin(\tau/2)-\cot z\cos(\tau/2)\le\sin(\tau/2)\); the outer chord ratio is \(\sin z_{\rm outer}/z_{\rm outer}\le 2\sqrt2/\pi\) since \(z_{\rm outer}=(\pi-\tau)/2\ge\pi/4\). This keeps every free arc point inside its appropriate tangent disk, making the shorter corner an admissible proper competitor, contradiction. The angular threshold \(\tau\le\pi/2\) supersedes the more restrictive chord threshold in the first corollary above. Curved caps of a fixed contact pair are only required to be minimizing; the local extremizer input is the rolling disk radius. No claim for outer turns \(>\pi/2\) or full successor existence.
