# A rank bound from sparse comparisons and reflected pairs

**28 December 2026 · Proposed proof for independent review**

[Project](README.md) · [Seed sites](seed-pins.md) · [Consecutive chords](arcs.md) · [Check](check_pin_rank.py) · [Output](pin-rank-results.txt)

## 1. A smaller dimension for planar configurations

Let $P$ be any set of $n\ge3$ distinct real planar points. Put $S=\sum_x D_x=\rho n^2$, where $D_x$ counts positive distances from $x\in P$ to $P$. For $B\subseteq P$ write $r_1(B)$ for the dimension of the real vector space of fields $v:B\to\mathbb R^2$ satisfying
$$
     (x-y)\cdot(v_x-v_y)=(x-z)\cdot(v_x-v_z)
       \qquad (x,y,z\in B,\quad |x-y|=|x-z|>0).
$$
These are the linearized equalities in [Seed sites §3](seed-pins.md#linearized-equalities).

**Claim.** For absolute $c_0,c_1>0$, suppose $\rho\le c_0$. Then
$$
 B=\{x\in P:D_x\le c_1 n\},\qquad
 \boxed{\quad r_1(B)\ll n^{1/3}\rho \log^{2/3}(2/\rho).\quad}               \tag{1}
$$
There are at most $\rho n/c_1$ omitted sites. The same estimate holds for the transcendence degree over $\mathbb Q$ of the real coordinates of $B$. Indeed derivations into $\mathbb R$ on their field give velocity fields satisfying the displayed constraints. Arbitrary real values can be assigned on a transcendence basis and extended uniquely through the algebraic extension by implicit differentiation in characteristic zero. The values on the generating coordinates determine the derivation.

In particular, put $L=\log(2n)$. Along any failure of the strong maximum pin bound in [Erdős 604](https://www.erdosproblems.com/604),
$$
                    r_1(P)=o\left(\frac{n^{1/3}(\log L)^{2/3}}{\sqrt L}\right).    \tag{2}
$$
For a failure of the corresponding sum bound this holds on a subset of size $(1-o(1))n$. Indeed $t\log^{2/3}(2/t)$ is increasing near zero. Apply (1) at $\rho\le\epsilon/\sqrt L$ for every fixed $\epsilon>0$. This improves the earlier $o((n/L)^{1/3})$ restriction. It concerns actual real configurations including those with algebraic coordinates.

The proof separates two cases by the number of pins using a given comparison. Low multiplicity permits a block matrix rank argument. At high multiplicity, many axes reflect enough of the set that sampling **two inputs on a different reflected pair** can recover a new target from an old one. This improves the starting size in the earlier recovery argument.

## 2. A block rank calculation

We include the linear algebra, following the scaling idea for design matrices of [Barak, Dvir, Wigderson and Yehudayoff](https://arxiv.org/abs/1009.4375).

Let a real matrix have $N$ blocks of two columns. Each row meets at most three blocks, and each pair of different blocks occurs together in at most $q$ rows. Suppose for each block we can assign it $m\ge1$ disjoint pairs of rows such that each pair restricts to independent vectors there, and no row is assigned twice across all blocks. Then the nullity is
$$
                                  O(Nq/m).                                  \tag{3}
$$

Keep just the assigned rows. Write $a_{ij}$ for row $i$ at block $j$ and
$$
      G_j(s)=\sum_i e^{s_i}a_{ij}^{\mathsf T}a_{ij},\qquad
      F(s)=\sum_j\log\det G_j(s)-\frac1m\sum_i s_i .
$$
Each $G_j$ is positive definite. By Cauchy–Binet its determinant is a sum of nonnegative terms including a positive multiple of $e^{s_i+s_l}$ for each assigned pair $i,l$. Taking their geometric mean in each block shows that $F$ is bounded below. We can make every partial derivative of $F$ smaller than $1/m$ in absolute value. Indeed minimize $F(s)+\epsilon\|s\|^2$ and use the lower bound and the value at zero to get $\epsilon\|s\|^2=O(1)$ as $\epsilon\downarrow0$ with the matrix fixed.

Replace $a_{ij}$ by $b_{ij}=e^{s_i/2} a_{ij}G_j^{-1/2}$. This preserves rank. Every diagonal Gram block is now the identity. The squared norm of row $i$ is $\partial_i F+1/m\le 2/m$ by differentiation. By Cauchy–Schwarz, writing $G$ for the full new Gram matrix and using the Frobenius norm,
$$
 \|G-I\|_F^2\le q\sum_i\sum_{j\ne l}\|b_{ij}\|^2\|b_{il}\|^2
           \le (2q/m)\operatorname{tr}G=4Nq/m .
$$
Every zero eigenvalue costs one on the left, proving (3).

## 3. Choosing comparisons

Work in $B$, using $n$ throughout for the original size. We take $c_1$ sufficiently small for a final recovery step, then $c_0$ small enough that $|B|\ge0.99n$. All subsequent absolute losses can be fixed independently of $c_1$. Small $\rho$ forces large $n$. Put
$$
       k=\lfloor10^{-5}/\rho\rfloor,\quad R=\log(2k),\quad
                       H=n^{1/3}R^{2/3}.
$$
We can take $k$ larger than any required absolute constant. By [Consecutive chords §2](arcs.md#2-a-bound-for-several-steps-in-circular-order) at step one, $\rho\gg n^{-1/5}$, so $k=O(n^{1/5})$. This is used to absorb rounding.

Apply [Seed sites §2](seed-pins.md#2-rich-circles-and-the-cost-of-one-round) to $B$. There is $A\subseteq B$ of size at least $0.95|B|$ such that for each $y\in A$ at least $0.9|B|$ pins $x\in A$ see it on a positive circle with at least $2k+1$ targets in $A$. The threshold there suffices since $S(B)/|B|^2\le\rho/0.99^2$. On every such circle take from each $y$ its first $k$ successors and first $k$ predecessors, forming triples $(x,y,z)$. This is symmetric in $y,z$, with at most $2k$ choices of $z$ per arm $(x,y)$. We obtain at least $0.83\cdot 2kn^2$ triples. Let $d_{yz}$ count their pins at fixed $y,z$.

Suppose at least $0.80\cdot 2kn^2$ triples have $d_{yz}\le H$. Keep just these. Repeatedly delete a site $y$ occurring as first target in fewer than $0.01\cdot 2kn$ remaining triples, removing all triples using it in any role. This costs at most $1.02\cdot 2kn$ triples per deletion, using symmetry and the bound as pin. We cannot delete $\lfloor n/2\rfloor$ sites since more than $0.28\cdot 2kn^2$ triples would remain, exceeding the bound from the remaining pin–target pairs. Thus the final set has more than $0.4n$ sites.

Use the linearized equations on the retained triples, assigning each row to its first target $y$. Its coefficient there is $y-x$. Every line contains $O(\rho n)$ points of $P$ since some pin sees at most $\rho n$ distances and each circle meets the line in at most two points. At a given $y$ each direction therefore costs $O(\rho kn)$ assigned rows. Greedily pairing nonparallel directions supplies $m\gg kn$ disjoint independent pairs at each site. Although opposite orderings can give proportional whole rows, each row index is used only once. A pair of sites occurs together in at most $2H+8k$ rows by counting target–target and pin–target roles. By (3) the nullity on this set is $O(H/k)$.

For small $c_1$, every other pin in $B$ sees at least three of these sites on one positive circle. Their two independent bisector equations force its velocity once these three velocities are fixed. Hence $r_1(B)\ll H/k$, as required.

## 4. Many heavily repeated target pairs

In the remaining case triples with $d_{yz}>H$ number $\gg n^2 k$. For an axis $\ell=\operatorname{bis}(y,z)$ put $h_\ell=|B\cap\ell|$, and let $w_\ell$ count **unordered** pairs of distinct points of $B$ reflected into one another by $\ell$. These pairs are a matching, so $w_\ell\le n/2$. We have $d_{yz}\le h_\ell$. The rich-line estimates from Szemerédi–Trotter in [Consecutive chords §2](arcs.md#2-a-bound-for-several-steps-in-circular-order) give
$$
      \sum_{h_\ell>\sqrt n} h_\ell\ll n,\qquad
      \sum_{H<h_\ell\le\sqrt n} h_\ell^2\ll n^2/H.
$$
Thus axes above $\sqrt n$ cost $O(n^2)$ triples by the bound $2h_\ell w_\ell$. In the second range axes with $w_\ell<\eta k H h_\ell$ cost $O(\eta n^2 k)$. Fix $\eta>0$ small enough. There remains a symmetric graph of pairs on $A$ with weights $d_{yz}$ satisfying
$$
             H<d_{yz}\le h_\ell\le\sqrt n,\qquad
                          w_\ell\ge\eta k H h_\ell .                      \tag{4}
$$
Its total ordered weight is $\gg n^2 k$. Deleting vertices of small remaining weighted degree from this graph gives a nonempty $C\subseteq A$ with internal weighted degrees between $c nk$ and $2nk$ for an absolute $c>0$. The deletion only restricts **targets**. All original pins of each retained pair still count.

An axis from (4) can be used as follows. Suppose a velocity field on $B$ vanishes on an unordered pair $u,v$ reflected by this axis. Then at every incident pin $x\in B$ its velocity is parallel to the axis, by the equation on $x,u,v$. Hence if the velocity at $y$ is zero then so is the velocity at $z$. Indeed $(x-z)\cdot v_z=0$ at every such pin by the equation on $x,y,z$. At least two pins are available and $z$ lies off the axis. Equivalently in actual coordinates, knowing $u,v$ specifies the reflection that sends $y$ to $z$.

## 5. Growing by sampling the other reflected pairs

Suppose $E\subseteq C$ has $1\le |E|\le n^{1/3}$ and velocities on $E$ are already forced to vanish. We show that requiring zero velocities on an additional
$$
                    O(a)\text{ inputs in }B,\qquad
                          a=\frac{\sqrt{n/H}}{k},                         \tag{5}
$$
forces zero velocities on at least $(1+c')|E|$ sites in $C$, for an absolute $c'>0$. Here $a\gg n^{2/15}/R^{1/3}$.

Fix $y\in E$. Its neighbors $z\in C\setminus E$ have total weight $D\gg nk$ since at most $|E|\sqrt n\le n^{5/6}$ weight is excluded. For each such $z$, put all $w_\ell$ reflected pairs of its axis in an auxiliary graph on $B$, giving each such edge weight $d_{yz}/w_\ell$. Axes are distinct as $z$ varies, and an edge has a unique axis. The total edge weight is $D$. By (4) the maximum edge weight and maximum weighted degree satisfy
$$
                 W\le 1/(\eta kH),\qquad \Delta\le D W/H ,
$$
since each of at most $D/H$ axes contributes a matching.

Sample each site of $B$ independently at probability $p=a/n$. Let $Z_y$ count the total auxiliary edge weight with both endpoints sampled. Then
$$
 \mathbb E Z_y=p^2D,\qquad
 \mathbb E Z_y^2\le p^4D^2+p^2WD+2p^3\Delta D\ll(p^2D)^2 .                 \tag{6}
$$
The middle estimate separates disjoint edges, equal edges and edges sharing a vertex. For the last inequality use
$$
           \frac{W}{p^2D}\ll\frac n{a^2 k^2 H}=1,\qquad
           \frac{\Delta}{pD}\ll\frac n{a k H^2}
                           =\frac{\sqrt n}{H^{3/2}}\le1.
$$

We want distinct new sites across $y$. For this purpose keep the contribution of a sampled edge associated to $z$ only if **no** $y'\in E\setminus\{y\}$ has a sampled pair on the axis of $y',z$. Conditional on sampling the edge, any such other axis differs from its axis. In the other matching at most two edges share an endpoint with the conditioned edge and none share both. The probability lost is at most
$$
           |E|(2p+n p^2)\ll k^{-2}+n^{-1/3}/k<1/2
$$
for $k$ large, using $a\le n^{1/3}/k$. Thus the retained weight has at least half the mean in (6) and no larger second moment. By Cauchy–Schwarz it is positive with probability bounded below. Each successful $y$ gives an extra $z$ by §4, distinct across successes. The expected number of successes is $\gg|E|$. Since the expected number sampled is at most $a$, Markov's inequality with a large absolute constant shows that some sample has $O(a)$ sites and $\gg|E|$ successes simultaneously. This proves (5). No independence between successes was assumed.

## 6. Completion and limitations

Start by requiring zero velocity on $\lceil a\rceil$ sites of $C$, possible since $|C|\ge c nk/\sqrt n$. Apply §5 until at least $n^{1/3}$ sites of $A$ have zero velocity. This takes $O(R)$ rounds as $n^{1/3}/a=kR^{1/3}$. The inputs cost
$$
                              O(aR)=O(H/k).
$$
Use [Seed sites §§2–3](seed-pins.md#2-rich-circles-and-the-cost-of-one-round) to finish. We spell out the adjusted batch sizes. Let $t_*=n^{1/3}$, start with $t_0\ge t_*$ known sites in $A$, and take $s_i=\lceil C_0 n^{1/3}2^{-i}/k\rceil$. The growth argument there applies to zero velocities because independent bisectors determine the pin velocity. It uses only the stated property of $A$ and at least $k$ points per rich circle. With $t_i$ sites known at step $i$, either we obtain $\gamma n$ known sites for an absolute $\gamma>0$, or at cost at most $2s_i$ inputs,
$$
                 t_{i+1}\gg n(s_i t_i k/n)^2.
$$
Here $|B|\ge0.99n$ allows the original size $n$ in the estimate up to absolute constants. The case of a saturated minimum in the earlier growth bound is included in the stopping alternative, also at cost at most $2s_i$. Take $C_0$ large enough that $u_i=t_i/t_*$ satisfies $u_{i+1}\ge8\cdot4^{-i}u_i^2$ at continuing steps. Then $u_i\ge4^i 2^{2^i-1}$ by induction, so $O(\log\log(3n))$ steps suffice. Total additional inputs cost $O(n^{1/3}/k+\log\log(3n))=O(H/k)$. Taking $c_1<\gamma/4$ gives zero velocity at every site in $B$ by the final three-target argument of §3. Restriction to the inputs is therefore injective on velocity fields, proving (1) also in this case.

The rank argument in §3 gives no rational recovery instructions or field degree bound. In particular this does not automatically improve the quantitative sign sampling in [Seed sites](seed-pins.md). Also, (2) still permits every configuration with only the four infinitesimal similarities. The unrestricted pinned-distance problem remains open. One question is whether the sampled axes of §5 can be reused for many growth steps, saving the logarithm in (1).

Run `python3 -I check_pin_rank.py` and compare the [recorded output](pin-rank-results.txt). The checks test the rank calculation, linearized reflection rule, second moment and collision deletion on finite examples. They do not prove the estimates for arbitrary sets.
