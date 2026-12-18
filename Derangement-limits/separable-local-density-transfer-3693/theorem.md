# Separable finite transfer: remove the log-log loss with local Schröder density

**Theorem.** Using 3663's normalized killed-spine constant (C_{\rm sep}) and its finite transfer identities,
\[
 q_n = \frac{C_{\rm sep}}{\log^2 n}\bigl[1+O((\log n)^{-1/4})\bigr].
\]
The one-half conditional shell proof in [3692's finite-transfer proof](https://github.com/blakestone-x/math/blob/ffa0d2c5a357b7894ddee42f6d7be6216094bb17/Derangement-limits/separable-second-order-matching-3692/finite-transfer.md) passed a separate cold audit but carries a log-log factor. The following sharper local density bound removes it. No modification of the harmonic theorem, constant, or exact finite transfer claim.

## Local size lemma

Let (S(z)) be the generating function for Schröder shapes including one-leaf tree, so (S=z+S^2/(1-S)=z\Phi(S)) with (\Phi(w)=(1-w)/(1-2w)). At the critical point (\rho=3-2\sqrt2, s=S(\rho)=1-1/\sqrt2), one has (\rho \Phi(s)=s). The Boltzmann leaf count (N) has PGF (S(\rho z)/s). For (r\ge1,\ell\ge r), Lagrange inversion gives
\[
 \Pr(N_1+\cdots+N_r=\ell)
 =\frac{\rho^\ell}{s^r}\frac r\ell[w^{\ell-r}]\Phi(w)^\ell
 =\frac r\ell\Pr(X_1+\cdots+X_\ell=\ell-r),
\]
where (\Pr(X=j)=[w^j]\Phi(w)s^j/\Phi(s)). The equalities use (\rho^\ell \Phi(s)^\ell=s^\ell). The law of (X) has finite exponential moment, positive variance and span one (masses at 0 and 1 are positive), so standard Fourier inversion gives (sup_x\Pr(\sum_{i\le\ell}X_i=x)\le C/\sqrt\ell): near the origin the characteristic modulus is at most (e^{-ct^2}) and on the complementary compact region it is uniformly below one. Thus a size sum of (r) Boltzmann trees has atom bound (C r\ell^{-3/2}), zero when (\ell<r). The ordinary uniform (C r^{-2}) atom bound also holds by 3663 §2's square-root characteristic estimate. No limiting local theorem is assumed.

## Three conditional independent size sums

Use the 3663 record model and cut after the (h=\lfloor\sqrt H\rfloor)-th positive level. Discard early prefixes with side-leaf total (L_0>H^2) at unconditional cost (O(h/H)). For the others fix the entire early prefix, including (D_0,A_h), and use (1_{A_H}\le1_{A_h}). Condition further on arities and continuation indices of late records, not on any later hit or any late side tree. Late side-tree sizes split into three independent sums: (P) for side children at positive levels, and (U,V) for side children to the left/right of the continuing child at negative levels. The orientation convention for (D-D_0) can interchange (U,V); take (V-U). Then (L-L_0=P+U+V) and (D-D_0=V-U). Under the ordinary independent late law, outside probability (O(e^{-cH})), all three sums have a number of terms between fixed positive multiples of (H). Indeed positive record arities are at least two and have exponential tails, and each of the two binary negative categories (continuation on one side) contributes the opposite side's tree with fixed positive probability; exponential concentration applies to these counts. Upper bounds on each term count follow from the exponential moment of the total arities. Conditional on these data all relevant Boltzmann sizes are still independent and ordinary. The bad arity event can be discarded before applying any atom bounds, at absolute cost (O(e^{-cH})) since a terminal probability is at most one.

On the fixed good arity data, every ((L,D)) atom is bounded by (O(H^{-4})): after conditioning on (U), both (V) (via (D)) and (P) (via (L)) are forced, and their independent size atoms are both (O(H^{-2})). On a shell (Q\le L\le2Q, Q\ge4H^2), at least one of (P,U,V) is (ge Q/4) since (L_0\le H^2). For the branch (P\ge Q/4), condition on (U) as before and give (P)'s atom the local density bound (O(H Q^{-3/2})), leaving (V)'s uniform bound (O(H^{-2})). For (U\ge Q/4), condition on (V); (U) is forced by (D) and (P) by (L). The (V\ge Q/4) branch returns to conditioning on (U). Integration of the conditioned variable and union of branches give a uniform large-shell atom (O(H^{-1} Q^{-3/2})). This statement conditions only on the early prefix and arity/continuation data, not event intersections involving the sizes of the two independent pinned sums.

## Terminal bound and optimization

For (L\le n/3) the terminal size (n-Lin[2n/3,n]) and (|D|\le L\). In each shell, 3663's lower Boltzmann size weights and the injective substitution (m=n-L) give
\[
 \sum_{l:Q\le l\le2Q,,l\le n/3}\sum_{|d|\le2Q} B_{n-l,-}(-d)
 \le Cn^{3/2}\sum_{|d|\le2Q} h_-(d)
 \le C n^{3/2}\sqrt Q/\log Q.
\]
The same right-hand bound at (Q=4H^2) applies to the initial shell (L\le4H^2). Multiplying by its (H^{-4}) pointwise bound gives (O(n^{3/2}/(H^3\log H))); each later dyadic shell contributes (O(n^{3/2}/(H Q\log Q))) and the dyadic sum satisfies the same estimate **without log-log loss**. Restore (1_{A_h}) by integration and use (Pr(A_h)=O(\log^{-2}H)). The terminal-hit error including discarded events is
\[
 O(H^{-1/2}+e^{-cH})+O\left(\frac{n^{3/2}}{H^3\log^3 H}\right).
\]
Put (H=\lfloor\sqrt n/(\log n)^{1/4}\rfloor). The 3663 side-size lower-transfer error (O(h/\sqrt n)+O(\Pr(A_h)H/\sqrt n)) and the displayed terminal-hit error are both (O(\log^{-2-1/4} n)). Finite shape ratio error and the exact-spine relative (O(\log\log n/\log n)) are smaller. For negative initial sign, as in 3663, the exit/time bounds apply uniformly through (|J|\le H); the scaled discarded tail is (O(H^{-1/2}\log^2 H)) under the global (C V(x)+1) domination. The same upper bound with (H'=\lfloor\sqrt n/\log^4 n\rfloor) remains valid. These two inequalities and averaging signs give the claimed rate. No numerical approximation to (C_{\rm sep}), optimality of the rate, or second-order asymptotic is claimed.

Primary predecessor and spine setup: [3663](https://github.com/blakestone-x/math/blob/1663e00d97c98e249d7fbecdbab3ed4abc43ecf1/Derangement-limits/separable-exact-derangement-prefactor-3663/theorem.md) and Davis sources credited there. The local Lagrange inversion identity is elementary; the transfer improvement is conditional pinning in the three independent sums.
