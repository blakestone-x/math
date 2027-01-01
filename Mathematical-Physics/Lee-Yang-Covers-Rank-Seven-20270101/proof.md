# Proof of the comparison through cycle rank seven

1 January 2027 · See the [theorem and scope](README.md) and [finite certificate](certificate.md).

## 1. Background used

All citations of W refer to Y. Watanabe, [*A Covering Conjecture for the First Lee–Yang Zero of the Ferromagnetic Ising Model*, arXiv:2612.02542v2](https://arxiv.org/pdf/2612.02542v2). We rely on the results of that version, including Appendix E.

On a graph $X$ write

$$
Z_X(h)=\sum_{\sigma\in\{-1,1\}^{V(X)}}\exp\left(\sum_{uv\in E(X)}J_{uv}\sigma_u\sigma_v+\sum_v h_v\sigma_v\right),
\qquad F_X(y)=Z_X(iy).
$$

Each parallel edge contributes separately. For a nonnegative vector $y$, the **interior** means $F_X(sy)>0$ for $0\le s\le1$. A first boundary point has the same property for $s<1$ and $F_X(y)=0$. We use $t_X(y)$ for the first positive zero on the ray and take the time to be infinite in a zero direction. On the interior put

$$
M_{X,j}=-i\langle\sigma_j\rangle_{iy},\qquad
C_{X,jk}=\partial_{y_k}M_{X,j}.
$$

For a cover $D\to B$ the **interior comparison on $S$** means, for all positive couplings and all common interior points with downstairs support contained in $S$,

$$
M_{D,a}(\pi^\ast y)\ge M_{B,\pi a}(y) \quad\text{at every lift }a. \tag{1}
$$

For disconnected bases we work component by component. A cover of a connected base is trivial if each component maps isomorphically. We use the following facts.

* The first zero on a connected positive graph is simple, with strictly negative derivatives in all angle coordinates. Lowering a positive coordinate moves a first boundary point inside. Decreasing a coupling cannot advance the first zero. Inside, all $M$ are nonnegative and nondecreasing in the couplings and angles. In a connected model $C_{jk}>0$, and $C_{jj}=1+M_j^2$. See W, Sections 2 and 7 and Appendix E.1.
* W, Proposition E.5 gives (1) without a support restriction for order at most six **or** cycle rank at most five. For a connected nontrivial cover the comparison is strict at a vertex over a positive coordinate by W, Lemma E.1. W, Theorems D and F give strict first-zero comparison for support size at most three, for order at most six, and for cycle rank at most six.
* For fixed interior angles the continuous phase $\alpha(r)=\arg Z_X(r+iy)$, zero at real field $r=0$, is defined and coordinatewise nondecreasing even at signed real fields. We use the pin limits of W, Lemma E.8. From nonnegative real fields, adding a positive pin increases the phase by at most $\arctan M_{X,j}<\pi/2$ at that site (W, Appendix E.4). In particular a single positive pin at zero real fields has phase $\arctan M_{X,j}$. Positive and negative pins mean fixing the indicated spin to $+1$ and $-1$ respectively.

One useful consequence is **lowering the tested coordinate**. It suffices to establish (1) at $a$ with $y_i=0$, where $i=\pi a$, in order to obtain it there for the given $y$. Indeed, as the coordinate $y_i$ grows, the difference $\Delta_a=M_{D,a}-M_{B,i}$ satisfies

$$
\Delta_a'=(M_{D,a}+M_{B,i})\Delta_a+
\sum_{a'\ne a,\ \pi a'=i} C_{D,aa'}.
\tag{2}
$$

The last sum is nonnegative and is positive inside a component of degree greater than one. The integrating factor proves the assertion, including strictness when $y_i>0$ in such a component.

## 2. A boundary maximum and single-edge test

We first exclude strict reversals, then equality for a nontrivial cover. It suffices to use connected covers of degree $m\ge2$, since the first time of a disjoint union is the minimum. First work in the class of cycle rank at most seven. The separate order-seven conclusion will use the same argument in a different class.

Suppose a strict reversal exists. Minimize the triple of order, edge count and sheet number lexicographically. Use the maximum from W, Appendix E.3, equations (E.5) and (E.6). For the chosen size maximize $\delta$ with

$$
y\text{ on the first boundary of }G,\qquad
z=\pi^\ast y+\delta\mathbf 1\text{ on the first boundary of }H,\qquad \delta\ge0 .
\tag{3}
$$

The maximization argument there only uses closure under deletion, contraction, removal of loops and taking a connected component for its compactness step. In particular it applies here. To recall why, the coordinates are bounded by $\pi/2$, and the couplings can be compactified with unlike-spin weights $e^{-2J}$. Zero weights of this kind impose identifications. In a contracting block keep only a spanning tree of infinite-limit bonds and its lifts before contracting, dropping the resulting loop interactions upstairs as well. These deletions can only delay the upstairs first time. Local uniform convergence along the radial complex variable, reality of the zeros and positivity at zero preserve the lower bound one on the limiting first times. The base has a zero at one. On a contracting block the excess upstairs is the block size times the limiting $\delta$. A positive limiting $\delta$ thus gives a strict reversal on a smaller connected base if any edge degenerates. This is impossible by minimality. A strict reversal gives a positive feasible excess by increasing the upstairs angles. After strict reversals are excluded, any equality of minimal size is already a maximum with $\delta=0$.

Let $S=\{v:y_v>0\}$. We have $|S|\ge4$, and every coordinate of $y$ and $z$ is strictly below $\pi/2$. The latter follows by lowering the other positive coordinates. A minimal example has minimum degree at least three. Here are details for this reduction.

* A leaf can be summed out as in W, Appendix E.3. A degree-two site of angle $t$ contributes the factor $2\cosh(it+J_1\sigma_1+J_2\sigma_2)$. With the two ends temporarily treated as separate, W, Lemma 3.10 gives a positive constant, nonnegative angle additions and a positive finite bond between the ends. This applies along the entire segment up to $y$ since $t<\pi/2$. The matchings compose. Use the **unshifted** angles $y,\pi^\ast y$ for this reduction. The effective parameters vary continuously from zero angles. Positivity up to positive factors, together with continuity of first times, keeps the effective model inside until the endpoint. The endpoint is a first boundary downstairs, and is interior upstairs in the strict case.
* If the ends coincide, the effective bond downstairs is constant. Removing the corresponding bonds upstairs after summing out can only increase the first time. The angle additions agree at every lift because each slot has a matching. In the equality case a remaining nontrivial cover contradicts minimality. If the residual cover consists of trivial copies, restoring the bonds connects at least two copies. One positive bond joining two copies already advances the first zero strictly. At time one its two-copy factor after division by the hyperbolic cosine is the product of the two zero partition sums plus $\tanh J$ times the product of two purely imaginary numbers with positive imaginary parts, hence negative. Continuity and monotonicity finish this case. Connectedness before discarding the bonds follows by suppressing the two-edge paths. 

Use fixed positive normalizations of the spin sums on the two graphs and denote the resulting linear functionals by $P_G,P_H$. Write

$$
P_G[\sigma_i]=\mathrm ip_i,\qquad P_H[\sigma_a]=\mathrm is_a,\qquad
A_i=\sum_{\pi a=i}s_a,
$$

where $\mathrm i=\sqrt{-1}$. Put $P_G[\sigma_i\sigma_j]=-b_{ij}$ and $P_H[\sigma_a\sigma_c]=-b'_{ac}$. All $p_i,s_a$ are positive. Normalize to have $A_i=p_i$ at one positive coordinate. The local maximum with $\delta$ fixed gives

$$
A_j=p_j+d_j,\quad d_j\ge0,\quad d_j=0\ (j\in S),\qquad
\sum_{ac\mapsto e} b'_{ac}=b_{ij}\quad (e=ij). \tag{4}
$$

Indeed, correct the positive coordinate to preserve the base zero. The upstairs sum has a local maximum of zero on that surface by simplicity and (3). The derivatives in the other angles are two-sided on $S$ and right derivatives elsewhere. Coupling derivatives are two-sided for every edge separately.

### The test we need

Take an edge $e=ij$ with $i\in S$, and put $B=G-e$, $D=H-\pi^{-1}(e)$. If $B$ is connected and satisfies strict first-zero comparison, a contradiction follows provided we can establish (1) **at the lifts of $i$** on $D$ for the angles $y$ whenever common interiority holds. By (2) it is enough to check (1) on $S\setminus\{i\}$ before raising $y_i$. When $B$ is disconnected and has (1) everywhere, the single-edge argument of W, Appendix E.3 applies directly.

For clarity, here is the connected case with the one-endpoint hypothesis. Use $y,\pi^\ast y$ initially. Deletion gives points in the closed first regions. If $B$ is at its first boundary, strict comparison makes $D$ a union of trivial copies. A single lift joining two copies then gives the strict advance just proved. Thus $B$ is interior. Write $w=\tanh J_e$. If $D$ is disconnected, every component has a positive coordinate. Each is interior since lowering a positive angle outside that component makes the connected graph upstairs interior. If the component of an endpoint $a$ above $i$ is trivial it has the base value. Otherwise (2) gives strict comparison.

Return to $z$. Set $X_a=H-ac$ for each lift $ac$ of $e$, with $a$ above $i$. Removing one bond amounts to multiplying the sum by $\cosh J_e(1-w\sigma_a\sigma_c)$. Thus $b_{ij}>0$, all $b'_{ac}\ge0$, and

$$
p_i-wp_j=w b_{ij}M_{B,i},\qquad
s_a-ws_c=w b'_{ac} M_{X_a,a}\quad(b'_{ac}>0).
\tag{5}
$$

At least one $b'_{ac}$ is positive by (4). Its $X_a$ is interior, so $D$ is interior at $z$ as well as at $\pi^\ast y$. For $b'_{ac}=0$ the expression $s_a-ws_c$ is nonnegative by the one-spin sign on a graph in the closed region, taking products over components.

Each positive term in (5) has $M_{X_a,a}>M_{B,i}$. This follows by (2) and monotonicity when the component of $a$ in $D$ has degree greater than one. If that component is trivial, the matching has to join it to a different component, since otherwise it closes up to an isolated copy in $H$. Specifically the outgoing lift $ac$ and the incoming lift to its vertex over $j$ both cross to other components. Restoring just the latter bond strictly increases the value at $a$. Indeed at coupling zero the derivative of its magnetization is the positive covariance with its own endpoint times the other component's positive endpoint magnetization. This bond belongs to $X_a$. Monotonicity handles all other restorations and the increase of angles. Now summing (5) and using (4) gives the impossibility

$$
p_i-wp_j\ \ge\ A_i-w A_j\ >\ w b_{ij}M_{B,i}=p_i-wp_j.
$$

For a bridge in the rank-seven setting the two sides have ranks at least two and hence at most five. In fact a side with $k\ge2$ vertices has at least $(3k-1)/2$ edges. The unrestricted interior comparison on both follows from W, Proposition E.5, so an edge incident to a marked vertex cannot be a bridge.

## 3. A signed-pin inequality

We need a sign for a particular combination of one-, two- and three-spin insertions. In any interior model add three distinct pendant leaves with zero angles and positive bonds to three specified sites, which may coincide. Adding these leaves preserves interiority. In the enlarged model let $\tau_1,\tau_2,\tau_3$ be the new spins. For $\{i,j,k\}=\{1,2,3\}$ use

$$
x_i=-\mathrm i\langle\tau_i\rangle,\quad
Q_i=\langle\tau_j\tau_k\rangle,\quad
T=-\mathrm i\langle\tau_1\tau_2\tau_3\rangle,\quad
U=\sum_i x_i.
$$

**Claim.** For each $i$,

$$
R_i=1-Q_i+Q_j+Q_k+x_i(U-T)>0. \tag{6}
$$

Choose the order of $j,k$ so that $x_j\ge x_k$. With just $j$ pinned positive and $k$ negative the normalized sum is

$$
(1-Q_i+\mathrm i(x_j-x_k))/4 .
$$

It has positive real part, since $Q_i$ is at most the zero-field pair correlation, which is strictly below one for distinct sites at finite couplings (W, E.1). Its continuous phase is nonnegative. For the branch choice scale the angles from zero, keeping the real part positive. Pinning $i$ positive cannot lower this phase by the signed monotonicity of W, Lemma E.8. Releasing the negative pin can only raise it. The phase with $i,j$ positive is strictly less than the phase of the $i$ pin plus $\pi/2$. The $i$ pin itself has phase in $[0,\pi/2)$. Thus the three-pin sum divided by the $i$ pin sum has strictly positive real part.

Writing $N=8\langle\mathbf 1_{\tau_i=+,\tau_j=+,\tau_k=-}\rangle$, expansion gives

$$
R_i=\Re[(1-\mathrm i x_i)N]+2(Q_j+x_i x_k).
$$

The first term is positive by the phase argument and the second is twice $C_{ik}\ge0$. This proves (6).

## 4. The three incident edges

We now prove the extra restriction used in the enumeration.

**Three-edge test.** At the maximum (3) in cycle rank seven, if $u\in S$ has degree three, none of its neighbours belongs to $S$.

Suppose instead that a slot $i$ at $u$ leads to a marked vertex $v_i$. Denote the other slots by $j,k$. A bridge at $u$ is already excluded. Therefore $B=G-u$ is connected, since otherwise some component uses just one slot. Its rank is five. Put $Y_a=H-a$ for each $a$ over $u$, with the corresponding marked sites $v^a_l$ at the ends of its three slots. Write $t=y_u$ and $t'=t+\delta$. All deleted models are interior at their inherited angles by W, Lemma 2.23, since we delete one positive coordinate and others remain. In particular

$$
M_{Y_a,v^a_l}\ge M_{B,v_l}. \tag{7}
$$

Indeed, first delete every lift of $u$ and use W, Proposition E.5 on $B$. Restore the other lifts and increase the angles, using interior monotonicity. The inequality is strict for the marked slot $i$. If the component of $v^a_i$ over $B$ has degree greater than one this follows from (2). If it is a trivial copy, at least one of its other two incidences goes to an $a'\ne a$, since a copy attached only to $a$ would close a single sheet. That $a'$ must also connect to a different component, since the copy has only three incidences and one goes to $a$. Restoring a two-edge path through $a'$ already gives strict increase. One can start at the unshifted angles with zero angle at $a'$, sum out that spin to obtain a positive bond between components, and apply the strict derivative argument following (5).

Set $h_l=\tanh J_l$ for the three bonds. On $B$ form the multiaffine polynomial

$$
f(h)=\left\langle\prod_{l=1}^3(1+h_l\sigma_{v_l})\right\rangle_B
     =1+\sum_l Q_l+\mathrm i(U+T).
$$

At these $h_l$, its terms are exactly the moments from Section 3, because a new leaf has conditional mean $h_l\sigma_{v_l}$. Thus $x_l=h_l M_{B,v_l}$, each $Q_l$ already includes the two corresponding factors of $h$, and $T$ includes all three. The variables are distinct even for coincident endpoints.

Define $f^\ast$ by summing the analogous **unnormalized** polynomials on the $Y_a$, using the upstairs normalization of (4), then dividing by the normalized uninserted sum on $B$ used downstairs. More precisely, let $\gamma_G,\gamma_H$ be the positive constants multiplying the original sums to give $P_G,P_H$. With $W_X(\sigma)$ the original Boltzmann weight at the inherited imaginary angles on a deleted graph, define

$$
f^\ast(h)=\frac{\gamma_H}{\gamma_G F_B}
 \sum_{a\mapsto u}\sum_\sigma W_{Y_a}(\sigma)
 \prod_{l=1}^3(1+h_l\sigma_{v^a_l}).
$$

Here $F_B$ is unscaled. Let $a^\ast$ be the constant coefficient of $f^\ast$ and $\mathrm i x_l^\ast$ its singleton term evaluated at $h_l$. Then (7) gives

$$
x_i^\ast-x_i a^\ast>0. \tag{8}
$$

The one-slot phase also gives

$$
\cos t'-x_i\sin t'\ge0. \tag{9}
$$

In fact the phase of $Y_a$ with the three positive real fields $J_l$ is $\pi/2-t'$ by pinning $a$ positive at the upstairs zero. This is the continuous value obtained by increasing the angles to the first zero. The unscaled positive pin sum has real part $F_H/2$ before the endpoint and strictly positive imaginary part at the endpoint. Monotonicity bounds the phase with only the $i$ field by this same angle. That phase is $\arctan(h_i M_{Y_a,v^a_i})\ge\arctan x_i$.

### Extracting the singleton

All the following derivatives act on the three marked fields in the polynomials, keeping the deleted models fixed. Put

$$
D_l=h_l\partial_{h_l},\qquad
L_l=\frac{h_l}{1-h_l^2}\,\frac{d_{v_l}}{\gamma_G F_B\prod_j\cosh J_j},\quad L=\sum_l L_l .
$$

At the specified $h$ we have the four identities

$$
f^\ast=e^{-\mathrm i\delta} f,\qquad
D_l f^\ast=e^{-\mathrm i\delta} D_l f+
(\sin t'+\mathrm i\cos t')L_l. \tag{10}
$$

To see this, multiply the base polynomial by $K=\gamma_G F_B\prod_j\cosh J_j$. Its value is the positive pin sum at $u$ doubled with the pin angle removed, giving $\mathrm i p_u e^{-\mathrm i t}$. Upstairs the corresponding sum is $\mathrm i A_u e^{-\mathrm i t'}$ with $A_u=p_u$. Inserting $\sigma_{v_l}$ changes the downstairs expression to $(\mathrm i p_{v_l}-b_{uv_l})e^{-\mathrm i t}$. Upstairs it gives $(\mathrm i A_{v_l}-b_{uv_l})e^{-\mathrm i t'}$ by the matching identity (4). Each insertion is differentiation of the full marked product, including the hyperbolic cosines. Subtracting $h_l$ times the value removes that cosine derivative. Multiplication by $h_l/(1-h_l^2)$ and division by $K$ prove (10).

For any such three-variable polynomial $g$ with real even and imaginary odd coefficients the value and the three logarithmic derivatives recover its constant and evaluated singleton terms. The formulas are

$$
a(g)=\Re\left(g-\tfrac12\sum_l D_lg\right),\qquad
x_i(g)=\Im\left(D_i g-\tfrac12\sum_l D_lg+\tfrac12g\right).
$$

Each quadratic is counted twice and the cubic is counted three times. Substitution of (10) yields

$$
x_i^\ast-x_i a^\ast
=-\tfrac12\sin\delta\, R_i+
 L_i\cos t'-\tfrac L2(\cos t'-x_i\sin t'). \tag{11}
$$

For example the sine contribution to $a^\ast$ is $(U-T)\sin\delta/2$ and that to $x_i^\ast$ is $(Q_i-(1+\sum_l Q_l)/2)\sin\delta$. See [the exact polynomial check](algebra.py). The marked endpoint gives $L_i=0$, and $L\ge0$. By (6) and (9) the right side of (11) is nonpositive, contradicting (8). This also handles $\delta=0$. The three-edge test follows.

## 5. Closing the proof

The minimum degree bound and the identity $\sum_v(\deg v-2)=2b-2$ for rank $b$ leave orders seven through twelve for a rank-seven obstruction. For each possible support of size at least four passing the three-edge test, the [finite certificate](certificate.md) finds an edge $ij$ with $i$ marked for which the single-edge test in Section 2 applies. It uses only W's known comparisons and reductions of graphs of lower order. Thus there is no strict reversal and then no nontrivial equality through rank seven.

For the second clause of the theorem use instead the class of graphs of order at most six together with the seven-vertex graphs having a vertex of degree at most three. The same compactness argument works since this class is closed under the reductions in Section 2. A minimal example has order seven and a degree-three vertex $v$. If $y_v=0$, replace its three spokes by a triangle on the three slots as in the certificate. This preserves the first boundary downstairs and preserves interiority or the closed region upstairs at the unshifted angles. There are only six vertices left. For coincidences discard the loop bonds and use the same two-copy argument as in Section 2. If $y_v>0$, remove an incident edge. Each component either has at most six vertices or has a degree-two vertex whose suppression reduces the order to six. In the latter case (1) holds at every remaining site by exact elimination with angle additions. At the removed site use (2) first and then the zero-angle two-slot rule in the certificate. Consequently the deleted base has (1) everywhere and strict first-zero comparison by W, Lemma E.1. Section 2 gives the contradiction in this case as well.

Both arguments permit arbitrary positive finite couplings and all nonzero nonnegative directions. They do not prove (1) for every graph of rank six or seven.
