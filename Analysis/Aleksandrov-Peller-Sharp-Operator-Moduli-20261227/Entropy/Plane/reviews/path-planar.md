# The heavy-path term for planar spectra

## Statement

Let \(S\subset\mathbb R^2\) have \(m\) points with the uniform probability \(\nu\). Assume a binary hierarchy with scale \(D_v>0\) at each splitting node, satisfying the following for absolute constants \(\delta>0\), \(C_0<\infty\), \(0<\theta<1\).

* For leaves in opposite children, \(\delta D_v\le |x-y|\le D_v\).
* At a splitting descendant \(w\) at tree distance \(d\), \(D_w\le C_0\theta^dD_v\).

Define \(L=\sum_v\min(\nu(v_1),\nu(v_2))\), summed in the original tree. The claim is that some real Lipschitz function \(f\) with bounded Lipschitz constant, and some real skew matrix \(K\) on \(L^2(\nu)\), satisfy
\[
 \max_{\ell=1,2}\|[D_{x_\ell},K]\|\le C,\qquad
 \langle {\bf1},[D_f,K]{\bf1}\rangle\ge c\log m-C(1+L).
\]
Here \(D_h\) is diagonal multiplication by \(h\). Constants depend only on the given hierarchy constants. A separate construction for the \(L\) term and a two-point test then suffice for the logarithm.

These hypotheses follow for a polynomial-size planar ultrametric skeleton. Round the ultrametric up to dyadic distances and form its ball tree, suppressing single-child steps. Distinct children at a given scale have representatives separated by an absolute fraction of that scale in a planar ball of comparable radius. Packing bounds their number by an absolute constant. Binary refinement within one such split repeats a scale for only a bounded number of consecutive levels. The same metric bounds hold after restricting to any subset and suppressing empty branches and single-child steps.

All matrices below are kernels integrated against \(\nu\). Write \(m_B=\nu(B)\), \(E_B h=m_B^{-1}\int_B h\,d\nu\). For spatial coordinates \(x=(x_1,x_2)\) we use a vector kernel \((x-y)K(x,y)\) for the two coordinate commutators. Real skewness of the kernel makes these commutators symmetric.

## 1. Recursive paths and bands

Start from the entire set. At each recursive set \(T\), restrict the original hierarchy to \(T\), suppressing single-child steps. Follow the larger child, measured in \(T\), to a final leaf \(o\). The successive smaller children \(S_i\) together with \(\{o\}\) partition \(T\). Preserve the original splitting-node labels \(v_i\), and write \(D_i=D_{v_i}\). For all \(a\in S_i\),
\[
       \delta D_i\le |a-o|\le D_i.
\]
For later groups, earlier scales dominate with geometric decay as above. Keep the final singleton as its own terminal band. Partition the other groups into bands \(B\) by dyadic size of \(p_i=\nu(S_i)/\nu(T)\), using \(2^{-h-1}<p_i\le2^{-h}\) for \(h\ge0\). A band is the union of its groups, kept in the original order. In a band with \(k\) groups the \(\nu\)-masses of the groups are comparable within a factor two.

We specify below cuts of each \(S_i\) into at most \(C(1+\log k)^C\) cells. Recurse on each cell as a new \(T\), or stop at a singleton. The next generation of bands partitions every current band. Singleton bands may be continued as unchanged leaves to a common final generation. The initial bands have generation zero. Write \({\cal P}_d\) for this nested sequence of band partitions, \(E_d\) for its conditional expectations, and \(Q_d=E_{d+1}-E_d\). We may use cuts even on small bands. The cuts will depend only on the spectrum.

The sum of masses of all nontrivial recursive sets \(T\), and hence the sum of masses of all actual bands, is at most \(1+L\). Indeed every noninitial \(T\) comes from a cut of a smaller child on a path. A fixed original node used by several paths is used on disjoint restrictions, since after taking its split each later recursive subset lies on just one side. For disjoint restrictions the sum of smaller-child masses is bounded by the original smaller-child mass. This proves the assertion.

The entropy available in large bands is
\[
           \sum_{B:\ k\ge k_0}m_B\log k
                     \ \ge\ c\log m-C(1+L) .                 \tag{1}
\]
Here \(k_0\) can be any sufficiently large absolute cutoff. To verify this, at a nontrivial \(T\) let \(H_T\) denote the entropy of its path partition before cuts. The entropy of the dyadic band label, with the extra singleton label, is at most \(H_T/2+C\). Compare its distribution with a probability assigning mass proportional to \(2^{-h/2}\) to level \(h\) and positive mass to the singleton label, and use nonnegative relative entropy. The chain rule therefore gives \(H_T\le 2\sum_{B\subset T}(m_B/\nu(T))\log k+C\), with the singleton contributing zero. The entropy increase from cutting a group is at most \(C+C\log(1+\log k)\). Since all recursive partitions end at singletons, their weighted entropies sum to \(\log m\). Using the mass bound and absorbing small bands proves (1).

## 2. Defining the spread and the anchor directions

For every large band \(B\) let \(A_B\) be its first \(\lfloor k/2\rfloor\) groups and \(F_B\) its remaining groups. Each has mass at least a fixed fraction of \(m_B\). For \(a\in S_i\) put \(d(a)=D_i\), local to this band. Define the spread \(\delta_B\) by finding a unit normal \(v\) and intercept \(b\) for which
\[
       |v\cdot(a-o)-b|\le \delta_B d(a)
\]
holds on at least half the mass of \(A_B\), with \(\delta_B\) as small as possible. A minimum exists by finiteness, compactness of the directions and boundedness of useful intercepts. One has \(0\le\delta_B\le1\). Let \(s_B\) be its rounding up to a power of two, with \(s_B=0\) when \(\delta_B=0\). For small and terminal bands put \(s_B=0\).

When \(s_B>0\) there are real functions \(\beta_{B,j}\), \(j=1,2\), supported on \(A_B\), such that
\[
 E_B\beta_{B,j}=0,\qquad
 E_B[(a_\ell-o_\ell)\beta_{B,j}(a)]=\mathbf1_{\ell=j},
 \qquad |\beta_{B,j}(a)|\le C/(s_B d(a)).                    \tag{2}
\]
For any scalar \(c\) and vector \(u\), the definition of the spread gives
\[
 E_B[\mathbf1_{A_B}|c+u\cdot(a-o)|/d(a)]
                                \ge c_*s_B |u|
\]
for an absolute \(c_*>0\). For \(u\ne0\) apply the definition at thickness \(\delta_B/2\) to the affine line with normal \(u/|u|\). Thus the support function of the image of the coefficient box \(|\beta(a)|\le C/(s_Bd(a))\) under the three moment functionals dominates the support function of \(\{0\}\times\{u:|u|\le1\}\). Convex separation proves (2). Take each solution at a vertex of its constrained box. At most three coefficients for each solution are not at an endpoint of the box, since otherwise there is a nonzero perturbation preserving all three equalities. By dividing each \(S_i\) according to the two signs at endpoints and isolating the at most six exceptional points, arrange that both functions are constant on each resulting cell. This uses only a bounded number of pieces per group. These cuts will be intersected with the others below.

## 3. Active cells for the Hilbert tests

Put \(R_B=\log(ek)\). On a fixed positive fraction of the first-half mass we can use one or two orthonormal coordinate frames, writing \(X=u\cdot(a-o)\), \(Y=v\cdot(a-o)\), such that
\[
       |X|\ge c_*D_i,\qquad |Y-b|\le C s_BD_i.               \tag{3}
\]
Indeed, if \(\delta_B<\delta/10\), take the minimizing line and its indicated points. Let \(i_*\) be the last group containing one of these points. Then \(|b|\le2D_{i_*}\). Discard only a fixed number of last groups ending at \(i_*\) to get \(2D_{i_*}\le\delta D_i/10\) on the rest. The mass lost is \(O(m_B/k)\). This proves (3). If instead \(\delta_B\ge\delta/10\), use the two coordinate axes as possible \(u\)'s, assign each point to one with projection of magnitude at least \(|a-o|/\sqrt 2\), and take \(b=0\) for both frames.

Partition the indicated points by frame, sign of \(X\), and intervals of width \(s_B/R_B\) for \((Y-b)/X\). If \(s_B=0\) there is just the zero slope. Also partition by the index in the band modulo a large fixed integer \(d_0\). We call a common choice of this data a family. There are \(O(R_B)\) families and each has at most one active piece per group \(S_i\). The integer \(d_0\) is chosen using the geometric decay, so that for \(i<j\) in one family one has \(D_j\le c_*D_i/10\), and further smallness as used in the score below. The pieces consisting of points within a common group and family will be called active cells even when later cuts subdivide them for recursion.

Discard active cells of mass less than \(m_B/k^2\), and then discard families of remaining mass less than \(m_B/\sqrt{k}\). The total discarded mass is at most \(C(R_B/k+R_B/\sqrt{k})m_B\). Thus the final families have total mass at least \(c m_B\) if \(k_0\) is large. In any such family of mass \(m_*\), its conditional weights \(p_i^*=\nu(C_i)/m_*\) on active cells \(C_i\) satisfy
\[
                 k^{-2}\le p_i^*\le 2/\sqrt{k}\le 1/4 .
\]
For family slope \(q\) chosen in its slope interval one has \(|q|\le C s_B\). For points \(a\in C_i,\ a'\in C_j,\ i<j\),
\[
 |X-X'|\ge cD_i,\qquad
 \left|\frac{Y-Y'}{X-X'}-q\right|\le C s_B/R_B .             \tag{4}
\]
The denominator has the common sign of \(X\) for the earlier point. Intercepts cancel.

## 4. Inherited cuts for geometric decay

The coefficient-box cuts and the family cuts, including the inactive remainder, are the initial cuts. Within every resulting piece in \(S_i\) put on differences of points the following two-dimensional norm:
\[
             |a-a'|/D_i
             +\frac{R_B}{s_B D_i}
                  |(v-q u)\cdot(a-a')|.                      \tag{5}
\]
Omit the second term for inactive pieces, zero spread or small bands. Its diameter on the piece is bounded by an absolute constant because the slope interval has width \(s_B/R_B\). This norm is used only for controlling subsequent variation.

At a given band, all points are already in a common piece of every preceding generation. Before recursing, subdivide each new piece into a bounded number of final cells so the diameter for (5) is at most \(C/2\), and for the norm from a preceding piece \(j\) generations back at most \(C2^{-j-1}\). The induction hypothesis gives these same bounds with the factor \(1/2\) removed. Take the maximum of the finitely many norms after multiplying each by \(2^j\). This is one norm on the real plane with initial diameter at most \(C\). A packing argument with translates of its unit ball covers the set by a bounded number of balls of radius \(C/4\), independently of the shape of the norm. This proves the simultaneous subdivision claim. It also implements the promised polynomial bound in \(R_B\) on the number of cuts per group. In particular at any descendant band \(h\ge1\) generations later the old norm diameter is at most \(C2^{-h}\), and the old memberships in active cells and anchor coefficient pieces are fixed.

## 5. Local skew kernels and their imbalances

Choose one designated child \(v^0\) of each original splitting node and independent signs \(\varepsilon_v\). Take
\[
                   f=\sum_v D_v\varepsilon_v\mathbf1_{v^0}.
\]
The separation at the first differing split and geometric decay below it bound the Lipschitz constant uniformly. When a splitting node is used on several restrictions we use the same original sign. Within one path the signs are independent, which suffices.

For a retained family abbreviate \(p_i^*\) by \(p_i\), and let \(q_i=\sqrt{p_i}\). In matrix expressions \(q\) denotes this vector. Write \(\gamma\) for the scalar family slope from (4). Use the compressed skew Hilbert matrix \(H\) for consecutive intervals of lengths \(p_i\) in their original order, as in the real-spectrum proof. Its entries above the diagonal are positive and
\[
 \|H\|\le\pi,\qquad
 \sum_{i<j}q_iq_j H_{ij}=\sum_i p_i\log(1/p_i),\qquad
 \sum_j |H_{ij}|q_j\le C R_B q_i .                            \tag{6}
\]
The last bound follows by integrating \(1/|t-s|\) from an interval against its exterior in \([0,1]\). The integral divided by its length is at most \(2+2\log(1/p_i)\).

Use one real coefficient \(\xi_i\) per original group in the band. In the given family let \(d_i\) equal \(\xi_i\) times the sign of \(X\), times \(+1\) if the removed side at \(v_i\) lies in \(v_i^0\) and \(-1\) otherwise. Put
\[
 Y_*=\tfrac12(\operatorname{diag}(d_i)H-H\operatorname{diag}(d_i)).
\]
This is symmetric with zero diagonal. We need zero row mean and zero diagonal after centering. Put
\[
 v=(I+qq^t-2\operatorname{diag}(p_i))^{-1}Y_*q,\qquad
 Z=Y_*-qv^t-vq^t+2\operatorname{diag}(q_i v_i).
\]
The inverse has norm at most two, and \(Zq=0,\ Z_{ii}=0\). Also
\[
 \|Z\|+\|Z-Y_*\|_{S_1}\le C\|\xi\|_\infty,\qquad
 \sum_j|Z_{ij}|q_j\le C R_B\|\xi\|_\infty q_i.               \tag{7}
\]
Indeed \(\|v\|_2\le2\pi\|\xi\|_\infty\), and its equation gives
\(|v_i|\le C R_B\|\xi\|_\infty q_i\). The trace norm of the diagonal correction is at most twice \(\sum q_i|v_i|\).

Define the real skew kernel on distinct active cells in each such family by
\[
 K_B(a,a')=\frac{Z_{ij}}{\sqrt{\nu(C_i)\nu(C_j)}}
                 \frac1{X(a)-X(a')},
\]
and set all other entries to zero. The families are disjoint. Write \(Y_B^\ell=[D_{x_\ell},K_B]\) and \(r_B^\ell=Y_B^\ell\mathbf1_B\). For bounded \(\|\xi\|_\infty\) one has
\[
              \|Y_B^\ell\|\le C,\qquad |r_B^\ell|\le Cs_B. \tag{8}
\]
In a family's frame the first commutator has matrix \(Z\) on normalized indicators and annihilates constants. The second is \(\gamma\) times that operator plus the slope remainder from (4) times its kernel. The remainder operator has absolute row and column integrals at most \(C s_B\) by (7). Use the Schur test and return to the original axes.

For a band of generation \(d\), any descendant band \(B'\) of generation \(d+h\), \(h\ge1\), satisfies
\[
 \|(I-E_{d+h})Y_B^\ell\|\le C2^{-h},\qquad
 \operatorname{osc}_{B'}r_B^\ell\le Cs_B2^{-h}.               \tag{9}
\]
Indeed only the slope remainder varies within a cell. Its numerator is the difference of \(Y-b-\gamma X\) at the two points. Varying either point in a descendant changes its term by at most \(C2^{-h}s_B D_i/R_B\) with its own scale, by (5). The denominator changes by at most \(C2^{-h}D_i\). Its lower bound uses the earlier scale, which dominates both. Thus variation of the ratio is at most \(C2^{-h}s_B/R_B\). Apply (7) to bound both absolute integrals of the resulting kernel difference. The exactly collinear case has zero remainder.

### Six scalar moment conditions

The kernels are linear in the vector of \(k\) coefficients, including reuse across families. Impose
\[
 E_B r_B^j=0,\qquad E_B[x_\ell r_B^j]=0\quad(j,\ell=1,2).    \tag{10}
\]
For the sign vector \(\epsilon=(\varepsilon_{v_i})\) let \(\eta\) be its orthogonal projection onto the row space of these at most six constraints. Geometry and cuts were independent of the signs. Hence \(\mathbb E\|\eta\|_2^2\le6\). If \(\|\eta\|_2\le M\), use \(\xi=\epsilon-\eta\). Otherwise use zero. Here \(M\) is a large fixed constant. Every band now has \(\|\xi\|_\infty\le1+M\), and (8)–(10) hold deterministically. On small bands take \(K_B=0\).

### Expected scalar gain

For each large band
\[
       \mathbb E\langle\mathbf1,[D_f,K_B]\mathbf1\rangle
                         \ge c m_B\log k.                    \tag{11}
\]
Initially use the original signs without projection or centering. On distinct cells of a family the scalar quotient \((f(a)-f(a'))/(X(a)-X(a'))\) is bounded absolutely. For \(i<j\) its expected product with the signed coefficient \(d_i\) is at least a fixed positive constant, by the split at \(v_i\). The corresponding expectation with \(d_j\) has magnitude at most \(C D_j/D_i\), less than half that constant by choosing \(d_0\) sufficiently large. Equation (6) gives gain at least \(cm_*\sum p_i\log(1/p_i)\ge c'm_*\log k\). The uncentered gain is bounded in absolute value by \(C m_*R_B\) for every sign choice. The discard event costs at most \(6C m_*R_B/M^2\) in expectation. Choose \(M\) large first.

On the retained event the uncentered change from replacing \(\epsilon\) by \(\epsilon-\eta\) is bounded by
\[
 C m_*R_B\sum_i p_i|\eta_i|
       \le C m_*R_B\sqrt{\max_i p_i}\,M
       \le C m_*R_B k^{-1/4}M .
\]
Here each group occurs at most once per family. Centering changes the score by \(O(m_*(1+M))\) by (7) and trace duality, since the cell-averaged quotient matrix multiplied on both sides by \(\operatorname{diag}(\sqrt{p_i})\), with zero diagonal, has norm \(O(1)\). Taking \(k_0\) sufficiently large after \(M\) and summing over the retained families proves (11).

## 6. Orthogonality estimates for the nested bands

Call \(u_B\) an admissible family of functions when they are supported on the respective bands, bounded by \(C\), have zero mean there, and have oscillation at most \(C2^{-h}\) on every descendant band \(h\ge1\) generations later. Then
\[
 \left\|\sum_B c_B u_B\right\|_2^2\le C'\sum_B m_B |c_B|^2,
 \qquad
 \sum_B m_B |E_B(u_B g)|^2\le C'\|g\|_2^2 .                  \tag{12}
\]
In fact expand each \(u_B\) of generation \(d\) into \(Q_{d+a}u_B\) for \(a\ge0\). At fixed \(a\) the parts from different generations are orthogonal, those at the same generation are disjointly supported, and each has norm at most \(C'2^{-a}\sqrt{m_B}\). Sum the geometric series in \(a\) and use duality for the second assertion. In particular (8)–(10) make \(r_B^j/s_B\) admissible, with zero terms used when \(s_B=0\).

Fix a coordinate \(\ell\). Let \(P_B\) be orthogonal projection onto the normalized constant on \(B\), and let \(Z_B^\ell=(I-P_B)Y_B^\ell(I-P_B)\), supported on \(B\times B\). By (10),
\[
      Y_B^\ell=Z_B^\ell+ r_B^\ell E_B+
                                   (r_B^\ell E_B)^* .        \tag{13}
\]
Here \(r_B^\ell E_B\) denotes the rank-one operator \(g\mapsto r_B^\ell E_B g\). The sum of all \(Z_B^\ell\) has bounded norm. Indeed group them at generation \(d\) into the block diagonal operator \(Z_d^\ell\). Its norm is bounded, both its constant blocks against \(E_d\) vanish, and by (9) and symmetry
\[
 \|(I-E_{d+h})Z_d^\ell\|+\|Z_d^\ell(I-E_{d+h})\|\le C2^{-h}.
\]
For fixed \(a,b\ge0\) the operators \(Q_{d+a} Z_d^\ell Q_{d+b}\) have mutually orthogonal initial spaces and mutually orthogonal final spaces as \(d\) varies. Their sum has norm at most \(C2^{-\max(a,b)}\), summable over \(a,b\). This proves the assertion. It remains to control the two rank-one sums in (13).

## 7. Choosing ancestors and stopping estimates

For each band \(B\) with \(s_B>0\) assign the nearest strict ancestor \(R=R(B)\) such that
\[
                  s_R\ge s_B,\qquad B\subset F_R .
\]
Recall \(F_R\) is the latter half of the groups of \(R\). Some \(B\) may have no such ancestor. In that case interpret \(E_{R(B)}g=0\) and do not make an anchor correction.

The following two estimates are the reason for using the first half of groups for angular spread and the latter half for inheritance:
\[
 \sum_{B:\ R(B)=R}m_B(s_B/s_R)^2\le C m_R,                  \tag{14}
\]
\[
 \sum_{B:\ s_B>0} m_Bs_B^2
                |E_Bg-E_{R(B)}g|^2\le C\|g\|_2^2 .          \tag{15}
\]
Fix a positive dyadic value \(s\le1\), and sample a leaf by \(\nu\). At generation \(d\), call a band eligible if \(s_B\ge s\), and record a success if the sampled leaf is in \(F_B\) of this eligible band. This event is measurable at generation \(d+1\). Conditionally on the band at generation \(d\), each eligible trial succeeds with probability at least an absolute \(c_0>0\). No independence is needed.

For (14), restrict attention to descendants at the exact scale \(s\le s_R\) assigned to \(R\). They form a list of eligible trials, each membership in the list determined before the trial. At most one of these trials on a branch can be a success, because it would then replace \(R\) for all later descendants of this same scale on that branch. Thus their expected count is at most \(m_R/c_0\). Sum this bound times \((s/s_R)^2\) over dyadic \(s\le s_R\).

For (15), put \(M_d=E_d g\) on the sampled branch. Among the trials with threshold \(s\), let \(d_-\) be the last previous successful generation, and use value zero if there is none. For a band of exact scale \(s\) one has \(M_{d_-}=E_{R(B)}g\). By conditional probability, the expected sum of \(|M_d-M_{d_-}|^2\) over all eligible generations is at most \(c_0^{-1}\) times the expected sum over successes alone. List the successful generations as \(d_1<d_2<\cdots\). The times \(d_j+1\) are stopping times. More precisely, cap missing times at the final generation and count only actual successes for the one-step terms below. Orthogonality of stopped martingale differences gives
\[
 \mathbb E\sum_j|M_{d_j+1}-M_{d_{j-1}+1}|^2\le\|g\|_2^2,
\]
where the initial comparison value is zero and the sum can include a final stop at the terminal partition. Also
\(\mathbb E\sum_j |M_{d_j+1}-M_{d_j}|^2\le\|g\|_2^2\) over actual successes, by the ordinary martingale differences. Splitting each difference between successive \(M_{d_j}\)'s into the stopped difference and at most two such one-step differences proves the desired bound at threshold \(s\). Sum over \(s\) with weights \(s^2\). This includes the terms from branches with no previous successful ancestor.

## 8. The connectors and norm control

For a band \(B\) assigned to \(R\), define a skew connector from \(B\) to \(A_R\) by
\[
 K_{B,R}(x,a)=\frac1{m_R}
                  \sum_{j=1}^2 r_B^j(x)\beta_{R,j}(a)
                \quad(x\in B,\ a\in A_R),
\]
with the negative transpose in the opposite rectangle and zero elsewhere. The rectangles are disjoint since \(B\subset F_R\). For every scalar \(f\) the total constant-vector score of this connector is exactly zero:
\[
              \langle{\bf1},[D_f,K_{B,R}]{\bf1}\rangle=0 .
\]
This follows by separating the two terms \(f(x)\) and \(f(a)\) and using the two zero means (2), (10).

Let \(o_R\) be the endpoint of the path producing \(R\). Let \(d_R^+\) be the scale \(D_i\) of the last group in \(A_R\). For any point \(a\in A_R\),
\(d_R^+\le C d(a)\), and for any \(x\) in the latter half \(F_R\) one has \(|x-o_R|\le C d_R^+\). Introduce the functions on \(R\)
\[
 g_{R,j}^0=s_R d_R^+\beta_{R,j},\qquad
 g_{R,j}^\ell=s_R\big((a_\ell-o_{R,\ell})\beta_{R,j}(a)
                                   -\mathbf1_{\ell=j}\big),
\]
extended by zero off \(R\). All these families are admissible in (12). The mean assertions are precisely (2). The uniform bounds use (2) and the scale inequalities. The \(\beta\)'s are constant on every descendant band by the original coefficient cuts. For \(g^\ell\) the remaining coordinate variation is bounded by (5) and \(d(a)|\beta_{R,j}(a)|\le C/s_R\).

For assigned bands put
\[
        \widetilde r_B^{j,\ell}(x)
                 =\frac{x_\ell-o_{R,\ell}}{d_R^+}r_B^j(x).
\]
The families \(\widetilde r_B^{j,\ell}/s_B\), extended by zero for unassigned bands, are admissible too. The extra means vanish by the first moments in (10). The added scalar factors are bounded, and their oscillation on a descendant \(h\) generations later is bounded by \(C2^{-h}\), since it is already a descendant of \(R\) in a group with scale bounded by \(C d_R^+\). Use the bare Euclidean part of the inherited norm (5) from \(R\), and then (9).

The \(B\times A_R\) part of the coordinate commutator of the connector acts on \(g\) by
\[
 -r_B^\ell E_R g+
 \frac1{s_R}\sum_{j=1}^2
   \left(\widetilde r_B^{j,\ell}E_R(g_{R,j}^0 g)
                   - r_B^j E_R(g_{R,j}^{\ell}g)\right).      \tag{16}
\]
To check the formula expand \(x_\ell-a_\ell\) about \(o_{R,\ell}\). The constant term in \(g_{R,j}^\ell\) produces exactly the first term in (16). The remaining rectangle is its adjoint.

Combine the first term of (16) with \(r_B^\ell E_B\) in (13), and include the unassigned bands. The resulting sum has bounded norm by (12) applied to \(r_B^\ell/s_B\) and estimate (15). For each other term of (16) use (12) on its output family. Its squared norm on \(g\) is bounded by a constant times
\[
    \sum_R\left(\sum_{B:\ R(B)=R} m_B(s_B/s_R)^2\right)
                                  | E_R(g_{R,j}^\bullet g)|^2
        \le C\sum_R m_R |E_R(g_{R,j}^\bullet g)|^2
        \le C'\|g\|_2^2
\]
by (14) and the second half of (12) on the input family. The adjoint sums have the same bounds. This controls both commutators, with no depth or aspect-ratio factor.

Finally take \(K=\sum_B K_B+\sum_{B:\ R(B)\ {\rm exists}} K_{B,R(B)}\). All norm bounds hold for every outcome of the signs. The connectors contribute zero scalar score. Equations (1) and (11) give the required expected score, hence give a single realization with the claimed bound.

## Scope

This argument addresses the heavy-path contribution and allows all directions, including exact collinearity and arbitrarily thin sectors. It does not itself assert a separate lower bound proportional to \(L\). The cuts can use disconnected subsets of the original hierarchy. The inherited norm construction and the mass comparison in Section 1 are used precisely to accommodate this feature.

## 9. Independent extension to the balanced contribution

The preceding proof initially separated the term \(L\). Here is a way to obtain that term as well using the same local estimates, with no extra planar operator argument.

### A perfect subtree

Give each leaf rank zero. At a binary node of unequal child ranks assign the larger rank, and at equal ranks increase the common rank by one. The root rank \(h\) produces a topological copy of the complete binary tree of height \(h\) by the defining recursion, with actual original leaves at the bottom. In the original hierarchy prefer the child of larger rank, breaking ties arbitrarily. Every move into the other child decreases the rank by at least one. The expected number of these moves under the original uniform distribution is at least \(L\), since the chosen other child has mass at least the smaller-child mass at each split. It follows that \(h\ge L\).

Use just the complete subtree with the uniform distribution on its \(2^h\) leaves. Splitting nodes in the copy retain the original metric scales. Its branches inherit at least the same geometric decay. For \(f\) use the signs at these original splitting nodes as above. Zero extension of the matrices and real Lipschitz extension of the scalar function permit this restriction.

### A fixed comb inside a good block

Choose one fixed very large integer \(b\ge k_0\). Process blocks of \(b\) binary levels starting at the top. At the beginning of a block a current set \(T\) is contained in one of the complete prefixes at the block's initial depth, but may have been cut further. Let \(p\) be its conditional distribution on the \(2^b\) subprefixes at the next block boundary. Call \(T\) good when
\[
              \tfrac23\,2^{-b}\le p_l\le\tfrac43\,2^{-b}
                             \qquad(1\le l\le2^b).
\]
Otherwise it is bad. In the bad case simply partition by those subprefixes and recurse, making no additional cuts.

In a good \(T\), follow any fixed downward branch for the \(b\) levels. At each of its \(b\) splits choose just one depth-\(b\) subprefix in the opposite child, intersected with \(T\). Use these \(b\) groups as a single band \(B\), taking \(o\) to be a leaf in the terminal prefix of the branch, intersected with \(T\). The group masses are comparable within a factor two and \(m_B\ge (2b/3)2^{-b}\nu(T)\). Each group is entirely on the side of its splitting node opposite all later groups and \(o\). This is exactly the geometry of Sections 2–5. The larger-versus-smaller labeling itself was not needed in those estimates, and the signs at different splits of this branch are independent.

Make the same cuts inside the \(b\) chosen subprefixes, including the inherited norm cut. All remaining depth-\(b\) subprefixes pass on unchanged. Recurse inside each subprefix or each of its final pieces. Thus each good \(T\) pays at most \(C_b\) additional conditional entropy beyond the depth-\(b\) distribution, with a finite constant depending only on \(b\).

### Counting and nesting

Let \(J=\lfloor h/b\rfloor\). Write \(G_*,B_*\) for the total masses of good and bad sets, summed over the \(J\) full blocks. At each step the current sets partition the leaves, so \(G_*+B_*=J\). The entropy of every bad conditional distribution is at most \(b\log2-\epsilon_b\) for a fixed \(\epsilon_b>0\), since the uniform distribution is the unique entropy maximizer and the closure of the bad set does not contain it. After the full blocks the remaining entropy is at most \((h-bJ)\log2\) since every piece lies in a single depth-\(bJ\) prefix. Consequently
\[
 h\log2\le Jb\log2-\epsilon_b B_*+C_b G_*+(h-bJ)\log2,
 \qquad G_*\ge\frac{\epsilon_b}{C_b+\epsilon_b}J .
\]
This comparison needs the absence of any extra cuts in the bad blocks.

The selected bands are nested or disjoint. For Sections 6–8 count generations of selected bands, suppressing the unselected stages entirely. More explicitly start with the maximal selected bands, and in each such band put at the next generation its maximal proper selected subbands. Complete the partition with individual singleton leaves outside the subbands, kept as leaves thereafter. Every proper selected descendant lies in one of the original group's final cut cells. At a selected band refine using norm (5) with the generation index counted in this new band tree. Intervening bad blocks and unused subprefixes do not increase any inherited diameter, regardless of how many they are. The same construction can be carried out online simply by keeping the list of previously encountered selected bands and halving their tolerances only upon the next selection. Terminal singletons have zero oscillation. The event of entering the latter half of a selected band remains measurable at the next generation, since every selected subband lies in just one original group. Its conditional probability is still bounded below by an absolute constant. Hence all the martingale estimates and all the connector constructions apply unchanged, including the estimates for maximal bands without assigned ancestors.

The expected score is at least \(c\sum_B m_B\log b\ge c_b' J\) with uniformly bounded coordinate commutators. For \(h\ge b\) this is at least a fixed constant times \(h\) after decreasing the constant. For bounded \(h<b\) the ordinary two-point test suffices.

### Combined conclusion

The heavy-path argument on the original hierarchy gives \(c\log m-C(1+L)\), and the complete-subtree argument gives a constant times \(L\) with the two-point convention for small sizes. Taking the best of the tests and the two-point test therefore gives a constant times \(\log m\). On an arbitrary set of \(n\) distinct complex points the planar ultrametric skeleton has \(m\ge\sqrt n\) with uniform hierarchy constants, so the same order is \(\log n\). Normalize \(f\) by its Lipschitz bound and the skew generator by the coordinate norm bounds. The direct and conjugate normal commutators are bounded by the sums of the two coordinate bounds. This is a finite commutator conclusion. It does not require a common function for different finite spectra.
