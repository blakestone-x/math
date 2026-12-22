# Rare Palm lower tail of ordinary background; UI for regularized isolated log gain

Use deterministic starts in the earlier rare-entrance setting with reciprocal compact mass \(0<m_0\le W/L^2\le M_0\), weighted bulk fraction \(\nu_N([1/4,1/2])\ge c_0>0\), and \(\Pr(\tau\le T_0)\ge c_1 S\). All bounds below are uniform over these starts. Write \(B_t\) for the \(g\)-projection of actual selected descendants of all initial roots except the initial winning root, and \(W^{g}_t\) for total \(g\)-projection. On conditioning on \(\tau\le T_0\), for \(T=O(L^2)\) with \(T\ge T_0\),
\[
 \Pr\bigl(\inf_{t\le T}B_t<cW\mid\tau\le T_0\bigr)
 \le C\bigl(L^2e^{-c'L}+L^{3-B_*}\bigr),
\tag{1}
\]
where \(B_*>7\) is the coefficient in the narrow lower cutoff \(-a_-\), \(a_-=\lfloor L-B_*\log_2L\rfloor\), and \(c,c',C>0\). This is a lower bound even at retrospective random times after entrance.

For each root index \(j\), delete that initial root and run the full unselected forest of all other roots, killed at \(-a_-\) or \(H=K+1\). It is genuinely retained in the corresponding portion of the actual selected tree throughout \(0\le t\le T\) on the full-additive safe event, whose failure costs \(O(S L^{3-B_*})\). Its exact sine test is \(\tilde g(x)=2^x\sin[\pi(H-x)/(H+a_-)]\). On its strip \(g(x)\ge \frac{H+a_-}{H+\lfloor L\rfloor}\tilde g(x)\ge \tilde g(x)/2\), by monotonicity of sinc on \((0,\pi)\). For a fixed time \(t\le T\), let \(Y_v\ge0\) denote the \(\tilde g\)-projection from a surviving initial root \(v\ne j\). They are independent over initial roots. Their sum of means is at least \(cW\) by bulk mass, the exact sine eigenfunction (its eigenvalue to power \(t\) stays bounded below), and deletion of a single root of weight at most one.

To bound second moments, a parent at distance \(z\ge1\) to the upper wall has variance of next summed sine weights at most \(C4^{H-z}(z+1)^2/L^2\), since offspring number is bounded. Use the eigenfunction compensator, bounded up to \(T\), and orthogonality of martingale increments. Integrated expected parent visits at distance \(z\) from a root at \(x\) are at most \(2^{x-H+z}\,2z\) by the tilted half-line Green function. Hence
\[
 \sum_{v\ne j} E[Y_v^2]\le C W\left(1+2^H/L^2\right);
\]
the squared root means use \(w_v^2\le w_v\), and the variance bound uses the summable series \(\sum_{z\ge1}2^{-z}z(z+1)^2\). For nonnegative independent variables with total first moment \(M\) and second-moment sum \(V\), \(\Pr(\sum Y_v\le M/2)\le \exp[-M^2/(8V)]\), from \(e^{-u}\le 1-u+u^2/2\) and exponential Markov with parameter \(M/(2V)\). Here \(M^2/V\ge c' W L^2/2^H\ge c''L\). Take a union bound over \(t\le T\). For each \(j\) this narrow-forest failure event depends only on the other roots, so it can be multiplied by the independent full \(j\)-root hit bound \(w_j2^{-K}\). Summing over possible winning roots and adding the safe-retention failure, then dividing by the actual hit probability lower bound, proves (1).

For \(t_\tau=\tau+\lfloor b_1L^2\rfloor\le T\), use the **regularized** isolated increment
\[
 G_N=\log\frac{W^g_{t_\tau}+e^{-L}W}{B_{t_\tau}+e^{-L}W}.
\]
This observable is always nonnegative, and deterministically \(G_N\le C L\): there are at most \(N\) selected particles and \(g\le C2^K/L\), comparable to \(W\) on this compact range. On the exceptional event in (1) the expected contribution is \(o(1)\). On its complement the denominator is at least \(cW\). For the \(W^g\)-supremum after hit, at entrance the actual raw mass has conditional first moment \(O(W+2^K)\) and the linear \(K-x\) weight has conditional first moment \(O(W(K+\mu)+2^K)\), by [the entrance-background bound](../4332-entrance-background-tightness/theorem.md) plus the conditional \(O(1)\) mean top multiplicity of 4328 (which contributes raw \(2^K\) and zero linear \(K-x\) weight). Starting a full forest from that entrance cloud and charging any upper hit at \(H_R=K+R\) by additive Doob yields conditional exception probability \(C2^{-R}\). On no such hit the actual process is dominated by its genuine upper-killed forest, where \(g(x)\le(C/L)2^x(H_R-x)\) and the latter harmonic mass admits Doob. Thus
\[
 \Pr(\sup_{\tau\le t\le T}W^g_t>M W\mid\tau\le T_0)
 \le C2^{-R}+C(1+R)/M .
\]
With \(R=\lceil\log_2 M\rceil\) this is \(O((1+\log M)/M)\); constants are uniform in \(R\ge1\) since the harmonic comparison of \(g\) to \(2^x(H_R-x)/L\) has an absolute constant. Consequently on good denominator the positive logarithms have uniform integrable tails. Together with (1) this proves uniform integrability of \(G_N\) under the specified quenched Palm conditioning. Any already verified limiting distribution of its isolated increment therefore transfers to an expectation on this compact range. This does **not** assert finite expectation of an unregularized ratio on events where the background is empty, and does not remove the reciprocal mass cutoff or handle consecutive regenerative events.

The harmonic second moment, independent-root Chernoff bound and floor on the log ratio were independently checked.