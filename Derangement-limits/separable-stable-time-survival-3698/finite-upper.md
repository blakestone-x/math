# Stopped-hit upper transfer to finite separable permutations

**Theorem.** With \(q_n,C_{\rm sep}\) of [3663](https://github.com/blakestone-x/math/blob/1663e00d97c98e249d7fbecdbab3ed4abc43ecf1/Derangement-limits/separable-exact-derangement-prefactor-3663/theorem.md), and \(d=-\pi-4\log 2\) from the second-order killed-spine theory, one has the single-sided improvement
\[
q_n \ \le\ \frac{C_{\rm sep}}{(\log n)^2}
  \left[1+(4-2d)\frac{\log\log n}{\log n}
             +O\!\left(\frac1{\log n}\right)\right].
\]
This is not a matching second-order expansion. In particular it does not imply that \(4-2d\) is the limiting finite second-order coefficient. It leaves the previously obtained two-sided \(O((\log n)^{-1/4})\) relative bound intact and improves only its upper side.

Retain the 3663 model and let \(A_s\) be survival through the \(s\)-th positive record, \(S_s=\Pr(A_s)\) for the specified root sign. Let \(\tau\) be the first positive hit and group records into units each ending at its positive level, including the intervening preceding negative level if there is one. The first unit omits it in the positive-root case. Under the raw infinite-spine law these units are independent (the first may have a different distribution). Their side sizes have uniform tails \(O(u^{-1/2})\); the sum of any \(r\) consecutive raw units has tail \(O(r/\sqrt u)\) for \(u\ge1\), by truncation and union bound. The hit outcomes are not assumed independent; \(A_s\) is measurable through unit \(s\).

### 1. Side overflow before the first hit

Stop after unit \(\tau\wedge H\), including the first hit unit if present, and write \(L_*\) for the total side leaves seen. Use chronological blocks with indices \((m_{j+1},m_j]\), \(m_j=\lfloor H2^{-j}\rfloor\), as in the time-survival proof. If \(L_*>n/3\), there exists a block which contributes more than \(t_j=(n/6)2^{-j}\) *before or at* the stop, since \(\sum_jt_j=n/3\). Any such block occurs only if \(A_{m_{j+1}}\) holds; otherwise no part of that block is examined. Its examined size is at most the sum of the raw independent units of that block, independent of \(A_{m_{j+1}}\). The number of units is \(O(H2^{-j})\), and \(t_j\ge1\) for all nonempty blocks when, e.g., \(1\ll H\le\sqrt n\). Thus
\[
\Pr(L_*>n/3)\le
  \frac{CH}{\sqrt n}\sum_{j:m_j>0}2^{-j/2}S_{m_{j+1}}
  =O\!\left(\frac{H}{\sqrt n\,(\log H)^2}\right).
\]
For the last equality use \(S_s\ll[\log(2+s)]^{-2}\) from 3663, and split the geometric sum halfway in logarithmic time, so the early-index \(j\) part has \(\log(2+m_{j+1})\gg\log H\) and all remaining weights sum to \(O(H^{-1/4})\). Root signs have the same order. The second index category consists of early chronological units; its contribution is small by the geometric factor without a survival bound. This estimates *stopped* side leaf overflow, not the side mass of all \(H\) units if a hit happens earlier.

### 2. Variable-length cylinder comparison

Sum the disjoint raw cylinder probabilities of prefixes ending at their first positive hit \(\tau\le H\) and having at most \(n/3\) side leaves. Given any such prefix of length \(\tau\) and side total \(l\le n/3\), its terminal continuation has \(n-l\) leaves and is larger than every recorded sibling, so the prefix is realized along the unique largest-child spine of a finite tree exactly as in 3663. Its finite/infinite probability ratio is \((s_{n-l}/s_n)\rho^{-l}\ge1-C/n\) uniformly in \(l\le n/3\), with no dependence on the stopping length. Its positive hit is actual in the finite permutation: the displacements of those recorded side trees depend on the negative shifts already seen and on the fixed raw trees, not on the subsequent continuing child. Finite cylinders at different stop lengths are disjoint as well, since a finite tree's realized largest-child prefix has a unique first positive hit, regardless of whether additional unrecorded parts might have hits. We do not require that its other side trees or terminal subtree avoid zero.

Consequently
\[
q_{n,\pm}\le S_{H,\pm}+\Pr(L_*>n/3)+C/n.
\]
Set \(H=\lfloor \sqrt n/\log n\rfloor\). The overflow bound is \(O((\log n)^{-3})\). Writing \(t=\log n\), the infinite time law with its explicit log-log term gives
\[
S_{H,\pm}=\frac{v_\pm}{t^2}
  \left[1+(4-2d)\frac{\log t}{t}+O(t^{-1})\right],
\]
because \(\log H=t/2-\log t+o(1)\), \(v_+=V(0)\) and \(v_-=\mathbb E V(J)\). The half-sum of the prefactors is \(C_{\rm sep}\) by harmonicity and the root-sign symmetry. This proves the asserted one-sided bound. The terminal-hit error in the *lower* transfer is not removed by stopping the upper hit cylinders.

Attribution: Davis's critical tree representation and 3663's deterministic-length first-hit cylinder comparison and exact shape ratio remain inputs; the change here is to sum prefixes stopped at the first hit and charge side overflow only while their hit-free spine is in progress. No numerical constant or external priority claim.
