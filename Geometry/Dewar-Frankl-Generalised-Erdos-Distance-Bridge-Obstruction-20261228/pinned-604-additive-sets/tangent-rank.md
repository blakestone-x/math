# A logarithmic rank bound from the tangents at rich bisectors

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Recursive rank](recursive-rank.md) · [Matching subspaces](block-matching.md) · [Checks](check_tangent_rank.py) · [Output](tangent-rank-results.txt)

## 1. Statement

For $n\ge3$ distinct sites $P\subset\mathbb R^2$ write $D_x(P)$ for the number of positive distances from $x$ to $P$. Let $\mathcal S(P)$ be the real vector space of fields $v:P\to\mathbb R^2$ satisfying
$$
      (x-y)\cdot(v_x-v_y)=(x-z)\cdot(v_x-v_z)
       \qquad (x,y,z\in P,\quad |x-y|=|x-z|>0).                           \tag{1}
$$
Write $r_1(P)=\dim\mathcal S(P)$. These are the infinitesimal motions preserving all the indicated equalities.

**Claim.** For absolute $c,C>0$,
$$
             \max_{x\in P}D_x(P)\le cn
              \quad\Longrightarrow\quad r_1(P)\le C\log(2n).             \tag{2}
$$
The same bound holds for the transcendence degree over $\mathbb Q$ of the coordinates of $P$. This sharpens the subpolynomial bound of [Recursive rank](recursive-rank.md) in the same setting. There is no angle hypothesis.

If $\sum_xD_x(P)=\rho n^2$ with $\rho\le c/4$, put $B=\{x:D_x(P)\le cn/2\}$. Then $|B|\ge (1-2\rho/c)n\ge n/2$ and (2) applies on $B$. Thus even for the sum version, a sequence with $\rho=o(1)$ must have logarithmic rank and coordinate transcendence degree on a subset of size $(1-o(1))n$.

The key observation is that the restrictions of the **normal components** of the velocities of collinear pins are affine along any line that bisects a target pair. This gives a two-dimensional space in the dual of the velocity space for every sufficiently rich bisector. At every stage of removing pins, some pin sees all the remaining rich bisectors through it in a joint space of dimension $O(\log n)$. We prove this by projecting to $O(\log n)$ coordinates and differentiating a polynomial there. The projection must test many different normals at once. Vanishing with multiplicity lets the same Vandermonde vectors test many directions through different slots of a symmetric differential.

Three reflections around a triangle then force radial motion about the pin. Two pins with many common such targets suffice in that case. For less repeated pairs we use block scaling as in [Pin rank §2](pin-rank.md). We include the details, using the separation of the target and pin columns from [Recursive rank §3](recursive-rank.md) and the reflection identity of [Matching subspaces §5](block-matching.md). The arbitrary two-subspace matching inequality remains open.

## 2. Differentiating on an arrangement of planes

Take
$$
              R=\lceil 10\log_2(2n)\rceil,\qquad D=16R .
$$

Let $X$ be a nonempty set of at most $n$ indices, and for each $x\in X$ let $A_x:\mathbb R^2\to H$ be a linear map into a finite-dimensional real vector space. We have a finite family of objects $\ell$, each incident to certain indices, with a two-dimensional subspace $V_\ell\subset H$ and a nonzero vector $u_\ell\in\mathbb R^2$. Suppose that

* for a given $x$, the vectors $u_\ell$ on its incident objects have distinct directions up to sign,
* for a given $\ell$, the vectors $A_x u_\ell$ on its incident indices are nonzero members of $V_\ell$ and pairwise nonproportional.

**Lemma.** Call $\ell$ active if it has more than $D$ incident indices. Some $x\in X$ satisfies
$$
             \dim\sum_{\ell\text{ active at }x}V_\ell\le 128R .             \tag{3}
$$
Consequently we can order $X$ so (3) holds at each $x$ when activity counts just the indices still present at its turn, including $x$.

### Simultaneous directions

Suppose instead that (3) fails at every $x$. At each $x$ choose $64R$ distinct active objects through it and independent vectors $v_j\in V_{\ell_j}$, $1\le j\le64R$. Indeed the sum of the spaces of fewer than $64R$ previously chosen objects has dimension at most $2(64R-1)$, so some unchosen space contains a vector outside it. Use $u_j=u_{\ell_j}$ locally at this $x$.

There exists a single linear map $T:H\to\mathbb R^R$ for which the following test is injective at every $x$ and every $0\le k\le 15R$. Let $G(u)$ be a symmetric $R$-linear form on $\mathbb R^R$ with coefficients homogeneous binary forms of degree $k$ in $u\in\mathbb R^2$. The test is
$$
          G\longmapsto
             \big(G(u_j)(T v_j,\,\cdot\,,\ldots,\,\cdot\,)\big)_{1\le j\le64R}.
                                                                         \tag{4}
$$
Each output is an $(R-1)$-linear form. The slots of the differential and the two coordinates of its polynomial argument $u$ play different roles.

For a fixed $x$, take $2R$ Vandermonde vectors
$$
                 b_i=(1,t_i,\ldots,t_i^{R-1})
$$
with distinct real $t_i$, so any $R$ of them span $\mathbb R^R$. Prescribe the images $T v_j$ to consist of **32 copies of each** $b_i$. This is possible by independence. If (4) is zero, contract $G(u)$ on any $R$ distinct vectors from this list of $2R$ vectors. Each slot gives 32 projective roots $u_j$ of the resulting binary form by symmetry of $G$. The $32R$ roots are all distinct, so the binary form vanishes identically since its degree is at most $15R$. This uses ordinary univariate interpolation in a chart avoiding all these directions at infinity.

These contractions suffice. Expand any first argument in the $b_i$. In each resulting term expand the next argument using only vectors not yet used in that term. At least $2R-(R-1)\ge R$ remain at every step. By multilinearity this expresses any contraction by those with distinct indices. Thus $G=0$. For each $x,k$ the existence of this test gives a maximal minor that is a nonzero polynomial in the entries of $T$. Their finite product is nonzero, so a single real $T$ works simultaneously.

### Vanishing with multiplicity

Choose a nonzero homogeneous polynomial $F$ on $\mathbb R^R$ of least degree $d$ vanishing to multiplicity at least $R$ on every $T A_x(\mathbb R^2)$. This means that all partial derivatives of total order strictly less than $R$, including $F$ itself, vanish identically there. Since $X$ is nonempty we have $d\ge R$. At degree $D$ the cost by restriction to binary forms is at most
$$
       n(D+1)\sum_{i=0}^{R-1}\binom{R+i-1}{i}
                  \le n(16R+1)4^R
$$
linear conditions. The number of coefficients is
$$
                \binom{17R-1}{R-1}
                   =\prod_{i=1}^{R-1}\frac{16R+i}{i}
                   \ge17^{R-1}>n(16R+1)4^R
$$
by the choice of $R$. Hence $d\le D$.

For each active $\ell$ and each partial derivative $F_\alpha$ of order $R-1$, the restriction of $F_\alpha\circ T$ to $V_\ell$ vanishes at more than $D$ nonproportional vectors $A_x u_\ell$ there. It vanishes identically. This interpolation is in $V_\ell$, so no injectivity assumption on $T$ is needed. Differentiate in $V_{\ell_j}$ along $v_j$ at $A_x u_j$. For every such $\alpha$ this gives
$$
                         (T v_j)\cdot\nabla F_\alpha(T A_x u_j)=0.
$$
These are exactly the vanishing conditions of (4) for $G(u)=\mathrm d^R F(T A_x u)$, the symmetric $R$th differential with coefficients of degree $k=d-R\le15R$. Thus $G$ vanishes identically, at every $x$. All partial derivatives of order $R$ vanish on all the projected spaces. Consequently each first partial derivative of $F$ vanishes there to multiplicity at least $R$. At least one is nonzero in characteristic zero, contradicting minimality. This proves (3). The ordering follows by applying the lemma anew to each nonempty remaining set, with the same $D,R$.

## 3. Normal velocities at bisectors

In the proof take $\mathcal S=\mathcal S(P)$ and $H=\mathcal S^*$, its real dual. For $x\in P$ set
$$
                (A_x u)(v)=u\cdot v_x\qquad(v\in\mathcal S).
$$
Let $\ell$ bisect a pair $y,z\in P$, $y\ne z$, and let $S_\ell$ be the **linear orthogonal part** of reflection across $\ell$. Choose any fixed nonzero normal $u_\ell$ to the line. For every $x\in P\cap\ell$, equation (1) and $x-z=S_\ell(x-y)$ give
$$
          (y-z)\cdot v_x=(x-z)\cdot(v_z-S_\ell v_y).                      \tag{5}
$$
Since $y-z$ is proportional to $u_\ell$, the functionals $A_x u_\ell$ lie in the span of the two coordinate functionals of $v_z-S_\ell v_y$.

In fact for any two distinct pins on $\ell$ the normal functionals are independent. Constant translations give the same nonzero evaluation by choosing the constant vector $u_\ell$. The infinitesimal rotation $v_x=Jx$, where $J$ turns by a right angle, separates the evaluations since $u_\ell\cdot J(x-x')\ne0$ for distinct $x,x'\in\ell$. All these fields satisfy (1). Thus if $\ell$ contains at least two pins,
$$
          V_\ell=\operatorname{span}\{A_x u_\ell:x\in P\cap\ell\}
$$
has dimension two and equals the span of the coordinate functionals of $v_z-S_\ell v_y$ for **every** pair bisected by $\ell$. Distinct bisectors through $x$ have distinct normal directions. The lemma applies on any subset $X$ of pins, using incidence with the lines themselves. We use the full space $\mathcal S$ in this step, before imposing any further conditions.

## 4. Disjoint triangles and light pairs

Take $c=10^{-12}$ in (2), and suppose $\max D_x(P)\le cn$. It suffices to work for sufficiently large $n$. We use the following elementary implication throughout. If a field in $\mathcal S$ vanishes at more than $2cn$ sites, then it vanishes everywhere. Indeed each remaining pin sees at least three vanishing sites on one positive circle. These three are noncollinear and give two independent equations
$$
                           (z-y)\cdot v_x=0                               \tag{6}
$$
by (1), forcing zero velocity at that pin too.

Use all $n$ sites as pins and as targets. At each pin $x$, work separately on each positive circle. Divide the sites on it arbitrarily into disjoint triples, leaving at most two unused. Thus at least $n-1-2cn\ge n/2$ targets at the pin belong to triangles. Each triangle consists of three distinct noncollinear sites on one circle. Take all its sides as comparisons, using both orders. Each pin and first target together occur at most twice. There are at least $n^2/2$ unordered comparisons, counting witnesses, since each triangle has three sides. There are also at most $n^2$ such comparisons.

For an unordered target pair $e=\{y,z\}$ write $h_e$ for its number of witnessing pins in these triangles. Call the pair light if $h_e<100D$ and heavy otherwise.

### Light pairs

Suppose at least $n^2/4$ ordered triples use light pairs. Work just with those triples. Repeatedly remove targets of current first degree below $n/32$, dropping their triples in both target roles and leaving the pin set unchanged. This costs at most $n^2/16$ triples. At any surviving first target $y$, one direction $x-y$ up to sign accounts for at most $2(2cn+1)$ triples, since each line contains at most $2cn+1$ sites by intersecting the circles of one pin. Thus greedily assign $m=\lfloor n/128\rfloor$ disjoint pairs of first rows to each such target, with independent directions in each pair. Indeed after fewer than $m$ choices more than $n/64$ rows are left there, exceeding the single-direction bound. Each row is assigned at most once, to its first target.

Keep the assigned rows of (1) and use separate variables for target and pin velocities. For clarity, here is the scaling of [Pin rank §2](pin-rank.md) on the target columns alone. Write $a_{iy}$ for the two target entries in row $i$ at $y$ and put
$$
  G_y(t)=\sum_i e^{t_i}a_{iy}^{\mathsf T}a_{iy},\qquad
  f(t)=\sum_y\log\det G_y(t)-\frac1m\sum_i t_i.
$$
The matrices are positive definite by the assignments. Each determinant includes, by Cauchy–Binet, a positive multiple of $e^{t_i+t_j}$ per assigned pair. Taking geometric means over the $m$ pairs shows $f$ bounded below. At a minimum of $f(t)+\varepsilon\|t\|^2$ we have $\varepsilon\|t\|^2=O(1)$ as $\varepsilon\downarrow0$ for this fixed system, so all first partial derivatives of $f$ can be made smaller than $1/m$ in absolute value. Multiply the whole row $i$ by $e^{t_i/2}$ and each target block by $G_y^{-1/2}$ on the right. For the resulting target matrix $A$ the Gram diagonal blocks are identity, and the squared norm of each row is $\partial_i f+1/m\le2/m$.

Replace the pin columns at each pin by an orthonormal basis for their column space. Distinct pins have disjoint row supports, so the resulting matrix $B$ has orthonormal columns. Both operations preserve the dimension of the space of extendible target variables. By Cauchy–Schwarz in each Gram block,
$$
    \|A^{\mathsf T}A-I\|_F^2\ll D n/m,\qquad
    \|A^{\mathsf T} B\|_F^2\ll n/m.
$$
Indeed each target pair occurs together in fewer than $200D$ rows and each pin–target pair in at most four. Multiply these bounds on the number of terms by the sum of the products of squared row-block norms. These sums are bounded respectively by $(2/m)\|A\|_F^2$ and $(2/m)\|B\|_F^2$.

Hence the full Gram matrix differs from identity by squared Frobenius norm $O(D)$, bounding its nullity. The image of $\mathcal S$ on the surviving targets has dimension at most this nullity. There are at least $(n^2/4-n^2/16)/(2n)>2cn$ surviving targets, since each can occur as first target in at most $2n$ triples. Therefore restriction to them is injective on $\mathcal S$ by the opening implication. This proves (2) in the light case.

## 5. Active witnesses and two pins with common targets

Otherwise fewer than $n^2/8$ unordered comparisons use light pairs. Use the order of removal from §2 on the pins $X=P$, with one object for each **distinct** bisector of the heavy pairs. Write $W_x$ for the sum in (3) at removal of $x$. Keep a heavy comparison with pin $x$ if its bisector is still active at this turn. For each heavy pair we lose at most $D\le h_e/100$ witnesses. Indeed only its last $D$ witnesses could be removed when the line has at most $D$ remaining pins. Other pins lying on the line can only help.

Discard every triangle with a light side or a side lost by this removal rule. At a given pin each side belongs to just one triangle, so there remain at least
$$
                     n^2/2-3(n^2/8+n^2/100)>n^2/12                       \tag{7}
$$
pin–target incidences in the surviving triangles. For each pin $x$ we may impose at most $128R$ homogeneous linear conditions so that
$$
                             v_z=S_\ell v_y                               \tag{8}
$$
on every surviving triangle side $yz$ at that pin, with bisector $\ell$. Indeed impose vanishing on a basis of $W_x\subset\mathcal S^*$. Both coordinate functionals of the difference in (8) lie in $V_\ell\subseteq W_x$ by §3. The relation is reversible. These spaces and surviving triangles were fixed before imposing the conditions.

### Composing the reflections

Suppose we impose these conditions at a pin $x$. For a surviving triangle $y,z,w$ there, let $S_{yz},S_{zw},S_{wy}$ denote the three linear reflections. From (8),
$$
                    v_y=S_{wy}S_{zw}S_{yz}v_y .
$$
The product on the right fixes the nonzero vector $y-x$, since the successive reflections send it to $z-x$, $w-x$ and back to $y-x$. The product is orthogonal of determinant $-1$, so its fixed space is **exactly** the radial line $\mathbb R(y-x)$. Hence $v_y$ is radial about $x$ for every target in these triangles.

Let $b_y$ count pins having $y$ in a surviving triangle. The number of incidences of ordered pairs of distinct pins with a common such target is at least
$$
           \sum_y b_y(b_y-1)\ge \frac1n\left(\sum_y b_y\right)^2-n^2
                              \ge n^3/144-n^2
$$
by (7). Thus for sufficiently large $n$ some two distinct pins have at least $n/160$ common targets. Impose the conditions giving (8) at just these two pins, at total cost at most $256R$. Every common target off their line now has zero velocity by the two radial constraints. This gives at least $n/160-(2cn+1)>2cn$ vanishing sites, since a line contains at most $2cn+1$ sites as in §4.

By (6) and the opening implication of §4 the entire field vanishes. Hence $\dim\mathcal S\le256R$, proving (2) also in the heavy case.

## 6. Consequence and limitations

For the transcendence degree statement let $K$ be the field generated over $\mathbb Q$ by the coordinates. Derivations $K\to\mathbb R$ can take arbitrary real values on a transcendence basis, extending uniquely through the algebraic extension in characteristic zero. Differentiation of the squared-distance equalities gives (1), and the values on the generating coordinates determine the derivation. This embeds the space of derivations in $\mathcal S$.

### Checks and next question

Run [the finite diagnostic](check_tangent_rank.py) and compare with [its output](tangent-rank-results.txt). It checks simultaneous injectivity, the spanning by distinct Vandermonde vectors, interpolation on two-dimensional spaces, the normal velocities, the accounting of witnesses during removal and the composition of three reflections. These checks do not establish the unbounded assertion.

The argument concerns dimension, without an estimate on algebraic degrees or heights. It also does not show that four infinitesimal similarities exhaust the kernel. Can the $O(\log n)$ cost in (3) be reduced, or can the restrictions at several overlapping families of triangles be combined without imposing vanishing on the whole tangent space at a pin? The unrestricted pinned-distance problem [Erdős 604](https://www.erdosproblems.com/604) remains open.
