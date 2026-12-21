# Boyer alternating odd-factor rings without length matching

**Theorem.** In the [alternating odd-cycle district](../alternating-odd-factor-rings-4258/theorem.md), allow completely arbitrary odd lengths \(a_i=|D_i|,\ b_i=|R_i|\ge7\), deleting the matched-length condition. The marks are still adjacent in donors and distinct nonadjacent in recipients. The district's robust-set polynomial dominates \(c_{\sum_i(a_i+b_i)}\). A host spanned by disjoint such districts and even cycles satisfies the ordinary Boyer path comparison in every rank, as well as the comparison of an arbitrary single suppressed host actor against an endpoint-suppressed path. This is not a universal factor-packing theorem.

## Local polynomial bounds

Use the same independent-set polynomials and witness notion as the matched-length theorem; put \(p_{-1}=p_0=1,\ c_0=2,\ c_2=1+2z\). For odd \(a,b\), set
\[
\Delta(a,b)=z^{\min(a,b)}c_{|a-b|}=c_{a+b}-c_a c_b.
\]
An active donor of length \(a=2m+1\) has adjacent blue marks and the two exterior cycle neighbors white. The remaining independent slice is \(Q_a=z^2p_{2m-3}\). For the following recipient of length \(b=2t+1\), let \(S_b=p_{2t}\) be the one-white slice and \(R_b=p_u p_v\) the two-white slice (\(u+v=2t-1\), one positive even and one positive odd). We show
\[
Q_a R_b\ \succeq\ \Delta(a,b),\qquad
Q_a S_b\ \succeq\ 2\Delta(a,b)
\tag{1}
\]
in coefficientwise order. In a path \(p_{j+2h}\succeq z^h p_j\): force the second, fourth, and so on of the appended \(2h\) vertices blue. For even \(d\ge2\), \(p_d\succeq c_d\) and \(2p_{d-1}\succeq c_d\), direct for \(d=2\), otherwise from deletion on a cycle and \(p_{d-1}\succeq z p_{d-3}\).

If \(a>b\), use the alternating path extension: \(p_{2m-3}\succeq z^{t-1}p_{2(m-t)-1}\). The two-white recipient has at least two maximum independent sets, the one-white slice has \(t+1\ge4\), each of size \(t\). Thus (1) follows using \(2p_{d-1}\succeq c_d\) at \(d=a-b\). For \(a=b\) the same recipient maxima and the donor's maximum directly prove (1) since \(c_0=2\).

If \(a<b\), put \(d=b-a\ge2\). First \(p_up_v\succeq p_2p_{2t-3}\). In fact joining the endpoints of the two paths gives \(p_up_v=p_{u+v}+z^2 p_{u-2}p_{v-2}\), counting the otherwise forbidden both-selected join. With \(u\) even and \(v\) odd, the residual product dominates \(p_{2t-5}\) by joining paths when \(v\ge3\); when \(v=1\) use \(p_{-1}=1\) and monotonicity. Comparing with the join for lengths \(2,2t-3\) proves the claim. Now
\[
p_2p_{2t-3}\succeq z^{m-1}(1+2z)p_{d-1}\succeq z^m c_d.
\]
The last inequality is direct at \(d=2\) and otherwise follows from \(c_d=p_{d-1}+zp_{d-3}\) and \(p_{d-1}\succeq z p_{d-3}\). For one white mark shorten \(p_{2t}\) via \(m-3\) appended pairs to \(p_{d+6}\). The first six vertices have four independent triples: one ends white and leaves arbitrary \(P_d\); three end blue and force the next vertex white, leaving \(P_{d-1}\). Hence
\[
p_{2t}\succeq z^m(p_d+3p_{d-1})\succeq2z^m c_d.
\]
Multiply by \(Q_a\succeq z^{m+1}\) to obtain (1).

## Run factorization

For any proper, nonempty run of active donors, interior paired recipients have two white marks and the final paired recipient has one white mark. Use (1) to get the product of the corresponding \(\Delta(a_i,b_i)\) times two. The otherwise unpaired receiver immediately before the run has one mark white and retains more than half of its cycle polynomial, by rotation of each independent-set rank. These receivers are disjoint between runs, so the factors of two compensate. With every donor active each receiver has two marks and no compensation is needed. With no donor active use the independent baseline. Distinct activity choices are disjoint because the blue adjacent pair occurs exactly in active donors. Every counted blue set has two white neighbors at each blue vertex within the district. The sum dominates
\(\prod_i(c_{a_i}c_{b_i}+\Delta(a_i,b_i))=\prod_i c_{a_i+b_i}\succeq c_{\sum_i(a_i+b_i)}\),
using that each combined length is even. The spanning and rooted conclusions are those of the matched-length theorem. The nontraceability proof for bare districts only uses mark placement and quotient traversal, not cycle lengths, so it still holds here.

**Verification.** Independently reconstructed both directions of the length comparison, all active-run cases, and the suppressed endpoint benchmark. A deterministic [BigInt check](check.mjs) covers 12,936 single- and double-white local comparisons for odd lengths 7–61, with proof independent of the finite range. Source credit: [Boyer et al.](https://arxiv.org/abs/1801.08910) and repository [4254](../one-adjacent-pair-mergers-4254/theorem.md), [4258](../alternating-odd-factor-rings-4258/theorem.md). Check December 21, 2026; no priority assertion or external review.
