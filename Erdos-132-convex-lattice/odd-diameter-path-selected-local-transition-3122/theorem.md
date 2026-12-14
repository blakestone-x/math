# A local transition at 27 vertices for selected displacements on odd diameter paths (3122)

**Abstract.** For an odd-order planar diameter path, consider two objectives: the ratio of the diameter to the largest nonedge, and the greatest possible distance from a pivot to a point at unit distance from its two mates, normalizing the second distance to one. The path maximizing the first objective is a strict local maximizer of the second through 25 vertices. Starting at 27 vertices this fails at every odd order. A one-sided perturbation shortens the diameter, lengthens the selected displacement and keeps every required nonedge at most one. The large-order mechanism changes one turn on the scale \(\theta^{-4}\) per unit loss in diameter, whereas a gain requires only order \(\theta^{-3}\).

## 1. Precise optimization problem

Fix \(h\ge2\) and let \(P_0,\ldots,P_{2h}\) be distinct planar sites with successive distances \(D>1\) and all other distances at most one. For an internal index \(i\), a **selection** consists of a further point \(Y\), distinct from these sites, at unit distance from \(P_{i-1},P_{i+1}\) and at distance at most one from every path vertex. Thus in the extended configuration \(D,1\) are the two largest distances and \(Y\) is a diameter-isolate. Write \(q=|YP_i|\). We maximize over a single selected index, not over configurations required to carry several extra selected points simultaneously. Shape neighborhoods refer to the normalized ordered path modulo isometry; reversal is immaterial. Extra ambient sites are not constrained or included in this optimization.

Use the odd-path diameter extremizer \(P^*\) from [3055]. Let \(q_*\) be its largest selected displacement. The reference shape, turns and \(q_*\) are specified below.

**Theorem.**

* For \(2\le h\le12\), every sufficiently close, noncongruent feasible path has every selected displacement strictly below \(q_*\).
* For every \(h\ge13\), arbitrarily close feasible paths admit a selection at index \(2\) with displacement strictly greater than \(q_*\). Reversal gives the corresponding assertion at \(2h-2\).

This is a local transition. It does not identify a global maximizing path for the second objective at general order, classify all choices of marked index at high orders, or address the multiplicities needed for Erdős–Pach #132. The diameter extremum of [3055] is not contradicted.

### Reference data

By [3055, §§1–3,5][3055] there is a unique relevant angle
\[
 \theta=\frac{\pi}{2(h-1/2+\lambda)},\qquad 1<\lambda<3/2.
\]
With \(e(x)=(\cos x,\sin x)\), put
\[
 E=\frac1{2\sin(h\theta)},\qquad O=\frac1{2\sin((h-1)\theta)},
 \qquad E^2+O^2+2EO\cos(3\theta)=1 .
\]
Then \(P_j^*=E e(j\theta)\) at even indices and \(-O e(j\theta)\) at odd indices. The extremal diameter and its excess satisfy
\[
 D_*^2=1+p,\qquad p=8EO\cos\theta\,\sin^2\theta .
\]
Every path as above has \(D\le D_*\), with equality only on this shape. The nonedges at one in the reference path are precisely the three-step chords and the two full row closings \(P_0P_{2h},P_1P_{2h-1}\), by the strict ordering of same- and opposite-row lengths in [3055].

Write \(N=2h-1\) and use the alternating diameter vectors
\[
        V_j=(-1)^j(P_{j+1}-P_j),\qquad 0\le j\le N.
\]
After an isometry their bearings are \(s_0=0,\ s_j=\sum_{i=1}^j t_i\), with \(0<t_i<\pi/3\) and \(T=s_N<\pi\), as in [3055]. Conversely the coordinates \(D,t_1,\ldots,t_N\) reconstruct the path continuously up to isometry. Reference turns are \(a,b,a,b,\ldots,a\), where
\[
       a+b=2\theta,\qquad
       \sin(a/2)=E\sin\theta/D_*,\qquad
       \sin(b/2)=O\sin\theta/D_*,\qquad a<b .
\]
The two closing vectors \(P_{2h}^*-P_0^*\) and \(P_1^*-P_{2h-1}^*\) are identical unit vectors. Their common bearing is \(T_*/2-\pi/2\) when \(s_0^*=0\).

### Selecting an actual point

At a marked pivot \(i\), the two unit-circle intersections on its neighbors have distances from \(P_i\) given by the difference and sum of the two perpendicular heights over the span \(x=2D\sin(t_i/2)\le1\). Only the difference is at most one, since both heights are at least \(\sqrt3/2\). Hence a selection must have displacement
\[
 Q(D,t_i)=D\cos(t_i/2)-\sqrt{1-D^2\sin^2(t_i/2)} .
\]
It increases strictly in the turn at fixed \(D>1\), as seen by rationalizing the numerator. Put
\[
                        q_*=Q(D_*,b).
\]

For \(h\ge3\), the near intersection at each even pivot is indeed a selection on the reference path, and it stays feasible on nearby feasible paths. To see this, \(\theta<\pi/7<.45\), \(E=1/(2\cos((\lambda-1/2)\theta))<.562\) and \(O=1/(2\cos((\lambda+1/2)\theta))<.848\), using \(\cos v\ge1-v^2/2\). Therefore \(p<.78\), and
\[
 q_*\le\sqrt{D_*^2-1/4}-\sqrt3/2<.4,\qquad 2E\sin\theta<.51 .
\]
The two vertices two steps from the pivot are thus strictly within one of the near intersection by the triangle inequality. Every further vertex lies within one of all three vertices of the marked triple, so is strictly within one of the near intersection, an interior point of that triangle, by strict convexity of a disk. The new site is distinct because all path vertices are strictly exposed by diameter-radius disks at their mates. Distinctness and these strict noncontact inequalities persist under small perturbations, while the two unit contacts are maintained by the construction.

For \(h=2\) the reference has \(D_*=\sqrt2\) and the even turn spans one. Its near intersection at index 2 is on the radial line of \(P_2^*\), at radius \(E-q_*\), since the neighboring odd points are symmetric across that line with midpoint on the opposite ray. Here \(.5<E<.58\) since \(\pi/6<\theta<\pi/5\), and \(.45<q_*=\sqrt{7/4}-\sqrt{3/4}<.5\). Both remaining path vertices have distance less than \(.58+.13<1\) from that point. As \(Q\) increases in both \(D\) and span when written as the difference \(\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}\) with those two independent variables, no noncongruent path can attain \(q_*\). This proves the first case for \(h=2\).

For \(h\ge3\), odd marks have a strict deficit in displacement at the reference path and thus also nearby. It suffices below to study even marks.

## 2. A first-order system with all active constraints

Let \(d\) denote first-order **loss** of diameter and \(v_i\) the first-order changes of the turns. Write \(\sigma_0=0,\ \sigma_j=\sum_{i=1}^j v_i\) and \(C_j=\cos(s_j^*-T_*/2)>0\). The relevant necessary tangent inequalities are
\[
\begin{aligned}
 d&\ge0,\\
 -R v_i-v_j&\le Ld
      &&\text{for adjacent positions with \(i\) odd and \(j\) even},\\
 G(v)&\le d/D_*^2,\qquad C_N\sigma_N-G(v)\le d/D_*^2,&\\
 G(v)&:=\sum_{j=1}^{h-1}(C_{2j}\sigma_{2j}-C_{2j-1}\sigma_{2j-1}).
\end{aligned}                                                     \tag{1}
\]
Here
\[
\begin{aligned}
 f(u,w)&=\log\sin(u/2)+\log\sin(w/2)+\log\cos((u+w)/2),\\
 R&=f_u(a,b)/f_w(a,b),\qquad
 L=2/(D_*p f_w(a,b)).
\end{aligned}
\]
Indeed the bound on a three-step chord is \(f(t_i,t_j)\ge\log((1-D^{-2})/8)\), by expanding three alternating vectors; equality holds at \((a,b,D_*)\). Both partial derivatives are positive. This gives the pair inequalities. For the closings project on the fixed common reference bearing. The derivative of length is the derivative of this projection since the reference vectors are unit in that direction. The projection of \(V_j\) is \(-D\sin(s_j-T_*/2)\), and \(P_1-P_{2h-1}=\sum_{j=1}^{h-1}(V_{2j-1}-V_{2j})\). Thus its length derivative is \(D_*G(v)-d/D_*\). The two closing vectors sum to \(V_0-V_N\), yielding the other bound. The diameter-loss condition follows from [3055]. All other nonedge inequalities are strict at the reference path.

At an even mark \(i\), the first derivative of its displacement is positive exactly when
\[
              v_i>Zd,\qquad Z=\frac{1+(1-q_*^2)/D_*^2}{q_*\sin(b/2)} .
                                                                    \tag{2}
\]
This follows by differentiating the constant-displacement equation
\(\cos(t_i/2)=(D^2+q_*^2-1)/(2Dq_*)\) and using \(Q_t(D_*,b)>0\).

Two uses of (1) will be important.

1. If for every even mark \(i\), every **nonzero** direction satisfying (1) has \(v_i<Zd\), there is strict local maximality. Otherwise a sequence of distinct nearby shapes with a nondecreasing displacement has a subsequence with the same mark, necessarily even. Divide the parameter differences by their Euclidean norms and take a convergent subsequence on the unit sphere. Differentiating the constraints gives (1) and \(v_i\ge Zd\), impossible.
2. If \(d=1\), all the chord inequalities in (1) are strict and (2) holds, the actual family \(D=D_*-\varepsilon,\ t_i=t_i^*+\varepsilon v_i\) for small positive \(\varepsilon\) improves the marked displacement. The active nonedges move strictly below one and all others remain below one by continuity, with distinct vertices and \(D>1\). The near intersection continues to give an actual selection by §1. This uses strict inequalities, not a sufficiency assertion for a merely weak tangent direction.

## 3. Exact finite transition certificates, \(3\le h\le30\)

For the chord rows write (1) as \(Av\le dB\), with \(N\) columns, \(N-1\) pair rows indexed by the **lower** of the two positions, then the two closing rows. The last two right sides are \(1/D_*^2\); the others are \(L\). All are positive.

### Dual certificates up to 25 vertices

For \(3\le h\le12\) and each even position \(j\le h\), the [checker](verify.py) constructs nonnegative row weights \(w\) satisfying
\[
                    A^\mathsf{T} w=e_j,\qquad w^\mathsf{T}B<Z .      \tag{3}
\]
Here \(e_j\) denotes a coordinate unit vector. For \(j<h\) give pair row \(j\) weight zero and solve the remaining square linear system. For a central even mark \(j=h\), omit pair rows \(h-1,h\), give reflected pair rows equal weights, and solve for the remaining \(h-2\) pair weights and two closing weights on columns 1 through \(h\). The other columns follow by symmetry. In fact \(C_{N-k}=C_k\), and the coefficient of \(v_i\) in \(G\) is \(\sum_{k=i}^{N-1}(-1)^k C_k\); this is unchanged under \(i\mapsto N+1-i\), since the sum starting at 1 vanishes. Both closing rows are individually invariant. This also covers all even positions in the other half by reflection.

The certified upper bounds on \(w^\mathsf{T}B/Z\) are all at most \(.976360\). Hence \(v_j<Zd\) if \(d>0\). If \(d=0\) all even changes are nonpositive by (3), so all odd changes are nonnegative by (1). Put \(A_o=\sum_{i\text{ odd}}v_i,\ A_e=\sum_{i\text{ even}}v_i\). Deleting any one odd turn leaves adjacent pairs. Sum their pair inequalities for each deletion, then sum over deletions, to obtain
\[
 R(h-1)A_o+h A_e\ge0,\qquad
 h\sigma_N\ge [h-R(h-1)]A_o .
\]
But the closings imply \(\sigma_N\le0\), and \(R<h/(h-1)\) for \(h\ge3\) by [3055, §3][3055]. Thus \(A_o=0\) and then \(\sigma_N=A_e=0\). The signs already established force every change to vanish. This excludes every nonzero direction with \(d=0\), completing the strict local result.

### Primal certificates from 27 through 61 vertices

For \(13\le h\le30\), omit pair row 2 and solve the square equality system on all other rows at \(d=1\). Multiply the resulting vector by \(99/100\) to obtain \(v\). The checker verifies all rows of \(Av<B\), **including the omitted row**, and \(v_2/Z>1\), with certified lower bounds at least \(1.032362\). This gives the strict perturbation of §2.

### Why these finite checks are exact

Write \(z=\cos\theta\). By [3055, §5][3055] the unique relevant root is in \((\cos(\pi/(2h+1)),\cos(\pi/(2h+2)))\) and satisfies
\[
 U_{2h-2}(z)^2-4z(z-T_{2h-1}(z))=0 ,
\]
using the standard Chebyshev polynomials of the second and first kind respectively. The checker starts strictly inside that interval using \(3.14<\pi<22/7\) and alternating cosine bounds. It brackets the root by opposite signs using exact integer comparisons on the grid \(1/S,\ S=10^{70}\). The function **poly** uses the recurrence for \(S^j U_j\) and \(S^j T_j\), returning \(S^{4h-4}\) times the polynomial. Bisection ends with consecutive grid values of opposite signs.

The subsequent operations enclose the exact root by closed intervals. Use
\[
 p=\frac{2z}{U_{h-1}U_{h-2}},\qquad
 \sin(a/2)=\frac1{2D_*U_{h-1}},\qquad
 \sin(b/2)=\frac1{2D_*U_{h-2}}.
\]
At even \(j\) the centered reference bearing is \((j-h+1)\theta-a/2\); at odd \(j\) it is \((j-h)\theta+a/2\). Thus the cosines \(C_j\) use just the Chebyshev values and nonnegative square roots. Addition and subtraction of interval endpoints are exact, products use all four endpoint products rounded outward, and reciprocal intervals with zero excluded reverse the endpoints with outward rounding. Square roots use integer square root on the scaled endpoints with one grid unit added to the upper end. Python integers are unbounded.

Each square system is solved by interval Gauss–Jordan elimination. The row choice uses interval midpoints for convenience, but every chosen pivot interval must miss zero. Division and row subtraction enclose the exact operations; pivot entries and eliminated entries are set to one and zero by the exact row identities. Thus the intervals contain the solution of the specified **exact** nonsingular system. In the dual check this is why the identities in (3) hold exactly; it would not suffice merely to observe interval overlap in those identities. The sign and ratio comparisons are all strict at the required ends. The [replay](replay.txt) lists upper bounds rounded up and lower bounds rounded down in millionths.

## 4. An improving perturbation at every \(h\ge31\)

We now give an analytic construction that does not require solving larger systems. Let \(n=h-1,\ r=R-1,\ c=1-(h-2)r,\ \ell=.9L\). We have \(r>0,\ 0<c<1\) by [3055]. Choose parameters \(H,B_0>0\) and put
\[
 \begin{aligned}
 v_1&=-(H+\ell)/R, & v_2&=H,\\
 v_i&=A_0:=(B_0-\ell)/R &&(i\ge3\text{ odd}),\\
 v_i&=-B_0 &&(i\ge4\text{ even}).
 \end{aligned}
\]
Set \(d=1\). The sum \(R v_{\rm odd}+v_{\rm even}\) in each adjacent pair is \(-\ell\) except between positions 2 and 3, where it is larger by \(H+B_0\). Thus all pair inequalities are strict. We impose
\[
              rH+cB_0=h\ell,\qquad G(v)=0.                         \tag{4}
\]
The first equation is exactly \(\sigma_N=0\). Both closing inequalities will therefore be strict.

### Solving the two conditions

Define
\[
 d_j=2j-n-2,\qquad c_j=C_{2j-1}=\cos(d_j\theta+a/2)\quad(1\le j\le n),
 \quad S_0=\sum_{j=2}^n c_j,\quad G_0=-\sum_{j=2}^n d_j c_j .
\]
By symmetry of \(d_2,\ldots,d_n\) about zero and summation of a cosine progression,
\[
 S_0=\cos(a/2)\frac{\sin((h-2)\theta)}{\sin\theta},\qquad
 G_0=\sin(a/2)\sum_{j=2}^n d_j\sin(d_j\theta)\ge0 .
\]
Assume the first equation of (4), and put \(g=(rB_0+\ell)/R\). Successive two-turn changes after the first pair sum to \(-g\). Working backward from \(\sigma_N=0\) gives
\[
 \sigma_{2j}=(n-j)g-A_0\ (1\le j\le n),\qquad
 \sigma_{2j-1}=(n-j+1)g\ (2\le j\le n).
\]
Since \(C_{2j}=c_{n+1-j}\), substitution gives the exact formula
\[
 R G(v)=c_1(H-B_0+2\ell)-(B_0-\ell)S_0-(rB_0+\ell)G_0 .            \tag{5}
\]
At \(H=0,\ B_0=h\ell/c\) the right side is negative. At \(B_0=\ell,\ H=(h-c)\ell/r\) it is positive: by the bounds below,
\[
 \frac{c_1(h-1)}r>\frac{1.49(h-1)}{1.6\theta}>(1+1.6\theta^2)h>R G_0 .
\]
Linearity now gives a pair satisfying (4) with \(H>0,\ B_0>\ell\).

Put \(\alpha=c_1/S_0\). By (5), \(B_0\le\ell+\alpha(H+2\ell)\). Thus \(h\ell=rH+cB_0\le rH+B_0\) implies
\[
 H\ge\frac{(h-1-2\alpha)\ell}{r+\alpha}
     >\frac{1.46(.9)(.97)}{1.6+2.56}\,\theta^{-4}
     >.30\,\theta^{-4}>4.1\,\theta^{-3}> Z .
\]
Consequently (2) holds at position 2. This constructs the required improving directions for all remaining odd orders.

### Uniform bounds

Here \(0<\theta<\pi/63<.05\). Since \(a<\theta\),
\[
\begin{gathered}
 c_1=\sin((\lambda+1/2)\theta+a/2)\in(1.49\theta,2.5\theta),\\
 S_0=\frac{\cos(a/2)\cos((\lambda+3/2)\theta)}{\sin\theta}>.98/\theta,
 \qquad 0\le G_0\le h^2\theta/2<h .
\end{gathered}
\]
In particular \(\alpha<2.56\theta^2\), and \(h-1-2\alpha=\pi/(2\theta)-\lambda-1/2-2\alpha>1.46/\theta\). For \(k=O/E,\ m=\cos(2\theta)/\cos\theta\), [3055, §3][3055] gives
\[
 r=\frac{k^2-1}{1+km}
   =\frac{\sin(2\lambda\theta)\sin\theta}
   {\cos^2((\lambda+1/2)\theta)(1+km)}<1.6\theta^2,
\]
since \(k>1,\ m\ge\cos(2\theta)\ge.995\).

Finally both radii are in \((.5,.503)\), using \(\cos((\lambda\pm1/2)\theta)\ge.995\). Thus \(1.99\theta^2<p<2.03\theta^2,\ D_*<1.003,\ \sin(b/2)>.498\theta\). Now \(f_w(a,b)=(\cot(b/2)-\tan\theta)/2<1.005/\theta\), so \(L>.97/\theta\); also \(q_*\ge p/(2D_*)>.99\theta^2\), giving \(Z<4.1\theta^{-3}\). These comparisons use \(\sin v\le v,\ \sin v\ge v-v^3/6,\ \cos v\ge1-v^2/2\) in the small positive range. The rational margins are checked at the end of the script. This completes the proof.

## Reproduction

    set -o pipefail
    sha256sum -c 3122.sha256
    python3 -IB verify.py | diff -u replay.txt -

[Immutable source statement and digest](antecedents.tsv). The finite portion certifies tangent inequalities, not a numerical search over path shapes. No claim of priority, formal proof-assistant verification or external review is made.

[3055]: https://github.com/blakestone-x/math/blob/e10426bede68a52dc9f0df8520f66baa08d2bd78/Erdos-132-convex-lattice/sharp-odd-path-diameter-ratio-3055/theorem.md
