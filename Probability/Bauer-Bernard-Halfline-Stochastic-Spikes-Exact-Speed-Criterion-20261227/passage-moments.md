# Exact first-two-moment counterpart of the halfline stochastic-spike criterion

AI-assisted companion dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.

Use all notation and hypotheses of parent §2, but not its extra Eq3. Fix \(0<y<z\), let \(r_\epsilon=s_\epsilon(y),\,l_\epsilon=s_\epsilon(z),\,d_\epsilon=l_\epsilon-r_\epsilon>0,\,J_\epsilon=\lambda_\epsilon^2/(2Z_\epsilon)\to J>0\), and write \(F_\epsilon(r)=\mu_\epsilon((-\infty,r])\). Eventually \(0<r_\epsilon<l_\epsilon\). Define scale-tail energy
\[
 \mathcal E_\epsilon=\int_{-\infty}^0 F_\epsilon(r)^2dr\in[0,\infty].
\]
Then the exact asymptotic first and second moments, allowing infinite second moment, are
\[
 \mathbb E T_\epsilon=\frac{d_\epsilon}{J_\epsilon}+o(1), \tag{1}
\]
\[
 \mathbb E T_\epsilon^2
 =\frac{2d_\epsilon}{J_\epsilon^2}
       \bigl(l_\epsilon+\mathcal E_\epsilon\bigr)+o(1). \tag{2}
\]
In (2), if \(\mathcal E_\epsilon=\infty\), the second moment is exactly infinite; the additive \(o(1)\) refers to the finite bounded residual, not subtraction of infinities.

Thus first moments always converge to the source target even when the weak law is false; the parent's counterexample has \(T_\epsilon\Rightarrow0\) but \(ET_\epsilon\to(q(z)-q(y))/J>0\). This is genuine loss of UI. The intended Eq16 of BB (correcting the integrand's dummy upper argument from z to u as in its inequality following Eq17) is precisely **equivalent** to convergence of the second moment to the predicted mixture's second moment \(2(q(z)-q(y))q(z)/J^2\). If the scale-tail energy converges along a subsequence to positive finite L, the excess second moment is exactly \(2(q(z)-q(y))L/J^2\); if it diverges, second moments diverge. The analogous variance statement follows from (1). This distinguishes the source's sufficient variance regularity from the weaker sharp distribution criterion.

Proof. Brownian time change from parent §3 represents
\[
 T_\epsilon=(2J_\epsilon)^{-1}\int_{(-\infty,l_\epsilon)}
                 L_{H_{l_\epsilon}}^u\,\mu_\epsilon(du)
\]
for a standard BM beginning r_\epsilon. The label at the killing level contributes zero. Brownian killed Green \(G_l(r,u)=2(l-\max(r,u))\) for \(r,u<l\) and Kac moment identities were established in parent §4, using finite-interval truncation and monotone convergence, for arbitrary positive measures. Therefore directly
\[
 ET_\epsilon=J_\epsilon^{-1}
    \int_{u<l_\epsilon}(l_\epsilon-\max(r_\epsilon,u))\mu_\epsilon(du),
\]
\[
 ET_\epsilon^2=\frac2{J_\epsilon^2}
  \iint_{u,v<l_\epsilon}
  (l_\epsilon-\max(r_\epsilon,u))(l_\epsilon-\max(u,v))
  \mu_\epsilon(du)\mu_\epsilon(dv).
\]
The first integral differs from \(d_\epsilon\) by at most \(d_\epsilon\mu_\epsilon((r_\epsilon,\infty))=o(1)\) since \(\mu_\epsilon([a,\infty))\to0\) for every fixed a>0. This property follows solely from original x-space invariant concentration and local scale convergence.

In the second integral split
\[
 l_\epsilon-\max(u,v)
 = l_\epsilon-\max(0,u,v)+[-\max(u,v)]_+ .
\]
The first part, multiplied by \(l_\epsilon-\max(r_\epsilon,u)\), is bounded by \(l_\epsilon d_\epsilon\) on its integration domain, and for \(u,v\le\eta<r_\epsilon\) differs from \(l_\epsilon d_\epsilon\) by at most \(\eta d_\epsilon\). Outside this event mass is at most \(2\mu_\epsilon((\eta,\infty))\to0\); the excluded region where u or v≥l_\epsilon has vanishing mass too. Let ε→0 then η→0 to conclude that part equals \(d_\epsilon l_\epsilon+o(1)\). The second part is nonzero only when both u,v<0, when the first factor is exactly \(d_\epsilon\) and the integration restriction holds automatically. Layer cake and Tonelli give
\[
 \iint[-\max(u,v)]_+\,\mu_\epsilon(du)\mu_\epsilon(dv)
 =\int_{-\infty}^{0} F_\epsilon(r)^2dr=\mathcal E_\epsilon .
\]
Endpoint convention makes no difference after dr integration. This proves (2), including infinite energy.

Finally for fixed δ>0 one has \(s_\epsilon(\delta)\to q(\delta)>0\). In the source's intended Eq16 integral, change variable \(r=s_\epsilon(u)\):
\[
 \int_0^\delta\pi_\epsilon([0,u])^2\,ds_\epsilon(u)
 =\int_{-\infty}^{s_\epsilon(\delta)} F_\epsilon(r)^2dr
 =\mathcal E_\epsilon+\int_0^{s_\epsilon(\delta)}F_\epsilon(r)^2dr
\]
for all sufficiently small ε. The final integral lies between 0 and \(s_\epsilon(\delta)\to q(\delta)\), and \(q(\delta)\to0\) as δ→0. Hence the corrected condition with limsup ε and subsequent δ↓0 is equivalent to \(\mathcal E_\epsilon\to0\). Since \(d_\epsilon/J_\epsilon^2\) converges to a strictly positive constant, (2) gives exact equivalence to second-moment convergence. This also implies \(\mu_\epsilon\Rightarrow\delta_0\) by the parent's energy/left-tail bound, so gives the full weak spike limit and second-moment convergence together. Weak convergence alone does not force energy convergence for arbitrary weakly convergent measures (e.g. shrinking mass at a receding negative location); no separate construction realizing that strictness by one fixed smooth a,b,c is asserted here.

This companion does not modify the parent theorem or invent the classical Green/Kac identities. It identifies the exact second-moment obstruction in the actual source scaling and explains the counterexample's mean despite degenerate weak limit. No external publication.
