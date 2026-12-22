# All of the rare leading Jensen loss is tight on bounded relative-mass states

Use the two critical lattice laws, their stationary relative clouds and the [exact leading loss split](../4350-leading-speed-exact-split/theorem.md). Write \(L=\log_2N\), \(W_t\) for absolute additive mass in one fixed frame, \(F_t\) for the integer maximum, \(W_{\mathrm{rel},t}=W_t2^{-F_t}\), and
\[
 J_t=-E[\log U_t\mid\mathcal F_t],
\]
where \(U_t\) is the full candidate mass ratio at the next reproduction. Then \(J_t\ge0\), \(L^2 E J_t\to\kappa/2\) and \(J_t\le C P_{2,t}\) with \(P_{2,t}=\sum_{j}(2^{X_j(t)}/W_t)^2\), by the bounded mark variance and the Taylor curvature on \([1/2,4]\).

**Theorem.** The scaled stationary Jensen expectation is tight in the following precise sense:
\[
 \lim_{w\to\infty}\limsup_{N\to\infty}
       L^2 E[J_0\,\mathbf1_{\{W_{\mathrm{rel},0}>w\}}]=0.
\]
In particular,
\[
 \lim_{w\to\infty}\liminf_{N\to\infty}
       L^2 E[J_0\,\mathbf1_{\{W_{\mathrm{rel},0}\le w\}}]=\kappa/2.
\]
Thus all of the leading rare Jensen slowdown can be recovered by studying bounded-relative-mass states and then increasing the bound. For each fixed \(w\), these are vanishing-probability events of probability at most \(C w^2/L^2\) by [4352](../4352-rare-bounded-mass-carriers/theorem.md). This is tightness of an expectation-weighted rare measure; it is not uniform integrability of the individual scaled \(L^2J_0\), which tends to zero in probability while its expectation is nonzero.

**Proof.** Fix \(T=\lfloor bL^2\rfloor\) for \(b>0\). The block uniform-integrability theorem of 4350 proves that the full log-mass range \(\sup_{0\le t\le T}|\log(W_t/W_0)|\) and the accumulated predictable selected log loss \(A_T=\sum_{t<T}-E[\log(W_{t+1}/W_t)\mid\mathcal F_t]\) are uniformly integrable. In particular \(\sum_{t<T}J_t\le A_T\) is uniformly integrable.

For constants \(0<m<1<M\), define the good path event \(G=\{m\le W_t/W_0\le M,\ 0\le t\le T\}\). Its probability tends uniformly to one as \(m\downarrow0,M\uparrow\infty\), by the tight log range. Conditional on the initial cloud, set the integer upper level \(K=\lceil\log_2(MW_0)\rceil+1\). This is initial-measurable. On \(G\), all selected particles through the block have positions strictly below \(K\). Hence their genealogies, using their actual labels, are subsets of the full unselected root forest killed at first contact with \(K\). This deterministic inclusion on \(G\) does not require independence of \(G\) and the forest. Initial roots are below the wall as well.

When \(W_{\mathrm{rel},t}>w\), on \(G\) the maximal selected position obeys \(2^{F_t}<MW_0/w\), so all positions are at most \(K_w=\lfloor\log_2(MW_0/w)\rfloor\). Consequently
\[
 P_{2,t}\,\mathbf1_{\{W_{\mathrm{rel},t}>w\}}\mathbf1_G
 \le (m W_0)^{-2}\sum_{\substack{v\ {\rm alive\ in\ upper\!-\!killed\ forest}\\
                        \text{at }t,\ X_v\le K_w}}4^{X_v}.
\]
For \(w\ge1\), \(K_w<K\). The exact halfline Green function for the nearest-neighbor tilted simple walk killed at \(K\) bounds the integrated expected visits of the killed forest at any \(y<K\) by \(2(K-y)W_0 2^{-y}\), by additive many-to-one and the bound \(2\min(K-y,K-x)\le 2(K-y)\) for every initial root at \(x\). Summing the preceding display over \(t<T\), extending the right side over all nonnegative times, and taking the conditional expectation yields
\[
 E\left[\mathbf1_G\sum_{t<T}P_{2,t}\mathbf1_{\{W_{\mathrm{rel},t}>w\}}
       \mid\mathcal F_0\right]\le
 \frac{2}{m^2W_0}\sum_{y\le K_w}2^y(K-y)
 =\frac{2^{K_w+2}}{m^2W_0}(K-K_w+1)
 \le C\frac{M}{m^2}\frac{1+\log w}{w}.
\]
Here \(2^{K_w}\le MW_0/w\) and the difference \(K-K_w\) is at most \(3+\log_2 w\). This conditional bound is uniform over every initial cloud; it uses no compact mass restriction, no rate of stationary mixing, and no independence of the path event.

By \(J_t\le CP_{2,t}\) and stationary shape,
\[
 L^2E[J_0\mathbf1_{\{W_{\mathrm{rel},0}>w\}}]
 =\frac{L^2}{T}E\sum_{t<T} J_t\mathbf1_{\{W_{\mathrm{rel},t}>w\}}
 \le\frac{L^2}{T}\left(C\frac{M}{m^2}\frac{1+\log w}{w}
                         + E[A_T\mathbf1_{G^c}]\right).
\]
For fixed \(m,M\) the first term vanishes as \(w\to\infty\). Uniform integrability of \(A_T\) then allows \(m\downarrow0,M\uparrow\infty\), proving the first assertion. The exact leading Jensen expectation from 4350 gives the second.

The geometric Green calculation, pathwise label inclusion, adaptation of the upper wall to the initial mass, and integrated uniform-integrability step passed independent audit. This theorem does not give the bounded-mass limiting measure itself, nor its next-order correction.