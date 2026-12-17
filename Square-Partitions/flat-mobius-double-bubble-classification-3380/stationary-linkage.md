# A conserved vector and flexible stationary chains of arbitrarily many disks

## Abstract

For a stationary annular chain of two alternating labels with \(2n\) quadrilateral disk components, we exhibit a vector constant across all separators. If it is nonzero, the chain repeats the same symmetric pair \(n\) times. If it is zero, the outer boundary circles have centers forming an equilateral linkage. Bending the linkage without changing its link length or pressures preserves all chamber areas and total perimeter. At fixed areas, pressures and perimeter this gives families of dimension \(2n-2\) for every \(n\ge2\). In the zero-vector branch the perimeter divided by the axis-length is strictly greater than \(2\pi/\sqrt3\), sharply for every \(n\). An application excludes all but one pair count and symmetry type from the annular branch of the infinite flat Möbius-strip problem.

The starting point is the geometry of [Corneli et al., §5.2][C], especially the distinction between quadrilaterals with opposite sides on one circle and rectangular vertex sets. We study stationary networks, not just minimizers. No other topology is presumed to satisfy the hypotheses below.

Flexible necklaces have a planar precedent. [Morgan, remarks after Theorem 1.4 and Figure 1][M] describes a ring of equal-curvature bubbles enclosing a zero-pressure chamber, with deformations preserving areas and pressures. The geometry here is periodic: the linkage has prescribed nonzero period rather than enclosing a central chamber of prescribed area. We treat two alternating pressures, identify the conserved vector separating the two branches, and calculate the individual areas, total length and periodic degrees of freedom explicitly.

## 1. Setting and notation

Use the unit-circumference cylinder with coordinates \((u,s)\in\mathbb R\times(\mathbb R/\mathbb Z)\). In its Euclidean development identify the horizontal unit vector with \(1\) and the vertical one with \(\mathrm i\). A configuration in any primitive class of length \(\ell\) on a flat torus is treated by lifting the annulus to the cylinder of its class, then dividing lengths by \(\ell\) and areas by \(\ell^2\). The lift is injective since the inclusion on fundamental groups is carried by the class and projection back gives the inclusion.

Assume a compact embedded annulus of primitive vertical winding, divided cyclically into \(2n\) closed quadrilateral disks with disjoint interiors. Disk \(j\) lies between separators \(j,j+1\), with each separator joining the two boundary loops, and has one exterior edge on each loop. The labels alternate between 1 and 2. The exterior is a third label. Assume regular stationary conditions: three distinct labels at each junction, \(120^\circ\) angles, positive-length circular or straight edges with constant signed curvature equal to the pressure difference, with curvature center in the higher-pressure direction for every curved edge. The pressure of a label is the same on all its components. Measure interface length once.

Subtract the exterior pressure and order the remaining pressures as \(p_1\ge p_2\). Both are positive, since otherwise a disk of least pressure would have nonpositive smooth turning whereas its four corners leave \(2\pi/3\) of positive smooth turning. Write \(r_i=1/p_i\) for \(i=1,2\). Set
\[
 \beta=\pi/6,\quad c=\sin(2\beta)=\sqrt3/2,\quad
 M(v)=\frac{v-\sin v\cos v}{2\sin^2v},\quad Q(v)=\frac{v}{\sin v},
 \qquad M(0)=0,\ Q(0)=1.
\]
Use \(A,B\) for total areas of labels 2 and 1 respectively, \(S=A+B\), and \(P\) for perimeter.

## 2. Conservation across separators

Develop the annulus to a periodic strip, calling the two exterior loops right and left according to the complementary ends they face. Index disks so the counterclockwise boundary of disk \(j\) goes left to right along separator \(j\) and right to left along separator \(j+1\). Thus moving forward visits the right boundary in the direction having the annulus on its left, with vertical displacement \(+1\) in a period. Here left-to-right always means **between those designated boundary loops**, not an assumed sign of horizontal displacement.

Let \(l_j>0\) and \(u_j=\exp(\mathrm i\alpha_j)\) be the chord length and unit chord direction of separator \(j\) from its left endpoint to its right endpoint. Let \(d_j\) be the absolute half-turn of this arc, zero for a segment. For disk \(j\) of label \(i\), set \(\varepsilon=1\) for \(i=1\) and \(-1\) for \(i=2\). Write \(\theta_R,\theta_L>0\) for the half-turns on its right and left exterior arcs. The disk turning equation is
\[
 \theta_R+\theta_L+\varepsilon(d_j+d_{j+1})=\pi/3 .
 \tag{1}
\]
Each separator borders a label-1 disk, so \(0\le d_j<\pi/3\), and consequently \(\theta_R+\theta_L<\pi\) for every disk. Also
\[
                     (p_1-p_2)l_j=2\sin d_j .
 \tag{2}
\]
The initial and final tangents along the first separator have angles \(\alpha_j-\varepsilon d_j,\alpha_j+\varepsilon d_j\); those along the second in reverse order of the chord direction have angles \(\alpha_{j+1}+\pi-\varepsilon d_{j+1},\alpha_{j+1}+\pi+\varepsilon d_{j+1}\). In between are two corner turns of \(\pi/3\) and a smooth turn \(2\theta_R\). Using (1) gives
\[
 \Delta_j:=\arg(u_{j+1}/u_j)=\theta_R-\theta_L\in(-\pi,\pi).
 \tag{3}
\]
Thus consecutive chord directions cannot be opposite.

Let \(O_j^R,O_j^L\) be the centers of the complete circles supporting the exterior arcs of disk \(j\), in this development. We claim that
\[
 \mathcal F=p_i(O_j^R-O_j^L)
   =\big[p_i l_k-2\cos(\beta-\varepsilon d_k)\big]u_k,
                   \qquad k=j,\ j+1,
 \tag{4}
\]
is **one vector for the entire chain**. At the endpoints of the first separator, add to each endpoint the inward normal of the incident exterior arc times \(r_i\). Relative to the chord direction, these two vectors have angles \(\beta-\varepsilon d_j\) on the left and \(\pi-(\beta-\varepsilon d_j)\) on the right, by the tangent and corner angles just used. Their difference gives (4). At the other separator the angles are negated, giving the same formula. Finally, computing its right side using the two different disks incident to a given separator gives the same vector, by (2) and \(\cos(\beta-d)-\cos(\beta+d)=\sin d\). This proves conservation.

The signed coefficient \(p_1 l_k-2\cos(\beta-d_k)\) increases strictly with \(l_k\). For equal pressures it is linear. Otherwise (2) rewrites it as
\[
 \left(\frac{2p_1}{p_1-p_2}-1\right)\sin d_k-\sqrt3\cos d_k,
\]
strictly increasing in \(d_k\), itself increasing in \(l_k\).

**Nonzero vector.** If \(\mathcal F\ne0\), all \(u_j\) are parallel and (3) makes their orientation identical. Thus all chords have a common length \(l\) and all \(d_j\) a common value \(d\). Also \(\theta_R=\theta_L\) in each disk by (3). Its two exterior chords have equal lengths, as do its parallel separator chords; the vertices form a parallelogram. In fact its right chord has direction \(\alpha_j+\varepsilon d+\pi/3+\theta_R=\alpha_j+\pi/2\) by (1). Thus the vertices form a rectangle. The total displacement in one period makes these exterior chords vertical. The formulas give exactly \(n\) repetitions of a symmetric pair, with period \(1/n\); no assertion of global minimality is involved.

**Zero vector.** If \(\mathcal F=0\), again \(l_j=l\) and \(d_j=d\) are constant. Now each disk has a common center \(O_j=O_j^R=O_j^L\). By (1) for the high-pressure disks \(d<\beta\). Put
\[
 a=\beta-d,\qquad b=\beta+d,\qquad a_1=a,\quad a_2=b.
\]
Then
\[
 l=2r_1\cos a=2r_2\cos b,\qquad
 \theta_R=a_i+\Delta_j/2,\quad \theta_L=a_i-\Delta_j/2,\qquad
 |\Delta_j|<2a_i .
 \tag{5}
\]
There is no general parallelism requirement in this case.

## 3. The linkage in the zero-vector case

Define \(\lambda>0\) by \(r_1\sin a+r_2\sin b=1/(2\lambda)\). By (5),
\[
 r_1=\frac{\cos b}{2c\lambda},\qquad r_2=\frac{\cos a}{2c\lambda},\qquad
 l=\frac{\cos a\cos b}{c\lambda}.
 \tag{6}
\]
At separator \(j\) let \(m_j\) denote the chord midpoint. The same endpoint normals as in (4) give
\[
 O_j=m_j+\mathrm i r_i\sin(a_i) u_j,\qquad
 O_{j-1}=m_j-\mathrm i r_{3-i}\sin(a_{3-i}) u_j .
\]
Consequently the centers form an equilateral linkage:
\[
 O_j-O_{j-1}=\frac{\mathrm i u_j}{2\lambda},\qquad
 \sum_{j=1}^{2n}u_j=2\lambda,\qquad 0<\lambda\le n .
 \tag{7}
\]
The sum uses the unit vertical period.

Conversely prescribe \(d,\lambda,u_j\) as in (5)–(7) with \(|u_j|=1\) and alternating labels. These determine a candidate uniquely up to translation:

* Take successive centers by (7), the indicated midpoints and the endpoints \(m_j\pm l u_j/2\).
* For disk \(j\) of label \(i\), use its circle of radius \(r_i\) about \(O_j\). The right endpoint radius directions at the two separators are \(\alpha_j-a_i,\alpha_{j+1}+a_i\), so take the positive arc of angle \(2a_i+\Delta_j\); on the left take the positive arc in reverse traversal order of angle \(2a_i-\Delta_j\). Both are positive and less than \(2\pi\).
* Use separator arcs of signed turn \(2\varepsilon d\) in the counterclockwise traversal of this disk. The pressure law holds by (6) and \(2\sin\beta=1\), giving (2). The endpoint angles from §2 give precisely the required three-sector junctions.

Keep the candidate only if the developed arcs and translates have just their designated incidence: no other intersections, tangencies or identifications. This is a finite test in a period, since a compact set of finitely many arcs meets only finitely many lattice translates of itself. On the torus include the other lattice translations too. To see sufficiency, the constructed boundary of each disk is a simple closed curve in the plane, with total turn \(2\pi\) by (1), hence bounds a positively oriented Jordan disk. At each of its corners the unused branch lies outside that disk. No edge can enter its interior, by the intersection test and connectedness of the periodic graph; any other translated copy is itself unbounded and cannot lie within the disk. Thus disk interiors are disjoint, since containment would also put boundary edges inside another disk. Gluing the disks in their cyclic order and taking the period gives the required embedded annulus. Its two boundary loops wind once by (7).

## 4. Measures invariant under bending

Put
\[
 U(v)=2v+\sin(2v),\qquad
 B_0=\frac{\cos^2 b}{4c^2}\,[U(a)+4\cos^2a\,M(d)],\qquad
 A_0=\frac{\cos^2 a}{4c^2}\,[U(b)-4\cos^2b\,M(d)] .
\]
Then every embedded candidate of §3 satisfies
\[
 B=\frac{n B_0}{\lambda^2},\quad A=\frac{n A_0}{\lambda^2},\quad
 P=\frac{n P_0}{\lambda},\qquad
 P_0=\frac{2\pi}{3}\cos d+\sqrt3\,Q(d).
 \tag{8}
\]
Indeed take the signed area line integral of a disk about its center \(O_j\). The exterior arcs contribute \(2a_i r_i^2\), since their total turning is \(4a_i\). Replacing the two separators by their chords gives an additional \(l r_i\sin a_i=r_i^2\sin(2a_i)\) from those chords. Restoring the separators adds \(\varepsilon l^2 M(d)\) by the circular segment formula. Summing over disks proves the area formulas. Each pair contributes exterior length \(4(ar_1+br_2)\) and separating length \(2l Q(d)\), giving (8) by
\(a\cos b+b\cos a=\sqrt3\beta\cos d+d\sin d\) and \(\cos a\cos b=3/4-\sin^2d\).

The parameters \(d,\lambda\) are determined by \(A,B\). In fact \(A_0,B_0\) agree at zero and respectively increase and decrease strictly. Write \(M=M(d)\) in the next display; differentiation with \(U'=4\cos^2\) gives
\[
\begin{aligned}
 4c^2 B_0'/\cos^2 b
   &=-2\tan b\,U(a)+4\cos^2 a\,[M'-1+2(\tan a-\tan b)M]<0,\\
 4c^2 A_0'/\cos^2 a
   &= 2\tan a\,U(b)+4\cos^2 b\,[1-M'+2(\tan b-\tan a)M]>0 .
\end{aligned}
\]
Here \(M'\) is positive and increasing on \([0,\beta]\), with \(M'(\beta)=4-2\pi\sqrt3/3<.38\): the numerator of \(M''\) over \(\sin^4 v\) is \(v(1+2\cos^2v)-3\sin v\cos v\), increasing from zero with derivative \(4\sin v(\sin v-v\cos v)\). Thus the ratio in (8) determines \(d\), and the sum determines \(\lambda\).

Write \(S_0=A_0+B_0\). On \(0<d<\beta\),
\[
 S_0'=\frac{b\sin(2a)-a\sin(2b)}{2c^2}>0
\]
by decrease of \(\sin v/v\) on \((0,\pi)\). Its endpoint limit is \(1/\sqrt3+M(\pi/3)=2\pi/9+\sqrt3/6<1\). Also \(P_0'=\sin d\,(-2\pi/3+\sqrt3 M'(d))<0\), so \(P_0\) decreases to \(2\pi/\sqrt3\). Combining (7) and (8) yields the strict bound
\[
 \boxed{\displaystyle P>\frac{2\pi}{\sqrt3}\max(1,\sqrt{nS})}.       \tag{9}
\]
Indeed \(n/\lambda\ge1\) and \(n/\lambda=\sqrt{nS/S_0}>\sqrt{nS}\).

## 5. Fixed-data families of dimension \(2n-2\)

Fix \(0\le d<\beta\) and \(0<e<a=\beta-d\). Take successive \(u_j\)'s alternating between \(e^{\mathrm i e}\) and \(e^{-\mathrm i e}\), with the positive angle at the first separator of a high-pressure disk. Then \(\lambda=n\cos e\). This is a chain of \(n\) congruent pairs of period \(1/n\). We check embedding explicitly, multiplying lengths by \(n\) to see a single pair of period one.

In these rescaled coordinates the high-pressure disk has right and left outer chord lengths
\[
 z_R=\frac{\cos b\sin(a-e)}{c\cos e},\qquad
 z_L=\frac{\cos b\sin(a+e)}{c\cos e}.
\]
The complementary chords have lengths \(y_R=\cos a\sin(b+e)/(c\cos e)\) and \(y_L=\cos a\sin(b-e)/(c\cos e)\), so both columns have total height one. The columns are distance \(x=\cos a\cos b/c\) apart. Their high-pressure chords are both centered at height zero by the opposite slopes of the separators. All outer arcs lie outside the columns and are graphs over their chord intervals, because \(b+e<2\beta\). The top separator is a concave graph between the columns, with tangent angles \(d-e,-d-e\) traveling left to right; its lower counterpart is its negative. If \(e\ge d\) its maximum height is \(z_L/2<1/2\). Otherwise its maximum exceeds \(z_L/2\) by
\(x(1-\cos(d-e))/(2\cos e\sin d)\), strictly less than \(y_L/2\) because
\[
 \cos b(1-\cos(d-e))/\sin d\le\tan(d/2)<1/2\le\sin(b-e).
\]
Thus the positive upper graph stays strictly below \(1/2\) and all disks embed. This also proves sharpness of (9) for every \(n\): take \(d\uparrow\beta,\ e=(\beta-d)/2\), so \(\lambda/n\to1\).

Now hold \(d,\lambda\) fixed and vary the \(2n\) directions near this chain. The constraints
\[
 \sum_j\cos\alpha_j=2\lambda,\qquad \sum_j\sin\alpha_j=0
\]
have rank two, since the two angle values \(e,-e\) give linearly independent derivative columns. The implicit function theorem gives a smooth local manifold of dimension \(2n-2\). The strict turns in (5) persist, as does embedding: away from disjoint small vertex neighborhoods the finitely many nonincident compact edge portions have positive separation, and within the neighborhoods the three regular tangents stay uniformly separated. Only finitely many translates need be checked uniformly in a small parameter neighborhood. All areas, each component's area, both pressures and the total length remain exactly fixed by (6) and (8).

Translations were already removed by fixing one center. Other identifications are finite: the linear parts of cylinder isometries are independent sign choices on the two coordinates, and there are finitely many index and label choices. Thus this is dimension \(2n-2\) also modulo isometry, in the sense of a finite-to-one parametrization. In particular every \(n\ge2\) gives continua of distinct shapes at fixed data. The same construction works on a sufficiently long rectangular torus: first give the base configuration strictly more transverse room than its extent, then shrink the parameter neighborhood. The resulting area pairs cover the range
\[
 \frac{A-B}{A+B}=\frac{A_0(d)-B_0(d)}{S_0(d)},\qquad
       \frac{S_0(d)}n<S<\frac{S_0(d)}{n\cos^2 a}
\]
by (8) and the allowed \(e\). For \(0<d<\beta\) this describes an open set of unequal pairs.

## 6. Conditional consequence on the infinite flat Möbius strip

Consider the surface generated by \((u,s)\mapsto(-u,s+1)\). Let downstairs areas be \(0<m\le q\), and set
\[
 K=\min\{F(m,q),\,2+C\sqrt m,\,4\},\qquad
 C=\sqrt{8\pi/3-2\sqrt3},
\]
with \(F\) the planar double-bubble perimeter. Suppose the lift of the configuration to the orientation double cover consists of the embedded stationary alternating quadrilateral annulus considered above and its exterior, and the deck involution preserves the labels. Normalize its circumference from two to one. Its new total area is \(S=(m+q)/2\), and its perimeter \(P\) is exactly the downstairs cost. The free deck involution swaps the two ends and commutes with vertical translation; it cannot preserve a closed chamber disk by the Brouwer fixed-point theorem. Thus the number \(n\) of disks of each label is even, in particular \(n\ge2\).

If \(\mathcal F=0\), (9) gives
\[
 P>\frac{2\pi}{\sqrt3}\max(1,\sqrt{m+q})
     >2+C\sqrt m\ge K,
\]
using \(m\le(m+q)/2\) and \(2\pi/\sqrt3>2+C/\sqrt2\) (for example \(3.1415<\pi<3.1416,\ 1.732<\sqrt3<1.733\)).

If \(\mathcal F\ne0\), rescale one repeated pair of period \(1/n\) to period one. It has total area \(T=nS\) and perimeter \(P\). With its two exterior heights \(y,z>0,\ y+z=1\), their outer half-angles \(v_+,v_-\in(0,\pi/3)\), separator length of chord \(x\) and half-angle \(\delta\), the elementary segment formulas of [C, §7.2][C] give
\[
 T=x+y^2M(v_+)+z^2M(v_-),\qquad
 P/2=xQ(\delta)+yQ(v_+)+zQ(v_-).
\]
For \(0<h<1\) and \(0\le v\le\pi/2\),
\[
 hQ(v)-h^2M(v)\ge I(h),\qquad I(h)=\int_0^h\sqrt{1-t^2}\,dt:
\]
its derivative is \(h M'(v)(\sin v-h)\), with minimum at \(\arcsin h\) of the stated value. Since \(I\) is strictly concave, \(I(y)+I(z)>I(1)=\pi/4\). Therefore \(P>2T+\pi/2=n(m+q)+\pi/2\). If \(n\ge4\) this implies
\[
 P>4(m+q)+\pi/2\ge2\sqrt{2\pi(m+q)}
 \ge2\sqrt\pi(\sqrt m+\sqrt q)\ge F(m,q)\ge K
\]
by a square and comparison with two disjoint disks.

Accordingly any such annular configuration of cost at most \(K\) has \(n=2\) and is the repeated symmetric pair upstairs. On the cylinder the vertical symmetry line is determined by the two columns of triple vertices; the deck action \((u,s)\mapsto(-u,s+1/2)\) in normalized coordinates forces the middle of those columns to be \(u=0\). Undoing the normalization gives exactly a symmetric unit-period pair centered on the one-sided core downstairs. This is an **annular incidence reduction**, not a proof that arbitrary minimizers have this incidence or that every stationary pair minimizes.

## Reference and scope

[C] J. Corneli, P. Holt, G. Lee, N. Leger, E. Schoenfeld and B. Steinhurst, [*The double bubble problem on the flat two-torus*](https://doi.org/10.1090/S0002-9947-04-03551-2), Transactions of the American Mathematical Society **356** (2004), 3769–3821. Numbering follows [arXiv:math/0308262v1][C], especially §5.2 and Remark 6.7.

[M] F. Morgan, [*The Space of Planar Soap Bubble Clusters*][M], arXiv:1605.07423, §1.

The fixed-data families are stationary examples, not global minimizers or a stability assertion. No external review, formal verification or priority is claimed.

[C]: https://arxiv.org/pdf/math/0308262


[M]: https://arxiv.org/pdf/1605.07423
