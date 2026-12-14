# Six exact equal-area partitions of a square into nine chambers

## Result and scope

Let $Q=(0,1)^2$. For a finite-perimeter partition of $Q$, count internal lengths once, equivalently $L=\tfrac12\sum_i P(E_i;Q)$. Let $L_9$ be the infimum over all partitions into nine chambers of area $1/9$, without connectivity restrictions.

**Construction theorem.** There are six embedded networks of circular arcs (including straight segments) in the closed square with nine chambers of area exactly $1/9$ each, eight perpendicular wall contacts, and eight interior $120^\circ$ triple points. Each admits pressures for which signed curvatures are the corresponding pressure differences. The following integers give strict enclosures $N/10^{24}<L<(N+1)/10^{24}$ for the constructed networks.

| Fork corners $J$ | $N$ |
|:--|--:|
| None | 3949630963197565890079083 |
| 1 | 3921655552401066772947193 |
| 1, 3 (adjacent) | 3900960118029777144210855 |
| 1, 5 (opposite) | 3920578232298370295683659 |
| 1, 3, 5 | 3912478931760344023405597 |
| 1, 3, 5, 7 | 3951185769563001031832930 |

The adjacent pair beats each of the other five constructions by more than $0.0115$. In particular,

$$
L_9\le L_{\{1,3\}}<3.900960118029777144210856<3.901.
$$

These are feasible competitors. The comparison is between six particular networks, not between minima within their respective incidence types. The argument neither classifies equilibria nor proves local or global minimality.

![Six constructed networks, with fork stems in red and the central chamber shaded](networks.svg)

*Illustrative drawing from the numerical centers. The proof uses interval arithmetic, not the drawing.*

**Prior candidates.** D. El-Khechen, [Decomposing and Packing Polygons](https://spectrum.library.concordia.ca/id/eprint/976664/1/NR63446.pdf#page=111), Concordia PhD thesis (2009), Figure 44, shows a one-fork circular-cut candidate and reports about $3.921669$. S. J. Cox and E. Flikkema, [The minimal perimeter for N confined deformable bubbles of equal area](https://doi.org/10.37236/317), Electronic Journal of Combinatorics 17 (2010), R45, [Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf), give a numerical candidate with adjacent forks. See also [Cox's square table](https://users.aber.ac.uk/sxc/MINPICS/best_candidates_1.pdf#page=4). Their unit-area-per-chamber, exterior-once length is $3(4+L)$, since lengths scale by three. For the adjacent pair here this lies strictly between $23.702880$ and $23.702881$, agreeing with their $23.703$ at the displayed precision. We do not claim discovery of that pattern, or identify a rounded numerical configuration with an exact root. The point is to prove simultaneous feasibility and length enclosures.

## 1. Incidence and coordinates

Number the tips $T_0,\ldots,T_7$ counterclockwise starting on the bottom side, two tips per open side. Subscripts of peripheral objects are modulo eight. The wall interval from $T_i$ to $T_{i+1}$ belongs to chamber $i$ and contains $c_i=i\bmod 2$ corners. Use the positively oriented wall frame at $T_i$: first axis along the counterclockwise wall tangent, second axis inward. Its rotation into global coordinates is $M_i$, rotation by $\lfloor i/2\rfloor\pi/2$. Chamber 8 is central.

Choose fork indices $J$ among the odd indices. The six choices in the theorem represent the subsets of four corners modulo the symmetries of the square: the two-element subsets split into adjacent and opposite. This is only a choice of constructions. Put $I=\{0,\ldots,7\}\setminus J$ and $S=\{j+1:j\in J\}$.

* Arm $A_i$ goes from $T_i$ to $V_i$. For $j\in J$, identify $V_j=V_{j+1}$.
* Stem $R_i$ goes from $V_i$ to $U_i$ for $i\in S$. Otherwise $U_i=V_i$ for $i\in I\setminus S$.
* Cycle edge $C_i$ goes from $U_i$ to the next $U$ in cyclic order on $I$.

For the 16 oriented edges, take the arms in increasing index, then the cycles in increasing index, then the stems $R_{j+1}$ in increasing order of $j\in J$ (thus $R_0$ comes last if present). The intended left and right chambers are, respectively,

$$
A_i:(i-1,i),\qquad C_i:(8,i),\qquad R_i:(i-2,i).
$$

Use 24 variables $z=(x,q)$: 16 arc lengths followed by $q_i=p_8-p_i$ for $0\le i<8$. Set $q_8=p_8=0$. Write $B$ for the incidence matrix with column $e_{\rm right}-e_{\rm left}$ and row 8 deleted. Define

$$
K=B^Tq,\qquad w_e=x_eK_e,\qquad d_i=x_{A_i},\qquad t_i=w_{A_i}.
$$

Thus $K_e=p_{\rm left}-p_{\rm right}$, with positive sign for counterclockwise turning. We construct the edges with constant curvature $K_e$ and turn $w_e$.

## 2. Turning and displacements

The first eight equations of the system $F(z)=0$ are

$$
Bw=(\pi/6)\lambda,\qquad
\lambda_i=\begin{cases}
 -1&i\in J,\\
 -2+3c_i+2(\mathbf1_{i\in S}+\mathbf1_{i+1\in J})&i\in I.
\end{cases}
$$

They make the tangents agree at every junction, as checked below. For interpretation, a positive traversal of peripheral face $i$ has integrated arc curvature $-(Bw)_i$, two wall-tip turns contributing $\pi$, the corner contribution $c_i\pi/2$, and a turn $\pi/3$ per triple point. At a fork face there is one triple point; otherwise there are two plus the indicated extra incidences.

In any one frame, an arc of length $x$, starting angle $\theta$ and turn $w$ has tangent angle $\theta+sw$ at normalized parameter $0\le s\le1$. Its displacement and signed area above the chord (arc forward, chord backward) are

$$
D(x,\theta,w)=xH(w/2)(\cos(\theta+w/2),\sin(\theta+w/2)),
\qquad x^2 A(w/2)/2,
$$

where $H(u)=\sin(u)/u$, $A(u)=(u-\sin u\cos u)/(2u^2)$ and $H(0)=1$, $A(0)=0$. These formulas follow by integrating the tangent and taking the sector minus the triangle, with continuous limits at zero. An arm starts at $\pi/2$ in frame $i$ and displaces by

$$
(g_i,h_i)=\left(-\tfrac12d_it_iH(t_i/2)^2,\ d_iH(t_i)\right).
$$

In its own frame $i$, stem $R_i$ starts at $\pi/6+t_i$. In frame $i$ the initial angle of $C_i$ is

$$
\alpha_i=\pi/6+t_i+\mathbf1_{i\in S}(w_{R_i}-\pi/3).
$$

Terms involving absent edges are omitted. For $j=i+1$, $k=i+2$, the row $i\in I$ of the turning equations gives

$$
\alpha_i+w_{C_i}=(-1+3c_i)\pi/6+t_j+\mathbf1_{j\in J}(\pi/3+w_{R_k}).
$$

At a fork $j\in J$ the equation reads $t_{j+1}-t_j=\pi/6$. In frame $j+1$, the reversed arms and forward stem have outgoing angles $\pi+t_j,\ 3\pi/2+t_{j+1},\ \pi/6+t_{j+1}$. These differ successively by $2\pi/3$ modulo a full turn. At $U_i$, write $\theta_i=\pi/2+t_i$ for an incoming arm or $\theta_i=\pi/6+t_i+w_{R_i}$ for an incoming stem. The outgoing cycle starts at $\theta_i-\pi/3$. The preceding cycle ends at $\theta_i-2\pi/3$ in frame $i$: use the displayed terminal angle with predecessor $i-1$, or $i-2$ if $i\in S$; in the latter case subtract $\pi/2$ for the frame change and use $t_{i-1}=t_i-\pi/6$. Hence the three outgoing directions at $U_i$ also have gaps $2\pi/3$. This checks the intended cyclic orders, not just the magnitudes of the angles.

For every $i$ form the chain $V_i\to V_j$ in frame $i$. For $i\in J$ it is empty. Otherwise take, in order, $R_i$ if present, $C_i$, and the reverse of $R_k$ if $j\in J$. In the last case the stem displacement $(u,v)$ in frame $k$ contributes $(v,-u)$ in frame $i$, by rotation through $\pi/2$ and reversal. Let $(X_i,Y_i)$ be the sum of these part displacements $P_r$ and let

$$
G_i=\sum_{\text{parts }e}\pm x_e^2 A(w_e/2)/2
       +\tfrac12\sum_{r<s}\det(P_r,P_s)
$$

with a minus sign for the reversed stem. This is the signed area of the forward chain closed by its reverse chord: the second term is the shoelace sum for the chord polygon.

## 3. Closing the square and prescribing the areas

For each even $i$ impose

$$
h_i+Y_i=h_{i+1},\qquad
h_{i-1}+Y_{i-1}+X_i+h_{i+2}+X_{i+1}=1.
$$

These are the last eight equations. For each odd $i$ let $b$ be the common corner of the sides of $T_i,T_j$. Set

$$
V_i=b+M_i(-h_j-X_i,h_i),\qquad
V_j=b+M_i(-h_j,h_i+Y_i).
$$

All odd chains now have the correct displacement, including the identification at a fork. For even $i$ the coordinates in frame $i$ relative to the start of its wall side are $(h_{i-1}+Y_{i-1},h_i)$ and $(1-h_{i+2}-X_{i+1},h_{i+1})$ for $V_i,V_{i+1}$. The two equations thus ensure exactly the required displacement there too. Set $T_i=V_i-M_i(g_i,h_i)$; these are on the required supporting lines. Locate each stem endpoint by its displacement. Subtraction of the stem contributions in each chain now guarantees that every cycle edge ends at its specified point.

The remaining eight equations, placed between turning and closure in the implementation, read

$$
D_i+a_j-a_i-G_i=1/9,\qquad
a_i=d_i^2A(t_i),\qquad
D_i=\begin{cases}
(h_i+h_j)X_i/2&i\text{ even},\\
h_i h_j+h_iX_i+h_jY_i+X_iY_i/2&i\text{ odd}.
\end{cases}
$$

Indeed, traverse the wall positively, arm $j$ inward, the chain backward, and arm $i$ outward. Replace each arm by the perpendicular through its terminal point (adjusting the wall segment) and the chain by its chord. The baseline signed area is the trapezoid in the even case. In the odd case use the displayed corner coordinates for the chord endpoints and their projections onto the two walls; the shoelace sum gives the stated $D_i$. These are signed identities, not assumptions on the order of projected points.

For the inward arm in local coordinates $(u(s),v(s))=d_i(\cos(st_i)-1,\sin(st_i))/t_i$, its signed correction relative to that perpendicular is

$$
\int_0^1 (u(s)-u(1))v'(s)\,ds
=\frac{d_i^2}{t_i}\int_0^1(\cos(st_i)-\cos t_i)\cos(st_i)\,ds
=d_i^2 A(t_i)
$$

with the continuous value at zero. The wall contributes zero in this frame. This yields $+a_j-a_i$; reversing the chain gives $-G_i$. It remains to verify a root in each case and that these face traversals bound actual embedded regions.

## 4. Certified roots

The six rows of `centers.json`, in table order, are integer vectors divided by $10^{43}$. For each resulting center $c$ use the closed sup-norm cube of radius $r=10^{-31}$. The file `system9.py` implements $F$, using the definitions above. The verifier `upper9.py` computes a rational matrix $C$ by rounding the midpoint Jacobian entries to twelve decimal places, inverting by rational elimination and rounding again. This only proposes $C$. Directed calculations check

$$
\|I-CDF(z)\|_\infty<10^{-5}\quad\text{throughout the cube},\qquad
\|CF(c)\|_\infty<10^{-38}.
$$

The matrix norm is maximum absolute row sum. The first strict inequality guarantees $CDF(c)$ invertible, hence $C$ invertible. The map $z\mapsto z-CF(z)$ contracts and maps the cube into itself since $10^{-38}+10^{-5}r<r$. It has a unique fixed point in the cube, and this is a zero of $F$. This assertion of uniqueness is confined to the specified tiny cube.

For explicit error control, `exact9.py` uses integer endpoints with denominator $10^{56}$, rounding every interval operation outwards. Machin's formula $16\arctan(1/5)-4\arctan(1/239)$ encloses $\pi$ using 44 terms per arctangent and the next-term error bound. For sine, cosine, $H$ and $A$ use 32 terms starting at index zero, evaluated by Horner's rule in $u^2$ with an extra factor $u$ in the odd series. In particular,

$$
A(u)=\sum_{m\ge0} \frac{(-1)^m 2^{2m+1}u^{2m+1}}{(2m+3)!}.
$$

The verifier checks $|u|\le2$ and in the $A$ series $|u|\le1$. For both the value and derivative, the omitted terms have absolute sum bounded by

$$
\sum_{p\ge64}(p+1)2^p/p!\le 2\cdot 65\cdot 2^{64}/64!<10^{-56}.
$$

Here $p$ denotes the power before differentiation. Adding one endpoint unit in both directions covers the tail. Sparse derivative vectors use the product and chain rules with these enclosures. The table is checked by adding the 16 lengths over each entire cube and comparing with consecutive integer multiples of $10^{-24}$.

## 5. Embedding and faces

The verifier recovers the endpoints over the cubes, checking $0<x_e<1$, $|w_e|<3/5$ and a gap greater than $1/10$ between consecutive tips on each side and between the nearest tips and the corners. The reconstruction identities need hold only at the certified root. Tangent projection onto the starting direction is positive along each arc, so it has no self-intersection. Every chord from a shared endpoint lies in the cone of half-angle $3/5$ around that edge's outgoing tangent there. Since $6/5<2\pi/3$, incident edges cannot meet again.

For the remaining pairs let $\gamma(s)$ be an arc and $\ell(s)$ its linearly parametrized chord. Then

$$
\|\gamma(s)-\ell(s)\|_2\le x_e|w_e|s(1-s)/2\le x_e|w_e|/8.
$$

Indeed $\|\gamma''\|_2=x_e|w_e|$ and the absolute Dirichlet Green kernel on $[0,1]$ integrates to $s(1-s)/2$. On each of twelve equal subintervals enclose the chord coordinatewise between its two endpoint intervals, inflating both coordinates by that global error bound. Every pair of boxes from two nonincident edges is separated on at least one axis, for all 96 such edge pairs per construction. The recorded minimum separating gap exceeds $0.008$ in each case. The same boxes put all non-arm coordinates and the tangential coordinates of all arms strictly between 0 and 1. Inward arm displacement increases from 0 with derivative $d_i\cos(st_i)>0$ to $h_i\le d_i<1$. This proves interior containment except at the intended tips.

There are no other vertex identifications: distinct endpoints of one edge are separated by positive tangent projection, and the cone and box tests exclude accidental contacts between edges. The connected graph with the wall added has 20 vertices including the four corners, and $16+12=28$ edges. Euler's formula gives nine faces inside the square. The indicated wall, inward arm, reverse chain, outward arm traversals follow consecutive half-edges on the positive side at every vertex, by the cyclic orders in Section 2 and perpendicular wall incidence. Thus each traces a face; each uses just its own wall interval, so the eight are distinct. The cycle bounds the remaining face. The area identities give $1/9$ for the peripheral faces and subtraction gives $1/9$ for the central face. Assigning the null interfaces arbitrarily gives a finite-perimeter partition as asserted.

## Replay

Use Python 3.10 or later, standard library only, with assertions enabled, in this directory:

```sh
set -e -o pipefail
python3 -B upper9.py | diff -u upper9.txt -
```

The integer centers are proposals, not assumed accurate inputs. No numerical optimizer, earlier theorem, graphical input or web resource is needed for the verification.
