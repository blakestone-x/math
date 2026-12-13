# A negative trial plane from the exposed cycle

This argument gives a count of negative directions for an area Hessian, using an **unconstrained** trial subspace in the stationary index form. It is not a test for instability at prescribed areas.

## 1. Area coordinates and the two forms

Use the geometric conventions of the [theorem](theorem.md), with at least three bounded faces and connected network. Write $L$ for length, $A=(A_i)$ for areas, $\tau$ for the edge tangent, $\nu=-J\tau$ for the right normal with $J$ positive quarter-turn, and $\kappa$ for signed turning rate. Normal and tangential velocities are $u$ and $w$. Each vertex has one velocity vector whose projections give all its endpoint values. In particular outgoing endpoint normal values with sum zero determine this vector. The area derivative is the sum of $\int u$ on each oriented boundary, with the face on the left.

Let $Q$ be the form of $L-p\cdot A$ at stationarity, with $p$ held fixed when differentiating. Its domain consists of compatible $H^1$ normal fields with vertex velocities as above; there are **no area restrictions** on this domain. Its formula is
$$
           Q(F)=\sum_e\left\{\int_e(|u'|^2-\kappa^2u^2)\,ds
                           -\kappa[uw]_{\rm start}^{\rm end}\right\}.       \tag{1}
$$
Indeed under linear displacement by velocity $V=u\nu+w\tau$ the length second derivative on an edge is $\int(u'-\kappa w)^2$, and the contribution to the second derivative of pressure-weighted area is $\int\kappa\det(V,V')$. Their difference gives (1); at junctions the first-order endpoint forces balance. Use $B$ for the symmetric bilinear form with $B(F,F)=Q(F)$.

Here are details of the finite area chart, following [Morgan, Lemma 1.2 and Theorem 1.4](https://arxiv.org/pdf/1605.07423#page=2). Near an actual strictly stable equilibrium, take vertex positions and one signed circular-segment area per edge, in a fixed direct rigid slice. At chord length $d>0$ the signed segment area for turn $\theta=2x$, $|x|<\pi$, is
$$
          d^2(2x-\sin(2x))/(8\sin^2x).
$$
Its derivative in $\theta$ is $d^2(\sin x-x\cos x)/(4\sin^3x)$, strictly positive by integration of $x\sin x$ from zero, with limit $d^2/12$ at zero. Thus the chart is analytic through both lines and semicircles. The area differential is onto: the columns from independent segment areas alone are the incidence columns of the connected face graph with exterior row removed. Rigid directions have zero area derivatives. The analytic stationarity equations for $L-p\cdot A$ in these coordinates give precisely equilibria: segment variation imposes the curvature jumps, then independent junction variations impose unit-tension balance. Passing to the rigid slice loses no equations by invariance.

The differential of stationarity together with the specified areas is invertible on this slice. A kernel vector in shape variables has zero area derivatives, and pairing the stationarity differential with itself gives zero index form. Strict stability makes its normal field rigid. After subtracting that rigid motion all vertex velocities vanish, as do the signed segment-area variations by the normal-integral formula with fixed endpoints. Thus the shape velocity is zero modulo rigids, and surjectivity of area differential gives zero pressure variation. This proves invertibility by equal dimensions. Consequently areas are local analytic coordinates and $d\mathcal P=p\cdot dA$ on the equilibrium branch, where $\mathcal P$ is its perimeter.

For an area vector velocity $a$ let $T_a$ be the equilibrium derivative in its area chart. Differentiating stationarity against an arbitrary compatible field $F$ gives
$$
             B(T_a,F)=(D_Ap\,a)\cdot dA(F).
$$
In fact stationarity holds along the branch against arbitrary smooth edge variations, not just circular ones. Use any smooth continuation of a test velocity along the branch; the term from varying the test vanishes by stationarity. The identity extends by density to compatible $H^1$ fields, approximating on each interval with endpoint traces fixed. For $a=dA(F)$ we obtain
$$
                  Q(F)=a^{\mathsf T}H a+Q(F-T_a),\qquad H=D_Ap.          \tag{2}
$$
The second term is nonnegative by the area constraints on $F-T_a$. In particular any strictly negative subspace of $Q$ maps injectively to a strictly negative subspace of $H$.

## 2. Reference hypothesis

In the next sections consider a fixed marked network at bounded pressures one. Its inside edges are straight, all positive. The outer cycle visits $m\ge3$ distinct labels, one outer arc per label, in cyclic order. An outer arc has turn in
$$
              0,\quad \pi/3,\quad 2\pi/3,\quad \pi .
$$
The symbols $Z,D,F,S$ will denote these four types respectively. The letter $F$ in this list denotes a turn, not a velocity field. A zero arc is an exterior contact with two distinct marked endpoints at the same location and the same oriented tangent. Keep its endpoint terms in (1), impose equality of the two endpoint normal projections and do not identify the tangential projections. The marked endpoint pairs are disjoint. At every outer junction the two successive outer right normals are related by a turn of $-\pi/3$ in the positive traversal of the enclosing cycle. The other angle conditions are those of an ordinary network. For this reference argument no area restrictions are imposed and some of these limits need not themselves be admissible clusters.

Assume the following local rules:

1. No two zero arcs are consecutive.
2. A $D$ adjacent to a $Z$ has an $S$ on its other side.
3. If there is no $S$, the cyclic list contains two neighboring $F$'s or contains no $Z$ and at least one $F$.

**Trial-plane lemma.** Under these hypotheses the marked form $Q$ has a strictly negative subspace of dimension $m$. The conclusion persists at all actual equilibria sufficiently close to this marked reference, with marks, curvatures, positions, oriented traces and lengths converging in the specified topology. In particular, at nearby strictly stable equilibria the matrix $H$ has at least $m$ negative eigenvalues.

## 3. First construct a nonpositive plane

Take real parameters $c_i$ on exposed faces other than $S$'s and set $c_i=0$ at every $S$ and interior face. On an inner interface directed with $i$ on the left, $j$ on the right, set $u=c_i-c_j$ constant. At each endpoint of an outer arc with $i$ on its left require $u=c_i$. These values sum to zero with the outgoing signs at every junction, so they determine compatible vertex motions. They obey the zero-arc constraints as well. On turns $l=\pi/3,2\pi/3$ use
$$
        u(s)=c_i\cos(s-l/2)/\cos(l/2).
$$
On each $S$ use $u(s)=b_i\sin s$ with an independent real parameter $b_i$. This defines an $m$-dimensional subspace $T$; the outer traces, including the marked zero traces, recover the $c_i$ and the sine amplitudes are independent.

The positive outer arcs have integral energy $-2c_i^2\tan(l/2)$ on $D,F$ and zero on $S$. At a junction between consecutive arcs $i,j$, take the incoming outward normal as $(1,0)$, the outgoing as $(1/2,-\sqrt3/2)$. Their tangential velocities are $(c_i-2c_j)/\sqrt3$ and $(2c_i-c_j)/\sqrt3$, respectively. Thus the endpoint contribution is
$$
                  (-c_i^2+4c_ic_j-c_j^2)/\sqrt3,                         \tag{3}
$$
even when one of the arcs is marked zero. All inner terms vanish. It follows that
$$
        -\frac{\sqrt3}{2}\,Q|_T=
              \sum_{i\in I}a_i c_i^2-2\sum_{i\sim j} c_i c_j,
        \qquad I=\{i:\text{not }S\},\quad
        a_Z=1,\ a_D=2,\ a_F=4,                                       \tag{4}
$$
where adjacency counts consecutive pairs on the outer cycle once.

Set $w_Z=2,\ w_D=w_F=1,\ w_S=0$. The first two local rules give $a_iw_i\ge\sum_{j\sim i}w_j$ on $I$. The right side of (4) equals
$$
 \sum_{\substack{i\sim j\\i,j\in I}} w_iw_j(c_i/w_i-c_j/w_j)^2+
 \sum_{i\in I}\frac{a_iw_i-\sum_{j\sim i}w_j}{w_i}c_i^2.              \tag{5}
$$
This proves nonpositivity. Equality requires $c_i/w_i$ constant on each active component of $I$, and zero on a component having any strict inequality.

## 4. Why the zero modes here can be made negative

If there is no $S$, the third rule gives at least one strict inequality on the connected active cycle, so $Q|_T$ is already negative definite. Suppose some $S$ is present. We show
$$
                          T\cap\operatorname{rad} B=\{0\}.              \tag{6}
$$
This is a statement about the radical against the **whole unconstrained domain**, not just $T$.

Take a vector in this intersection. In any active component choose a boundary index $i$ next to an $S$. If $i$ is $Z$, the weight inequality is strict there. Otherwise it is $D$ or $F$. At their common junction take a test motion giving normal value 1 on $i$ and 0 on $S$, all other outer endpoint values and all inner junction velocities zero. This is possible because the two normals are independent. At any outer junction the third endpoint value is set by compatibility, and surviving edges can be filled by interpolation. No zero arc is involved at this junction. The cross term (twice the bilinear form) with the trial vector is
$$
                    -2\tan(l_i/2)c_i-2c_i/\sqrt3
                    =-2a_i c_i/\sqrt3 .
$$
Indeed the inner trial fields have derivative zero, the $S$ test trace is zero at both ends, (3) contributes its derivative with $c_S=0$, and the harmonic interpolation on $i$ contributes its signed endpoint derivative. Hence $c_i=0$. By (5), all $c$ vanish, including the case $I$ is empty.

Only the sine amplitudes on $S$ remain. Vary one endpoint normal value on a chosen $S$ by 1 with all other outer endpoint values zero. This is allowed even next to a $Z$, since both projected values of that $Z$ stay zero. Integration by parts on $S$ gives cross term $-2b_i$; the trial vertex velocities are zero. Thus all $b_i=0$, proving (6).

For completeness, take a basis $K_i$ of the kernel of the restriction to $T$. The functionals $B(K_i,\cdot)$ on the full domain are independent by (6), so choose fields $W_j$ with $B(K_i,W_j)=-\delta_{ij}$. Keep the negative part of $T$ and replace $K_i$ by $K_i+\gamma W_i$. The lower block becomes $-2\gamma I+O(\gamma^2)$, the mixed block $O(\gamma)$, and the negative part stays negative definite. A Schur complement gives a strictly negative $m$-plane for small $\gamma>0$, also if there is no original negative part. This step is essential: simply counting the sine parameters as negative would give no such proof.

## 5. Persistence and the actual lists

Carry the finite negative plane to any approaching network. On each shrinking arc adjust both marked vertex velocities by vanishing corrections parallel to the respective actual normals to realize their common limiting normal projection. Use this constant projection as the arc field. Such pairs are disjoint. On surviving intervals transfer by linear rescaling, then correct endpoint traces by an affine function small in $H^1$. There is no integral condition because the plane is unconstrained. This linear recovery gives convergence of every entry of the finite form matrix, including the tip products in (3); no inverse shrinking length is used. Negativity persists, and (2) applies at actual strictly stable equilibria.

Here is the complete check of the cyclic hypotheses for the examples.

* A bare single flower has six $F$'s. On the upper and lower sides of a chain, each join contributes a $Z$ with one ordinary $F$ on either side. Between two successive joins on either side there is one such $F$. Each end fan initially has four successive ordinary $F$ arcs. Thus $Z$'s are never adjacent, and the bare chain has adjacent $F$'s at its ends.
* Each nonconsecutive triangle inserted between two $F$'s replaces the pair by $D,S,D$. This does not change the $Z$'s; any newly shortened $D$ next to a $Z$ has the inserted $S$ on its opposite side. This covers all ordinary terminals as well as all one-star nonconsecutive additions.
* For eleven faces, the two double additions replace each of two disjoint consecutive triples $F,F,F$ by $D,S,Z,S,D$. The new $Z$ has two semicircle neighbors and all rules hold.
* The four small patches have no $Z$, at least one $S$, and only $D,F,S$, since the exposed degrees are $2,3,4$ with a degree-two vertex.

The reference for the upper and lower sides, including the positively directed shrinking contacts, is [1831, geometry](https://github.com/blakestone-x/math/blob/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831/geometry.md). For the exceptional list see [1833, eleven](https://github.com/blakestone-x/math/blob/1793544e0704fa7b91b4d2c583ff585d079c23da/Square-Partitions/flower-chain-terminal-pressure-multiplicity-1833/eleven.md). These are lists of **outer arcs only**. In particular the $S$'s mark semicircles of added faces, not a new interior degree count.
