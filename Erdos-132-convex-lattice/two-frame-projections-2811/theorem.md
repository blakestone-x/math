# Two projections for planar frames and a sharp angular third moment

A direct isometry is an orientation-preserving Euclidean isometry. Consider many such maps, each placing an ordered tuple on the same template. How often does an image of a point under one map coincide with an image under another? We give two estimates. One uses **two different image centers**, whose preimages under a common frame have a prescribed separation. The other retains **three incidences on a common radius** and uses an angular third moment. They apply to the same family, so the smaller upper bound may be used.

## 1. Statements

**Angular moment.** Let $A,B$ be nonempty finite subsets of an abelian group with a homomorphism into a totally ordered abelian group (order invariant under translation). Suppose at most $M$ elements of each set lie in any one fiber of this homomorphism, where $M\ge1$ is an integer. Write $r=\min(|A|,|B|)$, $b=\max(|A|,|B|)$ and $\nu_s=\#\{(\alpha,\beta)\in A\times B:\alpha+\beta=s\}$. Then
$$
          \sum_s\nu_s^3\ \le\ r^3 b-\frac{r^2(r^2-M^2)}2 .       \tag{1}
$$
This also holds for differences, by negating one set. Equality for sums is exactly as in [2790, §1][p2790]: both sets are unions of full cosets of a single subgroup of order $M$ in the kernel, the cosets within each set having distinct images. If $r>M$, the two lists of cosets must, in addition, be arithmetic progressions of cosets with a common step of positive image. Thus the bound is sharp at matching divisibilities whenever the group admits these examples, not necessarily for every $r,b,M$. The trivial $r^3b$ is better when $M>r$.

**Frame bounds.** Let $U$ be a planar set of $u\ge2$ points. Assume that for every nonzero vector $v$ at most $K$ elements $X$ of $U$ satisfy $X+v\in U$. Use the following bounds on every circle of positive radius:
* at most $H$ points of $U$;
* at most $M$ points of $U$ in any one rational angular class (two angles are equivalent if their difference is a rational multiple of a full turn).

Take $1\le M\le H$ with $M$ an integer. For example the actual maxima satisfy these requirements. Let $g_1,\ldots,g_t$ be distinct direct isometries, $t\ge1$, such that **two distinct fixed points of the template belong to every $g_i U$**. Suppose at most $d$ maps have any one rotation angle. Define
$$
  \eta=\frac{1}{ut^2}\sum_{i,k}|g_iU\cap g_kU|,\quad
  s=\sqrt t,\quad G(z)=\frac z2+\sqrt{\frac{z^2}4+\frac{Kt^2}u}.
$$
All counts are ordered, and self-pairs are included. Of course $\eta\le1$.

For the two-center bound put
$$
 \begin{aligned}
 a&=(H-s)_+,&
 \gamma&=\begin{cases}(G(H)-G(s))/a,&a>0,\\0,&a=0,\end{cases}\\
 I&=\frac{st}2+\sqrt{\frac{s^2t^2}4+2st^3},&
 \Lambda&=\min\left(s,\ \frac{as}{2t}
      +\sqrt{\left(\frac{as}{2t}\right)^2+\frac It}\right).
 \end{aligned}
$$
Then
$$
 \eta^2\ \le\ \frac{d+G(s)}t+
            \gamma\left(\frac{\Lambda}t+\frac{Ha}{t^2}\right).   \tag{2}
$$
For the common-radius bound put $\Psi=(H^2+M^2)/2$. Then
$$
 \eta^2\ \le\ \frac{d+G(s)+s}t+\frac1u+
          \frac1{t^2}\left(\frac\Psi2+
                     \sqrt{\frac{\Psi^2}4+4ut^2}\right).          \tag{3}
$$

For example, if $U$ consists of the endpoints of the two largest distances, [2786][p2786] gives $K=12$. In one direct congruence class of distinct ordered anchor tuples with distinct entries in $U$ and at least two entries, take the motions to a fixed ordered representative. The template condition holds, and $d=K$ is admissible: a fixed frame angle prescribes the nonzero vector from the first physical entry to the second, and the angle and first entry determine the frame. The bounds refine the frame calculation in [2791, §1][p2791]. They give no unconditional size threshold or full resolution of Erdős–Pach #132.

## 2. Proof of the angular moment

Exchange the sets if necessary so the row set has size $r$. In the notation of [2790, §2, (3)–(4)][p2790], for $1\le j<r$,
$$
  \sum_s\min(j,\nu_s)\ge j(r+b-j)-d_j.
$$
The deficit bound is zero between row fibers. Inside a fiber of size $m$ preceded by $e$ rows, at $j=e+k$, $1\le k<m$, one may take $d_j\le M k(m-k)/m$. These are precisely the two-cut estimates there; they require only the ordered images, not an order on the original group.

For integers $0\le v\le r$ the finite-difference identity
$$
 v^3=(3r^2-3r+1)v-6\sum_{j=1}^{r-1} j\min(j,v)
$$
gives, using $\sum_s\nu_s=rb$,
$$
 \sum_s\nu_s^3
 \le r^3 b-\frac{r^4-r^2}2+6\sum_{j=1}^{r-1}j d_j.
$$
For a row fiber $(e,m)$ the contribution to the last term is at most
$$
 \frac{6M}{m}\sum_{k=1}^{m-1}(e+k)k(m-k)
 =M(m^2-1)(e+m/2)
 \le (M^2-1)m(e+m/2).
$$
Here $m(M^2-1)-M(m^2-1)=(M-m)(Mm+1)$, and $\sum m(e+m/2)=r^2/2$ by telescoping. This proves (1).

If equality holds, every row fiber has $m=M$, and every internal truncation estimate is tight because its coefficient $6j$ is positive. Thus the corresponding uniform second-moment bound is also tight, by the same truncations with coefficients $2$ and all row fibers full; this includes $r=1$, which forces $M=1$. Conversely equality in that second-moment bound makes all row fibers full and all the same truncations tight, so gives equality in (1). This proves the stated classification by [2790, §§1–3][p2790].

For angles modulo a full turn, quotient by the torsion subgroup (rational turns). The result is torsion-free and admits an invariant total order, for instance by embedding into its rational vector space and ordering a basis lexicographically on finite supports. Thus (1) applies with the rational angular cap. For angular sets of sizes $p,b'\le H$ with this cap, let $\nu$ denote their difference counts. We will use
$$
      \sum\nu^3 \le p b'\min\{\Psi,(b')^2\}.                        \tag{4}
$$
Indeed, writing $r=\min(p,b')$, $b=\max(p,b')$, the trivial bound divided by $p b'$ is $r^2$. If $r\ge M$ then (1) bounds the same ratio by $r^2-r(r^2-M^2)/(2b)$. This is largest at $b=H$ and then $r=H$ since $2r-(3r^2-M^2)/(2H)>0$. If $r<M$ the trivial bound is at most $M^2$. Empty sets give zero.

## 3. Shared setup for the frame bounds

For $X\in U$ and a frame $k$, let $N_{Xk}$ count frames $i$ such that $g_k^{-1}g_i X\in U$. Then $\sum_{X,k}N_{Xk}=ut^2\eta$. Cauchy–Schwarz gives
$$
        ut^3\eta^2\le\sum_{X,k}N_{Xk}^2.                         \tag{5}
$$
The right side counts $i,j,k,X$ with **both** outputs in $U$. Pairs $i,j$ of the same angle cost at most $udt^2$. Otherwise $g_i g_j^{-1}$ is a nonidentity rotation, say of angle $\theta$ about $w$. Sum over just the finitely many such $w$.

At fixed $w$ group frames by $y=g_k^{-1}w$. Let $r_{wy}$ denote the fiber size and $F_w$ the largest of these sizes. Often write $r_y$ with $w$ fixed. Distinct frames in one fiber have distinct rotation angles. Inverse images of a template point other than $w$ give $r_y$ distinct points of $U$ on one positive-radius circle centered at $y$. Their angles differ from the negatives of the frame angles by a constant. Consequently $r_y\le H$, and each rational class of the frame angles has at most $M$ members.

Set
$$
 E_w=\sum_y r_y(r_y-1),\qquad D_w=\sum_y (r_y-s)_+ .
$$
Then $\sum_w E_w\le t^2$, since $E_w$ counts exactly the ordered distinct frame pairs with relative center $w$. Also
$$
                         \sum_w D_w\le t.                         \tag{6}
$$
Indeed two fibers indexed by distinct $(w,y)$ share at most one frame: two point images fix a direct isometry, and two different images at the same point or vice versa are impossible. If the $\ell$ fibers of size greater than $s$ have total size $J$, Cauchy–Schwarz on their incidence counts per frame gives $J^2/t\le J+\ell^2$. Thus $J\le t+\ell\sqrt t$, proving (6).

Here is a bound for any fixed pair $i,j$ at this center, with nonzero relative angle $\theta$. Give each frame $k$ a weight $\omega_y\in[0,1]$ depending on $y=g_k^{-1}w$. Suppose $r_y\omega_y\le z$ for all $y$. The total weighted count of $k,X$ in (5) for this pair is at most $uG(z)$. To see this, take as input $P=g_k^{-1}g_j X\in U$. The other output is
$$
         R_\theta P+(I_2-R_\theta)y ,
$$
where $R_\theta$ is rotation about zero and $I_2$ the identity. For fixed $k$, $P$ determines $X$; we may drop the condition $X\in U$. Thus we bound by $W=\sum_y r_y\omega_y |T_y|$, where $T_y$ consists of inputs in $U$ giving an output in $U$. For $y\ne y'$ the two outputs have a prescribed nonzero difference, since $I_2-R_\theta$ is invertible. Either determines the input, so $|T_y\cap T_{y'}|\le K$. Cauchy–Schwarz on weighted input counts gives $W^2/u\le zW+Kt^2$, hence the bound. No limit on repetitions of the **relative** angle was used.

## 4. Two-center projection: proof of (2)

Use the preceding bound with every weight one and $z=F_w$. Put $J_w=(F_w-s)_+$ and $h_{wy}=\min(s,r_{wy})$. By monotonicity and convexity of $G$,
$$
     G(F_w)\le G(s)+\gamma J_w,\qquad
     E_w\le\sum_y r_{wy} h_{wy}+H D_w.
$$
Since $0\le J_w\le a$ and $J_w\le D_w$, the only new term in $\sum_w J_w E_w$ besides at most $Ha t$ is
$$
 L=\sum_w J_w\sum_y r_{wy}h_{wy}
  =\sum_k L_k,\qquad L_k=\sum_w J_w h_{w,g_k^{-1}w}.
$$
Certainly $L\le s t^2$. To improve it, fix $w\ne w'$. A common choice of $k$ prescribes $y=g_k^{-1}w,\ y'=g_k^{-1}w'$ with $|y-y'|=|w-w'|=\rho>0$; each such pair of preimages gives at most one frame. Thus
$$
 \sum_k h_{w,g_k^{-1}w}\,h_{w',g_k^{-1}w'}
 \le \sum_{|y-y'|=\rho} h_{wy}h_{w'y'}=I'.
$$
The two sets of centers need not be disjoint. Each side has weights at most $s$ and total weight at most $t$. Cauchy–Schwarz over $y$, with weights $h_{wy}$, gives
$$
 (I')^2/t\le\sum_y h_{wy}
             \left(\sum_{y':|y-y'|=\rho}h_{w'y'}\right)^2
          \le s I'+2s t^2 .
$$
The off-diagonal term uses at most two possible $y$ for a pair of different $y'$ centers, each with weight at most $s$. So $I'\le I$.

Finally
$$
 L^2/t\le\sum_k L_k^2\le as L+t^2 I.
$$
The diagonal uses $J_w h_{wy}\le as$, the other terms the two-center bound and $\sum J_w\le t$. Solving this quadratic and using the trivial estimate gives $L\le t^2\Lambda$. Combining with (5),
$$
 \eta^2\le\frac dt+\frac1{t^3}\sum_w E_w G(F_w)
       \le\frac{d+G(s)}t+\frac{\gamma}{t^3}(L+Ha t),
$$
which gives (2). In particular the proof of (2) uses no angular torsion cap.

## 5. Common-radius projection: proof of (3)

For a fixed $w$ label nonempty fibers by $A,B,\ldots$, using $y_A$ for the physical preimage center and $r_A$ for the fiber size. A pair $i,j$ of relative center $w$ lies in the same $A$; let $k$ lie in $B$. The two fibers are allowed to coincide. Write
$$
        p_A=(r_A-s)_+/r_A,\qquad \sum_A p_A r_A=D_w.
$$
Split each contribution of different-angle $i,j$ in (5) with weights
$$
             (1-p_B),\qquad p_B(1-p_A),\qquad p_B p_A.
$$
These add to one. The first part costs at most $ut^2G(s)$ in total by §3, since $r_B(1-p_B)\le s$. For the second part, $\sum_A(1-p_A)r_A(r_A-1)\le st$, so its total is at most $u\sum_w stD_w\le us t^2$.

For the last part the input $X=y_A$ can occur at most once per $i,j,k$ (the center $w$ is fixed by $i,j$), costing at most $t^3$ overall. For any other input there is a common positive radius $\rho=|X-y_A|$; both outputs are at this radius about $y_B$.

Let $\Theta_A$ be the set of frame angles in $A$, and $P_A(\rho)$ the angles of $U$ on the radius-$\rho$ circle about $y_A$, of size $b_A(\rho)$. At this fixed radius let $\nu_{AB}(\xi)$ count representations of $\xi$ in $P_A(\rho)-\Theta_B$. A choice of $X$ in that shell about $y_A$ and frame $k$ in $B$ determines $\xi=\arg(X-y_A)-\theta_k$. For any frame $i$ in $A$, the angle of the output about $y_B$ is $\xi+\theta_i$. Therefore the positive-radius count for these fibers, before the weight, is bounded by
$$
                  \sum_\xi \nu_{AB}(\xi)\,\nu_{BA}(\xi)^2.          \tag{7}
$$
It is exactly this sum if the restriction $i\ne j$ is dropped within the fiber. This is an overcount at a fixed $w$, not an assertion that a same-angle pair has a unique rotation center. Only the finitely many occupied radii are needed.

We claim that at each $w$ the weighted sum of (7) over the fibers and radii is at most
$$
  \sum_{A} p_A r_A \sum_{B,\rho} b_B(\rho)\,p_B
                 \min\{\Psi,\sqrt2\, r_B b_B(\rho)\}.              \tag{8}
$$

* If $\min(r_A,r_B)\le\Psi/H$, then $r_A r_B\le\Psi$. In (7) use $\nu_{AB}\le r_B$, $\nu_{BA}\le\min(r_A,b_B)$ and $\sum\nu_{BA}=r_A b_B$. This gives at most $r_A b_B \min\{\Psi,r_B b_B\}$.
* Otherwise the ordered pairs $(A,B)$ in this range are closed under reversal and the weight $p_Ap_B$ is symmetric. Use $ab^2+ba^2\le a^3+b^3$ for nonnegative numbers, including the diagonal case. Thus in the **sum** we can replace (7) by $\sum_\xi\nu_{BA}(\xi)^3$. By (4) this costs at most $r_A b_B\min(\Psi,b_B^2)$. Also $\min(\Psi,b_B^2)\le\sqrt\Psi\, b_B$ and $\sqrt\Psi\le \sqrt2\,r_B$ since $r_B>\Psi/H$ and $\Psi\ge H^2/2$.

This proves (8). To bound its inner sum, give each positive-radius circle indexed by $B,\rho$ the weight
$$
                 c_{B,\rho}=p_B\min\{\Psi,\sqrt2\,r_B b_B(\rho)\}.
$$
These are **distinct circles** because different fibers at the same $w$ have different physical centers, and repeated radii at one center are listed just once. The weights are at most $\Psi$, and their sum is at most $\sqrt2\,uD_w$ since $\sum_\rho b_B(\rho)\le u$. Put $R=\sum b_B(\rho)c_{B,\rho}$. Cauchy–Schwarz on the loads of the $u$ sites gives
$$
          R^2/u\le\Psi R+4u^2D_w^2,
$$
using at most two intersections per distinct circle pair. Consequently
$$
          R/u\le \Psi/2+\sqrt{\Psi^2/4+4uD_w^2}.
$$
Now (8) is $D_w R$. Use $D_w\le t$ in the radical and $\sum_w D_w\le t$ outside. After division by $ut^3$ and addition of the same-angle, first, second and center costs in (5), we obtain (3). Neither the physical pin populations and anchor populations nor their angle sets were assumed disjoint. $\square$

## Reproduction and scope

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The exact diagnostics test the angular third-moment identity and examples in products of the integers with finite cyclic groups, and the positive-radius formula, ordered-pair symmetrization and two-center counts on finite planar frame arrangements. They supplement the analytic proof, not a formal verification or a search over all configurations. No priority assertion is made.

[p2786]: https://github.com/blakestone-x/math/blob/8ade9cda80bb7bd18a7810a860e503650d94e6cd/Erdos-132-convex-lattice/top-rank-translation-multiplicity-2786/theorem.md
[p2790]: https://github.com/blakestone-x/math/blob/26b762606e5462cfc5bf2e42218831f236ac7585/Erdos-132-convex-lattice/ordered-fiber-angular-energy-2790/theorem.md
[p2791]: https://github.com/blakestone-x/math/blob/ee71ccd6b4c62df0a682991334749e8a3a0f8198/Erdos-132-convex-lattice/twin-bisectors-supported-seed-2791/theorem.md
