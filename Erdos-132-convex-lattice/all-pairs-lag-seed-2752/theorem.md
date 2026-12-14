# All-pairs lag energy and a supported circle from two million sites

Let \(S\) be \(n\) distinct points in the Euclidean plane, with \(L\) distinct positive distances. Write \(U\) for the sites incident to at least one pair realizing either of the two largest distances,
\[
       g=|U|/n,\qquad
       H=\max_{\text{positive-radius circles }C}|U\cap C|.
\]

**Theorem.** Suppose
\[
 n\ge 2\,000\,000,\qquad L\le n/2,\qquad
 \text{the second-largest distance occurs on more than }n
 \text{ unordered pairs}.
\]
Then \(g>2/3\). In **each** row, \(g\ge g_0\) implies \(H/n>h\).

| \(g_0\) | \(h\) |
|---:|---:|
| \(2/3\) | .0085 |
| .675 | .010 |
| .68 | .011 |
| .69 | .013 |
| .70 | .014 |
| .72 | .016 |
| .75 | .019 |
| .78 | .022 |
| .80 | .024 |
| .85 | .028 |
| .90 | .032 |
| .95 | .037 |

All terminating decimals are exact. The support thresholds refer to the original sites, before any deletions. No multiplicity bound at the third or smaller distances is assumed. A counterexample to the two-rare-distances assertion of [Erdős–Pach #132](https://www.erdosproblems.com/132) in this range would satisfy both geometric hypotheses: the diameter occurs at most \(n\) times, so every other distance would occur at least \(n+1\) times, giving \((L-1)(n+1)+1\le\binom n2\). This is a **starting-circle result**, not by itself a rarity theorem at two million.

The main estimate is (10) below. Instead of charging each match only to its successor, we remove matches involved as starts in very popular transitions and count **all** remaining ordered forward pairs by an interval second moment. An orientation test rules out folding through three collinear pins. A two-sided estimate on affine maps uses the duality between the pin and anchor conics of [2732 §4][b2732], but not its asymptotic incidence bounds.

## 1. Profiles and the imported bounds

Normalize the lengths to have diameter \(D>1\) and second distance one. Let \(A\) be all diameter endpoints and \(B=U\setminus A\). A site \(X\) chooses a witness \(P_X\) at distance \(D\) for \(X\in A\), at distance one for \(X\in B\). The witness here is not required to belong to the same class. Each class is strictly convex because the witness disk through each of its sites contains the class and the tangent strictly exposes that site. The unit count on any subset of \(m\) sites is at most \(3m/2\) by the diameter bound and Vesztergombi's second-distance bound, as in [2728 §1][b2728]. Thus \(g>2/3\), since all unit pairs lie on \(U\).

Remove from \(U\) any class with fewer than three members, keeping witnesses unchanged. This costs at most two sites. Write \(Z\) for the retained union, \(u=|Z|,\ x=u/n,\ x_0=.666\). Then \(x\ge g-2/n>x_0\).

At each pin \(X\in Z\) discard anchors \(Y\in Z\) by the tests of [2710 §1][b2710], namely any of
\[
 \begin{array}{ll}
 X=Y\ \text{or}\ |X-Y|\ge1;\\
 |P_X-P_Y|=D &\text{and }(X\in B\text{ or }Y\in B);\\
 |P_X-Y|=D &\text{and }X\in B;\\
 |X-P_Y|=D &\text{and }Y\in B .
 \end{array}                                                       \tag{1}
\]
In each class the usable anchors occupy two linear lists in their induced counterclockwise cyclic order, one increasing and one decreasing strictly in distance, allowing empty lists. We use the full orientation statement from the proof of [2710 §1][b2710]: **any two anchors in list order** have strictly positive orientation about the pin. Indeed with the pin at zero and \(p=P_X\), the usable anchor rays lie in the open semicircle about \(p\), and the lists on the two sides of \(p\) follow increasing ray angle. The exposure by the witness disks gives precisely this induced order. We never reverse a list to make all distances increasing.

The \(u\) edges are directed counterclockwise and consecutive in the **full retained class cycles**, including wrap. At \(X\) use such an edge only when both endpoints occur in forward order within one list. Its profile is their ordered pair of distance ranks at \(X\) among the original \(L\) lengths. Let \(E\) count ordered pairs of occurrences with equal profiles, including self-pairs. Write \(t_i\) for the numbers of edges in the length classes, \(P=\sum_i(t_i/u)^2\), and \(E_c\) for the part of \(E\) with equal edge lengths.

We use two bounds underlying [2736 §§1–3][b2736], **not** its five-million conclusion:
\[
 \begin{aligned}
  \phi&=1-76/u-6H(u-x_0 n)/u^2,\\
  E/u^3 &\ge \frac{x}{140}(8\phi-2/x)^2
                   &&\text{when } 8\phi-2/x>0,                \tag{2}\\
  E_c/u^3 &\le
  \sqrt{2/u+2(H/u)^2+(4P^{5/4}+2\sqrt2\,P^{3/2})/\sqrt u}.
                                                                 \tag{3}
 \end{aligned}
\]
For clarity on the range of these inputs:

* For the assignment counts \(f_A(V),f_B(V)\) to each witness \(V\) from the two retained classes, put \(E_A=\sum_V(f_A(V)-4)_+\), \(E_B=\sum_V(f_B(V)-2)_+\), with \(s_+=\max(0,s)\). The fan deletion in [2736 §1][b2736] gives \(E_A+E_B/3<|U|-2n/3\le u-x_0n\). The last inequality requires only \(2\le(2/3-x_0)n\), true here. That proof uses the subset unit bound, the short-arc geometry and the original witnesses. Its §2 contiguous-block loss is at most \(76u+6HE_A+2HE_B\); the count uses only (1), those same fan facts, and full-cycle edges. Thus at least \(\phi u^2\) occurrences remain. Their absolute rank gaps \(j\) sum to at most \(4L\) per pin. Weighting profiles by \((8-j)_+\), the total occurrence weight is at least \(8\phi u^2-4Lu\), whereas the sum of squared weights of distinct profiles is at most \(2L\sum_{j=1}^7(8-j)^2=280L\). Cauchy–Schwarz and \(L\le n/2\) give (2).
* For (3) the congruent frame count of [2728 §3][b2728], also [2703 §2][b2703], applies because the pin is on the left of each retained directed edge, each directed edge angle appears at most twice in one length class by strict convexity, and the inverse images of a fixed template endpoint lie in \(Z\). Before the power bounds it gives
\[
 (E_c/u^3)^2\le
 \frac{2u^3+\sum_i(4u t_i^{5/2}+2uH^2t_i+2\sqrt{2u}\,t_i^3)}{u^4}.
\]
As in [2736 §3][b2736] use \(\sum_i(t_i/u)^{2s}\le P^s\) for \(s=5/4,3/2\). This requires no numerical assumption on \(u,H\).

## 2. Affine transitions and a three-pin folding test

For fixed ordered pins \(X,Y\) and one list on each side, take the matches of ordered profiles between **unequal-length** edges. Only lists of the same monotonicity can match. The pairs of starts give a strictly increasing partial matching in the two forward orders, by strict monotonicity of the first ranks. There are at most eight paired lists, and each list is used at most twice.

A transition here consists of **any two** matches in one such matching, the second after the first. Fix the two initial directed edges and the two positive forward gaps \(j,k\) to the next chosen starts in their respective full cycles, thus fixing all four edges. The population of this transition is the number of ordered pin pairs realizing it. A pin pair counts at most once: the initial edges and pins specify the lists.

The corresponding anchors \(a\mapsto b\) satisfy \(|X-a|=|Y-b|\). The two edges share an endpoint on one side exactly when they do on the other: the only possible shared position in the linear order is the first edge's end and the later edge's start, and ranks are strict there. In this case \(j=k=1\). The first three distinct corresponding anchors on each side form strictly counterclockwise triangles by strict convexity. Subtracting the first squared equation from the next two therefore gives
\[
                  Y=\Psi(X)=KX+t,\qquad \det K>0.             \tag{4}
\]
Indeed the matrix of two target differences times \(K\) equals the matrix of the two corresponding source differences, writing the vectors as rows. In particular the source pins are distinct as the pin pairs vary.

**Folding test.** If the two edges on each side are disjoint, three distinct source pins realizing the transition cannot be collinear.

Suppose three lie on a line \(\ell\). The quadratic
\[
                     |z-a|^2-|\Psi(z)-b|^2                    \tag{5}
\]
vanishes identically on that line for each correspondence, by the three zeros. Its quadratic coefficient along the line makes the restriction of \(\Psi\) an isometry there. Extend this restriction to the **direct** plane isometry \(G\); this choice matches the two counterclockwise list orientations. In the coordinates pulled back by \(G^{-1}\), each target anchor is the source anchor or its reflection in \(\ell\), since distances to two distinct points of the line are unchanged.

Neither endpoint of an unequal edge can lie on \(\ell\), since then reflecting the other would preserve length. Exactly one endpoint per edge must have been reflected, since reflecting neither or both also preserves length. The two reflected source anchors are distinct, and occur in the order of their two edges. At any one of the three pins their ordered rays have positive orientation by §1. The two corresponding target rays have the opposite orientation, since the reflection fixes that pin in the pulled-back coordinates. This contradicts §1 on the target side. This proof uses no assumption that a filtered chord is a supporting edge.

**Partial bijection.** With the initial edges fixed, the pairs of gaps of population at least three form a partial bijection.

The shared-endpoint case \(j=k=1\) is already forced in either direction. Otherwise use the folding test. The differences of the polynomials (5) between correspondences are affine functions vanishing at three noncollinear pins, hence identically zero. The linear terms thus give one affine map with linear part \(K^{-\mathsf T}\) taking all source anchors to their targets. As in [2728 §3][b2728], the lines of the two disjoint source edges, if not parallel, intersect in a point with a fixed affine parameter along the initial edge, known from \(j\). Its target position is then fixed on the initial target line. This point is exterior to the target polygon: its two supporting faces are disjoint. The two supporting lines through this exterior point are the two extreme rays toward the polygon extended to lines. One is known, so the other edge is unique. In the parallel case the other parallel supporting edge is unique as well. Here it matters that each edge really is an edge of its full class polygon. This determines \(k\) from \(j\). Applying the inverse argument proves the assertion.

## 3. Removing starts of popular transitions

Fix \(\alpha>2\) with \(\alpha\sqrt u>8\), and set
\[
                       b_p=\frac{\alpha}{\alpha^2-p}
                            \qquad(p=2,4).
\]
Call a transition popular if its population exceeds \(\alpha\sqrt u\). From the matchings of §2 delete every match that starts at least one popular transition. We bound the number deleted, not the number of transitions.

In a popular transition there are three noncollinear source pins even in the shared-endpoint case, since a line meets each of the two strictly convex classes in at most two sites. The polynomials (5) thus agree as above. Their common value is a nonzero polynomial: an identity would make \(\Psi\) a direct isometry with \(\Psi(a)=b\) for each pair, contrary to unequal lengths. It defines a conic through more than \(\alpha\sqrt u\) sites, as does its image under \(\Psi\).

Call such a conic heavy. It is nonsingular: a singular real quadratic locus lies in at most two lines or is a point or empty, and the same population bound excludes lower degrees. Five distinct sites on a nonsingular conic fix it up to equation scale. Indeed no three are collinear, and products of lines through two pairs of points isolate each of the five evaluations, so the space of quadratics vanishing on them has dimension one. The heavy conics are therefore finite with pairwise intersections of size at most four. For any family of \(N\) heavy conics with pairwise intersections at most \(p\), its total incidence count \(J\) on \(Z\) satisfies
\[
            J^2/u\le J+pN^2,\qquad
            N\le b_p\sqrt u,\qquad J\le \alpha b_p u .         \tag{6}
\]
These follow by Cauchy–Schwarz on site degrees and \(N\le J/(\alpha\sqrt u)\).

### Nonscalar maps

Suppose \(K^{\mathsf T}K\) is nonscalar. Normalize the pin polynomial (5) as \(\lambda Q(z)\), where \(\lambda\ne0\) and
\[
               Q(z)=z^{\mathsf T}Vz+2w^{\mathsf T}z+q
\]
has homogeneous symmetric matrix of determinant one, using the real cube root. By the linear terms there is an anchor map \(\Phi\); in fact comparing coefficients gives the identity in independent variables \(z,a\)
\[
 \begin{aligned}
       \Phi(a)&=t+K^{-\mathsf T}(a+\lambda w),\\
       |z-a|^2-|\Psi(z)-\Phi(a)|^2
           &=\lambda Q(z)+R(a),\\
       R(a)&=|a|^2-|K^{-\mathsf T}(a+\lambda w)|^2-\lambda q .
 \end{aligned}                                                    \tag{7}
\]
Thus the corresponding source anchors lie on \(R=0\). Write \(Q',R'\) for the respective image conics under \(\Psi,\Phi\), identifying equations with their zero sets where unambiguous. All four quadratic parts are nonscalar. The two pin conics \(Q,Q'\) are heavy; the two anchor conics need not be.

Call the two affine maps and the two polynomial summands of (7) a package. **At most two packages occur per fixed ordered pair \(Q,Q'\).** This refines the strain argument in [2732 §4.1][b2732]. The eigenvalues \(v_1<v_2\) of \(V\) give \(d_i=1-\lambda v_i>0\), the eigenvalues along the same axes of \(K^{\mathsf T}K=I-\lambda V\). Normalizing \(Q'\) likewise to determinant one gives
\[
 Q'(y)=(\det K)^{2/3} Q(K^{-1}(y-t)).
\]
By polar decomposition the quadratic eigenvalues of \(Q'\) are
\[
                      (d_1d_2)^{1/3}v_i/d_i
\]
in the **same order**, since \(v_2/d_2-v_1/d_1=(v_2-v_1)/(d_1d_2)>0\). If both \(v_i\) are nonzero their transformed ratio determines \(\lambda\): it is an injective fractional linear function of \(\lambda\). If one vanishes the other becomes \(v_i(1-\lambda v_i)^{-2/3}\), again injective.

With the strain fixed, two such \(\Psi\)'s differ on the output side by a direct isometry fixing the normalized polynomial \(Q'\). The rotation preserves each of its distinct quadratic eigenlines, hence is \(I\) or \(-I\). The translation for each rotation is unique: a translation by \(v\) fixing the polynomial would put \((v,0)\) in the kernel of its homogeneous matrix by comparing the linear and constant terms. Thus there are at most two \(\Psi\)'s, and (7) determines the rest.

Equally, **at most two packages occur per ordered pair \(R,R'\)** when both are heavy. Indeed interchange \(z,a\) and \(\Psi,\Phi\) in (7), normalizing \(R\) and its image instead. The new linear part \(K^{-\mathsf T}\) still has positive determinant and nonscalar Gram matrix. The same argument fixes the new polynomial scale, gives at most two maps \(\Phi\), and then recovers \(\Psi\) and the other summand by the linear and constant terms. This symmetry avoids summing over an additional conic.

Let \(h(C)=|C\cap Z|\), \(m_Q=\min(h(Q),h(Q'))\), and similarly \(m_R\). A package accounts for at most \(m_Q m_R\) deleted starts. In fact both maps are injective, and the source pin and source starting anchor determine the target pin and target start. The starting anchor has just one outgoing edge in its class. No further factor for later matches is needed.

Use (6) on all heavy conics with \(p=4\). If \(m_R\le\alpha\sqrt u\), the packages together cost at most \(2\alpha\sqrt u\, JN\), summing by pin conic pairs. For \(m_R>\alpha\sqrt u\), Cauchy–Schwarz over packages gives
\[
       \sum m_Qm_R\le
       \sqrt{\left(\sum h(Q)h(Q')\right)
                    \left(\sum h(R)h(R')\right)}
       \le 2J^2
\]
by the two ordered-pair bounds. The total nonscalar cost divided by \(u^3\) is at most
\[
                              4\alpha^2 b_4^2/u .              \tag{8}
\]

### Scalar maps

For \(K=sO\), a direct rotation \(O\) and \(s>0\), the scale cannot be one by unequal lengths. The pin loci are circles with centers \(c,c'=\Psi(c)\) and radii \(\rho,s\rho\). As in [2728 §4][b2728], equating the linear and constant harmonics in (5) on the first circle gives
\[
         a-c=K^{\mathsf T}(b-c'),\qquad
         |a-c|=s\rho,\qquad |b-c'|=\rho.
\]
Indeed the squared-radius difference is \((s^2-1)\rho^2\) and the radii have ratio \(s\). Thus the centers lie on the respective initial perpendicular bisectors. For fixed initial edges and centers the first endpoints determine the radii, scale and rotation, and the centers then determine the translation.

For each center \(c\) of any heavy circle let \(h_c\) be the largest circle population there. If \(N\) counts these centers and \(J=\sum h_c\), the maximizing circles satisfy (6) with \(p=2\). For each edge choose a primary such center on its perpendicular bisector maximizing \(h_c\), if one exists. Other such centers there are secondary. Two distinct centers share at most four edge bisectors counted with multiplicity: each polygon has at most two edges in a given unoriented direction. Thus the total number of edge-center incidences is at most \(u+4\binom N2\le u+2N^2\), by \(j\le 1+\binom j2\), and the sum of \(h_c\) over secondary incidences is at most
\[
               4\sum_{\{c,d\}}\min(h_c,h_d)\le2NJ,
\]
pairing each secondary with its primary. For fixed initial edges and centers the count of deleted starts is at most \(\min(h_c,h_{c'})\) by the uniquely determined similarity, regardless of the number of later matches. Primary-primary choices cost at most \(H(1-P)u^2\), using the number of ordered unequal-length edge pairs. Secondary-primary and arbitrary-secondary choices cost at most \(2NJ\cdot u+2NJ(u+2N^2)\). Thus the scalar cost divided by \(u^3\) is at most
\[
              (1-P)H/u+4\alpha b_2^2(1+b_2^2)/\sqrt u .        \tag{9}
\]

## 4. All forward pairs of residual matches

Let \(M=e u^3\) denote the number of matches remaining after the deletions in §3, across all ordered pin pairs and all corresponding list pairs. For each forward pair in one such matching give it weight \((1-(j+k)/T)_+\) with the full-cycle lags of §2 and any \(T>0\). Write \(W\) for their total weight. By the deletion rule, every remaining transition has original population at most \(\alpha\sqrt u\). At fixed initial edges and lags the ordered pins determine the entire pair of matches.

For each of the \((1-P)u^2\) ordered initial unequal edge pairs, lags of population at most two cost at most \(2T^2/6\), since the tent integrated on the nonnegative quadrant bounds its sum over the positive integer lattice, by monotonicity on each lower unit square. On lags of population at least three apply §2. The sum of tents on a partial bijection is at most \(T/4\): by convexity each weight is at most the average of \((1-2j/T)_+\) and \((1-2k/T)_+\), and each individual lag is used at most once on its side. Thus
\[
                    W\le (1-P)u^2
                   \left(T^2/3+\alpha\sqrt u\,T/4\right).
\]

For a lower bound give every residual matching its **own** real line. At each match mark an interval of length \(T\) starting at the sum of its two edge-start indices, using full cyclic indices unwrapped in the respective list orders. Within a matching these positions strictly increase. Two such intervals overlap in length \(T(1-(j+k)/T)_+\). The total integral of coverage multiplicity is \(TM\), and the integral of its square is \(T(M+2W)\).

The summed spans between first and last interval starts are at most \(4u^3\). Indeed for a fixed pair of pins the spans on each side sum to at most \(2u\), since the forward linear pieces of each full cycle together traverse at most its circumference and each list is paired at most twice. The ends cost at most \(8Tu^2\) in additional measure. Consequently Cauchy–Schwarz gives
\[
        T M^2\le (4u^3+8Tu^2)(M+2W).
\]
Set
\[
  c=\frac{2+4T/u}{T},\qquad
  \beta=(2+4T/u)\left(\frac{\alpha}{\sqrt u}+\frac{4T}{3u}\right).
\]
Substitution gives \(e^2\le2ce+\beta(1-P)\). Combining (3), (8), (9) yields the upper estimate
\[
\begin{aligned}
 \frac{E}{u^3}\le{}&
 \sqrt{2/u+2(H/u)^2+(4P^{5/4}+2\sqrt2\,P^{3/2})/\sqrt u}\\
 &+c+\sqrt{c^2+\beta(1-P)}+(1-P)H/u\\
 &+\frac{4\alpha b_2^2(1+b_2^2)}{\sqrt u}
       +\frac{4\alpha^2 b_4^2}{u}.                            \tag{10}
\end{aligned}
\]
Counting all forward pairs here is important: using only successive matches would not give the interval square integral.

## 5. Exact comparison at the twelve support thresholds

Take a row \((g_0,h)\) of the table and suppose \(g\ge g_0\) and \(H/n\le h\). Use
\[
 \alpha=12/5,\qquad T=450,\qquad N=2\,000\,000,\qquad
 b=g_0-2/N,\quad U_*=bN,\quad R_*=\lfloor\sqrt{U_*}\rfloor,\quad q=h/b .
\]
Then \(x\ge b>x_0,\ u\ge U_*,\ H/u\le q,\ \alpha\sqrt u>8\).
As \(608/u\le.0005\), we have
\[
 \sqrt x(8\phi-2/x)\ge F(x),\qquad
 F(v)=\sqrt v\left(7.9995-2/v-48h(v-x_0)/v^2\right).
\]
This is positive and increasing on \([x_0,1]\): \(F(x_0)>0\), and
\[
                2v^{5/2} F'(v)=7.9995v^2+(2+48h)v-144hx_0
\]
is positive at \(x_0\) already. Thus \(E/u^3\ge F(b)^2/140\) by (2).

In (10) replace \(u,\sqrt u,H/u,2\sqrt2\) on the right respectively by \(U_*,R_*,q,2.829\), including in \(c,\beta\); these changes only enlarge the bound. Subdivide \(z=P^{1/4}\in[0,1]\) into the 512 closed equal intervals. On each, use the upper endpoint for \(z^5,z^6\) and the lower endpoint in \(1-z^4\). The result is less than
\[
                          F(b)^2/140-1/2000
\]
in all \(12\cdot512\) comparisons. For a reproducible rational certificate see [verify.py](verify.py). Explicitly, if \(A_2,B_2\) are the two radicands after these replacements and \(d\) is the displayed target minus the nonradical terms, the checks are exactly
\[
       d>0,\qquad d^2>A_2+B_2,\qquad
           (d^2-A_2-B_2)^2>4A_2B_2 .
\]
These imply \(\sqrt{A_2}+\sqrt{B_2}<d\). The contradiction proves every row.

**Reproduction.** Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt). The finite controls of interval and orientation accounting are diagnostic; the geometric arguments are not inferred from sampled configurations. [Antecedent hashes](antecedents.sha256) refer to [this repository revision](https://github.com/blakestone-x/math/tree/96cc9d76f148c3814f133dfb4e3114b77be044d7).

[b2703]: https://github.com/blakestone-x/math/blob/96cc9d76f148c3814f133dfb4e3114b77be044d7/Erdos-132-convex-lattice/shell-collision-cutoff-2703/theorem.md
[b2710]: https://github.com/blakestone-x/math/blob/96cc9d76f148c3814f133dfb4e3114b77be044d7/Erdos-132-convex-lattice/successive-matches-cutoff-2710/theorem.md
[b2728]: https://github.com/blakestone-x/math/blob/96cc9d76f148c3814f133dfb4e3114b77be044d7/Erdos-132-convex-lattice/weighted-bisector-seed-2728/theorem.md
[b2732]: https://github.com/blakestone-x/math/blob/96cc9d76f148c3814f133dfb4e3114b77be044d7/Erdos-132-convex-lattice/seven-eighths-convex-inverse-2732/theorem.md
[b2736]: https://github.com/blakestone-x/math/blob/96cc9d76f148c3814f133dfb4e3114b77be044d7/Erdos-132-convex-lattice/support-sensitive-seed-2736/theorem.md
