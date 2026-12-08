# No full line of the doubled hue in the scalar-\(\mathbb F_8\) norm plane

For the split **unramified** dyadic completion with residue \(E=\mathbb F_{64}\), consider the 17-point all-root branch whose active palette lies in a scalar copy of \(\mathbb F_8^\times\). The [subfield reduction](erdos132-f64-split-subfield-obstructions.md) identifies the sites with 17 distinct elements of \(E\) and hues with \(N(x+y)\), where \(N=N_{E/k}\) and \(k=\mathbb F_8\). All seven hues occur. Assume eight actual squared colors, so exactly one hue \(d\) holds two actual colors and the other six are monochromatic.

**No Hamming line of hue \(d\) can be full.** In particular each of the three directions of this hue contributes at most 16 edges on 17 sites. This eliminates the entire full-\(d\)-line occupancy subbranch; it says nothing about supports with all such lines of occupancy at most three. In particular it does not close the scalar-subfield, F64, or sextic branch.

## A full line would force squared ratio 3

A full line consists of four real points, all six of whose pairs have hue \(d\). Four planar points cannot be equidistant, so both actual colors of that hue occur. By the [four-point two-distance ratio lemma](four-point-two-color-ratios-17.md), the larger-to-smaller squared ratio \(T\) belongs to
\[
 \{\,2,\ 3,\ 2+\sqrt3,\ (3+\sqrt5)/2\,\}.
\]
The two scaled squared colors are units with the same residue, so \(\bar T=1\). This excludes \(2\) by valuation. It excludes the last candidate by reducing its equation \(T^2-3T+1=0\) at 1 in characteristic two. Finally \(\sqrt3\) cannot belong to the unramified dyadic completion: a square root \(u\) of 3 would reduce to 1, so both factors \(u-1,u+1\) would have positive integral valuation, contrary to their product 2 having valuation one. Thus the two actual squared colors of \(d\) must be \(\alpha,3\alpha\).

## Under this ratio, exactly one doubled hue in a mixed parallelogram is impossible

Let \(x,x+v,x+w,x+v+w\) be four sites with \(v,w\) independent over \(k\), and suppose precisely one of their three norm hues is \(d\). If the two opposite \(d\)-edges have the same actual color, all three opposite pairs have equal lengths, which is forbidden by the polarized-norm rectangle argument in the subfield note.

Otherwise the two opposite \(d\)-edges have squares \(\alpha,3\alpha\). In the real plane write their endpoints as \(m\pm U,n\pm V\), and put \(M=m-n\). The other two opposite pairs of edges are monochromatic. Their equalities of squared distances give \(M\cdot(U-V)=M\cdot(U+V)=0\), thus \(M\perp U,V\). Let \(r,s\) be their squared lengths. If \(U,V\) are independent over the reals, then \(M=0\) and
\[
r+s=2\bigl(\|U\|^2+\|V\|^2\bigr)=2\alpha .
\]
After the common normalization, reduction modulo the dyadic prime makes the two residues of \(r,s\) equal. They are both outside \(d\), so monochromaticity gives \(r=s\) in the original metric. This would give \(r=\alpha\), a contradiction to its hue. If \(U,V\) are parallel instead, then \((r-s)^2=16(U\cdot V)^2=3\alpha^2\). The squared-distance ratio \((r-s)/\alpha\) would put \(\sqrt3\) in the completion, again impossible. Thus, once a full \(d\)-line exists, **any binary parallelogram with independent \(k\)-directions has at least two of its three hues equal to \(d\)**.

## A full line would leave at most one site per parallel coset

Translate and scale the hypothesized full line to \(L=\mathbb F_4\) at zero and scale \(d\) to \(1\). Write the three unit-norm directions as
\[
 L,\quad L_1=\zeta L,\quad L_2=\zeta^2 L
\]
where \(\zeta\) has order nine. Let \(\pi:E\to E/L\) be the additive quotient. Suppose two sites in a distinct parallel coset form an edge of step \(w\in L^\times\). The full line \(L\) has two such unordered \(w\)-edges, represented by the two classes of \(L/\{0,w\}\). We claim at least one of them forms with the outside edge a binary parallelogram with independent \(k\)-directions and exactly one unit hue.

If the other coset does not project onto either nonzero unit axis \(\pi(L_i)\), there are no cross unit edges. Among the two full-line edge tokens, at most one has its cross displacement in \(w k\), since \(w k\cap L=\{0,w\}\). Take the other token.

If that coset projects onto a unit axis \(\pi(L_i)\), choose representatives using the decomposition \(E=L\oplus L_1\oplus L_2\). Cross unit edges occur only when the low (in \(L\)) coordinates match. Choose the full-line token whose low-coordinate class differs from that of the outside token, so neither cross hue is unit. Also \(\pi(w k)\cap\pi(L_i)=0\). For this last identity, note that \(k\cap(L+L_i)=\mathbb F_2\): applying conjugation \(x\mapsto x^8\) to \(A+B\zeta^i\) with \(A,B\in L\) uses \(\zeta^8\in L^\times\zeta^2\) and \(\zeta^{16}\in L^\times\zeta\), forcing \(B=0,\ A\in\mathbb F_2\) by the basis \(1,\zeta,\zeta^2\). Multiplication by \(w\in L^\times\) preserves both \(L\) and \(L_i\), so the claimed quotient intersection follows. This ensures the chosen parallelogram is independent over \(k\).

Both cases contradict the exactly-one-unit exclusion. Thus every other parallel coset contains at most one site.

## A diagonal quotient triple gives the final contradiction

There are 15 nonzero quotient cells of \(E/L\simeq\mathbb F_4^2\). Since the full line contains four sites and every other parallel coset at most one, the other 13 sites leave at most two nonzero quotient cells empty. Of the five \(\mathbb F_4\)-directions in that quotient, two are \(\pi(L_1),\pi(L_2)\). The remaining three **diagonal** directions have disjoint triples of nonzero values. One of these triples must be completely occupied.

Let \(x,y,z\) be the lifted sites of a completely occupied diagonal triple. Their quotient classes sum to zero, so \(p=x+y+z\in L\) is occupied. The four sites \(p,x,y,z\) form a binary parallelogram with the three nonzero difference classes of that diagonal direction. All its hues are nonunit, as every unit vector lies in \(L,L_1,L_2\). We show its two generating directions \(v,w\) are independent over \(k\). Their nonzero distinct quotient classes satisfy \(\pi(w)=\omega\pi(v)\) with \(\omega\in L\setminus\mathbb F_2\). If \(w=\lambda v\) for \(\lambda\in k\), then \(s=(\lambda+\omega)v\in L^\times\) and
\[
 \frac{v+s}{s}=\frac{\lambda+\omega^2}{\lambda+\omega}
   =\frac{(\lambda+\omega)^8}{\lambda+\omega}
\]
has norm one. Since \(N(s)=1\), \(v+s\) is unit, forcing its quotient class \(\pi(v)\) onto a unit axis (or zero), a contradiction. The resulting independent parallelogram with all hues monochromatic is forbidden by the original rectangle obstruction. This excludes the full line.

Each Hamming direction now partitions 17 sites into lines of occupancy at most three. The largest number of its edges is attained by five triples and one pair, giving 16. The optional standalone \(\texttt{node verify_f64_norm_no_full_line_17.js}\) checks the 90 parallel-pair and 144 diagonal-lift finite-field identities used here. The no-full-line inference itself is analytic; it does not depend on the previous finite four-line exclusion.
