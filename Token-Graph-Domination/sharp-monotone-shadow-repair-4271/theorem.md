# Sharp additive shadow repair and a compatibility barrier

The bounds, sharp exact-shadow examples, and cover-density barrier passed a separate internal reconstruction. This does not determine the five-token second-order coefficient. Working definition follows [4265](https://github.com/blakestone-x/math/blob/c3325f2929a9f2d511bd6e5f51652663c27529a3/Token-Graph-Domination/compatible-cover-equivalence-4265/theorem.md).

## Theorem

Fix \(r\ge3\), let \(H\subseteq\binom{[m]}{r+1}\) cover every \((r+2)\)-set, and let \(M\) be the missing \(r\)-shadow of \(H\). For any \(R\subseteq M\), let \(b_H(R)\) be the fewest \((r+1)\)-sets one must adjoin to \(H\) to cover every element of \(R\) in the shadow, with no deletions from \(H\). For \(m\ge r+2\),
\[
 \frac{|R|-\binom{m}{r-1}}{r-1}
 \ \le b_H(R)\le \frac{|R|}{2}+\frac{1}{2r}\binom{m}{r-1}.
\]
The leading factors \(1/(r-1)\) and \(1/2\) cannot be improved in general. For five tokens \(r=3\), this identifies the second-order charge for every fixed base \(H\) and \(P\): \(b_H(M\setminus P)=|M\setminus P|/2+O(m^2)\).

If \(r=3\), removing at most \(\binom{m}{2}\) members from \(M\) makes it cancellative. Here cancellative means no distinct \(A,B,C\) with \(A\triangle B\subseteq C\). This is not a claim that generalized triangle plus full tetrahedron freeness already gives exact cancellativity.

### Lower and upper bounds

For any \((r+2)\)-set \(X\), all \(M\)-edges in \(X\) have a common vertex, since a selected facet \(X-v\) must avoid them all and hence every such edge must contain \(v\). In particular an \((r+1)\)-set \(S\) cannot contain all \(r+1\) missing facets: then extend by an arbitrary outside vertex. If \(S\) has \(r\) missing facets, they are \(S-a\) for \(a\) in \(S-c\), for some unique \(c\). For each \(A=S-a\), put \(B=A-c\). Its codegree in \(M\) is exactly one: the extension \(B+a=S-c\) is forbidden as the last facet, and an extension \(B+x\) with \(x\notin S\) removes the only possible common point \(c\) in the \((r+2)\)-set \(S+x\). Thus every \(M\)-edge involved in any rich \(S\) has a codegree-one \((r-1)\)-face, and there are at most \(\binom{m}{r-1}\) such distinct involved edges. All other \(R\)-edges can only be covered by additions covering at most \(r-1\) of them at once. This proves the lower bound. For the upper bound, greedily pair two remaining members sharing an \((r-1)\)-face, using their union once. The unpaired remainder shares no \((r-1)\)-face, so has size at most \(\binom{m}{r-1}/r\); cover each individually.

For \(r=3\), the rich sets are precisely copies of a tetrahedron minus one triple. A cancellative violation must have two triples sharing a pair (otherwise their symmetric difference has size at least four), and a third triple containing the remaining two vertices. Its third vertex lies either outside the union, giving the forbidden generalized triangle, or inside, giving a tetrahedron minus one triple. The deletion above removes all of the latter at \(O(m^2)\) cost in \(M\) itself.

### Sharpness

For the lower factor use \(r+1\) classes of size \(n>r\), two named core classes and \(r-1\) leaf classes. Define \(M\) as all \(r\)-transversals omitting one leaf class. If an \((r+2)\)-set has all \(r+1\) classes then at least one core class is singleton and gives a common vertex for its \(M\)-members. If it has exactly \(r\) classes then any \(M\)-member uses every class and at least one class is singleton since \(r\ge3\) (only two extra vertices); fewer classes gives no \(M\)-member. The family of all \((r+1)\)-sets avoiding \(M\) therefore covers all \((r+2)\)-sets. Its true missing shadow is exactly \(M\): any \(r\)-set outside \(M\) either lacks a core class or has at most \(r-1\) distinct classes, and extending it by a fresh vertex from a represented class preserves that property.

For each choice of the two core vertices, and label each leaf class by residues mod \(n\). Adjoin the full transversals for which the sum of the leaf coordinates is zero. Each missing facet in \(M\) extends uniquely, and there are \(|M|/(r-1)\) additions. No addition can cover more than \(r-1\) \(M\)-members even including exceptional ones: if all classes occur, there are exactly \(r-1\) facets, and with exactly \(r\) classes at most two, by only one duplicated class. Since \(r\ge3\), this attains exact \(b_H(M)=|M|/(r-1)\).

For the upper factor use \(r\) classes of equal even size \(n>r\) and all \(r\)-transversals. Any \((r+2)\)-set with \(M\)-members has a singleton class. The same avoidance cover has exact missing shadow \(M\), because a set outside \(M\) lacks some class and can be extended without that class. Any addition covers at most two \(M\)-edges, and pairing first coordinates for each choice of remaining coordinates attains \(|M|/2\). If an exact lower cover \(P\) is desired, take all \(r\)-sets outside \(M\) in either example: \(M\) has no full \((r+1)\)-clique, so \(P\) covers every \((r+1)\)-set. This \(P\) need not be minimum.

## A tripartite shadow cannot be absorbed at low extra cost

Let \(r=3\), \(m=3n\), \(M\) consist of all rainbow triples of three classes of size \(n\), \(H\) be any cover with exact missing shadow \(M\), \(C=\binom{m}{3}\), and \(t_4=\lim T(m,4,3)/C\). For any exact \((m,4,3)\) cover \(P\), write \(x=|P|/C-t_4\). Then
\[
 |M\setminus P|/C\ \ge\
   g-x-o(1),\quad
 g=\frac23(1-1/\sqrt2)+\frac29-\frac89t_4>0.0224 .
\]
Consequently \(|P|+b_H(M\setminus P)\ge T(m,4,3)+(g/2-o(1))C\). No pure additive modification of this base \(H\) can give the matching second-order correction relative to its own size. As noted in 4261, an almost full balanced rainbow shadow is not achievable by minimum \(H\); this is an obstruction to universal absorption, not the desired statement about minimum \(H\).

For a pair of classes \(A,B\), write \(p,q\) for the selected densities among triples of types \(2A,1B\) and \(1A,2B\). In a uniform \(2A,2B\) set, the event that neither \(2A,1B\) facet is selected has probability \(\frac1{\binom n2}\sum_{S\in\binom A2}\binom{n-d(S)}2/\binom n2\), where \(d(S)\) counts extensions to \(B\) in \(P\). Convexity gives at least \((1-p)^2-O(1/n)\). The other direction analogously has failure probability at least \((1-q)^2-O(1/n)\), and the two events are disjoint by the cover condition. Then \((1-p)^2+(1-q)^2\le1+O(1/n)\) and \((p+q)/2\ge1-1/\sqrt2-O(1/n)\). Summing over all class pairs, the selected density in the \(2+1\) types is at least \(\frac23(1-1/\sqrt2)-o(1)\). Within classes, there are at least \(3T(n,4,3)=(t_4/9-o(1))C\) triples. The rainbow density is \(2/9+o(1)\). Subtract these disjoint mandatory subsets of \(P\); this yields the claimed missing fraction. The bound \(t_4\le4/9\) is the standard cyclic three-part construction: take triples entirely within a part together with every triple of cyclic type \(2A,1B;\ 2B,1C;\ 2C,1A\). Every four-set either contains a within-class triple, has type \(2+2\), or has type \(2+1+1\); the listed cover handles each. For the overhead, \(x\ge-o(1)\) and the exact \(r=3\) lower repair charge gives \(x+\frac12\max(0,g-x)-o(1)\ge g/2-o(1)\).

Sources checked: [4261](https://github.com/blakestone-x/math/blob/14c4e5a5a13818b26733836d4fe774ceed6d1d0b/Token-Graph-Domination/five-token-shadow-upper-4261/theorem.md) has the greedy \(r=3\) **upper** pairing and the nonattainment of almost-rainbow \(M\) in a minimum cover. 4265 contains the full local avoidance criterion but no matching additive lower or sharp general repair analysis. [Benítez-Bobadilla et al., arXiv:2611.15124v1](https://arxiv.org/html/2611.15124v1#S3.SS2) is the compatible-cover upper source and [Suvagiya, arXiv:2612.00048v1](https://arxiv.org/html/2612.00048v1#S2) covers the four-token special case. [Keevash–Mubayi](https://people.maths.ox.ac.uk/keevash/papers/cancellative-stability-journal.pdf) for generalized triangle and cancellativity context. No priority assertion.

For five tokens, in the notation of 4265, this also gives the variational form `C_5(m) = min (|H|+|P|+|M(H)\P|/2) + O(m²)`, where `H,P` range over exact covers separately. The unconstrained minimum is at most the compatible optimum by restriction. In the other direction take an unconstrained minimizing pair and apply the proved addition bound. This reformulates but does not evaluate the five-token second order.
