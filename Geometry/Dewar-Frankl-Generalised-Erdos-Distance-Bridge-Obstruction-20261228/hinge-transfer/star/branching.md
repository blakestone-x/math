# When the three bridges attach to a bridgeless graph

**Conditional extension.** Assume the inputs in [the star proof](start.md) and [its continuation](after.md), and the drawing arguments of [two restricted vertices](../next/coredomains.md) and [alternating walks](../next/alternating.md), abbreviated AW. These include the [dense drawing draft](../../beyond-bridgeless/dense.pdf) and its weak pinned input.

## 1. Statement and reductions

Let $G$ be a fixed connected simple graph on $v$ vertices with three bridges. Contracting the components left on deleting those bridges, suppose the resulting tree is a star. A record is the list of labeled edge lengths of an injective drawing on $P_0$, a set of $n_0$ planar points. Write $L_0=\log(2n_0)$. Fix $1/2\le r<\log 2$ and constants $c,\delta>0$. Use the following sufficient hypothesis.

* If at least one of the three outer components is a singleton, assume $\delta n_0$ or more points each see at least $c n_0/L_0^r$ distinct positive distances in $P_0$.
* Otherwise assume this many points **in** $V$ see at least this many radii **into** $V$, for every $V\subseteq P_0$ of size at least $(1-\epsilon_0)n_0$, where $\epsilon_0>0$ is fixed. This accommodates the deletion of exceptional roots for the outer components. We do not derive the second condition from the first.

Then the proposed bound is
$$
              |\mathcal D_G(P_0)|\gg n_0^{v-1} L_0^{-3/2}.
$$
An upper bound by any fixed multiple of this scale would force bounded additive doubling on a positive fraction of the points. Constants may depend on the graph and fixed parameters.

In the central bridgeless component retain the minimal connected union $C$ of full blocks spanning the attachment vertices. If there is just one such vertex retain only it. For at least two distinct attachments this means the union of the block routes joining them in the block-cut tree. Every end block has an attachment not used to reach another block. A single block counts as an end block. Write $w=|V(C)|$, and let $J$ add three leaves to $C$ at the original attachment vertices with their repetitions. Put $t\in\{1,2,3\}$ for the number of distinct attachments.

Assume the stated upper bound. We arrange the following estimates on a common positive-density set $P$, writing $n=|P|$, $L=\log(2n)$,
$$
 F:=|\mathcal D_J(P)|\ll n^{w+2}L^{-3/2},\qquad
 |\mathcal D_{J_2}(P)|\ll n^{|V(J_2)|-1}L^{r-3/2}.       \tag{1}
$$
Here $J_2$ retains two arms and only the block route between their attachments, a singleton if they coincide. The unused arm is chosen to end in a singleton outer component when available.

For the first estimate use the [root extension argument](../next/README.md) on the omitted branches of $G$ off $J$. At each root these form a bridgeless graph, and the dense drawing theorem allows an arbitrarily small fixed exceptional fraction of roots. At a good root there are $\gg n_0^{h-1}$ records for a branch group on $h$ vertices including the root, even avoiding boundedly many points. Use $V$ for the common good set, with loss less than both $\delta/2$ and $\epsilon_0$ when applicable. The first estimate holds on $V$ and any positive-density restriction.

Take the high pins in $V$ specified by the relevant hypothesis, still at least $\delta n_0/2$. In the singleton case count their radii into $P_0$. In the other case count into $V$. Apply the same good-root argument **inside the high pins** to the parts of $C$ omitted from $J_2$. This leaves a positive fraction $P$ of good roots. For each $J_2$ record in $P$ choose a witness and restore those parts inside the high pins. Thus every possible attachment for the remaining arm is a high pin. Append that arm with $\gg n_0/L_0^r$ different lengths, avoiding previously occupied points. All vertices are in $V$ except possibly this last leaf in the singleton case, where it needs no extensions. Restore the branches off $J$ as before. The choices give distinct full records by restriction to their labeled edges, proving (1). Both bounds persist on subsequent positive-density restrictions.

For $t=1$ the two counts in (1) are precisely the star and hinge inputs to [the start](start.md). For the rest take $t\ge2$.

## 2. Compression and §25

Put $\Delta=\log 2-r$ and $0<\delta_1\le\min(0.001,\Delta/100)$. A directed nonloop family of area $\alpha\ge L^{-1}$, energy parameter $q$ and grouped comparison norm at most $nf$ satisfies
$$
 \alpha^{4(1+\delta_1)}\ll L^{r-3/2}q f.           \tag{2}
$$
Indeed use AW §§2–4 on $J_2$ with a single choice and the ordinary rectangle parameter small enough for the $\delta_1$ loss. For the grouped kernel use [the tensor argument](../next/three.md), §1, for each arm, with one connector per period. Specifically, the selected size is $m\gg\alpha^{1+\delta_1}n^2$. With connector size $h$, the input entropy gain at each step is at least $\log(m n^{h-2})-O(1)$ and the pair count has growth at most $(nf)O(n^{h-1})$. Each shared length has entropy at least $\log(m^2/(n^3q))-O(1)$. The resulting lower bound for $|\mathcal D_{J_2}|/n^{h-1}$ is $\gg m^4/(n^6q f)$, giving (2). With a singleton connector use [the two-edge estimate](../next/pathmarks.md) on the reversal closure in the ordinary case and on the symmetric restricted marks in the grouped case.

For the ordinary $f=\sqrt L+L^{2/3}q^{1/3}$ up to constants, the argument of [start §1](start.md) gives $\alpha^{2(1+\delta_1)}\ll L^{-r}f$. Thus $\alpha^{6.006}\ll L^{-3/2}qf^2$. Apply exactly [three bridges in series §2](../next/three.md) to reach (21.1) with generation. For §25 use [start §2](start.md) with the same $a$. The large discriminant case is unchanged. In the small case (2) gives
$$
 \alpha\ll L^{(-4I-\Delta+5.59a+10\eta\log 2+o(1))/(4(1+\delta_1))}.
$$
This is $O(L^{-I-\Delta/8})$ under our choices, so the same retention and lists follow.

## 3. Drawing the central component

Call the distinct attachment vertices terminals. Let $X\subset P$ have $s\ge n/L^D$ points for any fixed $D$. Assign each vertex a domain $P$ or $X$ as specified below. In each case we can keep all but an arbitrarily small fixed fraction of the product as injective drawings. For a fixed terminal image and full core record the number of kept drawings has the following bounds.

1. With **all** terminals restricted to $X$, it is $O((n/s)^{t-1})$ at any terminal.
2. With **one** terminal $A$ restricted to $X$, chosen in only one block of $C$, it is $O(n/s)$ at $A$ and $O(1)$ at every other terminal.

All nonterminals range over $P$. In case 2 take a terminal used by just one arm. For $t=2$ choose the one used once. For $t=3$ choose a terminal belonging only to an end block.

Here are the changes to [the two-terminal proof](../next/coredomains.md). Its §§2–3 already work with arbitrary choices of the two domains. In §4 the cycle bound $O(n/p)$ at a pin of domain size $p$ still holds with more than one other vertex restricted. In the heavy-line case allow the last neighbor domain to have size $q$ equal to $s$ or $n$. On a fixed heavy line there are at most $q^2+2pq\le3nq$ choices of pin and two last neighbors satisfying equal radii. Off the diagonal a pair forces at most one pin unless the line is the bisector, in which case reflection determines the second neighbor. Multiplying by the remaining original domain sizes and using the open path bound gives $O((n/p)V)$ for product size $V$. In the other cases that proof already uses the individual domain sizes. In particular the final rotation estimate has factors $n q_1^2,n q_2^2$ before taking square roots.

Root the block tree at the terminal in question. In each block start with a cycle containing its entering vertex, then add open paths as in §5 there. Each block entered at a restricted vertex costs $O(n/s)$ and each other block costs $O(1)$. A terminal internal to a path may have a restricted domain without changing the open path bound. To count the costly blocks in case 1, use the incidence tree of blocks and cut vertices, adding each noncut terminal as a leaf at its block. Every unmarked node has degree at least two by minimality, with terminals marked. The number of blocks entered through terminals is
$$
 1+\sum_{\text{marked }a}(\deg a-1)
 =t-1-\sum_{\text{unmarked }b}(\deg b-2)\le t-1 .
$$
In case 2 the only restricted terminal is a leaf of this tree. Intersect the retained families for the finitely many rootings, with individual losses sufficiently small. The probability of a coincidence is $O_C(1/s)$.

For paired core drawings with identical core record, sum a function of their terminal image pairs over those drawings and divide by $n^{w+1}$. Denote this positive measure by $\nu$. Its marginal densities with respect to uniform probability on $P^2$ satisfy
$$
 \begin{array}{c|cc}
 &A&\text{other terminals}\\ \hline
 \text{case 1}&O(1)&O(1)\\
 \text{case 2}&O(n/s)&O(s/n).
 \end{array}                                                \tag{3}
$$
Indeed first count the original drawing at the first fixed image, then bound competitors at the second image by the multiplicity just proved. Divide the result by $n^{w-1}$. In case 1 this gives $s^{t-1}n^{w-t}(n/s)^{t-1}/n^{w-1}$. In case 2 an unrestricted pin leaves at most $s n^{w-2}$ choices of the original.

## 4. Drawing the arms

We spell out the weighted selection. For a nonnegative arm weight $u\le1$ with $m_0=\sum u=b\omega n^2$, choose a nonempty set of centers $X$ maximizing its outgoing mass divided by $(|X|/n)^\theta$, $\theta=1/2000$. Write $s=|X|$. At the maximizer the outgoing mass is at most $C\omega n^2(s/n)^{0.95}$ in the applications below.

* In §§27, 28, 30 this follows from (26.6) on $X\times P$, also for averages and restrictions.
* In §22 use $b\ge R^{-0.05}$ and the last bound of (22.2). It excludes $s/n<e^{-R^{0.32}}$ at the maximizer, as in [the two-bridge transfer §3](../next/transfer.md). Then the first bound of (22.2) applies.

Hence $s/n\gg b^{1.06}$, and by the deletion of AW §2 we can restrict the mass to $X$ with
$$
 m\gg b^{1.001}\omega n^2,\qquad \max_x d_u(x)\ll m/s.       \tag{4}
$$
Indeed any subset of relative size $z$ in $X$ has at most $z^\theta$ of its mass, so deletion above $8^{1/\theta}$ times the average loses at most an eighth. Keep the original pool size. Throughout, $s/n$ and $m/n^2$ are at least fixed inverse powers of $L$ when this is used.

With the same selected weights on all three arms, use case 1 of §3. If terminal $j$ carries $k_j$ arms, the unrestricted mass before imposing the core drawing conditions is at least
$$
 n^{w-t}\prod_{j=1}^t\sum_{x\in X}d_u(x)^{k_j}
 \ \ge\ n^{w-t}s^t (m/s)^3\ \ge\ n^{w-3} m^3 .
$$
The degree caps ensure that taking the core loss small enough preserves a fixed fraction. Coincidences in the full drawing cost $O_G(n^{w+2})$ since weights are bounded, negligible here.

Use the notation $D$ of [the continuation](after.md) for the unnormalized paired pin matrix of the original arm weights with their chosen labels. Matching pairs cost at most
$$
 n^{w+1}\int D_1 D_2 D_3\,d\nu\ll n^{w+1}\mathbb E D^3          \tag{5}
$$
by Hölder and (3), with the three factors evaluated at their respective terminal pairs. This also works for repetitions of a terminal. Apply Cauchy–Schwarz to the input mass with the same label costs as in that note. Thus with $F/n^{w-1}$ replacing the star count the estimates using three identical arms apply with $b^6$ weakened to $b^{6.006}$.

## 5. Two box constructions and the iteration

Follow [the continuation](after.md), using the adjustments below.

* In §22 write $b=\lambda$ and $\omega=\omega_*$. If $\lambda\ge R^{-0.05}$ then (5) and the same three label factors imply $\lambda^{6.006} R^{0.45}\ll1$, impossible for large $R$. The resulting $O(R^{-0.05})$ loss suffices even in §32.4, as in [the path extension §3](../next/three.md).
* In §27 take $b\gg1$. This gives $F/n^{w-1}\gg n^3\omega^3 T^{-348}$, hence (27.2). For the line cap, $h$ points on a line give **every** pin at least $(h-1)/2$ positive radii into that line. There are $\gg n^{w-1}$ core records by §3 with $X=P$. For each such record, fix a drawing and extend by the three arms successively, obtaining $\gg h^3$ records for $h$ sufficiently large. Thus $h\ll n/\sqrt L$.
* In §30.3 take $b=z\ge T^{-100}$, since the smaller case suffices directly. Use the discarded family with its colors on all three arms. Its normalized matrix $D/(n\omega)$ has mean at most $z T^{-1200}$ since forgetting colors increases the count. Interpolating the first and fourth moments gives third moment $O((zT^{-1200})^{1/3}T^{1148/3})$. By (5) and the star calculation we get $z^{17.018}\ll T^{-52}(\omega\sqrt L)^{-9}\ll T^{-502}$. This suffices for the same deletion.

It remains to check §28. Use $u,v,\rho,\omega_*,Q_w$ as defined in [the continuation §4](after.md). Restrict $u$ to centers with $d_v(x)\ge n\omega_*/2$ as there, with negligible loss. Apply (4) with $\omega=\omega_*$, $b\gg\rho$, to this average weight. Use the selected $u$ on the unique arm at $A$ and the full $v$ on both other arms. In case 2 of §3 the other terminals can be restricted to good centers for $v$ at arbitrarily small fixed loss since their domains are $P$. With a sufficiently small core deletion, (4) ensures the retained mass before choosing the two $v$ leaves is $\gg m n^{w-1}$. Thus the injective input mass is
$$
                  \gg \rho^{1.001} n^{w+3}\omega_*^3 .
$$

For the upper bound on comparisons use the original weights before selection. Write $U=D_u/(n\omega_*)$ uncolored and $V=D_v/(n\omega_*)$ colored. Put $a_0=Q_w/(n^3\omega_*)$. By the same positive semidefinite comparison as in [the continuation §1](after.md), $\|U\|_4\ll\sup_i\|D_i/(n\omega_*)\|_4$. Indeed pair the comparison with $U^{\circ3}$ in the trace inner product and apply Hölder, then divide by $\|U\|_4^3$ if positive. Thus $\mathbb E U\le a_0$ and both fourth powers have mean $O(T^{5740})$. Using (3) and Hölder with exponents $2,4,4$ gives
$$
 \int U_A V_2 V_3\,d\nu
 \ll (n/s)^{1/2}(s/n)^{1/4}(s/n)^{1/4}
           \|U\|_2\|V\|_4^2
 \ll a_0^{1/3} T^{11480/3}.
$$
Here $\|U\|_2\le(\mathbb E U)^{1/3}\|U\|_4^{2/3}$. The two other factors may be evaluated at the same terminal. This exact cancellation of the pool sizes is why the exceptional arm is placed at a terminal used only once.

Matching pairs therefore cost at most a constant times $n^{w+1}(n\omega_*)^3 a_0^{1/3}T^{11480/3}$. As the labels on the last two arms cost only a bounded factor, (1) and Cauchy–Schwarz give
$$
 \frac{Q_w}{n^3 L\omega_*^3}
 \gg \rho^{6.006}(\omega_*\sqrt L)^7 T^{-11480}
 \gg S^{-0.1202348}.
$$
This contradicts the same upper bound $O(S^{-1.8/13})$ if $\eta\le S^{-0.60}$. Thus the rectangle threshold is available without further changes. In the final iteration use exponent $w+2$ for the change in constants under restriction, since $F$ itself is monotone. We obtain the bounded-parameter box on a positive fraction and the lower bound there by the §27 calculation. Restoring the branches off $J$ at their good roots gives the asserted estimate for $G$.
