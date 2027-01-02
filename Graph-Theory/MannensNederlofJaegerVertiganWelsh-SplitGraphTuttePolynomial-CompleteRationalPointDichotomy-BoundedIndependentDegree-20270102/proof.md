# The complete rational-point complexity dichotomy for the Tutte polynomial of split graphs

Blake Stone — January 2, 2027.

## Abstract

We classify exact evaluation of the Tutte polynomial at every fixed rational point on ordinary simple split graphs. In addition to the familiar tractable points and hyperbola of the general Jaeger–Vertigan–Welsh dichotomy, the whole chromatic line \(y=0\) is polynomial-time computable on this class. Every other rational point is #P-hard under deterministic polynomial-time Turing reductions, even on connected split graphs with a supplied split partition in which every independent-side vertex has degree at most five. The proof uses a complete core and independent ears of bounded degree. A color-partition expression for the random-cluster polynomial permits interpolation of effective equal-color factors; when a degree-two factor is zero, infinite or of order two, small anchor or clone gadgets recover an infinite-order factor. The special \(q=0\) normalization is handled algebraically, and the forest line uses a separate exact cycle-preserving contraction for its singular case. No claim about arbitrary fixed nonrational algebraic points, numerical approximation, or bounded overall maximum degree is made.

## 1. Statements, definitions and antecedents

For a graph \(G\), let \(k(A)\) be the number of connected components of the spanning subgraph \((V(G),A)\), and \(k(G)=k(E(G))\). Its Tutte polynomial is
\[
 T_G(x,y)=\sum_{A\subseteq E(G)}
        (x-1)^{k(A)-k(G)}(y-1)^{|A|-|V(G)|+k(A)} .
\]
A split graph is a graph with a vertex partition into a clique and an independent set. The independent-side degree means the ordinary graph degree of a vertex in that specified independent set.

**Theorem.** Fix rational numbers \(x,y\). Exact evaluation of \(T_G(x,y)\) on finite simple split graphs is polynomial-time computable at every point in
\[
 \mathcal E=\{(x,y):y=0\}\ \cup\
       \{(x,y):(x-1)(y-1)=1\}\ \cup\
       \{(1,1),(-1,-1),(0,-1)\}.                                    \tag{1}
\]
At every fixed rational point outside \(\mathcal E\), the evaluation problem is #P-hard under deterministic polynomial-time Turing reductions, even for connected simple split graphs with a supplied partition and independent-side degrees at most five. Rational arithmetic and all output representations are exact and binary-encoded. The point is fixed, not part of the input. For nonintegral points we claim #P-hardness, not literal membership of a rational-valued function in #P.

This is a split-class refinement of the classical Jaeger–Vertigan–Welsh (JVW) exact evaluation dichotomy over general graphs. The complete general rational classification is prior; the newly claimed content is the entire extended tractable line on split graphs together with hardness of every remaining rational point on the bounded-independent-degree split subclass.

The easy points in (1) other than the extra chromatic line are polynomial-time evaluable on arbitrary graphs by the general rational JVW classification, whose easy special point \((-1,0)\) is already included in \(y=0\); the trivial \((0,0)\) is likewise included. We explicitly import the general theorem. On the line \(y=0\), the classical chromatic relation is
\[
 \chi_G(z)=(-1)^{|V(G)|-k(G)}z^{k(G)}T_G(1-z,0).
\]
For a split partition \(C\sqcup I\) with \(|C|=c\) and each independent vertex degree \(d_u\), proper colorings give the exact polynomial
\[
              \chi_G(z)=(z)_c\prod_{u\in I}(z-d_u),                 \tag{2}
\]
where \((z)_r=z(z-1)\cdots(z-r+1)\) and \((z)_0=1\). Every clique vertex needs its own color, and each independent vertex avoids exactly \(d_u\) distinct neighbor colors. This also covers isolated vertices and the empty graph. The exact chromatic polynomial is therefore easy to compute and divide by \(z^{k(G)}\) symbolically, including at \(z=0\), and then evaluate at \(z=1-x\). This proves the tractable direction.

Throughout the hardness argument take a fixed rational point outside (1), so \(y\ne0\), \((x-1)(y-1)\ne1\), and the remaining easy special points are excluded. If \(y\ne1\), put \(v=y-1\ne0\) and \(q=(x-1)v\). Thus \(q\ne1\). The random-cluster polynomial of a graph with edge weights \(v_e\) is
\[
 Z_G(z;(v_e))=\sum_{A\subseteq E}z^{k(A)}\prod_{e\in A}v_e.
\]
For equal edge weights \(v\), and a nonempty connected graph \(G\) with \(N\) vertices,
\[
             Z_G(z,v)=zv^{N-1}T_G(1+z/v,1+v).                      \tag{3}
\]
When \(q\ne0\), the oracle for \(T_G(x,y)\) therefore gives \(Z_G(q,v)\) exactly by multiplication by \(qv^{N-1}\). When \(q=0\) (so \(x=1\)), it gives \(\lim_{z\to0} Z_G(z,v)/z\) by multiplication by \(v^{N-1}\). Our queried graphs will always be connected, and (3) shows why we must distinguish this normalized \(q=0\) case from the ordinary value \(Z_G(0,v)=0\).

## 2. Complete-core partition interpolation

Fix a finite core vertex set \(C\), whose graph is the complete clique. Each added vertex is an independent ear with a prescribed nonempty subset of core neighbors. All queried graphs have this form, with at most five neighbors per ear. For any partition \(\pi\) of \(C\) into nonempty blocks (unordered), let
\[
 m_0(\pi)=\sum_{B\in\pi}\binom{|B|}{2}.
\]
For an ear whose neighbor set is \(S\subseteq C\), define its factor
\[
 W_S(z,\pi)=z+\sum_{\substack{B\in\pi\\B\cap S\ne\varnothing}}
                         (y^{|B\cap S|}-1).                        \tag{4}
\]
Then the exact polynomial identity
\[
 Z_G(z,v)=\sum_{\pi\text{ partition of }C}
      (z)_{|\pi|}\, y^{m_0(\pi)}
         \prod_{\text{ears }S}W_S(z,\pi)                            \tag{5}
\]
holds. To see this, for nonnegative integer \(z\) the Potts spin expression equals the random-cluster sum by expanding each edge factor \(1+v{\bf1}_{\{\text{equal colors}\}}\). The partition \(\pi\) assigns distinct color labels to its blocks in \((z)_{|\pi|}\) ways. A base clique edge has factor \(y\) inside a block and one outside. An ear's possible color may be one of the colors represented among its neighbors, contributing \(y^{|B\cap S|}\), or any of the \(z-\#\{B:B\cap S\ne\emptyset\}\) other colors, contributing one. This gives (4), independent of all other ears. The equality extends to a polynomial identity in \(z\) since it holds for arbitrarily large positive integers. No positive-measure or integral-number-of-colors interpretation at a rational \(q\) is used.

Define for \(k\ge1\) the coefficient
\[
             c_k=
 \begin{cases}
     (q)_k,&q\ne0,\\
     (-1)^{k-1}(k-1)!,&q=0.
 \end{cases}                                                       \tag{6}
\]
The second line is exactly \(\lim_{z\to0}(z)_k/z\). Accordingly the normalized oracle gives the right side of (5) with all \(W_S\) evaluated at \(z=q\) and \((z)_{|\pi|}\) replaced by \(c_{|\pi|}\), for a nonempty core. Even when a factor in (4) vanishes at \(q=0\), the term has a well-defined limit after the unique global division by \(z\). This exact evaluated partition sum is our basic algebraic oracle.

Let \(H\) be an arbitrary nonempty simple graph, on \(n\) logical vertices, with \(M=\binom n2\), \(m=|E(H)|\). In all branches below we arrange after auxiliary projections that logical vertices may partition arbitrarily, with an effective base factor \(Y^{m_0(\pi)}\) for a fixed nonzero rational \(Y\). Other auxiliary contributions are nonzero explicitly known constants. A further ear family on each logical pair gives a factor \(A\) if the pair's colors are equal and \(B\) if they differ, where \(A,B\in\mathbb Q\setminus\{0\}\) and
\[
                   r=A/B\notin\{1,-1\}.                           \tag{7}
\]
Thus \(r\) has infinite multiplicative order. Add \(p\) such ears for every logical pair and \(s\) additional ears for every edge of \(H\), for arbitrary nonnegative \(p,s\). After dividing the returned partition sum by \(B^{pM+sm}\) and the known other constants, we can recover the two-variable polynomial
\[
 F_H(a,b)=\sum_{\pi\text{ partition of }V(H)}
       d_{|\pi|} (Ya)^{m_0(\pi)}
                   b^{m_H(\pi)},\qquad
       m_H(\pi)=\sum_{B\in\pi}|E(H[B])|,                             \tag{8}
\]
at values \(a=r^p,b=r^s\). Here \(d_k\) will be either \(c_k\) or \((q-h)_k\) for a fixed number \(h\) of forced distinct anchor colors. If \(q=0\) with \(h>0\), the same form with \(d_k=(-h)_k\) follows after dividing by the nonzero limit \(\lim_{z\to0}(z)_h/z\); we verify this in §3.

The degrees in \(a,b\) of (8) are at most \(M,m\). A rectangular grid \(p=0,\ldots,M\), \(s=0,\ldots,m\) therefore recovers the entire polynomial by exact interpolation over \(\mathbb Q\). Evaluate at \(a=Y^{-1}\), \(b=2\). This cancels all base-core interactions and gives the Potts/random-cluster sum with uniform edge activity 1 on the original graph \(H\), at the corresponding parameter \(q'=q\) or \(q'=q-h\):
\[
 Z_H(q',1)\quad(q'\ne0),
       \qquad \lim_{z\to0}Z_H(z,1)/z\quad(\text{if }d_k=c_k,\ q=0).
 \tag{9}
\]
The equality follows from the same color-partition expression or its normalized limit without ears. We will ensure \(q'\ne1\). For \(q'\ne0,1\), evaluating \(Z_H(q',1)\) is #P-hard by the general JVW theorem at the rational point \((1+q',2)\), which is outside the general easy locus. Indeed the graph Tutte value is \(Z_H(q',1)/(q')^{k(H)}\) at that point; the nonzero denominator is known. For \(q'=0\), the normalized sum on a connected \(H\) is \(T_H(1,2)\), counting connected spanning subgraphs; this is #P-hard by JVW at \((1,2)\). Restriction of that starting oracle to connected graphs costs no generality: the Tutte value on arbitrary graphs is the product of the values on the connected components. These are exact deterministic Turing reductions, not an approximation argument.

Thus it suffices to give the claimed effective pair construction for all \(y\ne0,1\) outside the easy locus. We do so over the rational field in the next sections. The polynomial bit complexity of all query grids and projections is detailed in §7.

## 3. An ordinary two-neighbor ear and the anchor mechanism

A degree-two ear adjacent to two logical vertices has factors for unlike/equal colors respectively
\[
   B_2=q+2v=v(x+1),\qquad
   A_2=q+2v+v^2=v(x+y).                                            \tag{10}
\]
If \(A_2,B_2\ne0\) and \(A_2/B_2\notin\{1,-1\}\), the complete core \(C=V(H)\), with no auxiliary vertices except the degree-two ears used for the interpolation, gives (8) immediately, with \(Y=y,d_k=c_k\). This is the generic case. Since \(v\ne0\), the only way the ratio is 1 is \(y=1\), excluded here. The remaining exceptional cases are exactly \(x=-1\) (\(B_2=0\)), \(x+y=0\) (\(A_2=0\)), or \(y=-2x-1\) (ratio \(-1\)). The two zero factors cannot occur together outside \(y=1\). The following anchor method treats two of those branches.

Suppose \(h\) different auxiliary core vertices have been forced to represent \(h\) pairwise distinct color blocks, and every logical vertex is forced to have a color distinct from all those anchors. Any partition of the logical vertices then extends to the full core by adjoining these \(h\) singleton blocks; all inter-anchor and anchor–logical base edges have factor one. We may select auxiliary restrictions by exact finite interpolation, not by changing the queried split graph class or by assuming a positive integer \(q\).

The falling factorial in (5) is
\[
          (z)_{h+k}=(z)_h(z-h)_k .
\]
For \(q\ne0\) we divide by \((q)_h\), if nonzero, and obtain \(d_k=(q-h)_k\). If \(q=0\) and \(h\ge1\), after the single normalization in (6) divide instead by
\[
          \lim_{z\to0}(z)_h/z=(-1)^{h-1}(h-1)!\ne0 ;
\]
the remaining coefficient is \((-h)_k\). This justifies the asserted anchor shift in (8) for either case. More generally some named anchor vertices may be forced to share a block, so \(h\) means the number of distinct anchor blocks; base internal anchor factors and the number of allowed anchor patterns will be handled explicitly.

If a pair interpolation ear sees \(j\) fixed distinct anchor colors, none of which may be the color of either logical endpoint, its degree is \(j+2\), and its unlike/equal endpoint factors by (4) are
\[
 B_{j+2}=q+(j+2)v=v(x+j+1),
 \qquad A_{j+2}=B_{j+2}+v^2=v(x+y+j).
 \tag{11}
\]
We will use \(j\le3\), so every such ear has degree at most five.

### 3.1. The zero ratio: \(x+y=0\)

Here \(x\ne-1\), since \(y\ne1\), so \(B_2\ne0\) and \(A_2=0\). A single degree-two ear can therefore enforce distinct colors at its endpoints: every partition with those vertices in one block gets zero contribution; if they are different, its factor is the same nonzero known \(B_2\).

Adjoin \(j\) anchors to the core clique. For every pair of distinct anchors and every anchor–logical-vertex pair, add one degree-two ear to enforce distinct colors. Their contribution on surviving partitions is the known factor \(B_2^{\binom j2+jn}\). Their base clique edges contribute one, and the logical core base factor in (8) is \(Y=y\).

Choose \(j\in\{1,2,3\}\) as follows. By (11) and \(x+y=0\) the relevant ratio is
\[
                  r_{j+2}=\frac{j}{x+j+1}.
\]
For \(j=1\) it is valid unless \(x=-2,-3,-1\), since these are exactly denominator zero or ratio \(-1,+1\). The case \(x=-1\) is excluded; for \(x=-2\) use \(j=2\), giving ratio 2; for \(x=-3\) use \(j=3\), giving ratio 3. In all cases both factors are nonzero rationals and (7) holds.

The parameter \(q=(x-1)(-x-1)=1-x^2\le1\) because \(x\) is rational. The case \(q=1\) was excluded. Therefore if \(q\ne0\), none of \((q)_j\) vanish: a positive integer \(q<1\) is impossible, and a noninteger or negative rational \(q\) does not make any factor zero. For \(q=0\) the normalization factor from §3 is nonzero. In either case \(q'=q-j<1\) and \(q'\ne0\) (as \(j\ge1\)); thus (9) is a hard ordinary evaluation. The anchored ears selected by (11) have degree at most five, and all forcing ears have degree two. This proves hardness on the zero-ratio branch.

## 4. The infinite ratio: \(x=-1\)

Here \(B_2=0\), \(A_2=v^2\ne0\). Instead of distinct-color anchors, a degree-two ear now enforces equality of its endpoints, contributing \(A_2\) on the surviving color partitions.

Replace every logical vertex \(u\) by two distinct core vertices \(u_1,u_2\), retaining the complete clique on these \(2n\) vertices. Add one degree-two ear with neighbor set \(\{u_1,u_2\}\) for each logical vertex. Formula (5) vanishes unless \(u_1,u_2\) have the same color. Every partition of the logical vertices gives exactly one surviving full core partition with those duplicate colors. The forcing ears contribute \(A_2^n\), and the base clique contributes \(y^n\) inside the clone pairs, together with \(y^4\) for each pair of distinct logical vertices whose common colors agree (all four cross edges are then inside one color block). Thus divide by \(A_2^n y^n\), and use \(Y=y^4\).

For each logical pair \(\{u,v\}\), consistently choose one of its two endpoints to supply both clones, say \(u_1,u_2\), and the other to supply one clone \(v_1\). A degree-three ear on these vertices has unlike/equal logical color factors
\[
 B=q+(y^2-1)+(y-1),\qquad A=q+y^3-1.
\]
Since \(q=2-2y\) when \(x=-1\), these simplify to
\[
           B=y(y-1),\qquad A=(y-1)(y^2+y-1),
       \qquad r=\frac{y^2+y-1}{y}.                                  \tag{12}
\]
Here \(B\ne0\) because \(y\ne0,1\). The equation \(A=0\) would give a root of \(y^2+y-1\), impossible over \(\mathbb Q\). The equation \(r=1\) gives \(y^2=1\), i.e. \(y=\pm1\): \(y=1\) is excluded here and \((-1,-1)\) is an easy point. The equation \(r=-1\) gives \(y^2+2y-1=0\), also with no rational root. Thus (7) holds. Here \(q\ne0\) (since \(y\ne1\)), \(q\ne1\) (excluded), and there is no shift in the Potts parameter because the clones share their original color. Apply (8) with \(d_k=(q)_k\) to obtain hardness. All independent vertices in these queries have degree at most three.

## 5. Ratio of order two: \(y=-2x-1\)

In this section \(x\ne-1,0\): the first would give \(y=1\), and the second gives the easy point \((0,-1)\). Also \(y\ne0\), as throughout. We have \(q=(x-1)(-2x-2)=2-2x^2\le2\). Because \(q\ne1\) and \(q=2\) would require \(x=0\), the nonzero \(q\) is never a positive integer. Consequently all fixed-length falling factorial anchor normalizations \((q)_h\), and the normalized \(q=0\) variants, are nonzero. Any anchor shift by at least two distinct colors gives \(q'=q-h<1\) and \(q'\ne0\).

Take three named anchors \(a_1,a_2,a_3\) in the core. A degree-three ear on these anchors has factors
\[
 C_3=q+3v,\qquad B_3=q+y^2+y-2,\qquad A_3=q+y^3-1
 \tag{13}
\]
when the anchor triple has respectively three, two, or one distinct colors. A constant-size exact projection onto any factor value that is distinct from the other relevant values is always possible. Indeed adding \(\ell\) copies of that ear multiplies the term of a color partition by \(w^\ell\), where \(w\) is one of the at most three scalars in (13). For any distinct set of these values, choose the polynomial \(P(w)\) equal to one at the desired value and zero at all the others by Lagrange interpolation, of degree at most two. Replacing the oracle evaluation by the corresponding linear combination of calls with \(\ell=0,1,2\) realizes precisely this projector. If one factor is zero, the zero-copy case has value one as required by polynomial evaluation, so the projection remains valid. This costs at most three additional oracle calls for each other set of gadget multiplicities. It does not assert that the projected weights themselves are the weights of any physical unweighted graph.

The differences
\[
          B_3-C_3=v^2,\qquad A_3-C_3=(y-1)^2(y+2)
 \tag{14}
\]
show that \(C_3\) is distinct from both other values unless \(y=-2\). We treat three cases.

### 5.1. Generic case: \(y\ne-2\) and \(x\ne-2\)

Use the projector \(w=C_3\) just described to force the three anchor colors distinct. Then
\[
      C_3=v(x+2)\ne0,\qquad
      \frac{B_3}{C_3}=\frac{x+y+1}{x+2}=\frac{-x}{x+2}=r_3.
\]
The ratio is nonzero, and cannot equal either \(1\) or \(-1\): the first would give \(x=-1\), excluded, and the second is inconsistent. The underlying factors are nonzero.

For each logical vertex \(u\), add \(t\) degree-three ears with neighbors \(\{a_1,a_2,u\}\) and \(t\) further ears with neighbors \(\{a_2,a_3,u\}\). For a partition with the three distinct anchor colors, each of the two ears has factor \(C_3\) unless \(u\) shares one of the two corresponding anchor colors, in which case its factor is \(B_3\). Therefore the product over this family, after division by \(C_3^{2tn}\), is \((r_3^t)^J\), where \(J\) is the sum over all logical vertices of the number (zero, one or two) of anchor pairs whose color is shared by that vertex. The exponent \(J\) is at most \(2n\), and \(J=0\) exactly when every logical color differs from all three anchor colors. Vary \(t=0,\ldots,2n\), interpolate in \(r_3^t\), and take the constant term. This enforces precisely the desired absence of logical–anchor coincidences. Every filter just described is independent of the other gadgets, since their factors multiply in (5); it works even in the normalized \(q=0\) case.

Divide the resulting sum by the anchor factor in §3 for \(h=3\). Surviving anchor and anchor–logical base edges contribute one. To tune each logical pair, use degree-three ears with neighbors \(\{a_1,u,v\}\); the fixed anchor color is distinct from both endpoints, so (11) with \(j=1\) gives exactly \(A=B_3,B=C_3,r=r_3\). This number satisfies (7), and \(Y=y\). Apply (8)–(9) at \(q'=q-3\), proving hardness. All ears used in this branch have degree three.

### 5.2. The zero distinct-triple factor: \(x=-2\), \(y=3\)

Here \(v=2,q=-6\). The three values in (13) are \(C_3=0\), \(B_3=4\), \(A_3=20\). Thus the same three-anchor projector works and selects exactly all-distinct anchors, even though its target factor is zero. The zero-copy query is essential; no division by \(C_3\) is used.

For each logical vertex \(u\), add \(t\) degree-four ears with neighbors \(\{a_1,a_2,a_3,u\}\). On distinct anchors this factor is \(B_4=q+4v=2\) when \(u\) shares none of their colors, and \(A_4=B_4+v^2=6\) if \(u\) shares one. Divide by \(2^{tn}\), interpolate \(t=0,\ldots,n\) in \(3^t\), and take the constant term. Now all logical colors are disjoint from all three anchors. Divide by \((q)_3\ne0\).

For tuning a logical pair use degree-five ears seeing all three anchors and the pair. Formula (11) gives \(B_5=4,A_5=8\), ratio 2, satisfying (7). Again \(Y=y\) and \(q'=q-3=-9\). All gadgets have degree at most five.

### 5.3. The coincident one-/three-color triple factors: \(y=-2\), \(x=1/2\)

Here \(v=-3,q=3/2\), and (13) gives \(A_3=C_3=-15/2\), \(B_3=3/2\). We cannot select the all-distinct anchor pattern alone by the previous projector. Instead select the factor \(B_3\), which means the three named anchors use exactly two distinct colors. There are three choices of which pair of anchors has the repeated color, and one anchor with the other color.

For each logical vertex \(u\), add \(t\) copies of a degree-three ear on each anchor pair together with \(u\), i.e. use the three sets \(\{a_1,a_2,u\}\), \(\{a_1,a_3,u\}\), \(\{a_2,a_3,u\}\). Write \(C=C_3=A_3\), \(B=B_3\). For any of the three selected anchor patterns the product of the three ear factors for one copy of each type is
\[
 \begin{array}{c|c}
 \text{logical color of }u & \text{product}\\ \hline
 \text{distinct from both anchor colors} & BC^2\\
 \text{equal to the repeated anchor color} & CB^2\\
 \text{equal to the singleton anchor color} & B^3 .
 \end{array}                                                       \tag{15}
\]
Indeed if \(u\) differs from both colors, the repeated-color anchor pair yields exactly two colors at its ear, and the other two pairs yield three. If \(u\) equals the repeated color, its repeated anchor pair yields one color and the other pairs two. If \(u\) equals the singleton color, every triple has exactly two colors. These cases exhaust the possibilities because \(A_3=C_3\).

Divide by \((BC^2)^{tn}\); this is nonzero. The remaining factor is \((r^t)^J\), with \(r=B/C=-1/5\) and \(J\) the number of logical vertices using the repeated color plus twice the number using the singleton color. Interpolate \(t=0,\ldots,2n\) and take the constant term. Since \(r\) has infinite multiplicative order, exactly the logical partitions disjoint from both anchor colors survive.

Now each logical partition extends by exactly three allowed named anchor patterns (one for each repeated pair). The base clique contributes \(y\) for the one equal-color anchor pair, and one for every other anchor–anchor or anchor–logical interaction. The falling-factorial multiplier is \((q)_2\). Hence divide by the common nonzero factor \(3y(q)_2\); \(q=3/2\) is nonzero and \((3/2)_2=3/4\). The remaining coefficient is \((q-2)_k\), regardless of which anchor pattern was chosen.

To tune each logical pair use a degree-three ear on \(\{a_1,u,v\}\). The color of the one named anchor \(a_1\) differs from all logical colors in every selected pattern, even if this particular anchor belongs to the repeated pair. Its factors are \(A=B_3\) for equal logical endpoints and \(B=C_3\) for unlike endpoints. These values are independent of the chosen anchor pattern, so the factorization by \(3y(q)_2\) remains valid with all tuning ears attached. Their ratio \(-1/5\) satisfies (7). Take \(Y=y\), \(q'=q-2=-1/2\) and apply (8)–(9). This covers the last exceptional ratio on \(y\ne0,1\).

The generic branch of §3, the three exceptional branches §§3.1,4,5, and the excluded \(y=1\) line partition all rational points considered: \(A_2/B_2\) is rational whenever \(B_2\ne0\), and its only roots of unity in \(\mathbb Q\) are \(1,-1\). Thus no further order-of-ratio cases remain.

## 6. The forest line \(y=1\)

Take \(x\ne1\), since \((1,1)\) is easy. Put \(w=1/(x-1)\ne0\) and for an undirected graph define its weighted forest sum
\[
                 L_G(w)=\sum_{F\subseteq E:\,F\text{ acyclic}}w^{|F|}.
\]
For any connected \(G\) on \(N\) vertices, the forest-line Tutte evaluation gives
\[
                   T_G(x,1)=(x-1)^{N-1}L_G(w),                    \tag{16}
\]
since only forests survive, and for a forest \(k(F)=N-|F|\). Therefore an exact oracle gives the weighted forest sum on every queried connected split graph at the fixed nonzero rational activity \(w\).

### 6.1. Nonsingular ear: \(x\ne-1\)

With a complete core of \(n\) logical vertices, add an independent degree-two ear on \(\{u,v\}\). In a forest, if neither or just one of its edges is used, it creates no connection between core vertices and contributes
\[
                         B=1+2w\ne0 .
\]
If both edges are used, this creates a path connecting \(u,v\), contributes \(w^2\), and may be replaced by the corresponding effective core edge of weight \(w^2\). This suppression preserves acyclicity exactly: the two-edge path has a private internal vertex, and any cycle it participates in corresponds to a cycle in the resulting core multigraph, including length-two cycles of parallel effective edges. Choices of isolated or singly attached ear cannot create cycles even if their endpoint lies in a core component.

For every logical pair add \(p\) ears and for every edge of \(H\) add \(s\) additional ears. Divide by \(B^{pM+sm}\). For a core pair with \(r\) ears, a forest can select at most one connection among its base edge (weight \(w\)) and the \(r\) effective edges (weight \(w^2/B\) each). All other ear factors have been normalized to one. Thus the total effective weight of that logical pair in the forest model is \(w+r w^2/B\). For each forest \(F\) of the logical complete graph the exact normalized weight is
\[
 \prod_{e\in F}\bigl(w+(p+s{\bf1}_{e\in E(H)})w^2/B\bigr).
\]
No spurious factors arise from choosing a nonconnecting state at an unselected effective edge: these were precisely the multiplicative factors divided out globally. Consequently the normalized oracle computes the polynomial
\[
       P_H(a,b)=\sum_{F\subseteq E(K_n):\,F\text{ forest}}
                 \prod_{e\in F}(a+b{\bf1}_{e\in E(H)})
 \tag{17}
\]
at \(a=w+p w^2/B,\ b=s w^2/B\). The degrees are at most \(n-1\), and since \(w\ne0,B\ne0\), choosing \(p,s=0,\ldots,n\) provides distinct points in each coordinate. Interpolate and evaluate at \(a=0,b=1\) to obtain the number of all acyclic spanning edge subsets of \(H\), namely \(\sum_{F\text{ forest}}1\). This is #P-hard, e.g. the general JVW theorem at \((2,1)\), via the forest interpretation. The input \(H\) may be disconnected, since (17) does not require it to be connected. The query graph is always connected by its full base clique. Every independent vertex has degree two.

### 6.2. Singular ear: \(x=-1\), \(w=-1/2\)

Now \(1+2w=0\), so the previous normalization would fail. We instead use this exact cancellation to force contractions.

For each logical vertex \(u\), give it two distinct core copies \(u_1,u_2\); take the complete clique of all \(2n\) copies. Add one special degree-two ear \(z_u\) on \(\{u_1,u_2\}\). For any fixed forest choice of all other edges, and of the two-edge paths of other special ears, the choices at \(z_u\) of no edge or exactly one incident edge contribute \(1+2w=0\), with no change in acyclicity. This is because \(z_u\) appears nowhere else and an isolated or singly attached vertex creates no cycle. Thus by summing iteratively over these private ear choices, every term cancels unless **both** edges of every special ear are selected. More formally, group by the set of special ears whose both edges are selected and by all other edge choices. For each special ear outside that set, the nonconnecting three possibilities all have the same acyclicity status (the connected paths on the others are held fixed), and their sum is zero. The surviving terms have a common factor \(w^{2n}\ne0\). The forced paths form disjoint trees, one for each logical vertex, so they may be contracted in every surviving forest without changing the cycle criterion. The base clique edge \(u_1u_2\) then becomes a loop and is forbidden in any forest; each pair of distinct logical vertices has four base edges of weight \(w\), which in the effective forest model combine additively to weight \(4w\).

To tune a pair \(\{u,v\}\) add ordinary degree-three ears with neighbors \(\{u_1,u_2,v_1\}\) (choose one endpoint consistently to supply both copies). After the forced contraction, two of this ordinary ear's incident edges lead to the same logical vertex \(u\), and one to \(v\). No acyclic selection can choose both edges leading to \(u\): their two-edge cycle in the contracted multigraph corresponds to a cycle through the forced private path in the original graph. If the ear creates no connection between logical vertices, it chooses none or one of its three edges, contributing
\[
               B'=1+3w=-1/2\ne0 .
\]
If it creates a logical connection \(uv\), it chooses exactly one of its two edges to \(u\) and the edge to \(v\), giving two possibilities with combined weight \(2w^2\). A three-edge choice or a pair of edges both to \(u\) creates a cycle and contributes nothing. These statements remain valid independently for each such ear; after suppression the only further acyclicity restriction is on the effective logical core multigraph.

Add \(p\) copies of this ordinary ear for all logical pairs and \(s\) extra copies for edges of \(H\). Divide by the nonzero factor \(w^{2n}(B')^{pM+sm}\). As before, at most one effective connection for a given pair can be selected into a forest so their weights add. Now the normalized oracle computes (17) at
\[
                a=4w+p(2w^2/B'),\qquad b=s(2w^2/B').
\]
The coefficient \(2w^2/B'\) is nonzero, so the same interpolation and evaluation \(a=0,b=1\) give the unweighted forest count of \(H\). This proves #P-hardness at \((-1,1)\). All ears have degree two or three, all graph copies are ordinary distinct vertices in a complete clique or the independent set, and the multigraph contraction is only an exact weighted calculation, not an oracle query. This completes the forest-line proof.

## 7. Bit complexity and resulting uniform degree bound

All gadgets described above add vertices which are mutually independent and have prescribed subsets of the one complete core as their neighbor sets. Multiple copies of an ear are distinct vertices, not parallel edges. In the generic and zero-ratio cases the core consists of the \(n\) input logical vertices and at most three anchors; in the infinite-ratio or singular forest-line cases it has \(2n\) clones; in the order-two cases it has \(n+3\) vertices. The queried graph is connected for nonempty \(H\). Every vertex outside the core has degree at most five:
- generic ratio and nonsingular forest line: degree two;
- zero ratio: enforcing degree two and tuning degree \(j+2\le5\);
- infinite ratio: degree two or three;
- generic and coincident-color order-two branches: degree three;
- zero triple factor: degree three, four or five;
- singular forest line: degree two or three.
Thus the absolute bound five applies uniformly to every fixed hard rational point.

It remains to justify polynomial-bit-time interpolation even when we quotient signed rational values or use the auxiliary projections. For the pair tuning grids \(p,s\le M,m=O(n^2)\), the total number of ears created is \(O(n^4)\). The distinct-anchor projectors use at most two additional copies of a single ear and at most \(O(n)\) copies per logical vertex in the uniform target-disjointness filtering. Those families contribute at most \(O(n^2)\) ears. Clone enforcement and simple inequality constraints also add only polynomially many ears. The number of resulting oracle queries is polynomial: a two-dimensional pair grid, at most \(2n+1\) further values for one target-disjointness projection, and at most three constant-size anchor-projector values. The forest-line grids use only \(p,s\le n\). All graph encodings therefore have polynomial size in the input length of \(H\).

At a fixed rational point, any Tutte value of a graph of polynomial size has polynomial bit length. This follows directly from the defining sum over at most \(2^{|E|}\) terms, each a product of powers at exponent at most polynomial in the graph size and with fixed rational bases. A common denominator with polynomial bit length covers every term, and the extra \(2^{|E|}\) factor in the magnitude adds at most \(|E|\) bits. The scalar normalizations in (3), (6)–(16), the powers of the fixed rational ear factors, and the auxiliary Lagrange projector coefficients also have polynomial bit length. Every denominator divided out in the proof is explicitly checked nonzero in its branch.

Each interpolation grid coordinate is either a power \(r^p\) of a fixed nonzero rational with infinite multiplicative order, a simple affine function of an integer \(p\), or a constant-size distinct set of ear factors. The grid coordinates and powers used in interpolation matrices have polynomial bit length. Vandermonde systems of polynomial dimension with polynomial-bit rational entries can be solved by exact polynomial-time rational linear algebra: after clearing all denominators by their product the matrix has polynomial-bit integer entries, and their determinants and Cramer numerators have polynomial bit length by the determinant bound. Fraction-free elimination, for instance, has polynomial bit complexity. The number of interpolation stages is bounded by an absolute constant, so repeating this argument preserves polynomial bounds. Rational signed projections are exact linear combinations of actual oracle values; nothing requires the interpolated polynomial itself to have nonnegative coefficients.

This proves the stated deterministic polynomial-time Turing reductions to the evaluation of the hard rational Tutte point on connected split graphs with independent degree at most five. Together with the easy cases in (1) it establishes the complete rational-point dichotomy. The result concerns fixed rational points only, and no extension by informal density or continuity from rational to nonrational algebraic values is asserted.

## 8. Sources and exact prior distinctions

[JVW] François Jaeger, Dirk L. Vertigan and Dominic J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Math. Proc. Cambridge Phil. Soc. 108 (1990), 35–53, DOI 10.1017/S0305004100068936. Actual publisher abstract https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/on-the-computational-complexity-of-the-jones-and-tutte-polynomials/0EA052341269A2816C36B15380B8AA02 and full PDF https://gwern.net/doc/math/1990-jaeger.pdf . The general hard/easy rational evaluation classification, including all starting oracle hardness and all easy cases except the split chromatic line, is imported and credited.

Thomas Mannens and Jesper Nederlof, *A Fine-Grained Classification of the Complexity of Evaluating the Tutte Polynomial on Integer Points Parameterized by Treewidth and Cutwidth*, ESA 2023, actual https://drops.dagstuhl.de/storage/00lipics/lipics-vol274-esa2023/LIPIcs.ESA.2023.82/LIPIcs.ESA.2023.82.pdf . General interpolation and width-preserving transfers are important antecedents; no claim of a first Tutte interpolation reduction is made.

O. Giménez, P. Hliněný and M. Noy, *Computing the Tutte polynomial on graphs of bounded clique-width*, SIAM J. Discrete Math. 20 (2006), actual https://web.mat.upc.edu/marc.noy/uploads/2013/05/Tutte-Clique-width.pdf . Bounded clique-width subexponential algorithms concern a different class and do not provide the fixed-point split classification.

The Potts color-partition identity and series/parallel interpolation are classical. The new mechanism is retaining an actual split *simple* graph at every query and handling all rational exceptional two-neighbor ratios by exact bounded-degree anchor or clone ears. The forest-line singular case is a separate exact cancellation/contraction argument. Numerical or approximate evaluation is not considered.

The companion exact strong-orientation split theorem treats \(T(0,2)\) with a sharp independent-degree threshold of two, as well as universal-vertex hardness at degree three and the easy universal-degree-two boundary. The present proof uses a different Potts partition transfer for a complete rational-plane result; it does not duplicate that stronger sharp-degree/universal restriction at the single point. Immutable companion citation: https://github.com/blakestone-x/math/tree/06f109132a8e8a8384125794d3f1ab582341b453/Graph-Theory/LinialLasVergnasBezakovaSun-StrongOrientationCounting-SplitGraphSharpDegreeUniversalVertex-20270102 . The sharper single-point classification is retained as its own contribution. The earlier exact field Tutte evaluation phase on vertex-/twin-cover by the same author is an adjacent structural-width result, not this split-class dichotomy: rational proof https://github.com/blakestone-x/math/tree/9e683caa0990b4835fac37897dd9ada8702df226/Graph-Theory/MannensNederlofJaffkeJansen-TuttePolynomial-TwinCoverFullFPT-RationalPlaneSingleSuperexponentialPhase-20270102 ; algebraic extension https://github.com/blakestone-x/math/tree/434035abaabe2cc76296c68d09f09d356f347363/Graph-Theory/MannensNederlof-TuttePolynomial-AlgebraicComplexPlane-FullVertexTwinCoverExponentialPhase-20270102 ; exact symbolic complex extension https://github.com/blakestone-x/math/tree/8d18d019088c03b0a38d379640e8642ca10423d7/Graph-Theory/MannensNederlof-TuttePolynomial-AllFixedComplexPoints-ExactSymbolicFieldVertexTwinCoverPhase-20270102 . Their anchor interpolation ideas and exact bit-model distinctions are credited.

Scoped priority receipt: the live WRS 14,045 and AIRR 5,337 broad split-graph/Tutte evaluation title and abstract gate returned no matching exact rational or algebraic split-plane classification. Direct current targeted searches found the classical general/planar/bipartite and structural-width Tutte results, but not a complete exact fixed-point dichotomy on split graphs. The Director's complete canonical tree gate at a54a7050 found no split Tutte predecessor; the adjacent own width and strong-orientation results are credited above. Independent prior-art reviewer, discovery reviewer and Director all passed cold mathematical reconstructions of the 36,821-byte full rational manuscript, including the normalized q-zero factor, all exceptional two-neighbor ratio cases and the singular forest-line contraction, universal independent-degree bound five and bit complexity. The joint exact regression `SplitTutte-ExactRationalAndAlgebraicProjectionDiagnostic-20270102.js` (9,167 bytes) passed 113 rational branch and two-spin checks (including direct random-cluster subset checks on small actual split query graphs), seven forest subset checks for both the ordinary and forced-clone branches, and an exact quadratic-field interpolation check for the subsequent companion. The theorem rests on its proof, not the finite checks.
