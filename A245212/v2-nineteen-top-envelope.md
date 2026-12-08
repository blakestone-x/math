# Dyadic exponent nineteen: a parity-guarded exponent envelope at \(p=b=19\)

**Theorem.** Suppose \(524288\cdot19^{19}q^cr^d\) belongs to [OEIS A245212](https://oeis.org/A245212) for distinct odd primes \(19<q<r\), \(c,d\ge1\), and \(q\le521{,}791\). Let
\[
 m=524288\cdot19^{19},\quad H=H(m),\ S=\sigma(m),\ W=2U(m),\ \lambda=H/W,\ \nu=S/W,\ \gamma=\lambda L_q.
\]
Then:
* if \(q\le100{,}000\), then \(c\le3\);
* if \(100{,}000<q<130{,}457\), then \(c\le103\);
* if \(130{,}457\le q\le521{,}791\), the last-base separator is \(R=1+\lfloor2\gamma/(1-\gamma)\rfloor\); for \(r\le R\) one has \(c\le31\), and for \(r>R\) one has \(c\le98\).

This is a conditional exponent bound, not by itself a complete exclusion below the high fringe. Its [standalone checker](verify_v2_nineteen_top_envelope.js) uses exact endpoint arithmetic and no sweep over exponents, \(q\) in the long prime interval, or \(r\).

## A reusable parity test for a frozen last gap

For \(Y=q^c,\ w=q-1,\ C=c+1,\ D=d+1\), use the [scaled last gap](v2-eleven-high.md):
\[
 \mathcal H=P_0+H/Y,\quad \mathcal S=Q_0-Sw/Y,\quad P_0=Hq(wC-1),\quad Q_0=Sqw,
\]
\[
 g=D(WCw^2-\mathcal H)-\mathcal S>0,\quad N=(D-1)\mathcal H+\mathcal S,\qquad r=\lceil N/g\rceil .
\]
Here \(v_2(H)=1,\ v_2(S)=3,\ v_2(W)=24\). In the frozen gap \(g_0=D(WCw^2-P_0)-Q_0\), the first bracket has valuation \(v_2(H)=1\): \(P_0\) is an odd multiple of \(H\), whereas \(WCw^2\) is divisible by \(2^{26}\). Therefore \(g_0=0\) would require
\[
 v_2(D)=v_2(S)+v_2(w)-v_2(H)\ge3.
\]
In particular \(D=2,3\) are excluded all at once. More generally the same argument works whenever \(v_2(W)+2>v_2(H)\) and \(v_2(S)+1-v_2(H)\ge2\); then \(g_0=0\) forces \(D\ge4\). No assumption that the mixed limit is below the target is required.

Use the branch envelopes \(C\le C_+,\ D\le D_+,\ CD\le K\), and \(q_{\min}\le q\le Q,\ r\ge R_{\min}\). Put
\[
 \bar N=(HK+S)Q^2,\qquad \bar R=2(\bar N+1)+1,
\]
and choose \(d_0\ge3\) with \(R_{\min}^{d_0}>8HQ^2C_+\) and \(R_{\min}^{d_0-1}>8SQ^2\). Require \(S(q-1)>H d_0\); the endpoint comparison at 65,536 verifies this for the two branches in which we apply the following cutoff. Define
\[
 Y_0=\max\left(
 2(D_+H+SQ),\, W,\, C_+,\, 2(S+HC_+),\,
 4(HD_++SQ)\bar R^2,\,8(Hd_0+SQ)\bar R^{d_0-1}
 \right).
\]
If \(Y>Y_0\), the frozen \(g_0,N_0\) approximate \(g,N\) with errors below \(1/2\), and \(N_0\le\bar N\). Consequently \(g_0\ge0\). If \(g_0=0\), the parity test gives \(d\ge3\), while positivity gives \(g=(Sw-DH)/Y=\eta/Y\) with \(\eta>0\). Since \(N>P_0>Sw\ge\eta\), one has \(r>Y\). The prime-ray divisor \(r^d\mid (r-1)\sigma(mq^c)-H(mq^c)\) has a nonzero bracket: vanishing would force \(r\mid W C\) at a solution, impossible because \(r>Y>\max(W,C)\) and \(r\ne q\). The absolute bracket is bounded by \(2rY(S+HC_+)\). Thus \(r^{d-1}\le2Y(S+HC_+)<Y^2\), contradicting \(d\ge3\) and \(r>Y\). Hence \(g_0\ge1\), \(g>1/2\), and \(r<\bar R\).

If \(d\ge d_0\), freeze both \(q,r\) in the identity. The resulting integer is nonzero because its \(H\)-term has valuation 1 and the other terms have valuations at least 5 and 28. The \(q\)-error is bounded by \((HD_++SQ)\bar R^2/Y<1/4\); the \(r\)-error is bounded by \(HQ^2C_+/r^d+SQ^2/r^{d-1}<1/4\). If \(d<d_0\), retain \(r\) and freeze just \(q\). The sole correction numerator \(H H(r^d)-Sw\,\sigma(r^d)\) is negative because \(H(r^d)\le(d+1)\sigma(r^d)\le d_0\sigma(r^d)\); hence the frozen integer is nonzero at a solution. But its absolute error is at most \(2(Hd_0+SQ)\bar R^{d_0-1}/Y<1/4\). In both cases integrality yields a contradiction. This proves \(Y\le Y_0\).

## Exact envelopes on the three branches

Let \(\Delta=W-H>0\) and \(M=H+S\). The mixed gap is positive precisely when \(q<W/\Delta\). The crossing lies strictly between 130,448 and 130,449; the last prime below it is 130,447, the first above it 130,457.

* In the positive branch use \(C<F(q):=Hq/[(q-1)(W-\Delta q)]\) and the mutual prime-ray bound \(D\le F_++1+\lceil\log_{q_{\min}}(2M(F_++2))\rceil\), where \(F_+\) is an integral upper bound on \(C\). The real \(F(q)\) decreases before \(\sqrt{W/\Delta}\) and increases after, so its maximum on any interval is at an endpoint. On \([23,100000]\), the two floors are 1 and 4, proving \(c\le3\). On the remaining positive branch the maximum is at 130,447, giving \(C_+=83110,D_+=83119,K=6908020090\), with \(q_{\min}=R_{\min}=100000,Q=130447\). The exact cutoff above gives \(d_0=10\), bit length 1715 for \(Y_0\), and \(100000^{104}>Y_0\), so \(c\le103\).
* In the bounded negative branch \(r\le R\), with \(R\le4037234951\) at \(q=130457\). The [uniform last-two bound](uniform-last-two.md) works throughout this range with \(K_0=178,\ k=13\). There are no exceptional primes \(r\mid W\), since the only factors of \(W\) are \(2,5,19\). Mutual divisibility gives \(C\le32,D\le22,CD\le416\). In particular \(c\le31\), without the new tail cutoff.
* In the late negative branch \(r>R\), the normalized expression is bounded above by \(\gamma L_r+S_q L_r(\nu/D-\gamma/q)\), while \(\gamma L_r<1-(1-\gamma)/2\). Hence \(D<\nu q/\gamma\) and \(CD<4\nu L_q/(1-\gamma)\). Using the increasing first bound at 521,791 and the decreasing second at 130,457 gives \(D_+=1376,\ K=21307771,\ C_+=10653885\). At 521,791, \(R=347861\), so use \(R_{\min}=347862\) throughout, with \(q_{\min}=130457,\ Q=521791\). The exact cutoff gives \(d_0=10\), bit length 1677 for \(Y_0\), and \(130457^{99}>Y_0\), so \(c\le98\).
