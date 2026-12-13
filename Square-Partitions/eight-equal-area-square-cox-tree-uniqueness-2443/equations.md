# Pressure equations and recovery of the Cox tree

## 1. The incidence and conventions

Take the unit square centered at the origin. An embedded tree here consists of simple regular edges with no contacts except the prescribed junctions and tips. The eight tips are distinct and on open sides, two on each, and the rest of the tree lies strictly inside. Triple vertices are interior and there are no extra bends. The eight faces are the chambers. Orient the wall counterclockwise and index tips $T_0,\ldots,T_7$ starting at the leftmost bottom tip. Exterior face $i$ has the boundary interval from $T_i$ to $T_{i+1}$. Tip and face indices are modulo 8.

In the **Cox incidence** write $j=0,1,2,3$ for the four corners in order lower right, upper right, upper left, lower left. Indices of corners and walls are modulo 4. At each corner put
$$
 a_j=2j+1,\qquad b_j=2j+2\pmod8 .
$$
Arms from tips $T_{a_j},T_{b_j}$ meet at $B_j$. Radial links join $B_0,B_1$ to a common middle vertex $P_R$ and $B_2,B_3$ to a common middle vertex $P_L$. One central edge joins $P_L$ to $P_R$. These are combinatorial names: no assumed coordinate order of $P_L,P_R$ is needed. A rotation exchanging the two possible middle-edge pairings is allowed before fixing the indices.

The ordered edges are the eight arms $T_i\to B_j$ in tip order, the four radial links from a middle vertex to $B_j$ in corner order, and the central edge $P_L\to P_R$. The left and right face pairs are respectively
$$
 (i-1,i),\qquad (2j+2,2j),\qquad (4,0).
$$
Indeed the boundary of each face follows its wall interval and the unique return path in the tree: any branch inside that Jordan boundary would have to end at another tip in the interval. This determines the sectors and their cyclic order at each junction.

**Pressure balance** requires one list of real face pressures, each edge a circular arc or a segment whose signed curvature is the pressure on the left minus that on the right, triple sectors of $120^\circ$, and arms perpendicular to their walls. We use
$$
 \begin{array}{c|ccc}
 &\text{arms}&\text{radials}&\text{central}\\ \hline
 x\ \text{(lengths)}&d_i&l_j&s\\
 w\ \text{(turns)}&t_i&f_j&g\\
 K\ \text{(curvatures)}&k_i&q_j&r
 \end{array}
$$
and $z=(x,w,K)\in\mathbb R^{39}$. The symbol $s$ here denotes a length, not a signed turn or an interpolation parameter.

## 2. Incidence equations with no turn reduction modulo $2\pi$

Let $D$ be the $8\times13$ incidence matrix with columns $\mathbf e_{\rm left}-\mathbf e_{\rm right}$ in the indicated edge order. Then $K=D^T p$ for the pressure vector $p$ and
$$
 \begin{aligned}
 w_e&=x_e K_e,\\
 \sum_i k_i&=0,\qquad q_j+k_{a_j}+k_{b_j}=0,\qquad r-q_0-q_1=0,\\
 D w&=\Theta=\frac{\pi}{6}(-2,1,0,1,-2,1,0,1)^T .
 \end{aligned} \tag{1}
$$
The six linear curvature identities follow by telescoping the pressure differences. For the load equation, traverse the Jordan boundary of each face with the interior on the left. The two tip turns account for $\pi$ and every triple vertex contributes $\pi/3$. A corner face has one triple vertex and one additional right angle. The side caps 2 and 6 have three triple vertices. Caps 0 and 4 have four. Subtract these fixed turns from the total $2\pi$ to get (1) as a real equality. It includes *all* the signed turning of every actual arc, whether long or short.

## 3. Six matching equations

Let $R_j$ be rotation by $j\pi/2$. Wall $j$, in order bottom, right, top, left, has positive tangent and inward normal given by $R_j$ of the standard basis. Use
$$
 H(t)=\frac{\sin t}{t},\qquad
 A(t)=\frac{t-\sin t\cos t}{2t^2},
 \qquad H(0)=1,\quad A(0)=0 .
$$
In this note $H$ denotes sinc; the [separate construction](construction.md) uses different local names for its functions. In an arm's wall frame its displacement at fraction $u$ of arclength is
$d_i(\cos(ut_i)-1,\sin(ut_i))/t_i$, by integrating the inward wall normal rotating through that angle. Thus if $h_i=d_iH(t_i)$,
$$
 B_j=R_j(1/2-h_{b_j},\,h_{a_j}-1/2) . \tag{2}
$$
These coordinates use the perpendicular height from each adjacent wall, not the position of an arm tip on that wall.

At $B_j$ the terminal radial tangent in frame $j$ has angle $-\pi/6+t_{a_j}$. The incoming arm $a_j$ has angle $\pi/2+t_{a_j}$ there, and the chosen sector order fixes the indicated difference. Equivalently this radial angle is
$$
 \alpha_j=-\pi/4+(t_{a_j}+t_{b_j})/2
$$
because $t_{b_j}-t_{a_j}=\pi/6$ by the corner row of (1). Write $D_j=(X_j,Y_j)$ for the radial displacement in **global** coordinates. Thus
$$
 D_j=l_j H(f_j/2)\,R_j(\cos\beta_j,\sin\beta_j),\qquad
 \beta_j=\alpha_j-f_j/2. \tag{3}
$$
This integrates the unit vector at local angle $\alpha_j-(1-u)f_j$ for $0\le u\le1$.

To treat the central edge, put
$$
 \psi_j=(-1)^j\pi/12+(t_{a_j}+t_{b_j})/2-f_j.
$$
The initial radial angles in the global frame are, in order,
$$
 \psi_0-\pi/3,\quad\psi_1+\pi/3,\quad
 \psi_2+2\pi/3,\quad\psi_3+4\pi/3 .
$$
The side-cap rows of (1) give $\psi_0=\psi_1$ and $\psi_2=\psi_3$. For example $t_3-t_2-f_1+f_0=0$ and $t_2-t_1=\pi/6$ give the first. The bottom cap gives $t_1-t_0-f_0+f_3-g=-\pi/3$ and $t_0-t_7=\pi/6$; hence $\psi_0-\psi_3=g$. By trivalence and the sector order, the oriented central tangent starts at angle $\psi_3$ and ends at $\psi_0$, using those real lifts. Its displacement is
$$
 \begin{aligned}
 D_4&=(X_4,Y_4)=s H(g/2)(\cos\beta_4,\sin\beta_4),\\
 \beta_4&=\tfrac14\sum_{j=0}^3\psi_j
          =\tfrac18\sum_{i=0}^7t_i-\tfrac14\sum_{j=0}^3 f_j .
 \end{aligned} \tag{4}
$$
For this formula integrate at angle $\beta_4+(u-1/2)g$. Neither (3) nor (4) recovers an angle by inverse trigonometry.

Define $Z_j=B_j-D_j$. The matching requirements are exactly the six scalar equations
$$
 Z_0=Z_1,\qquad Z_2=Z_3,\qquad Z_0-Z_3=D_4. \tag{5}
$$
Equations (2)–(5) determine all six triple vertices uniquely in the chosen square. Each tip is given by the perpendicular foot of its $B$ vertex plus $d_i(1-\cos t_i)/t_i$ along its positive wall direction, zero at zero turn. An edge is then fixed by its length, initial tangent and turn. In particular two physical embeddings yielding the same $z$ are identical.

## 4. Areas

Define the signed corrections
$$
 U_i=d_i^2 A(t_i),\qquad
 V_j=l_j^2 A(f_j/2)/2\quad(0\le j<4),\qquad
 V_4=s^2 A(g/2)/2.
$$
For an inward arm, $U_i$ is its area difference from the perpendicular ending at the same vertex, closing along the wall: integrate the first coordinate relative to the perpendicular foot against the vertical differential in the arm parametrization. For a radial or central edge the area added to the directed chord is the sector minus triangle, $x^2(w-\sin w)/(2w^2)=x^2 A(w/2)/2$. These formulas include straight edges by continuity.

For each corner chamber $a_j$ the height rectangle and arm corrections give
$$
 h_{a_j} h_{b_j} + U_{b_j}-U_{a_j}=1/8 . \tag{6}
$$
Next set $\sigma=(-1,0,1,0)$ and $[v,w]=v_xw_y-v_yw_x$. For cap $2j$, abbreviate $i=2j$. Its area equation is
$$
 \begin{aligned}
 \frac18={}&\tfrac12(h_i+h_{i+1})(1-h_{i-1}-h_{i+2})\\
 &+\tfrac12[D_{j-1},D_j]
   +\tfrac12\sigma_j[D_4,D_{j-1}+D_j]\\
 &+U_{i+1}-U_i+V_{j-1}-V_j+\sigma_j V_4 .
 \end{aligned} \tag{7}
$$
Here $j-1$ on radial quantities is modulo 4. The first term is the signed trapezoid between the wall, two perpendiculars and the chord from $B_j$ to $B_{j-1}$. Replacing this last chord by the path with successive displacements $-D_j,\sigma_jD_4,D_{j-1}$ adds the two determinant terms by the polygon area formula, using (5). The signed corrections then follow along the same oriented path, with the first arm inward and the last outward. No ordering of the perpendicular feet has been assumed.

These equations are necessary for every embedded pressure-balanced tree of this incidence. In the box and Jacobian proofs we use the displayed smooth formulas even off the matching and turning constraints. We never infer that an arbitrary algebraic solution of these necessary equations is a physical embedding.
