# Pressure and corner-charge bounds for every ten-square minimum (2700)

Partition the open unit square into ten labeled sets of area \(a=1/10\), minimizing internal interface length \(L\) among all labeled BV partitions. Count each internal interface once and no wall length. A **chamber** is a geometric connected component of the regular open representative, not a label. The **internal graph** includes the wall-tip endpoints of its interface edges but not wall segments. Let \(N,W,m,e,c\) denote, respectively, the numbers of interior triples, wall tips, geometric chambers, internal edges, and connected internal graph components.

**Theorem.** Every such minimizer satisfies
\[
           6\le N\le12,\qquad W\le20,\qquad m\le16,\qquad e\le27,\qquad c\le6.
\]
It has precisely one internal graph component meeting all four sides. Each other component is attached to two adjacent sides; the number \(x=c-1\) of those components equals the number of chambers that contact two adjacent sides but do not own their corner. Conditional on \(N=6,\ldots,12\), respectively, the upper bounds on \(x\) are \(5,5,4,4,4,3,2\). The label pressure oscillation is less than \(10.68\) (less than \(5.05\) when \(N=12\)). The statement allows fragmented labels and is not an exact optimum, a topology classification, or a claim that a specified Cox candidate is optimal.

Inputs are the regular minimizer/pressure theorem [2673][regular], Jordan chambers and augmented connectedness [2681][holes], no opposite-wall chamber and an exact competitor with \(L<4.23\) from [2543][span], the signed relative label cut floor [2599][cut], the stationary gradient-rectangle identity [2671][gradient], the first unconditional component/count and label-perimeter second-moment result [2687 v2][count], and the exclusion of components meeting only one side [2693][onewall]. No repeated-geometric-adjacency theorem is used.

## 1. Corner groups and their wall chambers

A chamber has at most one positive contact interval on a given side. For suppose it has two separate intervals there. Choose a simple proper crosscut inside the chamber between interior points of those two intervals, with only those endpoints on the side. Such a path exists because the chamber is open and connected, with regular traces; join short inward segments by an interior path and erase loops. There is a wall tip strictly between the selected endpoints (otherwise the whole wall trace there would be in one local chamber). An internal graph component at such a tip cannot cross the chamber's crosscut. The connected component is in the corner side bounded by the crosscut and the wall interval between the two chosen points, a disk meeting only the one side. This contradicts [2693][onewall]. In this argument the crosscut is disjoint from the full internal graph, including its tips; equivalently, the two complementary regions of \(\overline Q\) minus the closed proper crosscut are separate in the relative topology, so there is no way around an endpoint along the wall.

Every chamber contacts at most two adjacent sides by [2543][span]. Each square corner has a unique chamber owning a relative neighborhood of that corner, by regularity. These four chambers are distinct, since otherwise that chamber would have opposite-side contact. An owning chamber contacts precisely the two sides of that corner, with one contact interval on each, connected around the corner. Each further chamber touching two sides has separate positive contact intervals on those adjacent sides; call it a **special chamber**. All other noncorner chambers have at most one wall contact interval.

By [2687 v2][count], there is exactly one component of the internal graph meeting opposite sides, and it meets all four sides. Every other component, by [2681][holes] and [2693][onewall], meets exactly two adjacent sides, with no restriction on the number of tips per side. Call these the **corner components**, each assigned to the common corner of its two sides.

Here is an exterior-path construction for one such component \(G\). The connected embedded graph \(G\cup\partial Q\) has no bridges. Wall arcs lie on the wall cycle. An internal bridge in it would cut off a portion disjoint from the wall, which other disjoint internal components cannot reconnect even in the full augmented graph. But a true interface in the full graph is never a bridge, since its two sides have distinct labels. The maximum degree of \(G\cup\partial Q\) is three. A cut vertex of a bridgeless connected graph needs at least two edges into each component remaining after its deletion and hence has degree at least four. Thus the exterior-path graph is 2-connected and its face boundaries are simple cycles, as in [2693][onewall].

Take the farthest tip of \(G\) from the corner on each of its two sides. A simple path between them in \(G\) is a proper crosscut, since any intervening wall tip in such a path would have degree one. The face of \(G\cup\partial Q\) containing a thin inward collar of the other two sides and the portions of the two contacted sides beyond their farthest tips is separated by this path from the wall arc going through the corner. Those outer wall pieces lie in one face because they form one wall arc with no intervening tips of \(G\). Its simple boundary therefore consists of the wall arc away from that corner and a simple path \(\sigma_G\) in \(G\) between those tips. The remaining side of \(\sigma_G\) is a Jordan disk \(D_G\) containing the corner, with \(\sigma_G\) and the two corner wall segments as its boundary. All of \(G\) is in \(\overline D_G\), or there would be an edge in the outer face. Along the outside of \(\sigma_G\) the adjacent actual chamber \(A_G\) is one and the same: intermediate third arms are inside \(D_G\), and the local exterior sector connects the outside of consecutive edges. Other graph components are disjoint from \(G\) with positive clearance. The two tips extend the trace of \(A_G\) beyond the farthest tips on both walls. Thus \(A_G\) is itself special, not the owning chamber on the inner side of \(\sigma_G\).

The paths \(\sigma_G\) of distinct corner components are disjoint. For two at the same corner, their tip orders on one wall and on the other agree by Jordan separation, since opposite orders would force crossing. Their corner disks are nested, and the exterior chamber along the inner path lies on the corner side of the outer path. The exterior chamber along the outer path lies on its other side, so the two exterior chambers differ. Exterior chambers assigned to different corners could not be the same either, because that chamber would meet at least three sides and hence opposite sides. Therefore \(G\mapsto A_G\) is injective.

For the reverse count, at one corner order the owning chamber and all its special chambers by disjoint interior crosscuts through them joining their two open wall intervals. The order again agrees on both walls, and the owning chamber is first. Between two consecutive crosscuts there is a wall tip on the intervening portion of one side. Its component is trapped in the strip between the two crosscuts, so it meets only the same adjacent sides, and [2693][onewall] forces both. Different strips have disjoint interiors and wall portions between the crosscut endpoints; they yield distinct components. At different corners such components have different pairs of contacted sides. This proves at least one corner component per special chamber, counting all corners. The two count inequalities give
\[
                         x=\#\{\text{special chambers}\}=c-1 .
\]

Let \(q\) count geometric chambers touching no side. Along the wall cycle, every positive trace run between two tips is one chamber; an owning chamber contributes one run through its corner, any special chamber two separated runs, any other wall chamber one, and an interior chamber none. Thus \(W=m-q+x\). The Euler relations \(N+W=2m-2,\ e=N+m-1\) from [2687 v2][count] imply
\[
              m=N+x+2-q,\qquad W=N+2x+2-2q,\qquad e=2N+x+1-q.             \tag{1}
\]
The all-four component has at least four tips, and within any connected degree-three/tip graph the number of tips is at most the number of triples plus two (degree sum and edges at least vertices minus one). Hence \(N\ge2\). Also \(N\le12\), \(0\le x\le9\) by [2687 v2][count], and \(m\ge10\).

## 2. A pressure contrast and the corner virial

Let \(\lambda_i=P(E_i;Q)\) be the internal perimeter of the whole label \(i\), and \(p_i\) its stationary pressure with sign convention \(dL=\sum_i p_i\,d|E_i|\). Write \(\bar p=\sum_i a p_i\). Section 3 of [2687 v2][count] gives \(\min_i\lambda_i> .56,\ \max_i\lambda_i\le1.86,\ \sum_i\lambda_i^2\le8.5704\). The maximum follows from its nine-label prefix floor \(6.60\) and total \(2L<8.46\). Complete the same square in [2671][gradient], now retaining its residual:
\[
   \sum_i a\left(p_i-\bar p-\frac{\lambda_i-2La}{4a}\right)^2
    \ \le\ \frac{10713}{2000}-\frac{\sqrt3}{4}N .
\]
Indeed \(X+Y=L,\ XY\le L^2/4\) in that identity, cancelling the \(-4L^2/16\) term. In particular, for
\[
                     J_N=\sqrt{20\left(\frac{10713}{2000}-\frac{\sqrt3}{4}N\right)}
\]
one has, for any ordered pair of distinct labels,
\[
                    p_i-p_j \le \tfrac52(\lambda_i-\lambda_j)+J_N.         \tag{2}
\]
The factor 20 is \(2/a\), by applying Cauchy to the difference of two pressure residuals. In particular \(\Delta:=\max p_i-\min p_i\le 13/4+J_N\). The exact checker verifies the following strict rational caps \(K_N\) for \(\Delta\), for \(N=2,\ldots,12\):
\[
12.73,\ 12.26,\ 11.77,\ 11.24,\ 10.68,\ 10.07,\ 9.41,\ 8.66,\ 7.79,\ 6.70,\ 5.05.
\]

For a corner component \(G\), let \(b_G=|D_G|\), and let \(L_G^{\rm in}\) be the total original interface length on and inside the Jordan pocket \(D_G\). The outer neighbor \(A_G\) has a single label, say \(j\). A small homothety about the common corner, applied to the entire colored pocket, scales its internal and boundary graph, including any nested graph components. To see it is a valid (not necessarily volume-preserving) smooth variation, fill \(D_G\) with label \(j\); the now filled wall-side neighborhood of \(\overline D_G\) is free of all remaining graph arcs and clear of the other two walls. A cutoff equal to the homothety near \(\overline D_G\) and identity near the unchanged graph and other walls defines a wall-preserving diffeomorphism for scale \(r\) close to one. Along the two moved walls the vector field is tangent because its center is their common corner. Equivalently replace the original pocket by its scaled colored copy in the filled region. The outside label \(j\) is restored on the remaining fill, and local colors and arms outside the isolated collar are unchanged.

The exact label-area change is \((r^2-1)( |E_i\cap D_G|-{\bf1}_{i=j}b_G)\), and the perimeter change is \((r-1)L_G^{\rm in}\). Differentiating at \(r=1\) gives
\[
               L_G^{\rm in}/2
                    =\sum_i (p_i-p_j)|E_i\cap D_G| .                      \tag{3}
\]
This works even if the same label has several pieces on either side, and it is not the assertion that a pocket scaling by itself preserves volumes.

The Jordan boundary of \(D_G\), oriented CCW, has a \(+90^\circ\) turn at each of its two wall tips and the square corner, and a \(-60^\circ\) turn at each intermediate triple along \(\sigma_G\). At the latter, the exterior \(120^\circ\) sector is \(A_G\), leaving the reentrant \(240^\circ\) sector on the pocket side. Smooth arc curvature on this orientation is \(p_{\rm inside}-p_j\). If \(s\) is the number of intermediate triples, the turning theorem gives
\[
                \int_{\sigma_G}\kappa\,ds = \pi/2+s\pi/3 .                \tag{4}
\]
For any one-sided upper bound \(K>0\) on all \(p_i-p_j\), (3) and (4) yield
\[
           b_G\ \ge\ \frac{L_G^{\rm in}}{2K}
                    \ \ge\ \frac{\pi/2+s\pi/3}{2K^2}.
                                                                             \tag{5}
\]
If \(G\) has more than one edge, its exterior path has at least one triple: otherwise it is a single edge with two degree-one tips, already an entire component. Thus the respective floors are \(\pi/(4K^2)\) for all corner components and \(5\pi/(12K^2)\) for nontrivial ones.

For an owning corner chamber by itself, both proper tips and the actual rectangle corner still contribute three \(+90^\circ\) turns, but its \(n\) triple turns are \(+60^\circ\) (it occupies one \(120^\circ\) sector). Its signed curvature integral is \(\pi/2-n\pi/3\), a nonzero odd multiple of \(\pi/6\). Its internal perimeter is consequently greater than \(\pi/(6K_N)\). If \(g\le\pi/(4K_N^2)\), this is at least \(\sqrt{\pi}\sqrt{g/9}\). Double wall reflection and planar isoperimetry also give at least \(\sqrt{\pi}\sqrt v\) when its area is \(v\). We always use the larger of these floors.

## 3. Label bootstrap and nested corner charge

Fix a corner with at least one special chamber. In its ordered lists as in Section 1 take the innermost internal corner component, with pocket \(D_0\). That pocket is on the corner side of the first special chamber's interior crosscut. In fact a tip between the owning and first special crosscuts gives a component trapped there; the innermost one lies at least as far in. The owning chamber lies in \(D_0\), since its interior is connected, contains a relative neighborhood of the corner, and is disjoint from the proper outer path of \(D_0\). Every special chamber at this corner is on the other side of that path: a crosscut through that chamber lies outside \(D_0\), and its connected interior cannot cross the component graph. Thus \(D_0\) is disjoint from these special chambers, and contains the owning chamber's entire area \(v\).

If this innermost graph component is just one direct edge, \(D_0\) is exactly the owning chamber: no other graph component can be inside it (such a component would also be a corner component farther in, by [2693][onewall], and there are no wall-free components). Then \(|D_0|=v\). Otherwise its outer path has an intermediate triple and the stronger cap in (5) applies.

For a special chamber \(F_j\) of area \(u_j\), ordered outward at the same corner, let \(O_j\) be the corner side of an interior crosscut through \(F_j\), and put \(B_j=O_j\setminus F_j,\ U_j=F_j\cup O_j\), modulo null sets. As in the corner account in [2543][span], the relative perimeter of \(F_j\) is the sum of those of \(B_j\) and \(U_j\): the cutting path lies inside \(F_j\), and every actual relative open boundary arc belongs to exactly one of the two new sets. Both sets have wall trace only on the same adjacent pair. Reflect each in both supporting lines; the wall traces cancel and planar area and relative perimeter become four times their original values. The plane isoperimetric inequality therefore gives
\[
 \ell(F_j) \ge \sqrt\pi\left[
       \sqrt{d+\sum_{i<j}u_i}+\sqrt{d+\sum_{i\le j}u_i}\right]             \tag{6}
\]
whenever \(d\le |D_0|\). Indeed \(B_j\) contains \(D_0\) and all strictly earlier special chambers, which are on its corner side by the same crosscut order and connectivity, mutually disjoint and disjoint from \(D_0\). \(|U_j|=|B_j|+u_j\).

If a common floor \(d=b>0\) for the innermost corner areas is known, the **whole label** of every special chamber has
\[
                  \lambda_i \ge H(b):=\sqrt{\pi(a+b)}+\sqrt{\pi b}.       \tag{7}
\]
For an arbitrary such chamber of area \(u\), add to its bound in (6) the perimeter of the other chambers of its label, which is at least the perimeter of their union. These geometric perimeters sum to the label perimeter, since distinct chambers of the same label have no shared boundary arc of positive length. The cut theorem [2599][cut] gives \(\sqrt{\pi(a-u)}\) for that union (also zero if empty), since its area lies in \([0,a]\). Hence the sum is at least \(\sqrt\pi(\sqrt{u+b}+\sqrt b+\sqrt{a-u})\); the concave sum attains its minimum over \(u\in[0,a]\) at an endpoint, with \(u=a\) smaller. This uses actual BV labels and a single total CCW wall traversal. In particular, it is valid even if the exterior chamber's label is fragmented.

Start (5) with \(K=K_N\). The enclosing floor \(b=\pi/(4K_N^2)\), or any rational lower choice \(g\), is then valid. For every corner component its exterior chamber \(A_G\) is special, so (2) and (7) now give
\[
              p_i-p_{\operatorname{label}(A_G)}
                   \le \tfrac52(1.86-H(b)) + J_N.                         \tag{8}
\]
Thus (5) bootstraps a stronger enclosing area floor, using the smaller of \(K_N\) and this one-sided contrast (rounded upward where necessary). The checker starts at its \(g_N\) and performs 16 explicit rational steps, not a convergence or fixed-point assumption. It certifies the headline rational \(b_N\) in the table below; it also checks that (8) evaluated at this \(b_N\) gives a cap \(K>0\) with \(4K^2b_N<\pi\). Consequently a direct innermost corner group has \(v\ge b_N\) and uses \(d=v\) in (6); a nontrivial innermost group uses \(d=\max(v,5b_N/3)\). These implications concern actual occupied areas in actual minimizers, not arbitrary algebraic networks.

## 4. Finite exact corner debit

The chosen chambers are the four owning chambers and the \(x\) special chambers; count all these as geometric chambers. Every other chamber has at most one wall side. Reflect in that side (or use the stronger planar isoperimetric inequality for an interior chamber) to obtain \(\ell\ge\sqrt{2\pi}\sqrt{u}\) for its area \(u\le a\). This is at least \(C u/a\) with \(C=\sqrt{2\pi a}\). Thus the total perimeters of all geometric chambers, which sum to \(2L<8.46\), are bounded below by a separate contribution at each corner plus the linear charge on the remaining area.

In one corner with \(s\) special chambers, variables \(v,u_1,\ldots,u_s\) are all in \([0,a]\). The debit above an ordinary charge \(C(v+\sum u_j)/a\) on their area is
\[
 \begin{split}
 \Pi_s(v,u)={}&\sqrt{\pi\max(v,g_N/9)}
        - C\frac{v+\sum_j u_j}{a}\\
 &+\sqrt\pi\sum_{j=1}^{s}\left(
          \sqrt{d+\sum_{i<j}u_i}+\sqrt{d+\sum_{i\le j}u_i}\right).
 \end{split}                                                               \tag{9}
\]
For \(s=0\) the sum vanishes. For \(s>0\) consider the two allowed branches from Section 3: direct, \(b_N\le v\le a,\ d=v\); or nontrivial, \(0\le v\le a,\ d=\max(v,5b_N/3)\). We impose no other shape constraints in this relaxation. The total bound is \(2L\ge10 C+\sum_{\text{four corners}}\Pi_s\).

On each interval for \(v\) between its kink points (and the branch endpoints), (9) is concave as a sum of square roots of nonnegative affine functions minus a linear term. It is therefore enough for a lower bound to minimize at interval endpoints in \(v\) and with each \(u_j\in\{0,a\}\). For a fixed number \(k\) of full \(u_j\)'s, moving any zero earlier past a full entry does not increase any nested-root contribution: it delays the cumulative area increase and leaves the total area charge unchanged. Hence only the order with all zeros before the \(k\) full entries need be tested. Its nested-root sum is
\[
                 2(s-k)\sqrt d+
                   \sum_{j=0}^{k-1}\big(\sqrt{d+ja}+\sqrt{d+(j+1)a}\big). \tag{10}
\]
There is no premise that a physical minimizer has zero or full corner chambers; these are vertices of a relaxed volume box used only for a lower bound.

We can also require a minimum number of full \((v,u_j)\) entries in the corner test. A fragmented label with \(r\ge2\) pieces contributes \(r\le2(r-1)\) non-full chambers, so among all geometric chambers at most \(2(m-10)\) are non-full. Consequently at least
\[
                \max(0,\,4+x-2(N+x+2-10))
                  =\max(0,\,20-2N-x)                                      \tag{11}
\]
of the \(4+x\) designated chambers have area exactly \(a\), by (1). Test concavity on the union of boxes fixing that many of the variables at \(a\), relaxing each of the others as before. Vertex minimization on each box preserves the required full count. Reordering the zeros and full \(u_j\)'s may change which box is used but retains the total full count and lowers the debit, and so is valid in the union. If \(N+x+2<10\), the pair is already impossible by (1).

The checker enumerates each unordered composition of \(x\le9\) into four nonnegative counts, each corner branch, all endpoint choices for \(v\), and all \(k\). It matches a lower bound per total full count by a four-step minimum recursion. All positive square-root terms are rounded downward, the coefficient \(C\) multiplied by a negative quantity is rounded upward, and the baseline \(10C\) is rounded downward. Rational square-root enclosures use \(\lfloor10^{12}\sqrt r\rfloor\) by integer square root; \(\pi\) is bounded by alternating arctangent sums. A pair is discarded only if its certified lower bound exceeds \(8.46\) or the exact discrete constraints fail.

\[
\begin{array}{c|c|c|l}
 N & g_N & b_N & x\text{ not excluded}\\\hline
2&.00484&.00512&\text{none}\\
3&.00522&.00555&\text{none}\\
4&.00566&.00606&\text{none}\\
5&.00621&.00669&\text{none}\\
6&.00688&.00748&2,3,4,5\\
7&.00774&.00851&1,2,3,4,5\\
8&.00886&.00993&0,1,2,3,4\\
9&.01047&.01201&0,1,2,3,4\\
10&.01294&.01547&0,1,2,3,4\\
11&.01749&.02275&0,1,2,3\\
12&.03079&.0622&0,1,2
\end{array}
\]
Every finite rejected perimeter row clears \(8.46\) by more than \(0.0033\). “Not excluded” means only consistency with these necessary tests, not realization by a minimizer. Reading these rows in (1), with \(q\ge0\), proves the bounds \(W\le20,\ m\le16,\ e\le27,\ c\le6\). The surviving \(N\)'s give the stated largest pressure cap. Further case analysis is needed to identify any minimizing topology.

[regular]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[span]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md
[gradient]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[count]: https://github.com/blakestone-x/math/blob/614efed68997b2c738e212abdee188a6379c511f/Square-Partitions/ten-square-fragmented-label-topology-2687/theorem.md
[onewall]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
