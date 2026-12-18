# Sharpened quantitative finite transfer for the separable derangement prefactor

**Theorem.** For the same positive constant \(C_{\rm sep}\) identified in [3663](https://github.com/blakestone-x/math/blob/1663e00d97c98e249d7fbecdbab3ed4abc43ecf1/Derangement-limits/separable-exact-derangement-prefactor-3663/theorem.md), the uniform length-\(n\) separable derangement fraction satisfies
\[
 q_n=\frac{C_{\rm sep}}{\log^2 n}\left[
 1+O\!\left(\left(\frac{\log\log n}{\log n}\right)^{1/4}\right)\right].
\]
This sharpens the quantitative \(O((\log n)^{-1/5})\) relative remainder, not the asymptotic constant or claim of numerical evaluation. It uses 3663's existing killed-spine survival, occupation and finite transfer estimates unmodified except for the following shell estimate. Prior critical-tree enumeration and tree-to-spine representation are from the Davis work cited there.

Use the notation \(A_H,L_{\rm rec},D\) of 3663, with \(L_{\rm rec}\) the side leaves of the records and \(D\) their terminal displacement. The \(H\) positive levels use either \(H\) or \(H-1\) negative levels according to the initial sign. For a cut \(h=\lfloor\sqrt H\rfloor\) after its positive level, the early side sum \(L_0\) has
\[
 \Pr(L_0>H^2)\le C h/H
\]
by the unconditional \(C M/\sqrt t\) sum tail for \(M=O(h)\) records. We discard those histories at that absolute cost. On the rest use \(1_{A_H}\le1_{A_h}\) and condition on all early records, fixing \(L_0,D_0\) and \(A_h\). Split the remaining records into three independent groups: late positives, first half of late negatives, second half of late negatives. Each group contributes a nonnegative total side size with tail \(C H/\sqrt Q\); each negative half is of order \(H\) and separately has two-dimensional total-size/displacement atom bound \(C H^{-4}\) by 3663 (2). Late positive groups contribute zero displacement, but their raw records and total sizes are independent of both negative groups. No later survival is conditioned on.

For a prescribed atom \(L_{\rm rec}=l,D=d\) with \(l\le4H^2\), using either untouched negative half yields conditional bound \(C H^{-4}\). For a dyadic shell \(Q\le l\le 2Q\), \(Q\ge4H^2\), one of the three groups necessarily has side size at least \(Q/4\), since \(L_0\le H^2\). For any designated such group (possibly one negative half), choose a different negative half for atom control. After conditioning on all other late groups, both total target coordinates impose at most one prescribed atom on the remaining negative half. Integrating this bound over the designated large group gives \(C H^{-4}\Pr(\text{its side size}\ge Q/4)\le C H^{-3}/\sqrt Q\); sum over three possible designated groups. This is uniform in the full early prefix with \(L_0\le H^2\).

Let \(B_{m,-}(d)\) be the probability that the terminal uniform size-\(m\) tree with negative root sign hits \(d\). On \(\{L_{\rm rec}\le n/3\}\), \(m=n-l\in[2n/3,n]\) and \(|D|\le L_{\rm rec}\). For any shell \(Q\le l\le2Q\) in this range,
\[
 \sum_l\ \sum_{|d|\le2Q}B_{n-l,-}(-d)
 \ \le\ C n^{3/2}\sum_{|d|\le 2Q}h_-(d)
 \ \le\ C n^{3/2}\sqrt Q/\log Q.
\]
Indeed the Boltzmann size weights for every such size are bounded below by \(cn^{-3/2}\) and the change \(l\mapsto n-l\) is injective; apply 3663's pointwise occupation upper envelope and its sum bound. The same bound with \(Q=4H^2\) works in the initial range \(l\le4H^2\). Multiplying the small-shell bound by \(H^{-4}\) and the large-shell bound by \(H^{-3}/\sqrt Q\) gives at most \(C n^{3/2}/(H^3\log H)\) per shell. Integrate over the early prefix with \(1_{A_h}\) and use \(\Pr(A_h)=O(1/\log^2 H)\) for either root sign. Thus
\[
 \mathbb E[1_{A_H}1_{\{L_{\rm rec}\le n/3\}}
          B_{n-L_{\rm rec},-}(-D)]
 \le O(h/H)+O\!\left(
 \frac1{\log^2 H}\frac{n^{3/2}}{H^3\log H}
 \left[1+\log^+(n/H^2)\right]\right).
\]
Including the initial range once and the dyadic shells up to \(n/3\) accounts for the bracket. Any integer endpoint overlap is harmless for an upper bound.

Choose \(H=\left\lfloor\sqrt n\,(\log\log n/\log n)^{1/4}\right\rfloor\) for large \(n\). Then \(\log H=\tfrac12\log n+O(\log\log n)\), \(h/H=O(H^{-1/2})\) is negligible, and the last display is
\[
 O\left(\log^{-2}n\,(\log\log n/\log n)^{1/4}\right).
\]
The other loss for the finite lower transfer is \(\Pr(A_H,L_{\rm rec}>n/3)\): 3663 (3) before its selected substitution bounds it by \(C h/\sqrt n+C\Pr(A_h)H/\sqrt n\). It has the same error order, as does the finite sample ratio correction (in fact much smaller). Put these into its finite-to-infinite transfer and use the already proved killed-spine survival coefficient for each sign at this \(H\). Replacing \(\log H\) by \(\tfrac12\log n\) costs a relative \(O(\log\log n/\log n)\), smaller than the new remainder. The opposite upper bound is exactly 3663 with \(H'=\lfloor\sqrt n/\log^4n\rfloor\); its relative error is also smaller. Averaging signs gives the stated result.

This argument only exploits a one-half conditional concentration plus another group's tail. It does not claim optimality of this remainder or a resolved second-order term in the finite permutation law. In particular the exterior log-log coefficient of the infinite harmonic function need not transfer through the present terminal errors.
