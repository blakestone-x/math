# A sharp eight-coordinate pair obstruction at rank five on shell 32

Work on the standard three-torus with $e_q(t)=\exp(i q\cdot t)$ and $S_m=\{q\in\mathbb Z^3:|q|^2=m\}$. A field on shell $m$ has Fourier support in $S_m$. Rank denotes the dimension of its fixed real span, equivalently the span of real and imaginary parts of its Fourier coefficients. A singleton uses exactly one antipodal frequency pair.

**Pair bound.** Consider real pointwise orthonormal fields $P,Q$ on shells $32,2466$, respectively, with $\operatorname{rank}P=5$ and $Q$ not a singleton. The sharp minimum ambient dimension for such a pair is eight, using for the lower bound the low-field normal-form theorem specified in §1. The proof after that input is self-contained. In fact the obstruction in seven coordinates is proved directly for every low field of the stated form. Section 6 gives an explicit eight-coordinate witness without using any classification.

There is no eight-coordinate lower bound here without the rank and nonsingleton conditions. A separate four-shell implication and its dependencies are specified in §7.

## 1. Normal-form input and conventions

For the lower bound, pad the target to $\mathbb R^7$. Write $V$ for the fixed real span of $P$, $N=V^\perp$, of real dimensions five and two. Complexified real dot products are **bilinear**. Conjugation on a complexification refers to the real structure, so opposite coefficients are conjugates. A unit field on a positive shell has isotropic coefficients by uniqueness of the double at twice a shell point. Two distinct supported points with a unique unordered representation of their nonzero sum have perpendicular coefficients by the same norm identity.

The low shell consists of the twelve signed permutations of $(4,4,0)$. Rank five forces full support by the [low support census and box argument, §§2 and 4.1](https://github.com/blakestone-x/math/blob/7dd384df92766eb65bfa2706faa440d1a968c9d4/stochastic-wall-transport/five-shell-oblique-interaction-2390/theorem.md). In detail, one or two lines span at most four real dimensions. Three lines or four nonbox lines require at least six by uniqueness of all nonopposite sums. Five lines leave an isolated plane and a unit nonsingleton in at most three dimensions, impossible. A box at rank at most five has rank at most four by the cited cube Gram matrix argument. The full shell is the directed differences of the regular tetrahedron
$$
               p_1=0,\quad p_2=x+y,\quad p_3=x+z,\quad p_4=y+z,
               \qquad x=(4,0,0),\quad y=(0,4,0),\quad z=(0,0,4).
$$

The additional input for arbitrary rank-five $P$ is the [Hopf normal-form theorem (batch 2439)](https://github.com/blakestone-x/math/blob/8d85650499fa98c476771dc95ee18d366d0a2469/stochastic-wall-transport/five-shell-hopf-normal-form-2439/theorem.md) for real five-coordinate unit fields with **all twelve** directed differences of a nondegenerate regular tetrahedron present. Here is the exact hypothesis used below; one may instead take it directly as a restriction on $P$.

On $E=\mathbb C^4$ with standard orthonormal basis $b_i$ use the Hermitian metric conjugate-linear first. Write $b_{ij}=b_i\wedge b_j$, orthonormal in the exterior metric for $i<j$. Let $J$ be antiunitary with images $b_2,-b_1,b_4,-b_3$ on the four basis vectors in order. Set
$$
       \Omega=b_{12}+b_{34},\qquad \tau(u\wedge v)=Ju\wedge Jv .
$$
Identify $V_{\mathbb C}$ with $\Omega^\perp\subset\Lambda^2 E$, with conjugation the antilinear $\tau$, dot product $W\cdot Z=\langle\tau W,Z\rangle$ and real form given by the fixed subspace. For an orthonormal basis $s_1,\ldots,s_4$ of $E$ put $K_{ij}=\langle s_i,Js_j\rangle$ and $H_{ij}=s_i\wedge Js_j$. The hypothesis is
$$
      P=\epsilon\sum_{i\ne j} r_i r_j H_{ij} e_{p_i-p_j},
      \qquad \epsilon=\pm1,\quad r_i>0,\quad \sum_i r_i^2=\sqrt2.   \tag{1}
$$
Either $K$ has complete off-diagonal support and the four radii agree, or its zeros off the diagonal are exactly two disjoint pairs and their reverses, with radii equal within each such pair. These two nonzero graphs are $K_4$ and a four-cycle; both stay connected after deletion of any vertex. The graph refers to the same ordered tetrahedron as the coefficients, with arbitrary simultaneous relabeling allowed.

## 2. Testing projections by matrices

Directly $\langle\Omega,u\wedge v\rangle=\langle Ju,v\rangle$ is skew in $u,v$, so $K$ is skew and unitary, $H_{ij}$ is primitive (in $\Omega^\perp$) for $i\ne j$, and $\tau H_{ij}=H_{ji}$. Also $\sum_i H_{ii}=2\Omega$: the coefficient of $\Omega$ at $s_i\wedge s_j$ for $i<j$ is $K_{ji}$, and that of the sum is twice this.

For $W\in V_{\mathbb C}$ write
$$
 B_{ij}=\langle\tau W,s_i\wedge s_j\rangle,\qquad
 Y_{ij}=\langle\tau W,H_{ij}\rangle,\qquad Y=BK.
$$
The matrix $B$ is skew. Thus
$$
         \operatorname{tr}Y=0,\qquad YK^{-1},\ KY\text{ skew}.       \tag{2}
$$
The trace identity follows from $\sum_i H_{ii}=2\Omega$. The map $W\mapsto Y$ is linear and injective. If $Y$ is diagonal, skewness of $KY$ forces equality of diagonal entries along each edge of the graph, hence $Y=0$ by the trace. Consequently off-diagonal entries alone determine $W$.

We need one further implication:
$$
                           W\cdot W=0\ \Longrightarrow\ Y^2=0.    \tag{3}
$$
For primitive two-forms the bilinear product is minus the coefficient of $b_1\wedge b_2\wedge b_3\wedge b_4$ in their wedge. Indeed in the basis $b_{12}-b_{34}, b_{13}, b_{24}, b_{14}, b_{23}$ both forms have first square $2$ and second-third and fourth-fifth pairings $1,-1$ respectively, with all other entries zero up to symmetry. Thus $(\tau W)\wedge(\tau W)=0$ under the hypothesis of (3). A nonzero such two-form is simple: after reordering the basis write it as $b_1\wedge v+U$ with $v\ne0$ and both $v,U$ supported on the last three coordinates. Then $v\wedge U=0$ implies $U=v\wedge w$ by completing $v$ to a basis there. Consequently $B=ab^T-ba^T$ for some columns $a,b$. Now $BKB=(b^TKa)B$ by skewness and $2b^TKa=\operatorname{tr}Y=0$, giving (3). The zero case is immediate.

## 3. The high matching

On $S_{2466}$ join distinct $q,q'$ when their difference belongs to $S_{32}-S_{32}$. The [integer check](verify.py) gives 720 points, with 600 isolates and a matching of 36 axial and 24 diameter edges. The diameter differences have squared length 128. Axial edges are $w\pm d$ with $d$ a signed coordinate vector of length four, $w\perp d$ and the other two absolute coordinates of $w$ equal to $(7,49)$ in either order or $(35,35)$. Denote the set of all 72 axial endpoints by $\mathcal U$. Every axial edge has a unique unordered representation of its endpoint sum $2w$ on the full high shell. Indeed a pair with this sum would have half-difference in $S_{16}$ perpendicular to $w$, necessarily $\pm d$.

Call a high frequency active if its coefficient projects nontrivially to $V_{\mathbb C}$. For each high frequency let $Y(q)$ be the matrix of this projection in §2, zero included. Orthogonality $Q\cdot P=0$ separates over the matching, since a repeated mixed sum using two different high frequencies requires an edge. Isolates therefore have zero projection by (2). An active frequency forces its partner active by (1), since a sole nonzero off-diagonal entry at a mixed sum could not cancel. Negating the edge preserves activity by reality.

For a diameter the equal-length low sphere permits just one ordered pair realizing the difference. Hence each endpoint projection has at most one allowed off-diagonal entry, say $Y_{ij}$. Such a matrix must be zero. In fact, on deleting $j$ the graph stays connected, so skewness of $KY$ makes the remaining diagonal entries equal to $t$. For $k\ne j$ the same skewness gives
$$
                 K_{kj}(Y_{jj}-t)+K_{ki}Y_{ij}=0 .
$$
This holds at $k=j$ too by the zero diagonal of $KY$. Independence of columns $i,j$ gives $Y_{ij}=0$, and (2) finishes. Only axial edges can be active.

## 4. The active projection planes

Choose an axial direction $d$. Up to relabeling,
$$
             2d=p_1+p_2-p_3-p_4.
$$
The three partitions into pairs give the three axes up to sign. Let $Y_+,Y_-$ correspond to $w+d,w-d$. Mixed sums from the first endpoint can repeat only for arrows from $\{3,4\}$ to $\{1,2\}$, from the second only in reverse. Indeed $p_i-p_j+2d=p_k-p_l$ requires $i,l$ to exhaust $\{3,4\}$ and $j,k$ to exhaust $\{1,2\}$, by affine independence. Thus the only off-diagonal entries allowed are the lower left block $L$ of $Y_+$ and upper right block $U$ of $Y_-$. They are paired by
$$
      r_{3+i}r_{1+j} L_{ij}
          +r_{2-j}r_{4-i} U_{1-j,1-i}=0\quad (i,j\in\{0,1\}),       \tag{4}
$$
using zero-based positions in each two-by-two block. No other terms can enter these sums, even before pruning any high support, by the matching.

Write
$$
 J_2=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
 K=\begin{pmatrix}aJ_2&C\\-C^T&bJ_2\end{pmatrix},\qquad
 C=\begin{pmatrix}h&j\\k&l\end{pmatrix}.
$$
Either $a=b=0$ or both are nonzero.

### Partition by the two zero pairs

If $a=b=0$ then $C$ is invertible with all entries nonzero. By the diagonal blocks of the skew products $KY_\pm$,
$$
           L=\lambda C^{-1}J_2,\qquad U=\mu C^{-T}J_2 .
$$
In (4) the two arrays being added, before weights and with denominator $\det C$ omitted, are
$$
               \lambda\begin{pmatrix}j&l\\-h&-k\end{pmatrix},
               \qquad
               \mu\begin{pmatrix}-j&l\\-h&k\end{pmatrix}.
$$
The paired weights are equal. The opposite signs on the diagonal and equal signs off it force $\lambda=\mu=0$, hence zero projections.

### Partitions with $ab\ne0$

By (2) there are scalars $t,u$ such that
$$
 Y_+=\begin{pmatrix}tI&0\\L&-tI\end{pmatrix},\qquad
 Y_-=\begin{pmatrix}uI&U\\0&-uI\end{pmatrix}.                       \tag{5}
$$
Indeed the two diagonal blocks of each are diagonal matrices to begin with. For $Y_+$ the upper left block of $Y_+K^{-1}$ and the lower right block of $KY_+$ force the respective scalar blocks, since $K^{-1}=K^\dagger$ and $ab\ne0$. For $Y_-$ interchange the two tests. Apply the trace in each case. The off-diagonal blocks of $KY_\pm$ now give
$$
        L=(-2t/b)J_2 C^T,\qquad U=(-2u/a)J_2 C.                    \tag{6}
$$
In particular the two arrays in (4) are
$$
              (-2t/b)\begin{pmatrix}j&l\\-h&-k\end{pmatrix},
              \qquad
              (-2u/a)\begin{pmatrix}-j&l\\-h&k\end{pmatrix}.
$$
In the complete graph all these entries before scaling are nonzero and weights are equal, so again both projections vanish. In a cycle with $ab\ne0$, $C$ is either diagonal or antidiagonal with two nonzero entries. Activity is not dismissed here. The two nonzero positions of each displayed array are precisely the two arrows in its block with $K_{ij}=0$ (using full matrix indices for this last condition).

It follows that activity is possible only for the two axes whose partitions do **not** consist of zero pairs in the cycle. For any fixed allowed orientation $d$, all active coefficients at $w+d$ project onto a **common complex line** $\mathbb C Z_d$ by (5)–(6) and injectivity in §2. This line is nonisotropic: activity forces $t\ne0$ and $Y_+^2=t^2I$, so use (3). Similarly the projections at $w-d$ are on the conjugate line, by considering the negative edge. These two lines are independent since their nonzero off-diagonal patterns are disjoint. They span the complexification of a fixed real plane $H_d\subset V$.

Two different allowed axes yield **different** planes. The support of the off-diagonal entries for a vector in $(H_d)_{\mathbb C}$ comes from the two forward arrows, or their reverses, or all four, or none. On changing the partition to the other allowed axis, the two forward arrows reverse exactly one direction, up to reversing both together: for zero pairs $12,34$ the two partitions are $13|24$ and $14|23$. This new pattern cannot occur in the first plane.

Moreover the sum of the allowed planes has real dimension at most three. Indeed order the indices by the two **zero** pairs now, so $K$ has diagonal blocks zero and upper right block $C$ invertible. The matrices for every active projection have all nonzero off-diagonal entries within those pairs, hence are block diagonal $\operatorname{diag}(M,T)$. Skewness of $KY$ gives $T=C^{-1}M^T C$ and trace gives $\operatorname{tr}M=0$. This space has complex dimension three. The projection map to matrices is injective, proving the dimension claim.

## 5. The whole high support

At least one edge is active, or $Q$ lies in the real two-space $N$ and is a singleton. To see the latter, in a real plane viewed as one complex coordinate, constant positive modulus of a finite Fourier polynomial forces one monomial: the difference of the largest and smallest frequencies in a generic linear ordering is a unique extreme difference.

### Inactive modes cannot interfere

At any active endpoint $q$ the $N_{\mathbb C}$ projection of $Q_q$ is nonisotropic because the $V_{\mathbb C}$ projection is nonisotropic and $Q_q$ itself is isotropic. At any occupied inactive point $z$ the coefficient $Q_z$ is nonzero isotropic in $N_{\mathbb C}$. Its perpendicular there is its own line. Consequently $Q_z\cdot Q_q\ne0$ for **every** active endpoint. This uses exactly two real complementary coordinates, obtained by padding if necessary.

Fix any active edge, and let $A$ be its two endpoints and their negatives. Any occupied inactive point $z$ lies outside $A$, and each $z+q$ for $q\in A$ is nonzero and requires another unordered representation in the high support. The exact test does the following:

1. Retain $z\in S_{2466}\setminus A$ only if all four sums have at least two unordered representations on $S_{2466}$.
2. Recompute the same test on $\mathcal U$ together with the retained points. Every actual support with this active edge is still contained in that union, since all active sites lie in $\mathcal U$ and every occupied inactive site passes step 1.

All 36 signed axial edges are tested. Twelve give zero candidates at the first step; 24 give four candidates each there. None survives the second step. Doubles cannot represent any of the tested sums by strict convexity. Thus every occupied point is active and the whole support is contained in $\mathcal U$. We record two uniqueness properties of that set.

For two axial edges on different axes, orient their centers so their common transverse coordinate has the same sign. This is possible using negatives, and those coordinates do not vanish. Any sum between the endpoints of these oriented edges is unique in $\mathcal U$. Indeed residues modulo seven see the two axes and the two signs $\pm4$ separately, since both transverse coordinates of every center are multiples of seven. The two axial coordinates of the sum then determine one transverse coordinate of each center, and the shell determines the magnitudes of the remaining common transverse coordinates. Their same signs are uniquely forced by their sum.

On the same axis take two centers $v\ne\pm w$ and $z=v+\sigma d$, $\sigma=\pm1$. Then $z+(w+\sigma d)$ is also unique in $\mathcal U$: modulo seven, $\pm8$ along that axis requires the two identical signed axial parts. The nonzero sum $v+w$ on the common transverse circle determines its two endpoints up to order, since its midpoint and the perpendicular half-chord length determine the pair.

### There is only one axis

Suppose two different axes are active. Choose edge orientations as in the cross-axis argument. Every one of the four cross products vanishes by uniqueness. The two coefficients of each edge are perpendicular by the uniqueness of $2w$ proved in §3, isotropic, and independent by their projected lines. Thus the two isotropic planes they span have a totally isotropic sum. It lies in the complexification of $N+H_d+H_{d'}$, of real dimension at most five by §4. A totally isotropic space has dimension at most two there since it is contained in its perpendicular. Hence the planes coincide. Their projections to $V_{\mathbb C}$ would give the same plane, contrary to §4. This excludes simultaneous activity on different axes without assuming any mixed cancellation away from the tested sums.

### Contradiction on a single axis

Write $A_w=Q_{w+d}$ at every occupied center $w$; these centers occur in opposite pairs and the other endpoint is $\bar A_{-w}$. All $A_w$ lie in $(H_d+N)_{\mathbb C}$ and project onto nonzero multiples of the same nonisotropic $Z_d$. If $v\ne\pm w$, then $A_v\cdot A_w=0$ by the same-axis uniqueness just proved. This forces proportionality. Indeed scale both projections to equal $Z_d$. Their remaining two-vectors $s,t$ satisfy
$$
                     s\cdot s=t\cdot t=s\cdot t=-Z_d\cdot Z_d\ne0.
$$
Then $s-t$ is isotropic in the nondegenerate perpendicular line of $s$ in $N_{\mathbb C}$, hence vanishes. If more than one opposite center pair occurs, a third center forces $A_w$ proportional to $A_{-w}$. But $A_w\cdot\bar A_{-w}=0$ by the edge sum $2w$, impossible.

Only one center pair remains, so the high support consists of two antipodal frequency pairs. Their coefficients $A_w,A_{-w}$ are isotropic and perpendicular both bilinearly and Hermitianly: the two nonzero mixed sums and differences have unique unordered representations in this four-point support. Their real and imaginary parts, normalized separately, form an orthonormal basis of the real four-space $H_d+N$. Each projected coefficient is a nonzero complex multiple of $Z_d$. Thus projecting the sum of the four real basis projectors onto $H_d$ yields
$$
                  I_{H_d}=\gamma\big((\Re Z_d)(\Re Z_d)^T
                                   +(\Im Z_d)(\Im Z_d)^T\big)
                  \quad\text{for some }\gamma>0.
$$
Indeed real and imaginary parts within a coefficient have equal norm, and multiplication by a complex scalar scales their two projectors in sum by its squared modulus. The displayed identity on a real plane forces the two columns to be orthogonal and of equal length, by invertibility of their square matrix. This would give $Z_d\cdot Z_d=0$, the final contradiction.

## 6. Exact attainment

Write $X=4t_1,\ Y=4t_2,\ Z=4t_3,\ W=7t_2+49t_3$ for angles in this section only, and abbreviate $\cos X=C_X,\sin X=S_X$, etc. Take any $b,c>0$ with $b^2+c^2=1$. In eight coordinates put
$$
\begin{aligned}
 P={}&(c C_X C_Y,\ b S_X S_Y,\ C_X S_Y,\
        b C_Y C_Z-c S_X S_Z,\ b C_Y S_Z+c S_X C_Z,\ 0,\ 0,\ 0),\\
 Q={}&(0,\ C_X C_W,\ -b S_X C_W,\ 0,\ 0,\
            c S_X C_W,\ C_X S_W,\ S_X S_W).
\end{aligned}
$$
The last two nonzero entries of $P$ have squared sum $b^2 C_Y^2+c^2 S_X^2$; the first three have squared sum $c^2 C_X^2+b^2 S_Y^2$. So $P$ is unit, as is $Q$ since its squared norm is $(C_X^2+(b^2+c^2)S_X^2)C_W^2+S_W^2$. The two shared-coordinate products cancel identically, while the two fixed spans are not perpendicular.

The frequencies of $P$ use two different coordinate axes of length four with either sign, of squared length 32. All twelve occur. Its first three nonzero scalar functions are independent by the sine and cosine products on $X,Y$; the next two are independent already in their $C_Y C_Z,C_Y S_Z$ terms and have no overlap with the first three supports. Thus its rank is five. The four active angles of $Q$ are $\pm X\pm W$, of squared length $16+7^2+49^2=2466$, with no cancellation in $C_X C_W$. The four products $C_X C_W,S_X C_W,C_X S_W,S_X S_W$ are independent, so $Q$ has rank four. This proves the advertised upper bound.

## 7. Dependencies, corollary and reproduction

For the **unrestricted rank-five application** the only imported statements are the six-line necessity on this particular low shell from the linked §§2 and 4.1 in §1, and the separate batch 2439 normal form on those six lines. The lower-bound implication from (1) and the upper construction are independent of those inputs.

**Four-shell corollary, with those same inputs.** In a real pointwise orthonormal frame in seven coordinates on $32,33,441,2466$, the field on 32 cannot have rank five. Indeed the pair bound would require the field on 2466 to be a singleton. The real and imaginary parts of its coefficient span a fixed real plane. A field on a smaller shell perpendicular to that singleton has zero projection to the plane: the two translates of the smaller shell by the opposite singleton frequencies are disjoint. This leaves a pointwise orthonormal triple on $32,33,441$ in five real coordinates, excluded by the [sharp low triple theorem](https://github.com/blakestone-x/math/blob/66e2d9fdffd8275c96a2d818e47476ae1ee4864f/stochastic-wall-transport/five-shell-low-triple-sharp-six-2404/theorem.md). Other possible ranks are not addressed here.

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The checker loops through both signs of all integer coordinates using integer square roots, forms the full high graph, checks all six signed axial partitions and their mixed collision partners, and performs the two-step inactive test. It also checks 1728 oriented cross-axis sums in the entire candidate axial set and verifies the witness at $b=3/5,c=4/5$ after multiplying both fields by 20, using exact Gaussian integers and fraction-free rank elimination. No numerical tolerance, formal verification, external review or claim of priority is involved.
