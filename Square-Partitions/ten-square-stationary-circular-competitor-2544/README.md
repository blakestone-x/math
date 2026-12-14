# An embedded stationary ten-cell partition of the square

In the unit square, there exists a partition into ten cells each of area \(1/10\), stationary for total interior interface length under area-preserving variations, with
\[
4.2297052244776666569659308404<L<4.2297052244776666569659308405.
\]
Here each interior edge is counted once and walls are omitted. This provides an upper bound on the infimum, not a lower bound, and neither local nor global minimality is proved. In the normalization with unit cell areas and exterior counted once, \(\sqrt{10}(4+L)\) lies between \(26.02461298113672270649560023\) and \(26.02461298113672270649560025\). This rounds to the prior numerical benchmark \(26.025\) in [Cox–Flikkema, Fig. 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf); see also [Cox's atlas, p. 4](https://users.aber.ac.uk/sxc/MINPICS/best_candidates_1.pdf#page=4). The contribution here is an exact existence certificate for a stationary competitor of that incidence, not a new predicted incidence or numerical benchmark. The drawing is strictly shorter than the separately audited [2543 rational competitor](https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/rational.md), whose interior-once length is \(>4.2297057302\) by a fourth-order Taylor lower bound for its arc speeds, verified by the same checker. Both drawings count walls and normalize area the same way.

## Equations

Use the upper-right quadrant of \((-1/2,1/2)^2\), with \(O=(0,0)\), \(A=(a,0)\), and further junctions \(B,D,M,S,T\) specified below. Put a straight edge \(OA\), then five constant-curvature arcs as in the table. Parameters are \(a,R,C,g,r,b,u,v,t\), all positive, and \(w=u+v\). An arc is specified by its length \(l\), initial unit tangent angle \(\theta\), and signed total turn \(\tau\); its terminal unit tangent has angle \(\theta+\tau\).

| Arc | Length | Initial tangent | Turn |
|---|---:|---:|---:|
| \(AB\) | \(R\) | \(\pi/3\) | \(u\) |
| \(BD\) | \(C\) | \(2\pi/3+u\) | \(v\) |
| \(DM\) | \(g\) | \(\pi+w\) | \(-w\) |
| \(BS\) | \(r\) | \(u\) | \(-u\) |
| \(DT\) | \(b\) | \(\pi/3+w\) | \(t\) |

Starting from its initial point, the arc displacement is
\[
l\,\operatorname{sinc}(\tau/2)(\cos(\theta+\tau/2),\sin(\theta+\tau/2)).
\]
For the fifth arc we impose \(t+w=\pi/6\) and may compute its displacement using initial tangent \(\pi/2-t\) even off that equality when evaluating the equation system. Three endpoint equations impose \(M_x=0\), \(S_x=1/2\), \(T_y=1/2\). In the certified parameter box, \(0<\pi/3+u<\pi/2\), \(\pi/2<2\pi/3+u<2\pi/3+w<\pi\), and \(0<u<w<\pi/6\). These inequalities prove that every arc is strictly monotone in the direction of each coordinate change: the derivative may vanish in one coordinate at \(M,S,T\) but not in the relative interior of any arc.

Writing \([U,V]=\det(U,V)\), the contribution of a directed arc from \(U\) to \(V\) to \(\frac12\oint(x\,dy-y\,dx)\) is
\[
[U,V]/2 + Q(l,\tau), \qquad Q(l,\tau)=l^2(\tau-\sin\tau)/(2\tau^2),
\]
with its continuous value at zero. The correction is the signed circular segment area, obtained by translating to the center and subtracting the signed triangle area from the sector area. Put \(q_1=Q(R,u),q_2=Q(C,v),q_3=-Q(g,w),q_4=-Q(r,u),q_5=Q(b,t)\). With \(E=(1/2,0)\) and \(N=(0,1/2)\), the next three equations set each of the following areas to \(1/20\):
\[
\begin{aligned}
OABDM:\quad & ([A,B]+[B,D]+[D,M])/2+q_1+q_2+q_3,\\
AESB:\quad & (S_y/2-[B,S]-[A,B])/2-q_4-q_1,\\
MDTN:\quad & (-[D,M]+[D,T]+T_x/2)/2-q_3+q_5.
\end{aligned}
\]
The remaining two equations, in addition to the endpoint, area, and turn equations, are
\[
uC(r+R)-vrR=0,\qquad (wC+vg)b-tgC=0.
\]
They are precisely the pressure compatibility relations checked below.

## Embedding and ten equal areas

At the certified root the following orders hold:
\[
0<a<D_x<T_x<B_x<1/2,\qquad
0<B_y<S_y<M_y<D_y<1/2.
\]
For monotone arcs these inequalities put nonincident endpoint boxes apart, and incident arcs meet only at their shared endpoint since the open boxes are disjoint. The segment \(OA\) meets the arc system only at \(A\). The only contacts with the coordinate axes are \(OA\), \(A\), and \(M\), and the only outer-wall contacts are \(S,T\). Reflect over both axes, introducing no cuts along the axes except the two copies of \(OA\) which form one straight segment. The three quarter faces above are disks, bounded by nonintersecting arcs and the listed straight segments. The corner face \(BSKTD\), where \(K=(1/2,1/2)\), fills the remaining quarter area \(1/4-3/20=1/10\). The \(OABDM\), \(AESB\) and \(MDTN\) quarter faces each pair with their reflection across an uncut seam, respectively vertical, horizontal and vertical. There are thus six paired cells plus four corners, all of area \(1/10\). The total interior interface is \(2a+4(R+C+g+r+b)\).

## Stationarity (without a restriction on the variations' symmetry)

In the quadrant let \(I,J,H,K'\) denote the full interior, right side, top side and corner labels incident there, respectively. Assign pressures
\[
p_I=0,\qquad p_J=-u/R,\qquad p_H=w/g,\qquad p_{K'}=-v/C,
\]
and copy these pressures to the reflected labels. For each directed arc, its signed curvature is the pressure on the left minus that on the right. The left/right pairs for \(AB,BD,DM,BS,DT\) are \((I,J),(I,K'),(I,H),(K',J),(H,K')\), respectively. For \(AB,BD,DM\) the curvature identities follow immediately from the table. For \(BS\) and \(DT\) the two pressure equations give \(-u/r=p_{K'}-p_J\) and \(t/b=p_H-p_{K'}\). The straight axis segment separates the two equal interior pressures. Reflection reverses both orientation-dependent pressure difference and signed curvature.

The outgoing directions at \(A\) are \(\pi/3,\pi,5\pi/3\) (including reflection across the horizontal axis); at \(B\) they are \(u,2\pi/3+u,4\pi/3+u\); at \(D\) they are \(\pi/3+w,\pi+w,5\pi/3+w\). Thus each triple satisfies the \(120^\circ\) force balance. At a reflected join \(M\) the tangent is horizontal and the two segments join smoothly; their curvature agrees under reflection combined with reversal of traversal. The endpoints \(S,T\) meet their walls orthogonally. For a differentiable ambient variation tangent to the walls, the first variation of an oriented arc length is its endpoint work minus the integral of curvature times the variation dotted with the left unit normal. The endpoint work cancels at the triples and interior joins, and vanishes at the walls. The weighted first variation of the cell areas with the stated pressures has the same interior term: on an arc the pressure multiple of outward flux is minus left-minus-right pressure times the left-normal flux. This proves \(\delta L=\sum_i p_i\,\delta |E_i|\), hence \(\delta L=0\) when all area derivatives vanish.

## Exact certificate

The [checker](verify.py) evaluates the nine equations and their Jacobian using interval automatic differentiation. Put \(z_0=\mathtt{CENTER}/10^{43}\) and \(U=z_0+[-10^{-31},10^{-31}]^9\). A rational matrix \(J\) proposed by approximate inversion is accepted only if the interval tests give
\[
\sup_U\|I-JDf(z)\|_\infty<10^{-10},\qquad \|Jf(z_0)\|_\infty<5\cdot10^{-44}.
\]
Thus \(z\mapsto z-Jf(z)\) is a contraction mapping \(U\) into itself. The same Jacobian inequality implies \(J\) is nonsingular, as \(JDf(z)\) is invertible at \(z_0\). The fixed point therefore solves \(f(z)=0\). The interval checks prove embedding and enclose \(L\) throughout \(U\), and do not infer any uniqueness beyond this small root box.

Interval endpoints use a \(10^{-56}\) grid with exact integer outward rounding. The checker bounds \(\pi\) by Machin's formula with 44 alternating terms per arctangent and the first omitted term. Its entire \(A(x)\) function means \((x-\sin x\cos x)/(2x^2)\) with \(A(0)=0\); the arc correction is \(Q(l,\tau)=l^2 A(\tau/2)/2\). For \(\sin,\cos,\operatorname{sinc}\) on \(|x|\le2\), and for \(A\) on \(|x|\le1\), the first omitted value or derivative monomial after 32 terms has magnitude at most \(65\cdot 2^{64}/64!\), as follows from their factorial coefficients. The positive term magnitudes after that point decrease by a ratio less than \(1/2\), so the same bound doubled suffices for all the tails. This is smaller than one grid unit and is checked as an integer inequality. Square roots are enclosed by integer squaring. The polynomial comparator has primitive speed \(c\sqrt{1+m^2(1-2s)^2}\) for \(0\le s\le1\), where \(c\) is the chord length. The even Taylor polynomial of degree four in \(m^2(1-2s)^2\) is a lower bound by the positive fifth derivative. Its integrated multiplier is \(1+m^2/6-m^4/40+m^6/112-5m^8/1152\). The hard-coded comparison uses the five audited chords, four reflections, and the same straight axis segment.

Replay with the Python 3 standard library:

```bash
set -eo pipefail
python3 -IB verify.py | diff -u verify.txt -
```
