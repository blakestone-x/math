# A constant minimum short-shaft length suffices for comb nondomination

Fix any integer \(K\ge1\). Use the two-shaft comb of [4312](https://github.com/blakestone-x/math/blob/11e690de5c04b54c2ba88fc540da78c18936691d/Tree-Homomorphisms/balanced-comb-nondomination-4303/mesoscopic-shorter-shaft.md): hub \(X\) has two shafts of lengths \(K(h_j+1)\), each with a pendant tooth at depth \(K,2K,\ldots,h_jK\). The neighbor \(Y\) of \(X\) has \(n=h_1+h_2\) balancing leaves. Write \(E=(K+2)n+2K+1\) for the number of edges and \(s\) for the shorter shaft length.

**Theorem.** For every fixed \(K\) there are finite \(s_K,m_K\) and \(c_K>0\) such that whenever the target edge count \(m\ge m_K\) is odd, \(s\ge s_K\), and \(m\le E\le m+c_Ks\), this comb does not dominate the \(m\)-edge path in the normalized homomorphism-density order. Thus the geometric lower cutoff \(s\ge A_K\sqrt m\) of 4312 is replaced by a constant depending only on \(K\). No conclusion is made for the finitely many shaft lengths below \(s_K\), for other tree families, or about the universal linear upper threshold.

The proof uses the exact folded forest LP of [4281](https://github.com/blakestone-x/math/blob/11e690de5c04b54c2ba88fc540da78c18936691d/Tree-Homomorphisms/folded-boundary-layer-4281/theorem.md), based on [Behague–Crudele–Noel–Simbaqueba, Theorem 2.15](https://arxiv.org/html/2305.16542v2). The new ingredient counts high-level components in actual discrete maps, not just continuum marginal profiles.

## Exact high-component bound for any source tree

Suppose a certificate exists for a source tree with \(E\) edges and target with odd \(m\). Work with a random folded homomorphism on levels \(0,\ldots,(m-1)/2\), loop only at the top. Put \(e=E/m\) and \(\varepsilon=e-1\). Each folded nonloop edge has expected load \(2e\), and each folded vertex level has expected occupancy at most \(2e\). For a nonloop cut index \(i\), let \(C_-(i)\) and \(C_+(i)\) be the numbers of components of the preimages of levels at most \(i\) and greater than \(i\), counting an empty preimage as zero. Let \(B_i\) count crossing edges, so \(\mathbb E B_i=2e\). Euler's formula in the source tree gives \(C_-+C_+=1+B_i\). The expected size of the low preimage is at least \(E+1-2e((m-1)/2-i)=1+e(2i+1)\). The expected number of source edges inside the low preimage is \(2ei\), because those edges are exactly the ones landing on the first \(i\) folded nonloop edges. Hence \(\mathbb E C_-\ge1+e\), and
\[
 \mathbb E C_+(i)\le e,\qquad
 \mathbb E (C_+(i)-1)_+\le \varepsilon+\Pr(C_+(i)=0)
          \le \varepsilon+\frac{2i}{m}. \tag{1}
\]
For the last bound, an empty high preimage forces all \(E\) edges to be among the bottom \(i\) folded edges, whose expected load is \(2ei\). At equality \(E=m\) only source leaves can map to folded level zero: the level-zero preimage is independent, so \(C_+(0)-1=\sum_{f(v)=0}(\deg(v)-1)\), and (1) forces the sum to vanish almost surely. More generally the probability that any nonempty superlevel preimage up to cut \(q\) disconnects is at most \((q+1)\varepsilon+q(q+1)/m\).

We also use the following orientation version of the Euler count: root the source at a vertex mapped above \(i\), and orient every edge away from that root. Each oriented edge from a level at most \(i\) to a level above \(i\) starts a separate nonroot high component. In particular \((C_+(i)-1)_+\) counts exactly these upcrossing edges. This uses uniqueness of the path to the root in the tree.

## The sublinear regime

It suffices first to exclude every feasible sequence with
\[
 s\longrightarrow\infty,\qquad s/m\longrightarrow0,\qquad
 \delta/s\longrightarrow0,\qquad \delta=E-m\ge0. \tag{2}
\]
Suppose such certificates exist. Let \(J_X,J_Y\) be the folded levels of \(X,Y\); let \(B_{\rm sh},B_{\rm lo}\) be the folded tip levels. The long length is \(L_{\rm lo}=K(h_1+h_2+2)-s\), so \(L_{\rm lo}/m\to K/(K+2)\). Put \(\beta=1/(K+2)\), and write
\[
 \alpha_*=\frac{K}{(K+1)(K+2)},\qquad C_*=\frac{2K}{K+1}.
\]
The degree of \(Y\) is \(n+1\asymp_K m\), and each folded level has expected degree load at most \(4e\). Thus the mass at any one \(Y\) level is \(O_K(1/m)\), and the same holds for \(X\) since \(|J_X-J_Y|\le1\).

Call integer sequences \(z\) admissible if \(z\to\infty,\ z=o(s),\ \delta/z\to0\). There are admissible sequences by (2). Every admissible \(z\) admits a smaller admissible \(z'=o(z)\), for example \(z'=\lfloor\sqrt{z(\delta+1)}\rfloor\). Define
\[
 g=\inf_{\text{admissible }z}\liminf \Pr(B_{\rm lo}\le z)\in[0,1].
\]
In particular, at every smaller admissible \(z'\) the liminf is at least \(g\).

Fix an admissible \(z\), and put \(A=\{J_X\le z-2\}\). Partition \(A\) into the following three events with probabilities \(p_0,p_2,p_1\):
- \(A_0\): the long shaft never exceeds \(z\);
- \(A_2\): each shaft has some vertex above \(z\);
- \(A_1\): the long shaft exceeds \(z\) and the short shaft never does.

On \(A_1\) choose a source root on the long shaft with level above \(z\). Along the short shaft (oriented away from \(X\)), at least \((s-z)/2\) edges move up one level: its length is \(s\), it begins at \(J_X\le z\), ends nonnegative, and has no loops since all its levels are at most \(z\). Every such edge is a separate nonroot high component for its lower-end cut, by the orientation count. Thus (1) yields
\[
 p_1\frac{s-z}{2}\le(z+1)\varepsilon+\frac{z(z+1)}m,\qquad
 p_1=o(z/m). \tag{3}
\]
On \(A_2\) the two high shafts give distinct high components at cut \(z\), separated by \(X\). If the high preimage is empty, then the long shaft stays at most \(z\) and \(J_X\le z\). Apart from \(A_0\) this can occur only when \(J_X\in\{z-1,z\}\), of probability \(O_K(1/m)\). Again by (1),
\[
 p_2\le\varepsilon+\Pr(C_+(z)=0)\le p_0+o(z/m). \tag{4}
\]

Now use the expected load on the bottom \(z+1\) folded edges, exactly \(2(z+1)e\). On \(A_0\) all edges except the short shaft and its teeth are in this block: the long shaft is at most \(z\) and its teeth at most \(z+1\); \(Y\) and its leaves are at most \(z\) because \(J_X\le z-2\). This contributes \(E-O_K(s)\) edges, so in particular \(p_0=O_K(z/m)=o(1)\). On \(A_2\), count the balancing star of \(n+1\) edges (including \(XY\)); it is entirely in the block.

Additionally, on \(A_0^c\cap\{B_{\rm lo}\le z'\}\), count the first \(z-z'\) long-shaft edges from the tip and their attached teeth. The distances from the tip force the shaft sites there to be at most \(z\) and the teeth at most \(z+1\). Spacing \(K\) gives at least \((1+1/K)(z-z')-O_K(1)\) edges in this group. This contribution does not overlap those counted on \(A_0\), and on \(A_2\) it is disjoint from the balancing star. Taking expectations, using \(p_0=o(1)\) and the definition of \(g\), gives
\[
 p_0+\beta p_2
 \le \left(2-(1+1/K)g+o(1)\right)\frac{z}{m}. \tag{5}
\]
Here the \(o(1)\) may be taken as a nonnegative vanishing upper error, since the probability at \(z'\) has liminf at least \(g\). To justify replacing the coefficient of \(p_0\) by \(1\), first normalize by \(m\) and use \(p_0=O_K(z/m)\); likewise (4) bounds \(p_2\), while \((n+1)/m\to\beta\).

Because \(0<\beta<1\), (4)–(5) imply
\[
 \Pr(J_Y\le z)
 \le\left(\frac{2[\,2-(1+1/K)g\,]}{1+\beta}+o(1)\right)\frac zm . \tag{6}
\]
Indeed \(p_0+\beta p_2\ge(1+\beta)(p_0+p_2)/2-o(z/m)\), and (3) handles the remaining event. The gap from \(A\) to the \(Y\)-CDF costs only \(O_K(1/m)\), as the hub levels differ by at most one and have one-level masses \(O_K(1/m)\).

Use the uniform packet charge inequality (1) of [4312](https://github.com/blakestone-x/math/blob/11e690de5c04b54c2ba88fc540da78c18936691d/Tree-Homomorphisms/balanced-comb-nondomination-4303/mesoscopic-shorter-shaft.md), with \(t=z/m\). In their notation,
\[
 I_{G_{\rm sh}}(t)+I_{G_{\rm lo}}(t)+\alpha F(t)\ge Ct-O_K(1/m),
\]
where \(F(t)=\Pr(J_Y/m\le t)\), the \(G\)'s are the tip CDFs, \(I_G(t)=\int_0^tG(u)\,du\), and \(\alpha\to\alpha_*, C\to C_*\). This inequality is independent of 4312's \(s\ge A_K\sqrt m\) hypothesis; it is the packet argument prior to that assumption. The possible one-level CDF convention costs \(O_K(1/m)\) here. We have \(G_{\rm sh}(t)=o(1)\) since \(B_{\rm sh}\le z\) forces \(J_Y\le z+s+1=o(m)\), whose probability is \(O_K((z+s+1)/m)\). Divide by \(t\), use \(I_G(t)\le tG(t)\), substitute (6), and let \(m\to\infty\). At every admissible \(z\) this yields
\[
 \liminf \Pr(B_{\rm lo}\le z)
 \ge C_*-\frac{2\alpha_*}{1+\beta}\,[2-(1+1/K)g]
 = \frac{2K+2g}{K+3}.
\]
Taking the infimum over these sequences gives \(g\ge2K/(K+1)\), impossible when \(K\ge2\).

For \(K=1\) it forces \(g=1\). Choose any admissible \(z\); with probability \(1-o(1)\) the long tip is at most \(z\). Then every source vertex off the shorter shaft and its teeth is within distance \(L_{\rm lo}+2\) from that tip, and maps below or at level \(z+L_{\rm lo}+2=(1/3+o(1))m\). Consequently \(E-o(m)\) edges land in that low block with probability \(1-o(1)\). Its expected edge load is only \((2/3+o(1))E\), contradiction. This excludes (2) for every \(K\).

## Fixed constants and the remaining regime

The exclusion of (2) implies there is a fixed integer \(j_K\) such that no certificate exists in the simultaneous range \(s\ge j_K,\ s/m\le1/j_K,\ (E-m)/s\le1/j_K\). Otherwise picking a certificate for every integer \(j\) in these ranges with \(j\) in place of \(j_K\) would give exactly (2). Set \(s_K=j_K\), and choose \(c_K\le \min\{1/j_K,1/[1000(K+2)]\}\). For the remaining case \(s/m>1/j_K\), take \(m_K\) sufficiently large that \(s\ge A_K\sqrt m\) as in 4312. Its existing theorem handles this case. Exact forest LP duality then gives genuine nondomination in the claimed range. The constants here are existential; this does not purport to compute the first failing finite shaft length.

The discrete component bound, disjoint edge accounting, (K=1) endpoint case, and uniform two-shaft threshold were independently reconstructed and cold-checked. The final section proves the extension to every fixed number of shafts. No external peer-review or priority claim.

## Extension: arbitrary fixed number of unequal shafts

In fact the same theorem holds for every fixed \(p\ge2\) of shafts, with \(s\) now the **second-longest** shaft length and constants allowed to depend on \(p,K\). Define the comb exactly as in [4308](https://github.com/blakestone-x/math/blob/11e690de5c04b54c2ba88fc540da78c18936691d/Tree-Homomorphisms/balanced-comb-nondomination-4303/unequal-shafts.md), with \(E=(K+2)n+pK+1\). In the sublinear sequence (2), use the longest and second-longest shafts in the event definitions and the count (3). No restriction is placed on the remaining shafts; the lower bound on components only improves in their presence. In \(A_0\) ignore all edges in the other \(p-1\) shafts and their teeth, totaling \(O_{p,K}(s)=o(m)\) edges. The low-edge-count inequality and the bootstrap are then unchanged. If \(K=1\), the final long-tip-distance contradiction similarly ignores all \(p-1\) shorter shafts.

For clarity, the finite packet boundary inequality in this generalization is
\[
 \sum_{j=1}^p I_{G_j}(t)+\alpha F(t)-(p-2)I_F(t)
 \ \ge\ Ct-O_{p,K}(1/m).
\]
It is the same proof as equation (1) in 4312: use the uniform weight on the first \(\lfloor mt\rfloor\) cuts in the weighted packet bound, with total variation twice the reciprocal of the number of cuts. The error after scaling is \(O_{p,K}(1/m)\), just as in 4312. The residual hub charges are \(+1\) at \(Y\) and \(1-p\) at \(X\), whose CDFs differ at most \(O_{p,K}(1/m)\) since adjacent and \(Y\)'s degree is \(n+1\); these leave the displayed term \(-(p-2)I_F\). The packet degree \(2K+2\), total \(n\) packets, and star degree \(2n+O(1)\) do not change. This finite approximation to the 4308 limit inequality can thus be used at \(t=z/m\), even when \(t\to0\). Drop the nonpositive term when giving a lower bound on the remaining sum. All tip CDFs except the longest are \(o(1)\) there, since their distances to \(Y\) are at most \(s+1=o(m)\). This justifies the same bootstrap.

To obtain fixed constants for \(p\), suppose for each integer \(j\) one could find a certificate with \(m\ge j\), \(s\ge j\), and \((E-m)/s\le1/j\). Since two shafts have length at least \(s\), \(s\le E/2\), hence \(E/m\to1\). Pass to a subsequence where \(s/m\) converges. If the limit is zero, the extended proof of (2) contradicts feasibility. If the limit is positive, the second-largest tooth proportion is bounded below, so these proportions lie in a compact subset of the simplex avoiding all vertices. Then 4308 contradicts feasibility as \(E/m\to1\). This proves the asserted constants uniformly over all shaft proportions for each \(p,K\).
