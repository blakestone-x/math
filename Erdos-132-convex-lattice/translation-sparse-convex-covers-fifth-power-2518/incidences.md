# Many pins: dual conics and the exchanged-radius count

Use the notation of the [main argument](theorem.md). Consider only the unequal-length matches charged to quadruples with at least $B=M^{2/5}$ pin pairs. We prove that their cost is $o(M^{14/5})$ under
$$
                    k\le M^{1/5},\qquad H\le M^{39/50}.
$$
This part does not need a bound on translation multiplicities. Write $X$ for the pins, $A$ for all anchors, and use $z$ rather than $t$ as a population threshold to reserve $t$ for an affine translation.

## 1. A rich-conic estimate

For either siteset $X$ or $A$, let $N(z)$ count nonsingular real conics carrying at least $z$ sites of that set, and $J(z)$ count their incidences. Use equations modulo nonzero scaling. A nonsingular conic has no three collinear points. Any five of its sites determine it uniquely: each site can be separated from the other four by the product of two lines, so the five evaluations are independent on the six-dimensional polynomial space. Hence $N(z)\le M^5$ for $z\ge B$ and $M$ sufficiently large.

Apply [Sharir–Zahl, Definition 3.1 and Theorem 1.3, §3.2](https://arxiv.org/pdf/1604.07877#page=13) to degree at most two and the full dimension-five projective family of quadratic equations (complexity one). Distinct nonsingular conics have no common irreducible component, even over $\mathbb C$, since a product of linear forms would be singular. The cited theorem for at most $M$ points and $N$ curves here gives, with $\epsilon=1/52500$,
$$
 I\ll_\epsilon M^{10/21}N^{19/21+\epsilon}
                      +M^{2/3}N^{2/3}+M+N .
$$
With $I\ge z N$, absorb the last term for large $M$. Bounding $N^\epsilon$ by $M^{5\epsilon}$ and raising to power $21/2$ when the first term dominates gives
$$
 N(z)\ll M^{5+\eta}z^{-21/2}+M^2 z^{-3}+M z^{-1}
       \ll M^\eta (M^2 z^{-3}+M z^{-1}),
 \qquad \eta=1/1000 .                                           \tag{8}
$$
The last step uses $z^{15/2}\ge M^3$. In particular
$$
        N(B)\ll M^{4/5+\eta},\qquad J(B)\ll M^{6/5+\eta} .        \tag{9}
$$
Indeed sum $2zN(z)$ over dyadic lower endpoints $z=2^j B\le M$; the $M^{1+\eta}\log M$ term is smaller. Below $N_X,J_X,N_A,J_A$ denote the corresponding quantities at $B$.

## 2. A dual conic for each anchor side

A charged quadruple gives $y=T(x)=Kx+t$ with $K$ invertible. Let $Q$ be the source pin conic and $Q'$ the target pin conic, so $Q'$ is represented by $Q\circ T^{-1}$. For each of the four anchor correspondences $(a,b)$, using a representative of $Q$ and a common $\lambda\ne0$, we have the polynomial identity
$$
 \begin{split}
 |x-a|^2-|T(x)-b|^2&=\lambda Q(x),\\
            Q(x)&=x^{\mathsf T}Ux+2w^{\mathsf T}x+q_0,
 \end{split}                                                    \tag{10}
$$
with $U$ real symmetric, nonzero. Thus
$$
 J=K^{\mathsf T}K=I-\lambda U>0,\quad
 K^{\mathsf T}(b-t)=a+\lambda w,\quad
 |a|^2-|b-t|^2=\lambda q_0 .
$$
Here $J$ is a matrix, unrelated to incidence counts. Substitution shows that each $a$ lies on the **same dual conic**
$$
 Q_\lambda(z)= z^{\mathsf T} UJ^{-1}z+
   2w^{\mathsf T}J^{-1}z+q_0+\lambda w^{\mathsf T}J^{-1}w=0 .
                                                                  \tag{11}
$$
Only the initial edge will be needed in counting.

Write $L_0=J^{1/2}$, the positive symmetric square root. It commutes with $U$, and $K=O L_0$ for an orthogonal $O$. For $v=\lambda(I+L_0)^{-1}w$, one has
$$
          Uv=(I-L_0)w,\qquad
          Q_\lambda(z)=Q(L_0^{-1}(z+v)).
$$
The latter follows by expansion; the added constant is
$v^{\mathsf T}J^{-1}(Uv+2L_0w)=\lambda w^{\mathsf T}J^{-1}w$.
Hence $Q_\lambda$ is congruent to $Q'$, by a Euclidean isometry allowing reflection. Also $(Q_\lambda)_{-\lambda}=Q$ by (11), since $I+\lambda UJ^{-1}=J^{-1}$. Rescaling $Q$ by $c\ne0$ and $\lambda$ by $1/c$ does not change the two conics. Reversing the correspondence in (10) gives the analogous statement for all target anchors $b$: they lie on a dual of $Q'$ congruent to $Q$. The quadratic parts are scalar on both sides or on neither: the eigenvalues $u$ at the source change as $u\mapsto u/(1-\lambda u)$ for the dual, and this map is injective where $1-\lambda u>0$.

## 3. Nonscalar shapes

Call a shape the congruence class of a conic under plane isometries. Suppose $U$ is nonscalar. There are at most **two** permitted values of $\lambda$ given a fixed equation $Q$ and the desired shape of $Q_\lambda$.

* If both eigenvalues $u_1,u_2$ are nonzero, their ratio after (11) is $u_1(1-\lambda u_2)/(u_2(1-\lambda u_1))$. This fractional linear function is injective since $u_1\ne u_2$. The shape fixes the ratio up to inversion.
* If the eigenvalues are $u\ne0,0$, write the parabola in orthonormal eigen-coordinates as $u x^2+2w_1 x+2w_2 y+q_0=0$, with $w_2\ne0$ by nonsingularity. In the dual, the coefficient $u$ becomes $u/(1-\lambda u)$ and the linear coefficient $2w_2$ along the null direction is unchanged. The absolute ratio of these two coefficients is determined by congruence, as translations affect neither and scaling affects both equally. Positivity of $1-\lambda u$ gives uniqueness here.

In particular, for any fixed ordered shapes $F,G$, the relation on actual conics $Q$ of shape $F$ and $R=Q_\lambda$ of shape $G$ has degrees at most two **on both sides**, by reversibility of (11).

For fixed source and target pin conics $Q,Q'$ this also gives at most sixteen affine maps $T$: at most two choices of $\lambda$ and then at most eight isometries carrying the conic $L_0 Q$ (linear image of its locus) to $Q'$. Indeed the orthogonal part of an isometry relating nonscalar conics maps eigendirections to eigendirections, with at most eight signed permutations, since the equations are proportional after the change of variables by uniqueness from five points. Translation for a fixed orthogonal part is unique: a translation preserving a conic must preserve the equation with scale one by its quadratic terms. Its vector $v_0$ then satisfies $Uv_0=0$ and $w^{\mathsf T}v_0=0$ in the equation's coordinates, contrary to nonsingularity unless $v_0=0$.

Put $u_Q=|X\cap Q|$. At fixed $Q,Q',T$ the number of original matches is bounded by
$$
                       \min(u_Q,u_{Q'})\,\min(a_*,b_*),           \tag{12}
$$
where $a_*,b_*$ are the anchor populations on the respective dual conics. Indeed each input pin determines its output and conversely. The starting anchor of the first edge determines the starting anchor of the second and conversely by (10); edge starts are distinct, and the next match is determined by these edges and pins. This counts initial matches, not arbitrary continuations.

If either anchor population is below $B$, summing (12) with the factor sixteen costs at most $16 B N_X J_X$. Otherwise let $J_X(F)$ and $J_A(F)$ count all incidences of conics of shape $F$ with at least $B$ pins or at least $B$ anchors respectively, within the indicated set. For each source $Q$ of shape $F$ let $l_G(Q)$ be the maximum anchor count over its duals of shape $G$ with at least $B$ anchors, or zero if none. The two-sided degree bound yields
$$
             \sum_{Q\text{ of shape }F,\ u_Q\ge B} l_G(Q)
                              \le 2J_A(G).
$$
At fixed shapes $F,G$ bound (12) by
$\sqrt{u_Q l_G(Q)}\sqrt{u_{Q'} l_F(Q')}$. Summation and Cauchy–Schwarz give at most
$$
                  32\sqrt{J_X(F)J_A(G)J_X(G)J_A(F)}
$$
including the factor sixteen. Summing over the ordered shapes and using Cauchy–Schwarz again gives at most $32 J_X J_A$. With (9) the whole nonscalar cost is $O(M^{12/5+2\eta})$.

## 4. Scalar shapes: charging by one exchanged radius

Both conics are now positive-radius circles. Let the source and target pin circles have centers $c,d$ and radii $\rho,\sigma$, respectively. From (11), or [2505, bundles §4][bundles], **each source anchor** is on the circle of radius $\sigma$ about $c$, and **each target anchor** is on the circle of radius $\rho$ about $d$. For example in (11) one can translate the source center to zero first so that $Q(x)=|x|^2-\rho^2$, $J=(1-\lambda)I$, and the dual radius is $\rho\sqrt{1-\lambda}=\sigma$. Translating back also follows directly by completing the square in (11).

Group matches into dyadic bins
$$
           z\le\min(u_Q,u_{Q'})<2z,\qquad z=2^jB,\quad j\ge0 .
$$
Take all circles of at least $z$ pins. Let $N$ count them, $N_\sigma$ count those of radius $\sigma$, and $A_\sigma$ count pairs of an anchor edge $i$ and a center $c$ from the list such that both endpoints of $i$ have distance $\sigma$ to $c$. Necessarily
$$
          \sum_\sigma N_\sigma=N,\qquad A_\sigma\le 2M
$$
since an edge and a positive radius allow at most two centers. Only the radii occurring in the list are needed. A given edge and center enter at most one $A_\sigma$.

For any set of $u$ distinct centers the number of incidences with perpendicular bisectors of anchor edges, counted with edge multiplicity, is at most a constant times
$$
              L(u)=M+ku+k^{1/3}M^{2/3}u^{2/3}.
$$
Indeed each bisector occurs at most $k$ times by the no-parallel-edge property within each chain. Put first copies in one layer, second in another, and so on. The [Szemerédi–Trotter point-line bound](https://doi.org/10.1007/BF02579194) in each layer and Hölder on the line counts give the formula since the counts sum to at most $M$. Hence $A_*=\sum_\sigma A_\sigma\ll L(N)$.

For each choice $i,c,\sigma$ counted in $A_\sigma$, the target edge $j$ must have bisector through a center $d$ of one of the $N_\sigma$ circles. Thus there are $O(L(N_\sigma))$ choices of the pair $j,d$. At this stage the radius $\rho$ is forced by $j,d$, so the two pin circles are fixed. For these fixed choices at most twice the smaller pin population many original matches occur: the distance pair at two distinct anchors yields at most two corresponding pins in either direction. No choice of orientation or in-plane similarity has to be counted separately. The bin therefore costs at most a constant times
$$
 \begin{aligned}
 z\sum_\sigma A_\sigma L(N_\sigma)
 &\ll z\big[M A_*+k(2M)N+
       k^{1/3}M^{2/3} A_*^{1/3}(2MN)^{2/3}\big].                 \tag{13}
 \end{aligned}
$$
For the last term use Hölder in the form
$\sum A_\sigma N_\sigma^{2/3}\le A_*^{1/3}(\sum A_\sigma N_\sigma)^{2/3}$.

Here are explicit exponent margins. Let $z=M^\gamma$, so $2/5\le\gamma\le39/50$ by $z\le H$. Put
$$
 u=\max(2-3\gamma,1-\gamma),\qquad
 v=\max(1,1/5+u,11/15+2u/3).
$$
Then $N\ll M^{u+\eta}$ by (8), $A_*\ll M^{v+\eta}$, and the three exponents in (13) are bounded by
$$
 \gamma+1+v,\quad \gamma+6/5+u,\quad
 \gamma+11/15+v/3+2(1+u)/3
$$
respectively, each plus at most $\eta$. These are convex functions of $\gamma$, so the endpoints suffice. The respective maxima before the loss are $139/50,12/5,124/45$. Thus $O(\log M)$ bins cost $O(M^{2781/1000}\log M)=o(M^{14/5})$, as claimed.

[bundles]: https://github.com/blakestone-x/math/blob/960e4e7813898c5576f2909dd0f39e594abc7b25/Erdos-132-convex-lattice/convex-cover-energy-and-prime-rigidity-2505/bundles.md
