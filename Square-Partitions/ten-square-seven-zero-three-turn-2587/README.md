# Exact elimination of seven simultaneous contractions below the ten-square Cox perimeter cap

**Theorem.** For the labeled stationary ten-cell Cox incidence with the closed-geometry hypotheses below, if the total interior interface length is \(L\le106/25=4.24\), then at most six of the nineteen interface lengths vanish. Equivalently at least thirteen are positive. This conclusion is only for that perimeter sublevel and that incidence. It does not exclude smaller zero masks, nongeometric roots, other incidences, or alternative minimizers.

The included cap-and-mask proof (the exact earlier 2584 manuscript and its two verifiers) reduces to 54 necessary seven-zero masks, and excludes every mask of size at least eight. The new interval cover treats fourteen axis-reflection orbits using the two required cap areas and necessary wall/cycle equations. A separate cap-corner and path inequality excludes the last two orbits using one additional prescribed corner area. Neither argument needs pressure magnitudes, an injectivity hypothesis, or an equivalence with any separate residual system.

## Setting and conventions

Use the unit square, the same four oriented \(I,J,H,K\) face cycles and their reflections as listed in the accompanying cap proof, and its index order for the nineteen interior arcs. All tips are on their named walls in weak order; all arcs are in the closed square; arcs may collapse; angles at named triples and walls retain their prescribed cyclic tangent phases. The written cycles are presumed as signed data, not Jordan boundaries after contraction. All ten signed Green areas are \(1/10\). Pressures give \(\tau_e=\ell_e(p_{\mathrm{left}}-p_{\mathrm{right}})\) on each oriented arc; a zero-length arc has zero turn. The signed face sums in order are \(0\) for \(I,J\), \(\pi/3\) for \(H\), and \(-\pi/6\) for \(K\). The total \(L=\sum_e\ell_e\) includes each interface once and excludes wall intervals. These are geometric predicates on data, not a statement that arbitrary real roots satisfy them.

For any positive turn take a pressure threshold between its two face pressures, and sum the face turn equations over the faces above it. All cross-cut terms are nonnegative multiples of pressure drops; their sum is at most the sum of all positive defects, \(2\pi/3\). Reverse direction for negative turns. Thus \(|\tau_e|\le2\pi/3<\pi\). For an oriented constant-curvature arc
\[
V_e=\ell_e\operatorname{sinc}(\tau_e/2)(\cos(\theta_e+\tau_e/2),\sin(\theta_e+\tau_e/2))
\]
is its oriented chord, by integrating the rotating unit tangent; it holds with value zero through a collapse. With \(\operatorname{sinc} t\ge1-t^2/6\) on \(|t|\le\pi/3\), we have \(\operatorname{sinc}(\tau_e/2)>40/49\), since \(\pi<22/7\). Each chord is at most \(\sqrt2<10/7\), so every interface length is \(<7/4\).

The positive dual support connects all ten faces. One direct reason: if a nonempty proper face set were separated by a cut of zero interfaces, summing its oriented boundary walks would leave a closed wall chain with coefficients 0 or 1 on the counterclockwise subdivision at the distinct tip positions. Closure forces all coefficients equal. Its Green area is then 0 or 1, impossible for the sum of areas of a nonempty proper subset of the ten faces. No claim on the geometric simplicity of any contracted face is needed.

## 1. Three independent signed turns

On a seven-zero mask exactly twelve interior edges are positive. The signed dual incidence matrix \(M\) has ten label rows, one column per edge, \(+1\) on the left face and \(-1\) on the right. A positive dual spanning tree has nine edges; the three remaining edges may carry independent signed turn coordinates in units \(\pi/6\). They range over the entire closed cube \([-4,4]^3\) initially. The tree turns are exact integer affine functions of these three variables: set the non-tree turns to the variables, subtract their contributions from the integer face defect vector \(0,2,-1\), and solve a leaf and then its parent in the spanning tree until the root residual vanishes. The checker constructs this projection directly from the oriented face cycles and verifies all ten affine identities.

Reject any angle box in which an affine turn never lies in \([-4,4]\); otherwise intersect its range with that interval for subsequent outward calculations. A turn known nonnegative or nonpositive in an entire box gives a weak pressure-order relation for its positive edge, with strictness if the respective endpoint interval is strictly positive or negative. A directed cycle of weak inequalities with at least one strict inequality is impossible. The checker obtains the equivalent test by considering weak reachability from the lower-pressure head back to the higher-pressure tail of a strict edge. Boxes that might include equality are not rejected as strict cycles.

## 2. Fixed cap lengths at every turn parameter

All 54 masks still allowed by the prior tests at \(L\le106/25\) have exactly two positive edges in each \(H\). The two caps have no common edge, and each cap's two lengths follow from its own area and its two turns. Denote
\[
B(t)=\frac{t-\sin t}{4(1-\cos t)},\qquad
F(t)=\frac{t-\sin t\cos t}{2\sin^2t},\qquad B(0)=F(0)=0.
\]
The first is the signed segment area divided by squared chord. Recall that for a normal-arrival arc \(k=\ell\operatorname{sinc}\tau\) is the normal displacement to the wall. The normalized triangle-plus-segment calculations used next are signed and require no simple boundary.

* **\(DD=0\).** Reflect to the top wall when needed. Both legs start at a single point \(X\), face the upward normal at their respective wall tips, and their signed turns \(q_R,q_L\) satisfy \(q_R-q_L=\pi/3\). As \(\ell>0\) and \(|q|\le2\pi/3\), the wall-normal displacement \(k\) is positive. The wall span is \(k[\tan(q_R/2)-\tan(q_L/2)]>0\), so equal wall endpoints are not possible even when wall tips are only weakly ordered. The signed area is \(k^2 A_0\), \(A_0=F(q_R)-F(q_L)\): the chord triangle contributes \(k^2[\tan(q_R/2)-\tan(q_L/2)]/2\), and the signed segment terms use \((q-\sin q)/(2\sin^2 q)\) per \(k^2\). They combine via \(F(q)=\tfrac12\tan(q/2)+(q-\sin q)/(2\sin^2q)\). Therefore
\[
 k=\sqrt{1/(10A_0)},\qquad
 \ell_R=k/\operatorname{sinc}(q_R),\quad
 \ell_L=k/\operatorname{sinc}(q_L).
\]
These ratios are valid at either zero turn. For outward evaluation the checker safely clips \(A_0\) to \([1/3,10]\). Indeed \(F'(q)\ge1/3\) for \(|q|\le2\pi/3\): at \(0<q<\pi\), \(F'=(\sin q-q\cos q)/\sin^3q\) and the difference of its numerator and \(\sin^3q/3\) has derivative \(\sin q(q-\sin q\cos q)>0\) and starts at zero. Use oddness of \(F\) for negative arguments. Hence \(A_0\ge\pi/9>1/3\), and \(|F(q)|\le F(2\pi/3)<2\) by monotonicity and the explicit endpoint.

* **One \(DT=0\).** Reflect into the top-right-vanishing case, tracking orientations. The signed turns \(q_R,q_L\) now refer to arcs toward the right wall endpoint (the reverse \(DD\)) and the left one (its surviving \(DT\)). At the ghost right \(DT\), the \(DD\)'s starting tangent is \(\pi/2+2\pi/3\), so reverse \(DD\) arrives at bearing \(\pi/6\); the left \(DT\) arrives at \(\pi/2\). The \(H\) turn equation gives \(q_R-q_L=\pi/3\). Set \(v=-q_L/2\); the chord bearings are \(v,v+\pi/2\). The positive left wall-normal displacement implies \(v>0\), and the turn bound gives \(v\le\pi/3\). The wall span \(d>0\): indeed both chords are positive and their bearings differ by \(\pi/2\), so they cannot end at the same wall point. Their lengths as chords are \(d\cos v,d\sin v\). Thus
\[
\begin{aligned}
 A_0&=\tfrac12\sin v\cos v+\cos^2v\,B(\pi/3-2v)+\sin^2v\,B(2v),\\
 d&=\sqrt{1/(10A_0)},\\
 \ell_{DD}&=d\cos v/\operatorname{sinc}(\pi/6-v),\qquad
 \ell_{DT}=dv .
\end{aligned}
\]
The signed cap area \(d^2A_0\) is the triangle plus \(c_R^2B(q_R)-c_L^2B(q_L)\). At \(v=\pi/6\) the \(DD\) correction is zero; at \(v=\pi/3\) all formulas are defined. Include \(v=0\) in outward boxes as a relaxation; normal displacement excluded it in the actual branch. Since \(d\le1\), \(A_0\ge1/10\); also \(A_0<3/8\) by the elementary two-range argument in the cap proof. Use the closed interval \([1/10,3/8]\) for clipping. Specifically, with the actual top/bottom sign \(\eta\) and vanishing right/left sign \(s\), the checker uses \(q_L=\eta s\,\tau_{DT,-s,\eta}\), \(q_R=-\eta\,\tau_{DD,\eta}\). Reflection in \(x\) reverses both the turn and the canonical \(DD\) orientation, whereas reflection in \(y\) reverses just the turn for this edge. These identities account for all four named cases.

Neither branch divides by a length or by a turn. The only reciprocals/square roots use provably positive sincs or clipped positive area factors. All four known lengths are enclosed throughout an angle box, and the remaining eight lengths are relaxed to \(0\le\lambda_i\le7/4\) and
\[
 \sum_i\lambda_i\le\widehat B:=106/25-\sum_{\text{four known arcs}}\ell_e^-,
\]
where the minus superscript is an outward lower bound over the box. A negative \(\widehat B\) alone rejects the box.

## 3. Necessary wall and cycle equations linear in the eight lengths

The wall normals and the named triple cyclic orders give oriented initial bearings, written in radians here:
\[
\begin{split}
\theta_{BS,s,\eta}&=n_s-\tau_{BS,s,\eta},&
\theta_{DT,s,\eta}&=\eta\pi/2-\tau_{DT,s,\eta},\\
\theta_{BD,s,\eta}&=\theta_{BS,s,\eta}+s\eta\,2\pi/3,&
\theta_{AB,s,\eta}&=\theta_{BS,s,\eta}+s\eta\,\pi/3-\tau_{AB,s,\eta},\\
\theta_{DD,\eta}&=\theta_{DT,+,\eta}+\eta\,2\pi/3,&
\theta_{AA}&=\theta_{AB,-,+}-2\pi/3 ,
\end{split}
\]
where \(n_+=0,n_-=\pi\). To check signs: at \(B_{++}\) the sector between the outward \(BD\) ray and \(BS\) ray follows the positive \(K_{++}\) boundary and yields the first \(+2\pi/3\); the positive \(I_+\) turn at \(B_{++}\) then gives the \(AB\) arrival bearing \(\theta_{BS}+\pi/3\). The reflected local cyclic orders give the \(s\eta\) factors. At \(D_{++}\) use the \(H_+\) cycle's corner from reverse \(DD\) to \(DT\); at \(A_-\) use the \(I_+\) cycle's corner from reverse \(AB\) to \(AA\). No phases are chosen on the basis of near-reference numeric values.

For each unit-length chord vector \(v_e=V_e/\ell_e\), the formula at the start defines it from turns and \(\theta_e\), including at \(\ell_e=0\) by using the expression \(\operatorname{sinc}(\tau_e/2)(\cos(\theta_e+\tau_e/2),\sin(\theta_e+\tau_e/2))\) directly. Reconstruct provisional coordinates as sums of oriented chords along a fixed primal spanning tree (all vertex and interface names, independent of each mask). For each of the two non-tree interfaces require the assigned chord to agree with the path difference in both coordinates: four real linear equations. Fix the horizontal gauge using \(S_{++}\), and the vertical gauge using \(T_{++}\); enforce each of the other three named vertical wall positions and other three horizontal wall positions as coordinate differences: six real linear equations. The coefficients of all ten directed path combinations are signed integers determined from the graph, and their scalar RHS entries are \(0\) or \(-1\). Thus the necessary system before four lengths are substituted is
\[
\sum_e \ell_e\,A_e(\tau)=b_0,\qquad
A_e(\tau)_i=C_{ie,x}v_{e,x}+C_{ie,y}v_{e,y}
\]
with exact integer matrices \(C_x,C_y\). It is not necessary to assume independence of these ten equations or invert a matrix of their coefficients. The checker builds them directly.

## 4. Exact separating witnesses for entire closed boxes

For a fixed integer row vector \(y\) of length ten, bound each weighted column \(c_e=y^\top A_e(\tau)\) by an interval on the **whole** angle box, combining equal \(x\)- and \(y\)-direction coefficients before arithmetic. Subtract the weighted contributions of the four capped lengths. The resulting scalar necessary equality for the eight unknown lengths is
\[
y^\top b_0-\sum_{\rm known}\ell_e c_e
       =\sum_{\rm free}\lambda_i c_i .
\]
Lower-bound its left side by subtracting the four outward upper products. Upper-bound its right side using column uppers and nonnegative lengths with the cap and total budget. Concretely sort the positive column uppers decreasing, assign at most \(7/4\) to each until the remaining \(\widehat B\) is exhausted, and round each product upward. This is an upper bound by swapping mass from any smaller to a larger coefficient (unused budget is allowed). A strictly larger left lower bound rules out the entire box. The sign of \(y\) is arbitrary; the necessary signs are those of the \(\lambda_i\), not of the columns. Integer vectors in the data are finite lookup witnesses. How they were found is not an input to their verification; the replay invokes no LP solver, least-squares routine, search heuristic, BLAS or external library.

The checker uses the outward integer interval scale \(10^{45}\), the same alternating Machin interval for \(\pi\), and the sine/cosine/sinc and \(B,F\) Taylor enclosures in the cap proof. The latter use their analytic power series at zero and twice the first omitted term through \(j=30\) for absolute arguments \(\le3\); all subsequent absolute-term ratios are \(<1/2\). For general chord bearings evaluate sine endpoints after reducing by an integer multiple of \(\pi\) to \([-\pi/2,\pi/2]\), recovering the sign; include \(\pm1\) exactly whenever the original angle interval contains the corresponding stationary extrema in units \(\pi/6\). Cosine is sine with a \(+\pi/2\) shift. All divisions assert a positive interval denominator. Square-root endpoints use integer square root and an outward higher endpoint if needed. No approximation is a decision until these exact interval bounds pass.

Each witness record is a leaf of a closed binary-box partition of the entire three-coordinate cube. Paths designate left or right halves in a longest-side bisection, ties by the first coordinate; child closures share the split plane. The verifier enforces prefix-freeness, reconstructs every child of every listed internal node and tests every realized leaf. A leaf is rejected by an exact turn-domain, pressure-order, cap or total-length guard, or by its listed integer witness. There is no maximum-depth success escape. The fourteen covered representative masks and the two representatives treated next recover all 54 labeled masks as disjoint two-axis mirror orbits, with their exact identities checked. Reflections preserve the pressure convention, face orientation after reversal, and every geometric hypothesis.

## 5. Independent cap-corner path barriers for the two remaining orbits

We first validate a side-clearance lemma, using an additional area equation rather than asking a three-turn LP search to close these two masks. Suppose a top \(H\) has \(DD=0\) and its top-right neighboring \(K\) has \(BD=0\), with both its wall legs positive. The other quadrants follow by reflection. The common triple is \(X=B=D\). Let \(k=1/2-X_y\) and \(m=1/2-X_x\) be its top and right clearances. As in §2, \(q=(q_R+q_L)/2\) ranges in the closed interval \([-\pi/2,\pi/2]\), and \(k^2=1/[10(F(q+\pi/6)-F(q-\pi/6))]\). Let \(w=q+\pi/6\) be the positive orientation's turn on the right \(DT\) arc; the \(K\) cycle traverses it negatively, while it traverses \(BS\) positively. Its defect is \(-\pi/6\), so \(BS\) has oriented turn \(w-\pi/6=q\).

The right tip has \(S_y-X_y=-m\tan(q/2)\), and the top tip has \(T_x-X_x=k\tan(w/2)\), by the chord bearings at their normal arrivals. The signed polygon area of \(X,S,W,T,X\) is \(mk+(m^2/2)\tan(q/2)-(k^2/2)\tan(w/2)\). The two signed circular segment corrections combine with these tangent terms to give \(A_K=mk+m^2 F(q)-k^2F(w)\), by the identity in §2. Since the side tip belongs to the closed wall and \(A_K=1/10\), necessarily
\[
 mk+m^2 F(q)=1/10+k^2 F(q+\pi/6),\qquad 0\le k+m\tan(q/2)\le1 .
\]
In particular no sign assumption or branch of a quadratic root has been imposed.

The exact verifier proves \(m<2/3\). It covers \(q/\pi\in[-1/2,1/2]\) by 2048 closed intervals, enclosing \(k\) by the DD-zero cap formula. Against \(m\in[2/3,1]\) it first tightens the upper bound via the wall range: if the tangent upper bound is negative, \(m\le k^+/(-\tan(q/2)^+)\); if its lower bound is positive, \(m\le(1-k^-)/\tan(q/2)^-\). These are only used with nonzero denominators, and are outer bounds, not point estimates. It then evaluates the lower quadratic with the lower \(k,F\) coefficients and the upper quadratic with their upper coefficients. For \(m\ge0\) their minima and maxima bound the true possible values: the lower minimum is at an endpoint (concave if the quadratic coefficient is negative, increasing otherwise), and the upper maximum is at an endpoint or a concave interior vertex. The rational upper and lower values are compared to the interval of the right-hand side. Both possible quadratic roots, tangent zeros, wall endpoints, and turn interval endpoints are included. The wall condition alone rejects 319 boxes; all other 1729 reject by disjoint quadratic intervals, with a strict global separation greater than \(6093/10^6\).

For each of the two representative masks 402569 and 410761, both \(H\) caps have \(DD=0\), the top left \(K\) has \(BD=0\), and the top two \(AB\) arcs share their \(A\) end via \(AA=0\). Also the right-side \(BS\)'s are zero. Use the following disjoint sets of positive arcs, with the exact zero identifications tested by the verifier:
* The top path goes from \(S_{-,+}\) to \(S_{+,+}\) via \(BS_{-,+}\), the merged \(D_+\) and \(BD_{+,+}\). It has length at least 1 by its opposite vertical wall endpoints.
* For mask 402569 the bottom path goes from \(S_{-,-}\) through \(BS_{-,-}\), \(BD_{-,-}\) and \(BD_{+,-}\) to \(S_{+,-}\). For mask 410761 the bottom \(BD_{-,-}\) vanishes, so the corresponding path uses just \(BS_{-,-}\) and \(BD_{+,-}\). In both cases it has length at least 1.
* The four \(DT\) legs constitute all positive interior arcs of the two DD-zero caps. Each cap contributes \(P_H-d>4/3-7/20\) to the interior total by the certified two-arc cap bounds.
* The top two \(AB\) arcs give a path through their common \(A\) vertex from the top-left cap joint to \(B_{++}=S_{++}\) on the right wall. The cap-corner lemma bounds that joint's clearance from the **left** wall by \(m<2/3\), so its horizontal distance to the right wall is \(1-m>1/3\); hence the \(AB\) path length is \(>1/3\).

The four groups share no interface edge, so
\[
 L> 2+2(4/3-7/20)+1/3=43/10>106/25.
\]
This rejects both representative masks and their reflections. The proof is about edge-length sums; even geometric contacts between the described paths would not double-count an edge.

## 6. Replay, bounds and scope

The fourteen turn covers contain 6,160 closed leaves, with 5,324 integer weighting witnesses, 833 pressure-order guards, and three cap-area guards; their maximum split depth is 21. The other two orbits pass the independent 2,048-box corner bound. No unresolved leaf is present. This excludes all the seven-zero necessary masks at the stated closed perimeter bound. The certificate covers the entire independent-turn cube for every orbit, including all non-strict domain endpoints. The preceding cap proof excluded all masks of size eight and above. Neither conclusion applies after abandoning the named geometry or perimeter cap. For the present low-length data, compactness would also give a nonexplicit uniform lower bound for the thirteenth largest length, but the asserted result here only counts the positive support.

Run `env -i PATH=/usr/bin:/bin LC_ALL=C python3 -IB verify.py .` with the packet directory containing the cover leaves; compare to replay.txt. Also run the included prior-caps.py and prior-masks.py separately for the prerequisite proofs and their pinned comparisons. Each mask's cover is ASCII base64 of DEFLATE-compressed JSON carrying only the finite binary paths, terminal reasons, and integer witness row vectors; where needed the base64 text is split into lexically numbered parts and concatenated before decoding. Compression has no proof role. The file names identify the mask specimens. The optional `control2544.py` (compare `control2544.txt`) used the publicly certified 2544 reference geometry and recovered all ten \(1/10\) areas and length \(4.22970522447767\) at working precision. This check is not part of the certificate and makes no optimality claim. During certificate production preliminary optimization or LP work was exploratory only. A Farkas-only attempt for 402569 and 410761 is neither claimed nor needed; their separate complete cap-corner proof is the replayed gate. No uncertified box is treated as rejected.
