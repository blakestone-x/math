# Local variation of the Taylor radius for accumulating poles

26 December 2026. This note concerns Multiplier/variation.tex, radius.tex, picard.tex and transforms.tex. I derive an extension to transforms with infinitely many poles tending to zero. The argument allows finite hits of the accumulation point on a horizontal segment. It also gives a criterion for more general meromorphic transforms. I have not established local variation for every meromorphic Laplace transform or generating function.

## The statements

Assume the geometric offspring and input hypotheses of the manuscript, with an interior transition. Then \(R_g\) is constant on no interval of positive length in either of the following additional cases.

1. The input is exponential, \(d=0\), and \(Z\) takes values in \(c\mathbb N_{>0}\) for some \(c>0\). Its probability generating function \(P(z)=\mathbb E z^{Z/c}\) is meromorphic in the finite plane. Equivalently its Laplace transform has a single-valued meromorphic extension to the finite plane. In particular this covers geometric deductions in lattice units with an exponential input, including shifted geometric deductions and negative binomial examples. A nonconstant rational generating function with a nonzero finite pole gives infinitely many poles of \(\omega(s)=mP(e^{-c/s})\) tending to zero.
2. Either input family has a transform of the form \(\omega(s)=A(e^{-c/s})\), \(c>0\), where \(A\) is rational and finite at zero and infinity. For example for \(d>0\) one may take
   \[
        P(z)=\mathbb E z^{Z/d}=\frac{B-e}{e-1}\frac{e^z-1}{B-e^z},\qquad B>e=\exp(1).
   \]
   Indeed \(P(0)=0,\ P(1)=1\), and all its positive Taylor coefficients are strictly positive by the geometric expansion of \(1/(B-e^z)\). Its poles \(\log B+2\pi i k\) map to an infinite sequence tending to zero for \(\omega(s)=mP(1-d/s)\). The rational outer function is finite at both ends.

All local consequences in variation.tex and contacts.tex therefore carry over in these cases. In particular the normalized physical radius has distinct positive subsequential limits in every open phase arc. The estimate concerns variation on fixed intervals. It gives no lower bound uniform as the interval length tends to zero.

For the equivalence in case 1, the Laplace transform \(Q(w)\) is \(2\pi i/c\)-periodic on \(\Re w>0\). A meromorphic continuation is periodic by uniqueness, so descends under \(w\mapsto e^{-cw}\) to a single-valued meromorphic function on the punctured plane. The known generating function fills in zero.

## 1. Setup and a boundary observation

Suppose \(R_g=R\) on an open interval \(I\). As in variation.tex there is escape immediately below the segment \(I+iR\), while the entire segment is in \(\overline{\mathcal B}\). Work in a small disk meeting this segment in the interior. The uniform remote-past index, starting bounds and escape threshold are denoted by \(i_0,B_0,R_0\). A point with all steps through \(l\) regular and \(|u_l|\ge R_0\) would have a neighborhood of escape free of events. In particular \(|u_l|\) is bounded by \(R_0\) along the segment wherever defined up to this step and no previous event occurred. The estimate for \(s_l/u_l\) in picard.tex then bounds \(|s_l|\) by a single constant \(M_0\) independent of \(l\). A first zero of \(u_l\) traps nearby orbits. A first isolated pole hit gives strict escape on a punctured neighborhood. Both contradict the segment assumptions. The only first events still possible are hits of the accumulation point or essential singularity \(s=0\).

For each fixed finite \(l\), the possible exceptional parameters on a compact subsegment up to that index form a compact countable set. This uses finite-step deletion as in transforms.tex. In the lower half-disk, for each \(\zeta\in\Sigma\) and all fixed \(l\),
\[
       \big|\log |s_l-\zeta|\big|\le C_l y^{-P_0}
       \qquad(y=\text{distance to the line}).
\]
Apply the ratio argument in variation.tex to \(v_i=(s_{i+1}-\zeta)/(s_i-\zeta)\) and also \(1/v_i\), both of which omit zero and one, then sum logarithms from \(i_0\). In particular the exponent can be chosen independent of \(l\), and the normalized upper bound with \(1/l\) in variation.tex is uniform in \(l\ge1\).

## 2. Controlling the very first hit in case 1

If the pgf \(P\) has no poles the existing atomic theorem applies. Indeed an entire pgf gives all exponential moments and the lattice law has atoms. In the remaining case \(P\) has a first positive pole \(B>1\) at its finite Taylor radius by positivity of the coefficients. For an elementary justification, this radius exceeds one since a pole at one is impossible by the real limit, and a smaller radius contradicts the power series on the unit disk. If the function were analytic at a positive finite Taylor radius, Taylor expansion about a point just to its left, with all coefficients nonnegative, would give a convergent positive series beyond that radius by rearranging the two Taylor expansions. Thus the point is singular and is a pole by meromorphy. Set \(p_*=-c/\log B<0\). For all real \(s<p_*\), \(\omega(s)>m\), since \(1<e^{-c/s}<B\).

Suppose \(s_j(\theta_0)=0\) is a first event. Near \(\theta_0\), the functions \(s_j,u_{j-1}\) are regular and \(u_{j-1}(\theta_0)\ne0\). Every leading direction of \(s_j\) arising from a direction strictly below the line must avoid the open right half-plane. Otherwise at points with \(\Re s_j\ge c'|s_j|>0\), \(u_j\) is exponentially small in \(1/|s_j|\), as \(\inf Z>0\). On a disk around \(s_j\) of radius \(c'|s_j|/2\), \(|\omega|\le1/2\) for these small states. Summing subsequent increments gives a trap, impossible below the segment. Hence the zero is simple and the leading linear term maps the lower half-plane onto the left half-plane.

I next show \(s_{j+1}\) stays bounded as \(\theta\to\theta_0\) through the lower half-disk. On the punctured line \(s_j\ne0\) near this point. It cannot hit any isolated pole there, by the first-pole exclusion. Thus \(s_{j+1}=s_j+a u_j\) exists there and is bounded. No cluster point of these line values as \(\theta\to\theta_0\) belongs to \((-\infty,p_*]\). At such a limit \(q\), we have \(u_j\to q/a\). If \(q=p_*\) there would be arbitrarily large \(|u_{j+1}|\), or an actual first isolated pole. If \(q<p_*\), the limiting pair \((q,(q/a)\omega(q))\) escapes along the strictly negative axis. In either case nearby line points would escape, which is impossible.

On a sufficiently small lower half-disk define \(L=\log(s_{j+1}-p_*)\). Such a branch exists by omission of the pole. Its boundary values on the two punctured half-segments are bounded as complex numbers. Indeed the cluster exclusion and compactness keep the boundary image away from the slit, so on each half-segment this is the bounded principal branch plus one fixed integer multiple of \(2\pi i\). At any punctured line point the branch extends locally. By the bound in Section 1, \(|\Re L|\le C y^{-P_0}\). Interior harmonic gradient estimates on disks of radius \(y/2\), followed by integration vertically, imply \(|L|\le C' y^{-P_1}\) on a shorter lower half-disk for some finite \(P_1\).

Here is a short proof that \(L\) is bounded near the tip. Translate \(\theta_0\) to zero. For \(M\) strictly above the boundary bound extend \(\log^+(|L|/M)\) by zero above the line in the punctured disk. This is subharmonic there. The area mean on a disk of radius \(|z|/2\) gives \(O(1+\log(1/|z|))\), since the bound by a constant plus \(P_1\log^+(1/y)\) has this mean after rescaling. Hence \(|L(z)|\le C|z|^{-P_2}\). For \(0<\alpha<1\), apply the maximum principle to
\[
                L(z)\exp(-\epsilon (i z)^{-\alpha})
\]
on the lower half-disk about zero, using the branch in \(\Re(i z)>0\). For each \(\epsilon>0\) the expression vanishes uniformly on shrinking semicircles. The other boundary bounds are independent of \(\epsilon\), so letting \(\epsilon\downarrow0\) proves the claim. Consequently \(s_{j+1}=p_*+e^L\) and then \(\omega(s_j)=(s_{j+1}-s_j)/(a u_{j-1})\) are bounded through the lower side near the hit.

For every large \(|z|\), take \(w=-(\log z)/c\) with bounded imaginary part. By the orientation of the simple zero, the equation \(s_j(\theta)=1/w\) is solvable strictly below the line near \(\theta_0\). Hence \(P(z)\) is uniformly bounded and has no poles for all sufficiently large \(|z|\). Thus \(P\) is rational and finite at infinity. This shows that if the segment contains even one such hit in case 1, then case 2 applies. If there are no hits, the original subharmonic argument applies directly. The first-hit bound alone does not control all later states at that parameter. Section 3 addresses those states.

## 3. Finite iterates in angular sectors in case 2

Let \(A_+=A(0)\), \(A_-=A(\infty)\), both finite. As \(s\to0\) in any closed sector strictly inside either open half-plane,
\[
              \omega(s)=A_\pm+O(e^{-c'/|s|}),
\]
where the sign is that of \(\Re s\) and \(c'>0\) can depend on the sector. Fix any point \(\theta_0\) on the segment and any finite number of steps \(l\). Along every ray into the lower half-plane from this point, with only finitely many directions excepted for this \(l\), every coordinate through index \(l\) has at most polynomial growth in the inverse distance to \(\theta_0\).

To prove this, on a small sector about the ray approximate each finite state by meromorphic germs at \(z=\theta-\theta_0=0\), up to errors smaller than every power of \(|z|\). Start with the remote past states, regular there. The addition \(s'=s+a u\) is exact at the level of germs. If the germ of \(s'\) tends to a regular value, including infinity, use \(\omega\) in the germ update. If it tends to an isolated pole, do the same using Laurent series. A nonzero meromorphic germ vanishes to at most finite order, so dividing by any fixed power of it preserves the error estimate after decreasing the power of \(|z|\) by a fixed amount. This justifies both updates with the original perturbed arguments. If the germ of \(s'\) tends to zero, its first nonzero term \(Cz^q\) can point vertically only in finitely many directions. On each remaining open sector replace \(\omega\) in that step by the constant \(A_+\) or \(A_-\) selected by the sign. On every smaller closed sector the error is \(O(\exp(-c''/|z|^q))\), which is smaller than every power. Multiplication by any meromorphic germ preserves this property. There are only finitely many sector subdivisions in finitely many steps.

The point requiring care is that no germ of \(s'\) in this construction is identically a singular value. Fix any finite list of replacements at prescribed steps, assigning each a prescribed constant \(A_+\) or \(A_-\). Regard those steps as globally modified steps. The original outgoing trajectory before the first replacement is defined for every complex phase outside a countable set, with a holomorphic continuation through all regular finite stages as in picard.tex. To compare the germ with a large positive real phase, use one disk containing the target and that real phase with a sufficiently early common index, and make the replacements at the original fixed integer offsets. Before and after the replacements, the functions are holomorphic on connected domains obtained by deleting relatively closed countable sets, as long as the arguments for the original steps are nonconstant or regular constants. For arbitrarily large positive real phases, all the states at these fixed offsets approach \((\sigma,0)\). This is true before the replacements by the time shift, and after each replacement by the continuity at \((\sigma,0)\) of both kinds of update. In particular each new argument \(s'\) stays away from the entire compact singular set on such a real tail. Induction therefore excludes constancy at any singular value by holomorphic uniqueness. At a point where a meromorphic germ has a pole, work on a punctured neighborhood of regular points and use the same uniqueness there. This verifies the nonvanishing assertion for each prescribed list. The argument works also if a constant \(A_\pm\) is zero and subsequent approximating \(u\)'s vanish identically.

## 4. Removal of countable boundary exceptions

Fix \(l\ge1\). As in variation.tex take \(\zeta\in\Sigma\), \(M>M_0+|\zeta|\), and on the lower side set
\[
             w_l=l^{-1}\log^+(|s_l-\zeta|/M).
\]
Extend by zero on and above the line. At every point of the line where the finite trajectory is regular the extension is continuous and subharmonic locally, because it vanishes near that point. The set where continuity or local subharmonicity fails is relatively closed and countable on the open segment. If nonempty, it has an isolated point. Indeed a nonempty relatively closed countable subset of an open interval is locally compact and Baire, so cannot consist only of nowhere dense singletons. Translate such a point to zero and restrict to a disk with no other failures.

On the punctured disk \(w_l\) is nonnegative and subharmonic. The uniform estimate from variation.tex gives \(w_l\le C y^{-P_0}\) below the line. On a disk centered at \(z\ne0\) of radius \(|z|/2\), the normalized \(p\)-th power mean is bounded by \(C |z|^{-pP_0}\) for \(p>0\) with \(pP_0<1\). The subharmonic small-power inequality proved in variation.tex after rescaling therefore gives \(w_l(z)\le C'|z|^{-P_0}\).

Choose finitely many rays in the lower half-disk among the good directions of Section 3, including the real boundary rays as endpoints, so successive angular gaps are strictly less than \(\pi/(P_0+1)\). Along each interior ray \(w_l=O(1+\log(1/|z|))\), and on the boundary rays it is zero. In each narrow sector, subtract a common large multiple of \(1+\log(r_0/|z|)\) to dominate the outer arc and the radial sides, with fixed small radius \(r_0\). Subtract also
\[
             \epsilon |z|^{-\beta}\cos(\beta(\arg z-\phi)),
\]
where \(\phi\) is the bisecting angle and \(P_0<\beta<\pi/(\text{sector angle})\). This positive harmonic term dominates the original inverse-power bound on shrinking inner arcs. The subharmonic maximum principle followed by \(\epsilon\downarrow0\) gives a logarithmic bound throughout the lower half-disk.

Apply the same argument once more to the whole lower half-disk, using a constant on the outer and radial sides and the auxiliary harmonic term with \(0<\beta<1\). The logarithmic bound is now dominated on shrinking inner arcs. This gives local boundedness. To see continuity with value zero, take \(0<\eta<1\) and use instead a positive harmonic majorant \(K|z|^\eta\cos(\eta(\arg z+\pi/2))\), chosen to dominate the outer arc and zero boundary rays, with the same vanishing auxiliary parameter on the inner arcs. It follows that \(w_l(z)\to0\). The bounded isolated point is then removable for subharmonicity, contradicting its choice. This excludes every failure point.

Thus the extended functions are continuous and subharmonic on a common disk for all \(l\), with the same small-power integral bound as in variation.tex. The uniform local bound, dominated convergence and the area mean contradiction in that proof now apply. No assumption on the density of the finite hits along the segment is needed.

## 5. Scope and limitations

The sector proof also applies if the two constants \(A_\pm\) are replaced by functions meromorphic at zero with an error smaller than every power in each strict subsector, provided those replacement functions have a single-valued continuation off compact countable exceptional sets and are regular at \(\sigma\). One must include their singular sets when making the finite deletions in the nonidentity proof. It also suffices to have finitely many such sectors partitioning directions, up to the boundary rays. This is a sufficient hypothesis.

The first-hit slit argument applies to general meromorphic transforms with poles when there is a real pole \(p_*<0\) and \(\omega(s)>m\) for \(s<p_*\). This follows from positivity at the first pole of the cost transform in either model. In the absence of periodicity in \(1/s\), the boundedness at a first hit need not force a rational outer function. A later state could approach an isolated pole faster than every power of the phase displacement. The angular continuation argument above excludes exactly that difficulty for the stated classes. I have no general proof excluding it for an arbitrary meromorphic cost transform.
