# Two orientations for three bridges

**Research draft for review · 27 December 2026.** This note extends the proposed radial exponent in [comparisons between pieces](cross-arms.md) from $3$ to $55/18$. The new idea is to optimize a two-arm moment for one arm and a separate weighted moment for the other two. A positive semidefinite map transports the first estimate through the central component even if the three attachment vertices differ.

## 1. Statement and dependencies

Let $P$ have $n$ distinct points in the real Euclidean plane and $L=\log(2n)$. Fix a connected simple graph $G$ on $v$ vertices with three bridges. Let $\mathcal D_G(P)$ be its labeled edge-length records on injective drawings. On a fixed positive fraction $S\subseteq P$, allow the symmetric deletion of $O(n^2/L^\gamma)$ ordered pairs for fixed $\gamma>0$. Let $a_r(x)$ count the remaining outgoing arms in $S$ at positive radius $r$. Suppose for some fixed $\epsilon>0$ that
$$
                  \sum_{x\in S,r>0} a_r(x)^2
                        \ll n^2 L^{55/18-\epsilon}.                       \tag{1}
$$
Subject to the indicated inputs, a sequence with
$$
                  |\mathcal D_G(P)|=o(n^{v-1}/L^{3/2})                     \tag{2}
$$
must have a fixed positive fraction of $S$ of polylogarithmic doubling. If $S$ satisfies either arithmetic hypothesis of [piecewise pins §6](block-pins.md), we propose
$$
                         |\mathcal D_G(P)|\gg n^{v-1}/L^{3/2}.             \tag{3}
$$
The two arithmetic cases there are bounded-degree algebraic integer coordinates of polynomial height up to similarity, or the indicated number of translates of an arbitrary fixed-rank progression with polynomial coefficient bounds.

We assume the restricted intersection estimate in [comparisons between pieces §§2–5](cross-arms.md), the isometry and graph arguments of [rich motions](pin-couplings/rich-motions.md) and the short-list and auxiliary path results of [all bridge trees](hinge-transfer/star/all-trees.md), with their curve, incidence and dense rooted drawing inputs. These and the final pinned implication include specified estimates of [Price v1](https://hexagonmath.org/pdf/2612.03581v1) and the proposed polylogarithmic pin estimate of [Zou v1](https://www.proofforum.org/abs/PF:2026.000053). The arithmetic step uses [finite degree](hinge-transfer/star/finite-degree.md) or [arbitrary translates §6](hinge-transfer/star/translated.md). These drafts and external preprints have not been independently certified. There is no unrestricted radial bound asserted here.

## 2. Two moment estimates

Let $W$ be a set of $w\asymp n$ points and $U\subset W^2$ a nonempty symmetric family of nonloop arms. Write $m_r$ for its ordered length multiplicities, $a^U_r(x)$ for its outgoing counts,
$$
 q=w^{-3}\sum_r m_r^2,\qquad R=w^{-1}\max_x\sum_r a^U_r(x)^2.
$$
In this section assume $q\le O(L)$ and $R\le O(L^4)$. A fractional orientation $u$ assigns each arm weight $0\le u_{xy}\le2$ with $u_{xy}+u_{yx}=2$ and vanishes off $U$. In particular the $m_r$ are unchanged. Set
$$
 d^u_r(x)=\sum_{y:|x-y|=r}u_{xy},\qquad
 D_u(x,x')=w^{-1}\sum_r d^u_r(x)d^u_r(x'),\qquad
 (A_u)_{(x,x'),(y,y')}=w^{-1}u_{xy}u_{x'y'}{\bf1}_{|x-y|=|x'-y'|}.
$$
Use uniform expectation and inner product on $W^2$. Then $\mathbb E D_u=q$, $0\le D_u\le 4R$, and $A_u$ has row and column sums at most $4R$.

Choose $v_0$ minimizing $H=\mathbb E D_{v_0}^2$. Given any entrywise nonnegative positive semidefinite matrix $Z$ on $W$ with
$$
             \max Z\ll R,\qquad \mathbb E Z^2\ll H,                      \tag{4}
$$
choose $u$ minimizing $F=\mathbb E D_u^2 Z$. Powers and products inside expectations are entrywise. Minima exist by compactness. In §4 we construct $Z$ before choosing $u$.

For the first minimum let $K=D_{v_0}$ and use $A=A_{v_0}$. For the second let $K=D_u Z$ entrywise and $A=A_u$. Both kernels are nonnegative Gram matrices, the second by the tensor product of Gram vectors. In each case writing $J_0$ for the minimized quantity gives
$$
                    J_0^2/q\le\langle K,A K\rangle .                    \tag{5}
$$
Indeed for a nonempty length use its normalized outgoing law $p=d_r/m_r$ under the relevant orientation. Moving weight from $xy$ to $yx$ has derivative $4m_r((Kp)(y)-(Kp)(x))/w^3$, with counting measure for matrix multiplication. Thus $g=Kp$ satisfies $g(y)\ge g(x)$ on every positive arm. For independent arms $xy,x'y'$ sampled with probability proportional to orientation weight at this length, let $V_x$ be Gram vectors of $K$, $\mu=\mathbb E V_x$, $\rho=\|\mu\|^2$. Testing $\mathbb E[V_x\otimes V_y]$ against $\mu\otimes\mu$ gives
$$
 \mathbb E K(x,x')K(y,y')\ge (\mathbb E g(x)g(y))^2/\rho^2\ge\rho^2
$$
when $\rho>0$, and the final bound also holds at zero. Sum with coefficients $m_r^2/w^3$ and use Cauchy–Schwarz, since $J_0$ is the corresponding weighted sum of $\rho$.

### Rank estimates

Order $K$ decreasingly on $W^2$. For dyadic first ranks $j$ use blocks $[j,2j)$ cut off at $w^2$, $\alpha_j=j/w^2$ and $b_j=K^*(j)$. Write
$$
            S_p(K)=\sum_j\alpha_j^{1/p} b_j,\qquad T=1+\log(2L).
$$
For $p=2,4/3$ we have
$$
       S_p(K)\ll T^{1-1/p}(\mathbb E K^p)^{1/p}+L^{-20},\qquad
       S_1(K)\le 3\mathbb E K .                                        \tag{6}
$$
Indeed $\sum_j\alpha_j b_j^p\le3\mathbb E K^p$ by charging each maximum after the first to the preceding block. For $\alpha_j\ge L^{-100}$ there are $O(T)$ terms, so apply Hölder. Below that threshold sum geometrically using $\max K\ll L^8$.

On two such blocks, the ordinary line intersection bound of [orientation §3](hinge-transfer/star/orientation.md) gives, after summation,
$$
            \langle K,A K\rangle\ll L S_{4/3}(K)^2+S_2(K)^2 .
$$
Apply this to the first minimum. Since $\mathbb E D_{v_0}^{4/3}\le q^{2/3}H^{1/3}$, (5)–(6) imply, for $H\ge1$,
$$
       H^2/q\ll T\big(Lq\sqrt H+H\big)+1,\qquad
       H\ll T^2 L^{2/3}(1+q)^{4/3}.                                  \tag{7}
$$
The last bound covers $H<1$ as well.

For the second minimum the key estimates are
$$
 \begin{aligned}
     \mathbb E K &\ll (F H q)^{1/3},\\
     \mathbb E K^{4/3} &\ll F^{2/3}H^{1/3},\\
     \mathbb E K^2 &\ll R F .
 \end{aligned}                                                        \tag{8}
$$
Use Hölder on $K^3=(D_u^2 Z) Z^2 D_u$ and on $K^{4/3}=(D_u^2 Z)^{2/3}(Z^2)^{1/3}$, then $Z^2\le(\max Z)Z$ for the last inequality. No bound on the second moment of the second orientation is needed.

## 3. Motion thresholds and the weighted comparison form

Assume every nonzero polynomial of degree at most two vanishes on $O(n^{7/9})$ points of $W$. Fix $B=n/L^2$. Use one of two cases.

1. At most $n/L^{20}$ nonidentity motions of either orientation have more than $B$ matches on $W$.
2. The set $W$ is partitioned into $O(L^2)$ pieces of size $\gg n/L^2$ and doubling at most $L^{C_0}$. Every arm of $U$ joins pieces $X,Y$ with $|X-Y|>nL^{C_1}$ for a sufficiently large fixed $C_1$ depending on the partition bounds.

In both cases we claim
$$
 \frac{F^2}{q}\ll
     T\left(LF\sqrt H+ \frac{RF}{L^2}
          +\sqrt{RF}\,(FHq)^{1/3}\right)+1 .                           \tag{9}
$$

Here are the parameter details for the second case, using the shared translations argument of [comparisons between pieces §6](cross-arms.md). Put $\eta=n/L^{50}$. If $X,Y$ each supply at least $\eta$ matches of an isometry, then some target pieces $X',Y'$ receive at least $n/L^{53}$ each from the corresponding sources. For a fixed tuple, if $n/L^{30}$ or more such motions exist, [rich motions §§1–3](pin-couplings/rich-motions.md) give $n/L^{O(1)}$ of them with common linear part. The circle case is excluded by the degree-two bound. The same difference inequality through the common shifts as in the cited argument gives $|X-Y|\le n L^{C_1}$. The $O(L^8)$ tuples for which the latter inequality fails thus account for at most $n/L^{20}$ exceptional motions in total, for large $n$.

Remove index pairs $(x,x')$ on the graphs of these exceptional motions, or of the exceptional motions of case 1. The cost of form entries incident to them is $O(R^5/L^{20})$ by the row and column caps and $\max K\ll R^2$. Remove the identity similarly at cost $O(R^5/n)$. In case 2 any other motion with more than $B$ matches accounts for $O(n L^2\eta)$ ordered comparisons, since at least one first coordinate must be in a piece supplying fewer than $\eta$ matches. There are $O(n^3/B^2)$ such motions, including indirect ones by also using a reflected copy. This costs at most
$$
     O\left(n^{-3}R^4(n^3/B^2)nL^2\eta\right)=O(R^4/L^{44}).
$$
All these costs are $O(1)$ for $R\ll L^4$.

All remaining pairs of intersecting Elekes–Sharir lines satisfy the two restrictions of [comparisons between pieces §2](cross-arms.md). The degree-two estimate supplies the regulus bound there. Applying its estimate (3) to rank blocks and arguing as in §6 there now gives
$$
  \langle K,A_uK\rangle\ll L S_{4/3}(K)^2
        +(B/w)S_2(K)^2+S_2(K) S_1(K)+1 .
$$
Indeed the part from the square root of the larger block size gives the last product after division by $w^3$. Using (5), (6) and (8) proves (9). The $L^{-20}$ errors are harmless by the polynomial caps.

### Exponents

Reduce $\epsilon$ in (1) to at most one and take $0<\xi<\min(1/100,\epsilon/100)$. Assume
$$
                q\ll L^\xi,\qquad R\ll L^{55/18-\epsilon/2}.
$$
Taking the largest term in (9) gives
$$
         F\ll T\left(L q\sqrt H +qR/L^2
                 +R^{3/7}H^{2/7} q^{8/7}\right)+\sqrt q.
$$
The third term comes from $F^{7/6}\ll T R^{1/2}H^{1/3} q^{4/3}$. With (7), the three log exponents apart from fixed powers of $T$ are bounded by
$$
 \frac43+\frac53\xi,\qquad
 \frac{19}{18}-\frac{\epsilon}2+\xi,\qquad
 \frac32-\frac{3\epsilon}{14}+\frac{32}{21}\xi .
$$
Each is strictly less than $3/2$. The limiting calculation is
$$
                  \frac37\frac{55}{18}+\frac27\frac23=\frac32 .
$$
In particular $F\ll L^{3/2-c}$ for some fixed $c>0$.

## 4. Transporting the hinge estimate through the central component

Let $C$ be a fixed connected bridgeless graph of order $h$, allowing a single vertex. Attach three labeled leaves at vertices $a_1,a_2,a_3$ of $C$ that may coincide. Write $J$ for the resulting graph. Suppose its record count on $W$ is $o(n^{h+2}/L^{3/2})$ and the moment hypotheses of §3 hold.

Choose a family $\mathcal C$ of $\gg w^h$ injective drawings of $C$ on $W$ such that for every record and every specified image of any one of the three attachments, the number of drawings with that record and image is $O_C(1)$. This is the dense rooted drawing input, intersecting three families of sufficiently large fixed density as in [rich motions §7](pin-couplings/rich-motions.md). For $h=1$ take all placements. The choice is made before the orientations.

For each core record $\sigma$ and $i=1,2$, form a matrix
$$
 B_{\sigma,i}(x,y)=\#\{f\in\mathcal C:
       \mathcal D(f)=\sigma,\ f(a_i)=x,\ f(a_3)=y\}.
$$
On matrices indexed by $W$ define
$$
 \mathcal P(M)=\frac1{2w^{h-1}}
          \sum_{\sigma,\ i=1,2} B_{\sigma,i} M B_{\sigma,i}^{\,t}.
$$
This preserves entrywise nonnegativity and positive semidefiniteness separately. Viewed as an operator from functions on $W^2$ to functions there, it has bounded row and column sums. Indeed for fixed $(x,x')$ of type $i$ there are at most $w^{h-1}$ first drawings with that first image, and $O_C(1)$ choices for the second drawing with the same record and prescribed second image. Fixing the pair at $a_3$ gives the column bound. This reasoning includes repeated attachments and singleton cores. By Cauchy–Schwarz on each row and the column bound, the operator is bounded on uniform $L^2$. Now take
$$
                              Z=\mathcal P(D_{v_0}).
$$
This is a nonnegative Gram matrix satisfying (4). It depends on the first orientation but is fixed throughout the second optimization.

Give the first two leaf arms the weights $u$ and the third arm the weights $v_0$. For each full record sum the products of the three weights over all its injective drawings extending $\mathcal C$. The sum of squares of these record masses is at most
$$
            w^{h+4} F .                                                \tag{10}
$$
To see this, sum over ordered pairs $f,f'$ of core drawings with common record and let $p_i=(f(a_i),f'(a_i))$. Allowing all coincidences in the leaf choices for an upper bound gives a cost
$$
   w^3 D_u(p_1)D_u(p_2)D_{v_0}(p_3)
       \le \frac{w^3}2\big(D_u(p_1)^2+D_u(p_2)^2\big)D_{v_0}(p_3).
$$
Summing the right side gives exactly (10) by the definition of $\mathcal P$ and uniform expectation. Thus no unrestricted third moment of either orientation occurs.

Suppose that for every fixed $\tau>0$ both orientations have outgoing weight at least $w/L^\tau$ on all but $o(w)$ rows. A core drawing having an exceptional attachment costs at most $o(w^h)$ choices in total by counting freely at its other vertices. Hence $\gg w^h$ drawings in $\mathcal C$ use good rows at all three attachments. Each supplies total weight $\gg w^3/L^{3\tau}$ of injective leaf extensions, since the exclusion of the bounded number of already used images removes $O_C(1)$ weight per row. Cauchy–Schwarz with (10) yields
$$
             |\mathcal D_J(W)|\gg w^{h+2}L^{-6\tau}/F .
$$
The positive total mass implies $F>0$. Choosing $\tau<c/6$ contradicts the assumed count by §3.

## 5. Obtaining simultaneous row bounds and a large set with small doubling

Assume (1) and (2). If the bridges are in series, the graph itself supplies the auxiliary path contradiction in [all bridge trees](hinge-transfer/star/all-trees.md). Otherwise take $C$ to be the entire central component. As in [rich motions §7](pin-couplings/rich-motions.md) choose $V\subseteq S$ of size comparable with $n$ good for all outer roots. It satisfies
$$
                      |\mathcal D_J(V)|=o(n^{h+2}/L^{3/2}).
$$
Remove $o(n)$ pins seeing at least $n/L^{3/4}$ distances into $V$ by the two-bridge projection there. The same curve deletion leaves at most $O(n^{7/9})$ points on every zero set of a nonzero polynomial of degree at most two. By Markov remove $O(n/L^{\epsilon/2})$ further pins so the squared radial sum on every remaining row is at most $O(nL^{55/18-\epsilon/2})$. Denote the remaining positive fraction by $W_0$.

**Row observation.** On any positive fraction $W$ of $W_0$, suppose that, apart from $O(n^2/L^\beta)$ missing arms for some fixed $\beta>0$, every ordered nonloop arm is either in a symmetric family $U$ or has its length on a list of size $O(n/L^\beta)$. For any orientation of $U$ and any fixed $\tau>0$, all but $o(w)$ points have outgoing weight at least $w/L^\tau$. Indeed if a set $Y$ of low rows has size comparable with $n$ along a subsequence, the ordered count of $U$ inside $Y$ is the total orientation weight there, by reversal. It is at most $w^2/L^\tau$. Thus the given list covers all but $O(n^2/L^{\min(\beta,\tau)})$ ordered pairs in $Y$. The short-list result in [all bridge trees](hinge-transfer/star/all-trees.md) contradicts (2). This also precludes $U=\varnothing$. The argument applies to each of the two chosen orientations and hence to both together.

**First packing.** On any positive fraction $W$ of $W_0$ remove the initial missing arms, and take in $U$ the remaining lengths with ordered multiplicity at most $nL^\xi$ there. The other lengths form a list of size at most $n/L^\xi$. The hypotheses on $q,R$ hold since $\sum_r m_r\le w^2$. If the first motion case of §3 holds, the row observation and §4 contradict the count on $V$. Thus there must be more than $n/L^{20}$ motions matching more than $n/L^2$ points on every positive fraction along the sequence. By [rich motions §§1–3](pin-couplings/rich-motions.md) each such fraction contains a piece of size at least $n/(8L^2)$ and doubling $L^{O(1)}$. The circle alternative is impossible. The estimate on the piece size uses the original match threshold in the last four-edge-path argument of that note. The doubling exponent can be chosen uniformly by using $n$ as ambient upper bound and $1/L^2$ as a lower bound for the relative match density. Consequently a maximal disjoint collection of these pieces leaves $o(n)$ points of $W_0$, as in [rich motions §4](pin-couplings/rich-motions.md). This packing uses the new thresholds $n/L^{20}$ and $n/L^2$ throughout.

**Merging.** Let $W$ be any union of packed pieces comprising at least half the packed points. Use the second case of §3 with a single sufficiently large $C_1$ for all these unions. Call two pieces neighbors if $|X-Y|\le nL^{C_1}$. If no piece has neighbors of total size at least $n/L^{1/8}$ in $W$, remove all arms between neighboring pieces in addition to the initial deletions. These additional removals cost $O(n^2/L^{1/8})$. Form $U$ again with the low multiplicity rule after the removals. The row observation still applies and the second motion case gives the same contradiction through §4.

Thus some piece $X$ in $W$ has neighbors of total size at least $n/L^{1/8}$. Their union has doubling bounded by a fixed power of $L$, by $|Y-Z|\le |Y-X|\,|X-Z|/|X|$ for each pair of neighbors and summation over $O(L^4)$ ordered pairs of pieces. Take a maximal disjoint collection of unions of original pieces of size at least $n/L^{1/8}$ with this doubling bound. The preceding argument precludes a remainder of at least half the packed points along any subsequence. Hence a fixed positive fraction is partitioned into at most $L^{1/8}$ such unions. By [piecewise pins §§1–5](block-pins.md) this gives a fixed positive fraction of polylogarithmic doubling, since its other alternative would give a pin sum $\gg n^2/L^{1/8}$ whereas every retained pin sees fewer than $n/L^{3/4}$ lengths into $V$.

Under the stated arithmetic hypotheses [piecewise pins §6](block-pins.md) on the resulting single fraction gives a pin sum $\gg n^2/(\sqrt L(1+\log L)^C)$, also impossible. This proves the proposed implication (3). In the absence of those hypotheses the large set of polylogarithmic doubling remains a possible obstruction.

## 6. Finite checks

Run [check_mixed_arms.py](check_mixed_arms.py) with Python 3.10 or later and assertions enabled. The [results](mixed-arms-results.txt) include a regular hexagon with stationary uniform weights and a seven-point set using two different fractional orientations. The checks verify the two derivatives, the comparison inequality in stationary examples, the matrix map, the pair count with repeated and distinct attachments, reversal on every subset, and the numerical exponents. They do not certify the asymptotic bounds or the preprints.
