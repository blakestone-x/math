# Quantitative nondegeneration for the signed ten-square Cox class (2648)

## Statement and scope

Use the same unit-square, labeled signed Cox geometry as [2646](https://github.com/blakestone-x/math/blob/67377fe92733d463b536bdc309520e907fa40455/Square-Partitions/ten-square-one-zero-corner-calibration-2646/README.md) and [2587](https://github.com/blakestone-x/math/blob/717ae36667fb34ce0a8b3968aa1d138ce9aee23a/Square-Partitions/ten-square-seven-zero-three-turn-2587/README.md): ten signed Green areas \(1/10\), weakly ordered wall tips, one total counterclockwise wall traversal, closed-square circular or straight interfaces with common curvature pressures, signed turn defects, and the prescribed virtual incidence and tangent phases. The named graph is fixed. Actual arcs may cross, overlap, or collapse within these hypotheses. Let \(L\) count each interior length once and exclude every wall. **Theorem.** At \(L\le106/25\), all nineteen lengths are strictly larger than \(27/100000\). More detailed lower bounds are in the table below. This is neither a global optimality or uniqueness theorem nor a claim about the topology of arbitrary square partitions.

Number the nineteen edge types as in 2646 and transport each canonical single-bit mask by the two coordinate reflections. Their disjoint orbits have sizes \(1,4,4,4,4,2\) for \(AA,AB,BD,BS,DT,DD\), respectively; the checker constructs each orbit and verifies coverage of all nineteen labeled edges. The rational body and signed cut inputs are byte copies from public 2646. Here they are used for a different statement that permits the previously ignored interface to have positive length.

| Type | Lower comparison |
|---|---:|
| \(AA\) | \(\ell\ge33127786/611833097>0.05414\) |
| \(AB\) | \(\ell\ge2388395/165348593>0.01444\) |
| \(BD\) | \(\ell>3/10^4\) |
| \(BS\) | \(\ell\ge28474742/383003981>0.07434\) |
| \(DT\) | \(\ell\ge29348298/420110657>0.06985\) |
| \(DD\) | \(\ell\ge13049520395088919/47699995230000000000>0.000273\) |

## Four hull lifts

For the \(AA,AB,BS,DT\) representatives use the corresponding pure signed Wulff bodies of 2646. The signed anisotropic perimeter lower bound of [2634 §§2–3](https://github.com/blakestone-x/math/blob/b93a6f29c9be4ef1848d31d450d5a4bf98768cc9/Square-Partitions/ten-square-three-zero-asymmetric-wulff-2634/README.md) applies to each face, including signed overlapping pieces; reversal uses the reflected Wulff body. All interfaces except the selected \(e\) have the same disk support test as before. On \(e\), the two face support costs are bounded above by \(M_e\ell_e\), where \(M_e\) is an outward bound on the norm of the difference of any two vertices of its two incident bodies. The four wall maxima are unchanged. Consequently the old rational floor \(B\) now gives
\[
                            L+(M_e-1)\ell_e\ \ge B.
\]
This accounts for the selected interface rather than dropping its cost. Exact hulls, pair squares and upward square roots give the first four applicable rows of the table; the argument works in either orientation of that edge. The selected bodies have \(M_e>1\), which the verifier checks.

## A robust upper-cap inequality and the \(DD\) lift

Work with the top wall at height zero, inside the square at negative height. Write \(\delta=\ell_{DD}\), \(h_R,h_L\) for the two \(D\)-to-wall vertical gaps, and \(q_R,q_L\) for the signed radian turns along the two legs toward their outward upper wall arrivals. Their height gap is at most \(\delta\). Each leg's contribution to \(-\int y\,dx\) with that orientation is \(h^2F(q)\) for
\[
 F(q)=\frac{q-\sin q\cos q}{2\sin^2q},\qquad F(0)=0,
 \qquad G(q)=1/\operatorname{sinc}q .
\]
Indeed, along normalized constant-speed parameter \(s\in[0,1]\), its height and horizontal derivative are \(y(s)=-\ell\sin(q(1-s))/q\) and \(x'(s)=\ell\sin(q(1-s))\). Integration and \(h=\ell\operatorname{sinc}q\) give the formula, with its continuous value at a zero turn or a zero leg. The top wall adds zero to this Green integral. The reverse \(DD\) arc contributes an error of absolute size at most \(\delta\), because \(|y|\le1\) and \(|dx|\le ds_{\rm arc}\).

The signed \(H\) defect gives \(q_R-q_L=\pi/3+\tau_{DD}\). On the \(I,H\) ordered pair in public [2625](https://github.com/blakestone-x/math/blob/4ed436b739ffb76fb85f46d9f41f1d2d5fa5a913/Square-Partitions/ten-square-component-cut-pressure-2625/README.md), the larger directed pressure bound is \(154152498423/10^{10}\) in units \(6p/\pi\), and multiplying by \(\pi/6\) gives less than \(81/10\). Thus \(|\tau_{DD}|<(81/10)\delta\) whenever \(\delta>0\), and use the nonstrict inequality also at zero. Choose the exact-gap pair \(q'_L=\min(q_L,\pi/3)\), \(q'_R=q'_L+\pi/3\). Both turns are in \([-2\pi/3,2\pi/3]\), and the sum of their absolute changes is \(|\tau_{DD}|\). If \(q_L\le\pi/3\) only the right turn changes; otherwise \(q_R\le2\pi/3\) implies that the right increase and the left decrease have total change \(-\tau_{DD}\).

On this full turn interval \(\operatorname{sinc}(q)>41/100\). For \(q>0\) the ratio decreases because \(\sin q-q\cos q=\int_0^q t\sin t\,dt>0\); it is even and at \(2\pi/3\) the exact ratio is \(3\sqrt3/(4\pi)>41/100\) by \(\sqrt3>1.73\) and \(\pi<22/7\). The integral also gives \(\sin q-q\cos q\le q^3/3\), so
\[
 |F'(q)|\le(100/41)^3/3<4.84,\qquad
 |G'(q)|\le(44/63)(100/41)^2<4.16
\]
including their analytic values at zero. The first derivative is \((\sin q-q\cos q)/\sin^3q\); \(F\) is odd and increasing, with \(F(2\pi/3)=4\pi/9+\sqrt3/6<1.7\). Also \(G(q)<100/41\).

Replace both heights by \(h_L\) and the turns by \(q_R',q_L'\), producing a reference pair of leg lengths with sum \(P'\) and a reference signed area \(A'\). The exact Green area error, including the reverse \(DD\) piece, has absolute value at most \(2(1.7)\delta+4.84(8.1)\delta+\delta<44\delta\) for \(\delta>0\). The two-leg length error is at most \((100/41)\delta+4.16(8.1)\delta<37\delta\). These error bounds remain nonstrict at zero. The homogeneous full-turn two-leg \(H\) calculation in [2606 §1](https://github.com/blakestone-x/math/blob/918734e6fd54049270f73a8079699caf9a64ec7f/Square-Partitions/ten-square-six-zero-four-turn-2606/README.md) gives \(P'^2\ge10 A'\), with equality at zero height handled directly. Thus for \(\delta<1/477\) the actual legs satisfy \(P_{\rm legs}+37\delta\ge\sqrt{1-440\delta}\ge1-440\delta\); for \(\delta\ge1/477\) the same resulting lower comparison is trivial. In all cases
\[
                           P_{\rm legs}+477\ell_{DD}\ge1.
\]

The 2646 static weights for \(DD\) mask 131072 use projected supports \(3532,4112,116231,286817,371626\). The special row 4112 is the two legs just handled. For the other four rows, the checker reconstructs the unprojected ordinary cut and shows it has the same floor as the original certificate; only the two rows with the formerly projected edge need to charge \(DD\) back. With the normalized largest non-\(DD\) load at most one, the lifted \(DD\) load is at most 478. Therefore the original floor \(437049477995088919/99999990000000000\) is at most \(L+477\ell_{DD}\), giving the displayed \(DD\) lower bound.

## A robust \(BD\)-corner profile

It remains to exclude \(\delta=\ell_{BD_{++}}\in[0,\epsilon]\) where \(\epsilon=3/10^4\). Reflect as needed. The \(BS\) and \(DT\) length floors above ensure that both corner chord lengths are positive. If \(q,w\) are the outward right/top leg turns in radians, the three-interface signed \(K\) defect gives \(w=q+\pi/6-\tau_{BD}\). Public 2625 gives pressure oscillation \(<19\) in units \(6p/\pi\); thus \(|6\tau_{BD}/\pi|\le19\epsilon\). With the public turn ceiling on \(q,w\), the entire normalized parameter \(Q=6q/\pi\) lies in \([-4,3+19\epsilon]\), and \(6w/\pi\) is in \([Q+1-19\epsilon,Q+1+19\epsilon]\cap[-4,4]\).

Normalize the sum of the two positive chord lengths to one by writing their physical scale \(\kappa=c_R+c_T>0\) and right proportion \(r\in(0,1)\), with \(s=1-r\). Use \(m=r\cos(q/2)\), \(u=r\sin(q/2)\), \(n=s\cos(w/2)\), \(v=s\sin(w/2)\), \(g=n+u\), \(h=m-v\). Write \(D-B=(x,y)\), with its Euclidean norm at most \(\delta\); set the upper-right corner origin at \(W=(0,0)\), and \(M=\kappa m\), \(N=\kappa n\). The right/top wall intervals have actual lengths \(G=\kappa g+y\), \(H=\kappa h-x\), because the vertices are
\[
 B=(-M,-N-y),\quad S=(0,-G),\quad W=(0,0),\quad
 T=(-H,0),\quad D=(-M+x,-N).
\]
Here \(M,N\) are actual normal gaps in \([0,1]\). Signed shoelace adds \(M y-N x-xy/2\) to the common-source polygon term. The two leg segment terms are \(\kappa^2(r^2B(q)-s^2B(w))\); the \(BD\) term is \(-c_{BD}^2B(\tau_{BD})\), since the face traverses the reverse of \(B\to D\). In this paragraph \(B(t)=(t-\sin t)/(4(1-\cos t))\) is the circular-segment function, \(B(0)=0\). The normalized common-source area at actual \(q,w\) is
\[
 a=mn+(mu-nv)/2+r^2B(q)-s^2B(w).
\]
The Green area constraint then gives
\[
                         A_*:=\kappa^2a\in[1/10-2\epsilon,\ 1/10+2\epsilon].
\]
Indeed \(|M y-N x|\le\sqrt2\epsilon\), \(|xy|/2\le\epsilon^2/4\), and \(c_{BD}^2|B(\tau_{BD})|\le\epsilon^2\), since \(|B(t)|<1\) on \(|t|\le2\pi/3\) by the alternating sine remainder and the positive sinc factor of the denominator. The total error is less than \(2\epsilon\). This comparison explicitly handles the wall shift directions and needs no simplicity of the corner loop.

We have \(0<a\le7/4<2\): the normalized cross product term \(mn\) is at most \(1/4\), the second term at most \(1/2\), and \(r^2+s^2\le1\) bounds the segment magnitudes. Therefore \(\kappa=\sqrt{A_*/a}>1/5\), and the actual nonnegative wall spans imply \(g,h\ge-5\epsilon\) for the normalized ones. The actual lengths of the right and top arcs are \(\kappa r/\operatorname{sinc}(q/2)\) and \(\kappa s/\operatorname{sinc}(w/2)\). Their public 2625 pressure caps are valid unchanged. For their length ceilings, the 2646 mask-4 weighted cuts lift as ordinary signed component cuts: for each projected support the checker recovers an original cut of the same floor, and adding at most \(\delta\) to the projected sum preserves its bound. Each normalized weight total is at most two. Thus both actual leg lengths are \(<.694\), since the old exact cap bound is \(.6929221554\) and the added term is at most \(2\epsilon\). No sparse two-leg formula is used to lift these cap weights.

For a given profile interval, use the 2646 bodies and their wall normal maxima and coefficients, with the previously collapsed \(BD\) edge now charged at most \(M_{BD}\ell_{BD}\) by its exact body-difference norm bound. Let \(\eta_R,\eta_T\) be the usual right/top leg norm bounds, and \(d_R,d_T\) the two differences between the corner body support and the other-label wall maximum. The cutoff cost in excess of the unit length charge and the four wall maxima is at most
\[
 \kappa\big[(\eta_R-1)b_R+(\eta_T-1)b_T+d_R g+d_T h\big]
 +\epsilon\bigl(|d_R|+|d_T|+\max(0,M_{BD}-1)\bigr),
\]
with \(b_R=r/\operatorname{sinc}(q/2)\), \(b_T=s/\operatorname{sinc}(w/2)\). This is true for every \(0\le\delta\le\epsilon\), not only its positive endpoint or its zero endpoint. Enlarging each old corner witness \(U\) by \(0.0017\), except by \(0.01\) on the last interval, the directed checker verifies that this upper bound is at most the enlarged \(U\). It compares the normalized bracket to the corrected enlarged \(U\) times \(\sqrt{a/A_*}\), with its sign retained. Searches use only squared sign-correct length/pressure rejection, Bernstein bounds for the quadratic normalized area, and exact interval arithmetic including all limiting turn and parameter cases. The clocked profile covers use all of \([-4,3+19\epsilon]\): an outer absence proof covers \([-4,-11/4]\) and the six witness profiles cover \([-3,3+19\epsilon]\) with adjacent closed seams. The last endpoint is exactly \(30057/10000\). The weakest resulting rational length floor is \(4241255593/10^9>106/25\), contradicting \(\delta\le\epsilon\).

## Closed parameterization, controls, and replay

Uniform positivity is not inferred merely from excluding zeros in an open stratum. One can take a closed bounded parameterization by using named vertices in the square, lengths in \([0,106/25]\), initial unit tangents, and gauge-normalized pressures with one pressure fixed to zero and oscillation bounded by the public 2625 constant. For directed edge \(e\), the path at normalized arclength parameter \(s\) is
\[
 \gamma_e(s)=X_{a(e)}+\ell_e\int_0^s R_{\ell_e(p_{\rm left}-p_{\rm right})t}u_e\,dt .
\]
This expression and its \(s\) derivative are continuous at zero curvature, zero turn, and zero length. Endpoints, wall order, inclusion in the closed square, tangent phase relations, signed Green areas, face turns and perimeter cap are closed conditions on the bounded tuple. This also gives compactness of the signed sublevel. The numerical lower floors here are explicit and do not rely on a nonconstructive compactness argument.

The independently certified [2544 positive reference](https://github.com/blakestone-x/math/blob/f6fe5f51a93f36440f939bb8e3c7853792a5ead6/Square-Partitions/ten-square-stationary-circular-competitor-2544/README.md) satisfies \(L<106/25\); its exact coordinate/radius constraints confirm that all six type comparisons hold and that \(\ell_{BD}>.1195\). It therefore cannot accidentally enter the small-\(BD\) contradiction. This is a positive control, not a uniqueness assertion. The per-edge growth constraints still allow many other geometric configurations.

Run \(\texttt{sha256sum -c SHA256SUMS}\) followed by \(\texttt{python3 -IB verify.py}\) and compare stdout to \(\texttt{replay.txt}\). Body and cut leaves duplicate their exact public 2646 counterparts; the new robustness interval code and lift checks use no solver or nonstandard packages. No claim of external peer review, originality priority, or optimality beyond the stated inequality is made.
