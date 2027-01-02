# Exact joint law of the twin peaks of uniform random tree labelings, including the finite-distance offsets on full regular trees

January 2, 2027. Complete mathematical proof.

## 1. Scope and statements

A labeling of a finite tree \(G\) with \(N\) vertices is a uniform bijection from its vertices to \(\{1,\dots,N\}\). A peak is a vertex whose label exceeds those of every neighbor. On the event of exactly two peaks, write \(K_1\) for the location of the global maximum and \(K_2\) for the other peak. Define
\[
 p_G(a)=P_G(\text{exactly one peak, at }a),\qquad
 p_G^{(2)}(a,b)=P_G(\text{exactly two peaks, }K_1=a,\ K_2=b).
\]
Burdzy–Pal [BP], *Twin peaks*, Random Structures & Algorithms 56 (2020), 432–460, actual arXiv:1606.08025v2, §6 Proposition6.3 Eq.(6.1) proves the exact one-peak hook formula, and Lemma6.4(i) proves the exact two-cut multiplicity for any labeling with two peaks. Both facts are our starting point, explicitly credited. Their §7 Theorem7.2 studies a full \((d+1)\)-regular tree of depth \(k\): part (a) shows a modal ordered peak pair has its highest peak at the root for \(d\ge10\); parts (b)–(d) for \(d\ge3\) give concentration of one peak within \(O(\sqrt k)\) of the root, comparability up to constants of second-peak probabilities conditional on the first being the root, and \(|\operatorname{dist}(K_1,K_2)-k|=O_P(\sqrt k)\). Their introduction explicitly conjectures macroscopic repulsion on the two-dimensional torus; that distinct question is not addressed here. The present theorem gives the full finite-offset joint law on the regular trees, including \(d=2\), and the exact two-peak normalization.

**Theorem 1 (finite tree).** For distinct vertices \(a,b\), let \(e\) run over the edges of their unique path; let \(A_e,B_e\) be the components of \(G-e\) containing \(a,b\), respectively. Then
\[
 2p_G^{(2)}(a,b)=
 \sum_{e\in[a,b]} \frac{|A_e|}{N}\,p_{A_e}(a)p_{B_e}(b)-p_G(a).       \tag{1}
\]
Thus the complete ordered two-peak probabilities, when conditioned on exactly two peaks if this event has positive probability, can be computed by polynomial-time rational arithmetic on any tree. Pair-adjacent probabilities are zero, as they must be.

**Theorem 2 (full regular trees, exact asymptotic).** Fix an integer \(d\ge2\). Let \(G_k\) be the ball of radius \(k\) about \(o\) in the infinite \((d+1)\)-regular tree, of size
\[
 S_h=1+d+\cdots+d^h=\frac{d^{h+1}-1}{d-1},\qquad
 N_k=1+(d+1)S_{k-1},\quad k\ge1.
\]
Write \(a_0=1\), \(a_r=(d+1)d^{r-1}\) for \(r\ge1\), and set
\[
 w_0=1,\quad
 w_r=\prod_{j=1}^r\frac{1}{a_j-1},\qquad
 Z=\sum_{r\ge0}a_rw_r.
\]
For a full rooted \(d\)-ary tree of height \(h\), define its finite root-shift weights
\[
 u_{h,0}=1,\qquad
 u_{h,l}=\prod_{j=1}^l\frac{S_{h-j}}{S_h-S_{h-j}}\quad(1\le l\le h),
 \qquad Z_h=\sum_{l=0}^h d^l u_{h,l}.
\]
Set
\[
 \pi_h=(d-1)d^{-h-1},\quad
 L_h=\prod_{r=1}^\infty(1-S_h/S_{h+r})^{-1},
 \quad
 \nu_t=\sum_{h=t}^\infty \pi_h L_h\,d^{h-t}u_{h,h-t}-\pi_t,\quad
 K=\sum_{t\ge0}\nu_t.
                                                                    \tag{2}
\]
All series and products converge, every \(\nu_t>0\), and \(0<K<\infty\).
Then
\[
 P_{G_k}(\text{exactly two peaks})=
 \frac12 N_k p_{G_k}(o)\big[ ZK+O_d(kd^{-k})\big].                    \tag{3}
\]
In particular the ratio to \(N_k P_{G_k}(\text{exactly one peak})\) tends to \(K/2\).

Condition now on exactly two peaks. Write \(R_k=\operatorname{dist}(o,K_1)\), \(T_k=k-\operatorname{dist}(o,K_2)\) (height above the leaves), and \(C_k\) for the depth of the last common ancestor of \(K_1,K_2\) relative to \(o\). Then their joint law converges in total variation with error \(O_d(kd^{-k})\) to the following explicit law.

Choose a vertex \(U\) of the infinite regular rooted tree with probability \(w_r/Z\) for each individual vertex at depth \(r\). Independently, choose a nonnegative integer \(T\) with \(P(T=t)=\nu_t/K\) and an infinite ray \(\Xi\) uniformly (first edge uniformly among \(d+1\), then uniformly among \(d\) forward edges). Put \(R=\operatorname{dist}(o,U)\) and let \(C\) be the common initial-path length of \(U\) and \(\Xi\). In particular
\[
 P(R=r)=a_rw_r/Z,\qquad
 P(C\ge j\mid R=r)=1/a_j\quad(0\le j\le r)
                                                                    \tag{4}
\]
and \(C\le R\). The vertex \(K_1\), viewed in the infinite tree, itself converges in total variation to \(U\), jointly with \(T_k,C_k\); the displayed choice describes the needed spatial direction of the second peak. Thus
\[
 \operatorname{dist}(K_1,K_2)-k\ \longrightarrow_{\rm TV}\ R-T-2C     \tag{5}
\]
at the same error order. Every positive integer moment, absolute moment and real positive absolute moment of these centered distances converges. Similar moment convergence holds for \(R_k,T_k,C_k\) and their joint polynomial moments. In particular \(\operatorname{dist}(K_1,K_2)=k+O_P(1)\), a distinct strengthening of [BP, Theorem7.2(d)], for all \(d\ge2\). The actual heights, not just depth fractions, are identified. The case \(d=1\) (a path) has a different macroscopic law and is not included.

## 2. Exact finite cut accounting and hook weights

For a rooted finite tree \(G\), denote the size of the descendant subtree of a vertex \(x\) when rooted at \(a\) by \(n_a(x)\). A labeling with only peak \(a\) has every edge increasing towards \(a\): otherwise following increasing edges from a vertex on the wrong side could not reach \(a\), and finiteness would force another peak. Conversely this orientation clearly gives a unique peak. The elementary interleaving count, or [BP, Eq.(6.1)], gives
\[
 p_G(a)=\prod_{x\in G} n_a(x)^{-1}.                                   \tag{6}
\]
Indeed when \(a\) receives the largest label (probability \(1/N\)), relative rank orders in its child subtrees are independent uniform, and each must have its peak at its root. Induction gives (6). When the root moves across one edge from \(a\) to \(b\), all hook factors cancel except the two endpoints; if the component beyond that edge towards \(b\) has size \(s\), then
\[
 p_G(b)/p_G(a)=s/(N-s).                                               \tag{7}
\]
This is also exactly [BP, Eq.(6.2)].

Orient each edge of a labeled tree towards its higher endpoint. A peak has outdegree zero. Removing one edge can create at most one new peak, and never destroys a preexisting peak (it removes one outgoing edge). Therefore if both components after an edge cut have exactly one peak, the original labeling has either one or two peaks. If it has exactly two, the path between them has a unique valley: every off-path edge points towards the path because the only possible destinations of increasing paths are its two ends; hence any internal local maximum along the path would be a third peak. The path decreases and then increases, with the endpoints peaks and each internal vertex distinct in label. Exactly the two edges incident to its valley are valid cuts: deleting either makes each component have its respective original peak as its only peak; deleting any other edge separating peaks creates another peak on one side. An edge not separating the original peaks cannot be valid. This recovers the exact [BP, Lemma6.4(i)] multiplicity, including a path of length two; a path of length one cannot have peaks at both ends.

If instead the original labeling has exactly one peak \(a\), every edge cut has one-peak components, with the two component peaks equal to \(a\) and the cut endpoint on the other side. In particular, for a fixed distinct \(b\), there is exactly one valid cut with these component peaks \(a,b\): the edge connecting \(b\) to the next vertex toward \(a\).

For a fixed edge cut \(A,B\) and designated component roots \(a,b\), relative orderings of the two components in a uniform labeling are independent, and their interleaving into the global order is independent of the internal relative orders. Thus conditional on being one-peak components with those roots, the probability that \(a\) is the global maximum is exactly \(|A|/N\), because the largest of the \(N\) labels is uniformly located in the sets of a fixed size. Counting these cut events over the path, each original ordered two-peak labeling occurs twice; each original one-peak labeling rooted at \(a\) occurs once; no other labeling occurs. This establishes (1). Note in particular the subtraction is \(p_G(a)\), not \(p_G(a)+p_G(b)\) for the ordered formula. The latter is appropriate only after adding both orders.

There are at most \(N-1\) cuts. For each, its two component sizes and all hook weights can be computed by recursive subtree sizes and the edge ratio (7). Summing over all vertex pairs separated by the cut takes \(O(N^2)\) rational operations per cut, hence \(O(N^3)\) in total, with all denominators products of at most \(O(N)\) integers bounded by \(N\), and exact sums of polynomial bit length (alternatively all probabilities have common denominator \(N!\)). Normalization by the positive total \(P(\text{exactly two peaks})\) gives the conditional pair distribution; if the total is zero the conditioning is undefined and the unconditional answer remains exact. This formula is valid for every finite tree, not just regular trees.

It is convenient to rewrite (1) as an identity of finite nonnegative measures before any normalization. For each cut \(e\), on the event of two one-peak components record their two peak locations in descending order of their labels. The sum of these cut measures, less the measure from all one-peak labelings with the same recording rule over every cut, equals \(2p_G^{(2)}\) as a measure on ordered pairs. This is a signed difference of two finite measures, but their difference is exactly nonnegative. We will prove quantitative convergence of each constituent measure separately, so no estimate relies on cancellation of uncontrolled errors.

## 3. Uniform tree weights and cut ratios

In the rest of the proof write \(N=N_k\), \(p_o=p_{G_k}(o)\). The number of vertices of depth \(r\ge1\) is \(a_r\). For any depth \(r\le k\), (7) gives the root-shift weight
\[
 w^{(k)}_r=p_{G_k}(a)/p_o
      =\prod_{j=1}^r \frac{S_{k-j}}{N-S_{k-j}},
 \qquad |a|=r.                                                       \tag{8}
\]
For fixed \(j\ge1\), the ratio in a factor tends to \(1/(a_j-1)\), since \(S_{k-j}/N\to1/a_j\). We will also need uniform bounds for all finite subtrees obtained by cutting one edge.

Every cut is uniquely specified by its child endpoint \(v\), of depth \(j\) with \(1\le j\le k\). Write \(h=k-j\); then \(B_v\) is the descendant subtree rooted at \(v\), a full \(d\)-ary tree of height \(h\), and \(A_v\) is the large component containing \(o\). Its size \(N_A=N-S_h\) is at least \(1+dS_{k-1}\), since \(S_h\le S_{k-1}\). In particular \(N_A\ge(2/3)N\) for \(d\ge2\), and \(S_h/N\le C_d d^{-j}\).

For a root move down to \(a\in A_v\) of depth \(r\), the subtree size at its successive ancestor of depth \(l\) is either \(S_{k-l}\) or \(S_{k-l}-S_h\), depending on whether the deleted subtree lay within it. Each factor in the root-shift product (7), with total size \(N_A\), is nonnegative and at most
\[
 b_l=\frac{d^{-(l-1)}}{d-1}.                                          \tag{9}
\]
Indeed \(S_{k-l}\le d^{-(l-1)}S_{k-1}\), and the denominator is at least \((d-1)S_{k-1}\). The same bound applies to (8). It also applies in the \(d\)-ary tree \(B_v\), since \(S_{h-l}/S_h\le d^{-l}\) and \(1-d^{-l}\ge (d-1)/d\). The limiting factors \(1/(a_l-1)\) satisfy it too. Define \(B_0=1,\ B_r=\prod_{l=1}^r b_l=(d-1)^{-r}d^{-r(r-1)/2}\). The two sums
\[
  \sum_{r\ge0} a_r B_r<\infty,\qquad
  \sum_{r\ge0} a_r d^r B_r<\infty                                   \tag{10}
\]
and even every exponential weighting of the first sum converge by quadratic decay in \(r\). These give uniform finite bounds for \(Z, Z_h\), and all root-shift mass sums used below, uniformly for every cut and \(k\).

The exact product for the two components when rooted at \(o,v\) is
\[
 \frac{p_{A_v}(o)p_{B_v}(v)}{p_o}
   =L_{k,h}:=\frac{N}{N-S_h}
        \prod_{r=1}^{j-1}\frac{S_{h+r}}{S_{h+r}-S_h}.                 \tag{11}
\]
All hook factors outside the ancestors of \(v\) cancel exactly. The \(B_v\) hooks are unchanged, and the \(A_v\) ancestors have their descendant counts decreased by \(S_h\). This proves (11), including the empty product at the root-adjacent cut.
For every \(h\ge0,r\ge1\), \(S_h/S_{h+r}\le d^{-r}\). Hence
\[
 1<L_h\le\prod_{r\ge1}(1-d^{-r})^{-1}<\infty,\qquad
 L_{k,h}=L_h+O_d(d^{-j})                                               \tag{12}
\]
uniformly. For the approximation, the omitted infinite product over \(r\ge j\) differs from one by \(O_d(d^{-j})\) by summing its logarithms, and the root factor \(N/(N-S_h)=1+O_d(d^{-j})\); multiplying bounded factors gives (12). In particular all \(L_{k,h}\) are bounded by a constant depending only on \(d\).

A second uniform approximation will be important. Regard root-shift measures on finite components as measures on the full infinite rooted tree, extending by zero outside the component. Let \(\mu(a)=w_{|a|}\) on that infinite tree, of total mass \(Z\). Let \(\mu_A(a)=p_{A_v}(a)/p_{A_v}(o)\) on \(A_v\) and zero otherwise, and similarly \(\mu_k(a)=p_{G_k}(a)/p_o\). Then, with \(\|m\|_1=\sum_a|m(a)|\) for signed measures on the vertex set,
\[
 \|\mu_A-\mu\|_1\le C_d d^{-j},\qquad
 \|\mu_k-\mu\|_1\le C_d d^{-k}.                                      \tag{13}
\]
Here and below \(C_d\) may change but is independent of tree size or cut.

To prove (13), compare at each existing ancestor at depth \(l\) its subtree size divided by \(N\) to \(1/a_l\). Directly from \(S_i=(d^{i+1}-1)/(d-1)\) and \(N=1+(d+1)S_{k-1}\), the absolute discrepancy is \(O_d(d^{-k})\), uniformly for \(l\le k\). Replacing total \(N\) by \(N_A\) and subtracting \(S_h\) if necessary changes the fraction by at most \(C_d S_h/N\le C_d d^{-j}\). All these fractions are uniformly bounded away from one: as shown above, \(N_A\ge1+dS_{k-1}\) while a proper descendant subtree has size at most \(S_{k-1}\). The map \(x\mapsto x/(1-x)\) has bounded derivative on that range. Consequently the absolute error in each root-shift factor relative to \(1/(a_l-1)\) is \(O_d(d^{-j})\) for \(A_v\), and \(O_d(d^{-k})\) for \(G_k\). For a vertex \(a\) at depth \(r\) in the component, product telescoping and the common bounds (9) give
\[
 |\mu_A(a)-w_r|
 \le C_d d^{-j} B_r\sum_{l=1}^r b_l^{-1}
 \le C'_d d^{-j} d^r B_r.                                            \tag{14}
\]
This uses positive \(b_l\) and holds even if a modified factor is small. The full component analogue has \(d^{-k}\) in place of \(d^{-j}\). Summing over vertices converges by (10). All excluded vertices are either deeper than \(k\) or in the deleted descendant subtree, hence of depth at least \(j\). Their limiting mass is at most \(C_d d^{-j}\) by (10), using \(d^r\ge d^j\) on that tail. This proves both (13). It also proves directly
\[
 P_{G_k}(\text{one peak})/p_o=Z+O_d(d^{-k}).                          \tag{15}
\]

For cuts of height \(h\), their number is \(a_{k-h}\), and
\[
 \pi_{k,h}=a_{k-h}/N,\quad 0\le h\le k-1,\qquad
 \pi_{k,h}=\pi_h(1+O_d(d^{-k})).
                                                                    \tag{16}
\]
The infinite \(\pi_h\) sum to one, and the omitted tail is \(d^{-k}\).
Finally, the uniform bound
\[
 \sum_{h=0}^{k-1}\pi_{k,h}d^{-(k-h)}=O_d(kd^{-k})                     \tag{17}
\]
follows by substituting the geometric profile (16). This is the sole logarithmic factor in our total variation error.

## 4. Joint convergence of the two positive cut measures

For clarity we work with finite measures on the countable set of triples \((a,t,c)\), where \(a\) is a vertex of the infinite rooted tree, \(t,c\) are nonnegative integers. For any cut event recorded in §2, let \(a\) be the higher of its two component peaks, \(b\) be the other, \(t=k-|b|\), and \(c\) the depth of their common ancestor. Apply the same recording to the positive measure from one-peak labelings and subtract as in §2. Divide both measures by \(Np_o\). Call the resulting positive raw cut measure \(M_k\) and the positive one-peak compensation measure \(J_k\). Thus their signed difference is precisely
\[
 (M_k-J_k)(a,t,c)=\frac{2}{Np_o}
     P_{G_k}(\text{two peaks},K_1=a,\ k-|K_2|=t,\ {\rm LCAdepth}=c).
                                                                    \tag{18}
\]
We will prove \(\ell^1\) (twice the usual probability total variation) estimates by approximating each raw height contribution.

**Raw cut measure.** For cut \(v\) of height \(h\), by independence of the induced rank orders, the masses for peaks \(a\in A_v,b\in B_v\), before ordering, normalized by \(Np_o\), are
\[
 \frac1N L_{k,h}\,\mu_A(a)\,\mu_{B_v}(b),\qquad
 \mu_{B_v}(b)=p_{B_v}(b)/p_{B_v}(v)
             =u_{h,l},\quad l=|b|-j,\quad 0\le l\le h.               \tag{19}
\]
The small-side mass is exactly \(Z_h\) by its \(d\)-ary structure. By the independent rank interleaving, the probability that the small side contains the global maximum is \(S_h/N=O_d(d^{-j})\). Discarding that ordering loses at most \(C_d d^{-j}/N\) total mass per cut, using (10),(12), and replacing the retained multiplier \(N_A/N\) by one changes the mass by the same order. Thus we may use the ordered peak \(a\in A_v\) first, with this explicit error. On (19) replace \(L_{k,h}\) by \(L_h\) and \(\mu_A\) by \(\mu\); (12),(13) and the mass bounds give additional \(\ell^1\) error \(O_d(d^{-j}/N)\) per cut. In replacing the measure on \(a\), the original map for recording can be extended to any infinite-tree vertex using its common-prefix depth with \(b\); the original triple values are unchanged. There is no assertion that the added artificial \(a\) could actually be a peak in \(A_v\).

Average this idealized measure over the \(a_j\) possible cut vertices at depth \(j\) (the number \(a_j\) is the level size, not the random peak vertex \(a\)). At any fixed small-side depth \(l\), there are exactly \(d^l\) vertices \(b\) in each descendant subtree with identical weight \(u_{h,l}\); their mixture over uniform cut vertices is uniform at level \(j+l\) of the full tree. Indeed every level-\((j+l)\) vertex has exactly one level-\(j\) ancestor. Independently \(a\) carries mass \(\mu(a)\), since we already replaced every large-side measure by it independently of the cut position. We can realize a uniform \(b\) by the length \(j+l\) prefix of an infinite uniform ray \(\Xi\). If \(|a|\le j+l\), its common ancestor depth with \(b\) is exactly its common-prefix depth with \(\Xi\). If \(|a|>j+l\), the discrepancy in recorded \(c\) is bounded in \(\ell^1\) by twice the total mass of such \(a\), at most \(C_d d^{-j}\) by (10); the error multiplied by the bounded other weights and \(\pi_{k,h}\) is \(O_d(\pi_{k,h}d^{-j})\). This couples the ancestor coordinate to its infinite-ray value without any dependence assumption on the original two components.

The remaining recorded height is exactly \(t=k-(j+l)=h-l\). We may thus write the limiting raw measure \(M\): choose \(h\ge0\) with unnormalized mass \(\pi_h L_h\), choose \(l\) with mass \(d^l u_{h,l}\) for \(0\le l\le h\), independently choose \(a\) with mass \(\mu(a)\) and an independent probability-uniform ray \(\Xi\); record \(a,t=h-l,c=C(a,\Xi)\). By (16), replacing the finite \(\pi_{k,h}\) by \(\pi_h\) costs \(O_d(d^{-k})\) since all factors and mass sums are uniformly bounded. The absent heights \(h\ge k\) have total mass \(O_d(d^{-k})\) for the same reason. Summing the per-height errors via (17), we obtain
\[
                       \|M_k-M\|_1=O_d(kd^{-k}).                     \tag{20}
\]
In particular \(M\) has finite total mass. Its height marginal factor (before multiplying by \(Z\)) at height \(t\) is exactly
\[
 W_t=\sum_{h\ge t}\pi_h L_h d^{h-t}u_{h,h-t}.                          \tag{21}
\]

**Compensation measure.** When the original tree has one peak at \(a\), every cut yields exactly two component peaks. Their first peak is still \(a\), the global maximum. If \(a\in A_v\), the other component peak is \(v\), and its recorded height is \(h\). If \(a\in B_v\), the other peak is the parent of \(v\); this case contributes at most \(C_d d^{-j}/N\) normalized mass per cut. Indeed every such original peak has depth at least \(j\), and the total root-shift tail of \(\mu_k\) is at most \(C_d d^{-j}\) by (9),(10); its probability weight after division by \(p_o\) is exactly the corresponding \(\mu_k\) mass. Discard that case, replace \(\mu_k\) by \(\mu\) using (13), and extend the rule to all vertices \(a\) with \(b=v\); adding back any previously removed vertices costs at most the same tail plus the \(\ell^1\) discrepancy. At each height \(h\), uniform \(v\) is the length-\(j\) prefix of a uniform ray independent of \(a\), so the common-ancestor depth equals the infinite-ray prefix length except when \(|a|>j\). Again the error is bounded by \(C_d d^{-j}\) using (10). Equations (16),(17) show that the limiting compensation measure \(J\), formed by independently choosing \(a\) with mass \(\mu(a)\), \(t=h\) with mass \(\pi_h\) and a uniform ray \(\Xi\), recording \(a,t,c=C(a,\Xi)\), satisfies
\[
                         \|J_k-J\|_1=O_d(kd^{-k}).                   \tag{22}
\]
This handles the potentially non-negligible one-peak subtraction exactly; we have not approximated a small difference by subtracting two uncontrolled terms. Both raw measures had bounded total mass after division by \(Np_o\).

## 5. Difference measure, explicit normalization, and moments

Both limiting measures have the same top-vertex and common-prefix factors, independent of their respective height factor. Therefore \(M-J\) is the measure obtained by choosing independently \(a\) with mass \(\mu(a)\), height \(t\) with mass \(\nu_t=W_t-\pi_t\), and a probability-uniform ray. It is explicitly nonnegative, since the term \(h=t\) of (21) is \(\pi_t L_t u_{t,0}=\pi_t L_t>\pi_t\). The remaining terms are nonnegative. Uniform boundedness of \(L_h, Z_h\), together with \(\pi_h\)'s geometric decay, implies
\[
 \sum_{t\ge0}W_t
    =\sum_{h\ge0}\pi_h L_h Z_h<\infty,\qquad
 \sum_{t\ge T}W_t\le C_d d^{-T}.
                                                                    \tag{23}
\]
The equality is Tonelli for nonnegative terms, and the tail estimate follows because \(t=h-l\le h\), so only \(h\ge T\) contribute, with total weight per \(h\) bounded by \(C_d\pi_h\). This proves \(K=\sum_h\pi_hL_hZ_h-1\) is finite and strictly positive. Since \(\mu\) has mass \(Z\), the difference measure has mass \(ZK>0\).

By (20),(22) the signed difference of the finite cut measures is within \(\ell^1\) error \(O_d(kd^{-k})\) of this positive limiting difference. Taking total masses and using the exact equality (18) proves (3). Dividing by total masses (which stay bounded below by \(ZK/2\) for large \(k\)) preserves the error order: for finite nonnegative measures \(A,B\) with masses \(a,b>0\), one has
\[
 \|A/a-B/b\|_1\le \|A-B\|_1/a+|a-b|/a\le2\|A-B\|_1/a.
\]
The resulting distribution is exactly the product-normalized law in the theorem. Marginalizing the individual top vertex gives \(\Pr(R=r)=a_rw_r/Z\). Conditional on \(a\) at depth \(r\), its first \(j\le r\) edges coincide with the uniform ray's first \(j\) precisely with probability reciprocal to the number \(a_j\) of vertices of level \(j\), giving (4). This proves joint distributional convergence in total variation for the claimed variables, including individual \(K_1\) on the infinite vertex set.

The distance identity is deterministic:
\(\operatorname{dist}(K_1,K_2)=|K_1|+|K_2|-2C_k=k+R_k-T_k-2C_k\).
Pushing forward the joint TV bound proves (5). For moments, \(R,T,C\le R+T\) in absolute value, with \(C\le R\). By (10),(23) the limiting distribution has all polynomial moments and indeed a finite exponential moment of \(R+T\) for every fixed exponent smaller than \(\log d\). The finite variables satisfy \(0\le R_k,T_k,C_k\le k\), and the centered distance lies between \(-k\) and \(k\). For a real positive absolute moment of any such variable, or a polynomial of several of the variables, truncate the limiting variable to the finite range \([0,k]\) (or \([-k,k]\) for the centered distance); on the part where all coordinates are at most \(k\) in absolute value, the absolute moment function is bounded by \(C k^m\) for a fixed finite power \(m\). Multiplying the TV error by this bound tends to zero because \(k^{m+1}d^{-k}\to0\). On the excluded region, the limiting moments vanish by dominated convergence (indeed exponentially fast). This proves all stated moment convergences with no assumption of uniform integrability from mere weak convergence.

In addition, taking marginal limits in (15) and (3) shows the top peak conditioned on two peaks has the same limiting individual-vertex distribution as the unique peak conditioned on one peak. This strengthens the qualitative "likely to be at the root" description in [BP]; it does not assert that the root has limiting probability one. The full limiting law of the lower peak height is the nontrivial \(\nu_t/K\), and not simply the height distribution of a uniform vertex.

## 6. Prior boundary and independent review

[BP] Krzysztof Burdzy and Soumik Pal, *Twin peaks*, Random Structures & Algorithms 56 (2020), 432–460, DOI https://doi.org/10.1002/rsa.20883; actual arXiv:1606.08025v2 https://arxiv.org/pdf/1606.08025 (23 February 2017). Proposition6.3 Eqs.(6.1),(6.2) (printed pp10–11) are precisely the hook product and ratio. Lemma6.4(i) (pp11–12) gives precisely the two valid cuts, not a new multiplicity claim; we prove the ordered weighted compensation identity (1) from it and independent interleaving. Theorem7.2(a)–(d) (p17) gives the stated earlier mode/rough concentration/comparability and identifies its incompleteness explicitly before the theorem. In particular the old \(O_P(\sqrt k)\) distance result and general hook/cut method are credited. We make no claim of first macroscopic repulsion on these trees, no solution of the separate grid or torus question, and no general result for trees of heterogeneous branching. The new scope is polynomial exact all-pair finite-tree probabilities as an explicit consequence, full ordered finite-offset law, exact normalization and exponentially fast TV/moments for every fixed \(d\ge2\).

Own canonical inventory gate: actual full paths across the preexisting repository through immutable main 4f50fda60a0826336116cf3ca24656889032e68f and later refreshed path inventories contained no Burdzy–Pal Twin Peaks or two-peak tree labeling proof; exact broader Aldous–Brightwell random-poset collision packet is unrelated and was stopped separately. Current direct search at 16:44 UTC (Burdzy Pal twin peaks/regular tree/conditioned labeling/exact offsets/depth/height/distance, plus site-restricted Hexagon) returned actual [BP] and unrelated random-tree height/hook length results. Fresh 16:44 UTC native AIRR 5,406 records and cached complete WRS 14,045 title records (live endpoint previously HTTP403), two distinct normalized title/abstract queries twin peak/two local maxima/random labeling/regular tree/depth and local peak positions/rooted d-ary tree/hook length/rank distributions found no matching result. Closest WRS-P012969 concerns moments of random conditioned Galton–Watson tree distance profiles, WRS-P007956 peak positions in Pinn recursion and WRS-P009035 local maxima in Haros graphs, not the conditioned labeling of a fixed regular tree. No matching exact current theorem surfaced; scoped GREEN, not an exhaustive priority guarantee. Independent cold mathematical audits by the director, combinatorics specialist and discovery specialist all passed on the identical integrated proof. The exact standalone V8 integer diagnostic `BurdzyPal-TwinPeaks-FiniteTreeCutIdentity-ExactExhaustiveDiagnostic-20270102.js` was independently replayed: all 16 tested trees and all 178,142 labelings were enumerated, and every ordered-pair value agreed exactly with (1). The finite diagnostic corroborates the theorem, not its general proof.
