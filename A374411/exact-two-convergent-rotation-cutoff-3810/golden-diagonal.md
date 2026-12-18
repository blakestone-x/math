# Golden near-convergent diagonal: exact finite cutoffs at the upper edge

A corollary of [the exact two-convergent theorem](theorem.md). The golden evaluations were checked independently; the companion checker verifies exact examples on both stated diagonals.

For the golden slope (either \(\alpha=(\sqrt5-1)/2\) or its reflection), write \(p=F_{j-1},q=F_j,Q=F_{j+1}\). Then for all sufficiently large \(j\)
\[
 R_\theta(Q-1)=q^2+p^2+2q+p .
\]
Moreover, for sufficiently large even \(j\),
\[
 R_\theta(Q-2)=q^2+p^2 .
\]
The other parity for \(Q-2\) is not asserted.

## Exact generic arc count at a convergent length

For a convergent denominator \(d\), successor \(S\), and \(\beta=\|S\theta\|/\|d\theta\|\), let \(J_j=jS+\lceil j\beta\rceil d\) (\(j\ne0\)). For an integer \(h\ge2\) and \(n\ge d\), every generic clockwise length-\(\|d\theta\|\) arc in the ambient size-\(n\) orbit contains at least \(h\) labels if and only if
\[
             n\ge hS+\lceil h\beta\rceil d.
\]
Indeed, the minimum must occur just after a left endpoint crosses an ambient label \(z\); between such events, new labels can only enter. Orient so the signed \(d\) step is positive and the \(S\) step negative. If \(z+d\) is available, the local count in the endpoint argument of the dual theorem gives at least \(h\) once \(n\ge\max_{1\le t<h}(J_{h-t}-J_{-t})\), which is at most \(hS+\lceil h\beta\rceil d\). If \(z+d\) is unavailable then \(z>n-d\); no positive \(J\) is available (the smallest is \(S+d>d\)), and no point enters on the right precisely at this exit. The count is the number of negative \(J\)'s in range, at least \(h\) exactly when \(z+J_{-h}\ge1\). The first such \(z=n-d+1\) gives the threshold \(d-J_{-h}=hS+\lceil h\beta\rceil d\), proving both directions. Reflection does not change the minimum.

## Golden evaluation

All subsequent error ratios equal \(\alpha\), and \(\alpha F_j=F_{j-1}+(-1)^{j-1}\alpha^j\). Put \(r=q-p\). For \(k\in\{Q-1,Q-2\}\), the parameters in the dual theorem give \(A=0,\sigma=\|p\theta\|\). The leading coefficients give \(M_r<M_q\) for large \(j\), since
\[
 \frac{M_q}{q^2}\to1+\alpha^2,\qquad
 \frac{M_r}{q^2}\to(\alpha^{-1}-\alpha^2)\frac{\sqrt5}{\alpha^{-2}}
                 <1+\alpha^2 .
\]
For example these limits follow from \(q\|q\theta\|\to1/\sqrt5\), \(\|r\theta\|/\|q\theta\|=\alpha^{-2}\), and \(M_d=(k-d+2)/\|d\theta\|+O(d)\). Alternatively the first limit follows directly from the displayed finite formulas below.

If \(k=Q-1\), then \(m_q=p+1\), and \(\lceil(p+1)\alpha\rceil=r+1\). Its fractional part is near \(\alpha\) and is not a record minimum because the earlier index 2 has smaller fractional part. Thus \(M_q=(p+1)Q+(r+1)q=q^2+p^2+2q+p\). The dual-theorem \(h_0=q+1\) (its second term dominates for large \(j\)). The exact arc threshold at \(d=p,S=q\) for this \(h\) is \((q+1)q+\lceil(q+1)\alpha\rceil p=q^2+p^2+q+p<M_q\). Thus the gate holds.

If \(k=Q-2\), then \(m_q=p\). The correction is exactly \(r\): when \(\alpha p=r+\epsilon_p\) with \(\epsilon_p>0\), the tiny positive fractional part is a strict record minimum by convergent best approximation and the correction is \(\lceil p\alpha\rceil-1=r\); if \(\epsilon_p<0\), its fractional part is near 1 and not a record, giving \(\lceil p\alpha\rceil=r\). So \(M_q=pQ+r q=q^2+p^2\). Here \(h_0=q\). When \(j\) is even, \(\alpha q=p-\alpha^j\), and its ceiling is \(p\). Therefore the generic arc threshold equals \(q^2+p^2=M_q\). Again the gate holds. For odd \(j\) the arc threshold exceeds \(M_q\) by \(p\); this proof does not cover that case.

Exact examples: \(p=13,q=21,Q=34\), \(k=33\), gives cutoff 665, with exact generic minimum \(22\) and last collision at 664 in the dual checker.
