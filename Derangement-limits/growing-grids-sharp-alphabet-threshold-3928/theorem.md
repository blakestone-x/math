# Growing alphabet in hidden-level pinned permutation grids

December 19, 2026 UTC. Independently internally audited. Use the fixed prescribed template model and the feasible coefficient \(F_m\) of [batch 3918](../growing-grids-hidden-singleton-levels-3918/theorem.md). At any \(k\ge4\), for \(m\ge1\), let \(q=1-1/k\). Uniformly over the number and placement of visible/hidden levels, all block lengths and interleavings, and all hidden lengths \(1\le r\le k\), there are absolute constants \(C,c>0\) such that
\[
0\le1-U/F_m\le Ck(1+m/k)\,q^m e^{cm/k^2}.
\]
The canonical anchor TV error has the same bound. In particular, for \(k\to\infty\), this error tends to zero when \(m/k\ge\log k+\log\log k+\omega_k\) with \(\omega_k\to+\infty\), and hence when \(m/k\ge(1+\varepsilon)\log k\) for fixed \(\varepsilon>0\). The threshold center is sharp uniformly over templates: for \(m/k\le\log k+\log\log k-\omega_k\) with \(\omega_k\to+\infty\), the template with no pins has \(U/F_m\to0\). Moreover the no-pin model has the sharp limit \(U/k^m\to\exp(-e^{-x})\) at \(m/k=\log k+\log\log k+x+o(1)\). The general hidden model is not claimed to have this precise threshold.

## Avoiding-word conditional bounds

Condition on every free length in the greedy factorization from 3918. Separate factors are independent; a prefix of length \(n\) is uniform among words avoiding a fixed distinct-letter pattern \(P\). Given all but one coordinate, at most two letters are excluded. In fact, each excluded letter makes a copy of \(P\) containing that position. Two possible copies must use different starts, and if their windows meet away from the modified position their forced letters there disagree, since all letters of \(P\) are distinct. Thus their windows meet only at the modified position. There are at most two such intervals of positive prescribed length (for length one, at most one). A letter absent from \(P\) is never excluded, so its conditional probability lies in \([1/k,1/(k-2)]\). These bounds continue to hold given any partial specification by averaging. They also hold in unrestricted suffixes.

For one adjacent stage pair \((j,j+1)\), if the deterministic matched letters have an inversion we are done. Otherwise use the ordered early, middle and late regions of the proof of 3918, temporarily discarding the free prefix before the first matched \(j+1\) if such an occurrence exists. Concretely the regions are before the last matched \(j\), between that match and the first matched \(j+1\), and after the first matched \(j+1\); if a corresponding match does not exist its extreme region is empty. Free prefixes and suffixes do not straddle a matched position. After discarding, early prefixes omit \(j+1\), late prefixes omit \(j\), and middle prefixes omit both. If there are \(M\) middle free positions, the chance of no inversion there, jointly with any early/late necessary omissions, is bounded by
\[
 q^{E+L}\left(q^M+\frac{M}{k-2}q^{M-1}\right).
\]
Indeed the middle has no \(j+1\) or its first \(j+1\) appears at a specified position, before which \(j+1\) is omitted and after which \(j\) is omitted. For any such specification reveal the relevant positions one at a time; each omission costs at most \(q\) and the specified hit at most \(1/(k-2)\). The same applies with zero middle positions by reading the second term as zero. The early/late omissions are necessary because of the fixed matched letters.

## Restoring the single discarded prefix

If its forbidden pattern has length at least two, replace the entire discarded prefix temporarily with independent unrestricted letters. This prefix itself lies entirely in one of the regions; even if its terminal pattern contains both boundary matches it lies wholly in the early region. Its formerly problematic targets now obey the same bounds. Return to the actual avoidance law by dividing by the probability of avoidance at length \(n\le m\). Avoiding just the first two letters of \(P\) is sufficient to avoid \(P\). Their distinct two-letter avoidance probabilities \(a_n\) satisfy \(a_0=a_1=1\), \(a_n=a_{n-1}-k^{-2}a_{n-2}\), by the no-border recurrence. Induction gives \(a_n/a_{n-1}\ge1-2/k^2\), since \(k^{-2}/(1-2/k^2)\le2/k^2\). Thus the replacement costs at most \(e^{cm/k^2}\). This yields the single-pair bound \(C(1+m/k)q^m e^{cm/k^2}\), also valid when there is no discarded prefix.

If its pattern is a singleton, it consists precisely of the first matched \(j+1\). The discarded prefix is the last portion of the middle region, since the last matched \(j\), if any, occurs in an earlier pattern. Conditional on its length \(N=n\), the letters there are independent uniform on the other \(k-1\) letters. With \(H(\ell)\) the coefficients of all other normalized free-length factors, \(D=\sum_{i=0}^m q^iH(m-i)\) and \(\Pr(N=n)=q^n H(m-n)/D\). The free suffix factor \(1/(1-z)\) makes \(H\) nondecreasing.

Given all lengths, separate the bad event into two branches. If no \(j+1\) occurs in the remaining middle positions, the protected omissions there and in early/late give cost at most \(q^{m-n}\). Otherwise, fixing the first \(j+1\) in those \(M\) remaining middle positions gives cost at most \(\frac{M}{(k-2)q}q^{m-n}\), and a necessary additional condition is that the discarded prefix contains no \(j\). Its conditional probability is \(r^n\), where \(r=(k-2)/(k-1)<q\). Conditional on the lengths, independence of the discarded prefix and remaining words permits multiplication. After averaging lengths, the first branch is at most
\[
 q^m\frac{\sum_{n=0}^m H(m-n)}{D}
 \le q^m\frac{m+1}{\sum_{n=0}^m q^n}
 \ll (1+m/k)q^m.
\]
The middle inequality is Chebyshev's sum inequality for the two nonincreasing sequences \(H(m-n)\) and \(q^n\) (expand all pairwise products of differences). The second is at most
\[
 \frac{m}{(k-2)q} q^m\frac{\sum_{n=0}^m r^nH(m-n)}{D}
 \le C(m/k)q^m
\]
since \(r<q\). Union over \(j<k\) proves the displayed upper bound. The count and TV statements follow from exactly the maximal-descent injection in 3918, which did not use fixed \(k\).

The displayed convergence follows by writing \(x=m/k\) and bounding the error by \(Ck(1+x)\exp(-(1-c/k)x)\). At \(x=\log k+\log\log k+\omega_k\), or above it, the expression tends to zero (use eventual monotonicity in \(x\), truncating \(\omega_k\) from above at \(\sqrt{\log k}\) if needed).

## Lower obstruction and the sharp no-pin threshold

For no pins every word represents concatenated increasing stage runs. If the resulting permutation has exactly \(k-1\) descents, its runs recover the stage word, and this happens exactly for the good adjacent-inversion word event of [3905](../arbitrary-block-descent-decoding-3905/theorem.md). If it has fewer, its minimal decomposition into increasing nonempty runs has \(r\le k-1\) runs and can be assigned in order to any \(r\) of the \(k\) stages, giving at least \(\binom{k}{r}\ge k\) different words, because \(m\ge1\) so \(r\ge1\). Thus \(U/k^m\) differs from the good-word probability by at most \(1/k\). The sharp threshold for that good-word event is proved in [3905](../arbitrary-block-descent-decoding-3905/theorem.md) by Poissonized neighboring-pair factorial moments and monotone depoissonization. The good-word probability increases when independent letters are appended. Below the stated threshold center minus \(\omega_k\), bound its limsup by the critical limit at any fixed offset \(x\), then let \(x\to-\infty\). This proves the sharp uniform threshold center. No claim is made for a union over unknown templates.

Run `node check.cjs`: 405,812 one-hole contexts, 2,633,673 substitutions, 168 exact regional bounds, 25,377 no-pin words and 3,198 exact singleton averaging checks. The threshold derivation uses the analytical bounds, not extrapolation from these replays.