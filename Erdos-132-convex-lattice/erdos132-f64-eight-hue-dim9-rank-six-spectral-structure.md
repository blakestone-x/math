# Spectral constraints for rank-six trace masks in binary dimension nine

Work in the normalized split all-root residue-\(\mathbb F_{64}\) setup with 17 digit sites of binary affine dimension nine and with all 136 unordered pair sums distinct. This includes the eight-mono-hue full-affine branch by the pinned [Sidon theorem](https://github.com/blakestone-x/math/blob/33b377bdffd6cc65d91ae90297b7951cd52ca03c/Erdos-132-convex-lattice/erdos132-f64-eight-mono-hues-sidon.md). Let an affine hue mask \(f=a+Q\) select actual graph \(G\), where \(a\in\mathbb F_2\), \(Q(x)=\operatorname{Tr}(\lambda q(x))\) is viewed as a quadratic form on digit directions, and \(q(x,y)=xy\). Assume its traced polar form on the site direction span \(W\) has rank six, the lower-rank case in the [trace pencil classification](erdos132-f64-eight-hue-dimension-nine-trace-pencil.md). Let \(R\) be its three-dimensional radical.

**Conclusions.** For intercept zero and graph weight \(m\le28\), at least three more singular than nonsingular pair steps lie in \(R\). In particular, if \(Q|_R\) is nonzero, then \(m=28\), all three singular nonzero steps of \(R\) are realized, and no nonsingular step in \(R\) is realized. If in this case the graph has three isolates, its nonisolates would induce exactly the **complement of the Fano incidence graph** on fourteen vertices. The two resulting Lagrangians force a six-steps-in-four contradiction. Thus a sparse zero-intercept rank-six mask with \(Q|_R\ne0\) cannot have three or more isolates. This excludes that subcase, not dimension nine as a whole.

## A signed quotient calculation for either intercept

Translate one occupied site to zero so that all digit points lie in \(W\). Pass to the nondegenerate symplectic quotient \(V=W/R\) of binary dimension six; denote its polar form by \(b\). The quadratic form need not descend to \(V\) if it is nonzero on \(R\); instead set
\[
                      u_v=\sum_{x\in S:\overline x=v}(-1)^{Q(x)}
\]
for each quotient class \(v\), where \(S\) is the 17-site set. Let \(F\) be the symmetric sign matrix of size 64 with entries \(F_{v,w}=(-1)^{b(v,w)}\). Orthogonality of binary characters gives \(F^2=64I\). If \(P_0,P_1\) count unordered same-quotient pairs whose difference has \(Q\)-value 0 or 1, then
\[
        \|u\|^2=17+2(P_0-P_1),\qquad
        X=u^\top Fu=\sum_{x,y\in S}(-1)^{Q(x+y)}.
\]
Indeed the traced polar value inside each class is zero, so the product of signs for two class members equals the sign of their difference. The identity for \(X\) follows from polarization on all pairs. Thus, with \(m\) the edge count of the mask graph,
\[
             X=289-4m\quad(a=0),\qquad X=4m-255\quad(a=1).
\]

The sum of the coordinates of \(u\) is odd, since there are 17 sites. Thus every coordinate of \(Fu\) is odd. All 64 entries of \(Fu\pm 8u\) have squared magnitude at least one. Since their total squared magnitudes are \(16(8\|u\|^2\pm X)\), it follows that
\[
                           |X|\le8\|u\|^2-4 .
\]
For \(a=0,m\le28\), we have \(X\ge177\); then \(177\le132+16(P_0-P_1)\) gives \(P_0-P_1\ge3\). (For \(a=1,m\le28\) the same estimate with \(X\le-143\) gives \(P_0-P_1\ge1\).)

If \(Q|_R\ne0\), it is a **nonzero linear function on the radical**, not a nondegenerate quadratic form there. Its kernel is a 2-space and has exactly three nonzero elements. Sidon implies \(P_0\le3\). The preceding zero-intercept bound forces \(P_0=3,P_1=0\), and \(\|u\|^2=23\). Thus \(X\le180\), so \(289-4m\le180\) forces \(m\ge28\). Under \(m\le28\) this gives exactly \(m=28\) as asserted.

## The case of three isolates

Suppose now that \(a=0\), \(m\le28\), \(Q|_R\ne0\), and \(G\) has three isolates. Translate to an isolate. All occupied sites now have \(Q=0\), so the graph is literal polar adjacency and \(u_v\) is the occupancy count. The three isolates are in class zero (and any occupied class-zero site is an isolate); their three differences already exhaust the \(P_0=3\) same-class pairs. Thus \(u_0=3\) and \(u_v=1\) for fourteen distinct nonzero classes \(A\subset V\), with all remaining entries zero.

Here \(m=28\), \(X=177\), and \(\|Fu-8u\|^2=112\). At coordinate zero, \(Fu(0)-8u_0=17-24=-7\) contributes 49. The 63 other entries are odd and must therefore all equal \(\pm1\). Their sum is 63, since the total coordinate sum of \(Fu-8u\) is \(64u_0-8\cdot17=56\), so all equal \(+1\). Consequently
\[
       Fu=8u+\mathbf1-8\mathbf1_{\{0\}},\qquad
       F\mathbf1_A=8\mathbf1_A-2\mathbf1+16\mathbf1_{\{0\}}.
\]
In particular all fourteen nonisolates have degree four in \(G\).

For the Cayley graph \(\Gamma\) on \(V\) with connection set \(A\), the latter Fourier identity gives its common-neighbor parameters directly. Squaring its Fourier values yields
\[
                  (F\mathbf1_A)^2=32\mathbf1_A+4\mathbf1+192\mathbf1_{\{0\}}
\]
coordinatewise (values \(6,-2,14\) on \(A,V\setminus(A\cup\{0\}),\{0\}\)). Inverting the transform shows that the convolution \(\mathbf1_A*\mathbf1_A\) is 14 at zero, 6 on \(A\), and 2 elsewhere. Thus \(\Gamma\) has parameters \((64,14,6,2)\) without assuming any abstract strongly regular graph classification.

## Two Lagrangian cliques and the residual graph

For each vertex in \(\Gamma\), its neighborhood is a 6-regular graph on 14 vertices. It has no independent triple: the local neighborhoods of three pairwise nonadjacent vertices each have size six and pairwise meet in at most one (the full graph has two common neighbors for a nonedge, one of which is the fixed vertex). Their union would have size at least \(18-3=15\), impossible. Hence the complement of this local graph is triangle-free 7-regular on 14 vertices, attaining the extremal \(14^2/4=49\) edges. It is \(K_{7,7}\): the neighborhoods of an edge's two endpoints are disjoint independent sets of size seven in the triangle-free graph, and degree seven then forces all cross edges. Thus the local graph itself is two disjoint \(K_7\) cliques.

At zero, attach zero to each of the two cliques to give subsets \(P,L\) of size eight, with \(A=P^\times\cup L^\times\). Each is a binary subspace: for \(p\in P^\times\), the translate \(p+P\) is another size-eight clique containing the edge \(0,p\), but the local split at zero makes its size-eight clique unique. Thus \(p+P=P\) and \(P\) is closed under addition; the same holds for \(L\). They are complementary 3-spaces. Fourier transforming their indicators gives
\[
       F\mathbf1_A=8(\mathbf1_{P^\perp}+\mathbf1_{L^\perp})-2\mathbf1 .
\]
Comparison with the earlier identity shows \(P^\perp\cup L^\perp=P\cup L\), and a vector subspace in a union of two subspaces must lie in one of them (otherwise the sum of vectors chosen exclusively in each lies in neither). Thus the two perpendicular spaces are \(P,L\) in some order. They cannot be swapped, since \(P\cap P^\perp=0\) would make the alternating restriction to an odd-dimensional 3-space nondegenerate. So both are Lagrangian.

The actual graph on the fourteen quotient representatives is traced polar adjacency on \(P^\times\cup L^\times\), not the above 64-vertex Cayley graph. There are no edges inside either Lagrangian, and the pairing between the two 3-spaces is nondegenerate. In dual binary coordinates the graph has parts the nonzero vectors of \(\mathbb F_2^3\), with \(x\) adjacent to \(y\) when \(x\cdot y=1\): the complement of Fano-point-line incidence.

For an optional diameter count, suppose the mask selects the actual diameter and one shorter mono hue. A same-hue four-cycle is impossible here: translate opposite digit sites to \(0,w\). Common neighbors \(p\) of the fixed hue \(z\) satisfy \(q(p)=q(p+w)=z\), hence \(\beta(p,w)=q(w)\). This is an affine \(E\)-line parallel to \(Ew\); the restriction of \(q\) to it has nonzero quadratic coefficient \(q(w)\) by all-root. Its at most two solutions are exchanged by adding \(w\), which would give a four-site binary parallelogram, contrary to Sidon. Thus each of the residual graph's 21 four-cycles must use a diameter edge. Each edge belongs to three cycles, so the diameter multiplicity would be at least seven. We next avoid any real geometric classification of these residual colorings.

## A Lagrangian coset cannot contain the six singular steps

Fix \(v\ne0\) in the quotient Lagrangian \(P\). There is one occupied site in its quotient class. Pair it with each of the three isolated sites, giving three unordered pairs whose steps are in the coset \(v+R\) of \(W\) (that is, in the preimage of \(v\) under the quotient map). Also among the seven occupied nonzero classes \(P^\times\) in \(P\), exactly three unordered pairs of distinct classes sum to \(v\): in the full 3-space there are four such pairs, and the pair \(\{0,v\}\) is the one omitted. Their three occupied representative pairs give three further steps in the same coset. The six pairs are distinct, and all six steps are distinct by Sidon.

All six steps have \(Q=0\). All their endpoints have \(Q=0\) after translation to the isolate. Their traced polar products vanish, either because one endpoint is in \(R\), or because both quotient classes belong to the Lagrangian \(P\). On the other hand, for any representative \(z\) of \(v\), the function \(r\mapsto Q(z+r)=Q(z)+Q(r)\) on \(R\) takes the two values equally often, as \(Q|_R\) is a nonzero linear functional and \(r\) is radical. Hence the coset has exactly four vectors with \(Q=0\), contradicting the six distinct steps. This eliminates the three-isolate case. There cannot be more isolates either: four isolates would already contribute six singular radical differences, exceeding the three available by Sidon.