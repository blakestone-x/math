# Seven-mark arithmetic mean: control up to three close marks per endpoint

December 19, 2026 UTC. Independently internally audited.

Let \(d=5\), so there are seven marks \(0,p_1,\ldots,p_5,b\), and let \(G_b\) be the homogeneous generator count. Fix \(0<u<1\), and take at least one nonempty endpoint strip of width \(b^{1-u}\), with at most three of the five interior marks in either endpoint strip. Suppose that every remaining mark is at distance at least \(\eta b\) from both true endpoints. For \(\eta>0\) fixed, this configuration class contributes a vanishing expectation to \(G_b\) along all degrees. More quantitatively the cost is \(O_u(\eta^{-5} b^{-c(u)})\) for a positive \(c(u)\), provided \(b^{1-u}\le \eta b/2\). Thus after central-window removal by a finite hierarchy of endpoint scales, the unaccounted part of the seven-mark first mean is reduced to cases with four or five interior marks close to a single true endpoint. No first mean convergence is claimed here.

## Restricting the two-free cap sum

Suppose \(0<q_1<q_2\le D\le n/2\), with the genuine zero and \(n\) endpoints. For a primitive pair let \(M=\{(z_1,z_2):q_1z_1+q_2z_2=0\bmod n\}\), let \(\Lambda=\lambda_2(M)\), and let \(U_0\asymp n/\Lambda\). The product caps can be made to satisfy, summed over all such pairs,
\[
 \sum C_1C_2\ll_\epsilon n^{2+\epsilon}D .
 \tag{L}
\]
Indeed one may cap \(q_2\) by \(O(\Lambda)\) by rounding a move consuming \(K\Lambda\) at \(q_2\) and producing \(C\Lambda\) at \(q_1\). Both endpoint completions are nonnegative because \(q_1/q_2\le1\), \((n-q_1)/(n-q_2)\le2\) and \(K\) dominates the rounding error. These are the only two free coordinates. Cap \(q_1\) by the direct circuit of size at most \(D\), or by the ordinary \(O(\Lambda n/q_1)\) geometric move. All moves strictly decrease the total of the two free exponents and apply only when at least one of the consumed variable remains, so preserve the component. Put the two positive marks in dyadic widths \(H_1\le H_2\le2D\), with dyadic \(U_0\). The rank-two exact-order rectangle bound (3897) counts \(O(n^\epsilon U_0^2 H_1H_2/n)\) possible pairs, and the rank-one bound counts \(O(n^\epsilon U_0H_1)\). In rank two multiply by the geometric caps \(n/U_0\) and \(n^2/(U_0H_1)\), giving \(O(n^{2+\epsilon}H_2)\). In rank one use \(n/U_0\) and \(D\), giving \(O(n^{1+\epsilon}D H_1)\le O(n^{2+\epsilon}D)\). Sum widths and shells. The same estimate holds without primitivity by dividing both marks and \(n\) by the exact common gcd and summing the resulting bounds; the inequality \(D\le n/2\) persists under division. The earlier unrestricted two-cap total is \(O_\epsilon(n^{3+\epsilon})\), batch 3897.

## Tall and short edges

Use the spanning-tree representation of disconnected fibers from 3896/3899/3909. Put \(R=\max(1,\lambda_5(b^{-1/5}L_b))\) for the unshifted degree-\(b\) congruence lattice, \(X=b^{1/5}R\), and \(U\asymp b^{4/5}/R\) for the dual numerator shell, so \(UX\asymp b\). The short edges \(H\le C X/\eta\) cost \(O(\eta^{-5}R^5)\) each sample by the ball count. In a tall edge, central coordinates are individually \(O(X/\eta)\) by the one-pivot clearance, so both sign supports have a fat position in an endpoint cluster. Opposite endpoint fat positions are impossible by two-coordinate clearance across a gap comparable to \(b\). Charge tall edges to their responsible endpoint cluster and reflect so it is near zero. Every far coefficient from the cluster is \(O(X/\eta)\) by two-coordinate clearance between it and a fat cluster position, using gap \(\gg\eta b\). These arguments are exactly the clearance constructions used in 3896 and 3909. If both short and tall estimates are valid, charge only once.

The one- and two-mark responsible cases already follow from 3891/3896, with at most \(\eta^{-5}\) loss and the all-\(d=5\) bounds; opposite cluster positions count as far by the preceding gap argument. For three marks let \(A\asymp p_3\), \(B\asymp p_2\) denote their two largest dyadic widths. Set \(\alpha=A/b,\beta=B/b\). If a tall fat pair contains \(p_3\), the other lower exponents have widths \(O(X/\alpha)\) because \(p_3\) is fat and its individual bound is \(O(Xb/p_3)\). The free projected width fractions are \((\alpha,\alpha,1,1)\) after solving the slab at the far true endpoint, and the pivot gap is \(n\le A\). Otherwise the width fractions are \((\alpha,\beta,1,1)\) and the gap is \(n\le B\), by the same logic at \(p_2\) (if it is not in the pivot pair, use its individual bound). The alternate modulus-\(n\) kernel has index \(n\) by primitivity; let its scaled last minimum, floored at 1, be \(S\). Midpoint rounding in this projected kernel bounds the height by \(O(bn^{1/5}S/n)\), hence gives slab thickness \(O(n^{1/5}S)\). As in 3896, count projected differences by thickening with its Voronoi cells, of volume \(n\) and radius \(O(n^{1/5}S)\), then solve slab in the far true endpoint's coordinate (row coefficient at least \(1/2\)). This costs
\[
 O\!\left(\eta^{-5}(\gamma_1\gamma_2)^{-1}(b/n)^{4/5}(R^4 S+S^5)\right),
\]
where \((\gamma_1,\gamma_2)=(\alpha,\alpha)\) or \((\alpha,\beta)\). In the short-edge ball count use the first shape with dummy width \(N=A\) and no gap restriction.

## Good exact-order shells with a slack parameter

Fix \(\xi>0\) with \(\xi<u/20\). For a dyadic gap bin \(N/2<n\le N\), the basic rank-two normalized probability count is
\[
 b^{o(1)}R_{\mathrm{shell}}^{-5}\gamma_1\gamma_2 N/b .
\]
Indeed at exact order \(\ell\mid b\) the padded numerator radius is \(U'=CU\ell/b\). Summing the gap condition over unit multipliers costs \(O(U'N)\); each full-rank rectangle of width \(W\) costs \(O(U'W/\ell)\); each unrestricted far mark costs \(O(U)\). These terms give the displayed bound by the same normalization as 3899. If the largest original \(A\) rectangle is rank one, all three low choices share its ray, and the rank-one alternative costs at most the preceding bound times \(O((U\gamma_1\gamma_2)^{-1})\). If only the \(B\) rectangle is rank one, and the second pivot class is relevant, the two narrow choices share its ray and the ratio is \(O((U\beta)^{-1})\). Padding on differencing a gap can upgrade a rank-one rectangle, in which case the same formulas improve by dropping a smaller-width deficit. In exact-order terms a chain of \(j\ge2\) rank-one factors, including the gap, has summed count \(O(b^{o(1)} (U')^{j-1}N)\); comparison with the rank-two product gives the ratio \(O((\ell/b)^{j-2}/(U\prod(\text{the other }j-1\text{ fractions})))\). Thus exact-order loss is no worse than the claimed \(b\)-level ratio.

Call a shell good if this ratio is \(\ll b^\xi\) for the chosen witness. Its weighted \(R^5\) expectation in gap class is therefore bounded by \(b^{\xi+o(1)}\gamma_1\gamma_2 N/b\), including the dyadic summation. The \(S^5\) expectation still costs \(b^{o(1)}\gamma_1\gamma_2 N/b\) with no restriction on goodness: at fixed \(n\) the nonfixed sampled coefficients have joint residue density \(O(\ell^{-4})\) for divisors \(\ell\mid n\), since unconditioned interval lengths are at least \(n\). When both pivots are internal, use the true-endpoint coefficient change \((-p_i,b-p_i)\mapsto(-p_i,b)\), after which the nonfixed coefficient tuple is an invertible triangular image of the free marks, as in 3896/3909. The fixed coefficient \(b\) gives moment \(b^{o(1)}(1+\gcd(n,b)^2/n)\); its extra fraction sums to \(O(N\tau(b))\) over the gap bin. This gives the weighted \(S^5\) bound; Hölder yields a factor \(b^{4\xi/5}\) in \(R^4S\). Thus the tall good cost is \(O(\eta^{-5}b^{4\xi/5+o(1)}(N/b)^{1/5})\), and the short good cost is \(O(\eta^{-5}b^{\xi+o(1)}(A/b)^3)\). Sum over gaps with \(N\le2A\) and over dyadic cluster widths to obtain a fixed power saving because \(A\le2b^{1-u}\).

## Exceptional ray charges

The \(k=2\) and \(k=3\) weighted ray estimates of 3896/3899 give, for \(L_W=\min(U'/|x_0|,W/y_0)\),
\[
 \sum_{(x_0,y_0),h}\gcd(y_0,b)L_W^s \ll b^{o(1)}W(U')^{s-1},\quad s\ge2,
\]
by bounding weighted tails \(L_W\ge t\) by \(b^{o(1)}U'W/t^2\). The remaining gcd factors average by \(\sum_{t\le L}\gcd(t,b)\le L\tau(b)\). For one untouched rank-two outer mark of width \(W\), its \(O(UW/b)\) possibilities times its unchanged exponent width \(O(Xb/W)\) give \(O(b)\). A far mark has \(O(U)\) possibilities times \(O(X/\eta)\) exponent width, costing \(O(b/\eta)\). Circuit moves alter only the responsible lower cluster. Count one difference per spanning-tree edge on components, solve the final uncapped ray-mark congruence in its length \(O(b)\) height box, and multiply by the corresponding gcd; the cap moves preserve degree and component identity even if the particular representative used for pivot classification changes.

If the \(B\)-box is rank one and the \(A\)-box rank two, cap \(p_1\) by the second ray multiplicity and solve the \(p_2\)-congruence. The \(L_B^3\) charge gives \(b^{o(1)}\eta^{-2}B U^2/b^2\). Exceptional \(U\ll b^{-\xi}/\beta\) (it suffices to use \(U\ll \beta^{-1}\)), together with \(U\ll b^{4/5}\), bounds this by \(b^{o(1)}\eta^{-2}\min(Bb^{-2/5},1/B)\ll \eta^{-2}b^{-1/5+o(1)}\).

If the \(A\)-box is rank one, all three lower marks have the form \(t_i y_0\). At fixed \(t_3\), the earlier unrestricted two-cap product recursion of 3897 sums the first two cap products in \(O(t_3^{3+o(1)})\). Thus the weighted ray sum uses \(L_A^4\), giving \(b^{o(1)}\eta^{-2}A U^3/b^3\). Write \(a=\log_b A\), \(h=\log_b B\), \(v=\log_b U\), allowing \(O(1/\log b)\) in exponents; this exponent is \(E_1=a+3v-3\), with \(v\le4/5\). In the first pivot class exception, or the second with \(B\asymp A\), \(v\le2-2a-\xi\). If \(E_1\ge-\xi/4\), then \(a\ge3-3v-\xi/4\); substitution gives \(5v\ge4+\xi/2\), impossible. This also covers the short-edge exceptional class.

For the second class with \(B\le A/4\), we additionally have \(t_2\le t_3/2\), since \(p_3>A/2\). Apply (L) at fixed \(t_3\), with \(D=\min(L_B,t_3/2)\), obtaining cap sum \(O(b^{o(1)}t_3^2 L_B)\). The weighted sum is \(O(b^{o(1)}\gcd(y_0,b)L_B L_A^3)\). Since \(p_3>A/2\) ensures \(L_B\le(2B/A)L_A\), the alternate cost is \(b^{o(1)}\eta^{-2}B U^3/b^3\), exponent \(E_2=h+3v-3\). Exception requires \(v\le2-a-h-\xi\). If \(E_1\ge-\xi/4\), then
\[
 E_2\le -1-a+2v-\xi\le -4+5v-3\xi/4\le-3\xi/4.
\]
Hence either charge saves a fixed power. This completes the three-mark case.

Finally choose a sufficiently small permissible exponent for the shrinking central window of 3889. In its complement choose six fixed, successively very widely separated dyadic-power annuli in distance to a true endpoint; one is empty because there are only five interior marks. More precisely use the half-open annulus ladder of 3899 with exponents \(u_{j+1}\ll u_j\), ensuring the polynomial \(\eta^{-5}\) loss is smaller than the \(\eta\)-independent power saving at \(u_j\) (take \(\xi=u_j/40\) in these estimates). This separates an active near cluster at width \(b^{1-u_j}\) from the central window of margin \(\eta=b^{-u_{j+1}}\). If each near cluster has at most three marks its contribution vanishes by the above. The remaining four/five same-end clusters are not covered by this proof.


Run `node check.cjs` for 44,869,845 mixed-shell checks, 159,899 high-pivot checks, and 2,207,919 local arithmetic checks. The finite replay supplements the estimates.
