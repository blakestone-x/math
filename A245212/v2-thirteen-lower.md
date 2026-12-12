# Dyadic exponent thirteen: low-\(q\) affine late-ray proof at \(p=b=13\)

This note provides the extra exact recovery step for \(8192\cdot13^{13}q^cr^d\), \(17\le q<130{,}139,\ q<r\) distinct odd primes. It combines with the [high-\(q\) proof](v2-thirteen-high.md) to cover the entire \(p=b=13\) row. The [combined checker](verify_v2_thirteen_three_odd_primes.js) uses the earlier [mixed procedure](v2-five-three-odd-prime.md) unchanged for the \(\gamma>A\) and bounded \(r\le R\) branches. The new step below handles large remaining \(q^c\) in the late branch without materializing it on every trial.

## Necessary late-branch conditions

Set \(A=14,\ H_0=H(8192\cdot13^{13}),\ S_0=\sigma(8192\cdot13^{13}),\ U_0=U(8192\cdot13^{13})\). For each prescribed \(q\), use the normalized prefix \(\lambda=\alpha h_{13}(13)\), \(\nu=\beta S_{13}(13)\), \(\gamma=\lambda L_q\), and write \(C=c+1,\ D=d+1\). We are in the branch \(\gamma<A\), \(\delta=A-\gamma>0\), \(r>R=1+\lfloor2\gamma/\delta\rfloor\). Then \(A/L_r>\gamma\). In the normalized identity divided by \(L_r\), replace \(h_r/L_r\) by its upper bound 1 and use \(h_q/L_q=1-S_q/q\). This gives \(\nu S_r/L_r>\gamma/q\); hence
\[
 D<\nu q/\gamma.
\]
Also \(r-1>2\gamma/\delta\), so \(\lambda h_q h_r<\gamma+\delta/2\). The sigma term is at most \(\nu L_q(1+1/R)/(CD)\), giving \(CD<2\nu L_q(1+1/R)/\delta\). Thus for each allowed \(D\) there is a finite integer upper bound \(C_+\) on \(C\). The checker may include equality at a rounded bound for safety.

## Intersect an affine interval in \(C\) before constructing powers

Write \(w=q-1,\ Y=q^c\) and normalize the two-prime cofactor values by \(w^2/Y\). Their exact \(H,\sigma,2U\) values are
\[
 \mathcal H=P_0+H_0/Y,\qquad
 \mathcal S=Q_0-S_0w/Y,\qquad W=2U_0 C w^2,
\]
where \(P_0=H_0q(w C-1)\) and \(Q_0=S_0qw\). The exact last gap \(g=D(W-\mathcal H)-\mathcal S\) is positive, and the [last-prime ceiling](v2-eleven-high.md) is \(r=\lceil N/g\rceil\) with \(N=(D-1)\mathcal H+\mathcal S\). Put \(R_0=\max(q,R)\). The necessary late condition is therefore
\[
 g>0,\qquad N-R_0g>0 .
\]

Let \(g_0,N_0\) omit the inverse-\(Y\) terms. At each fixed \(D,q\) both are affine in \(C\):
\[
 \begin{aligned}
 E_1&=2U_0 w^2-H_0qw>0,\qquad P_1=H_0qw,\quad T_0=H_0q,\\
 g_0&=a C+b_0,\qquad a=D E_1,\quad b_0=D T_0-Q_0,\\
 N_0&=(D-1)(P_1C-T_0)+Q_0,\\
 N_0-R_0g_0&=h C+j,\qquad h=(D-1)P_1-R_0a,\quad j=Q_0-(D-1)T_0-R_0b_0 .
 \end{aligned}
\]
Here \(P_1/E_1=\gamma/\delta\), so \(h<0\) follows from \(R_0>2\gamma/\delta\). This sign is exact.

Both \(|g-g_0|\) and \(|N-N_0|\) are at most \(E_{\rm err}/Y\) with \(E_{\rm err}=D H_0+S_0w\). Choose the first \(c\) such that
\[
 Y>E_{\rm err}\max\big(4(1+N_{\max}),\, R_0+1\big),
 \qquad N_{\max}=(D-1)P_1 C_++Q_0 .
\]
All smaller \(c\)'s are tested by the ordinary exact ceiling recovery. For larger \(c\), \(|g-g_0|<1\) and \(|(N-R_0g)-(N_0-R_0g_0)|<1\). Since the frozen quantities are integers, the necessary exact signs force \(g_0\ge0,\ N_0-R_0g_0\ge0\). Intersect these with the earlier exponent interval \(2\le C\le C_+\):
\[
 \left\lceil-\frac{b_0}{a}\right\rceil\le C\le
 \left\lfloor\frac{j}{-h}\right\rfloor .
\]
The code implements the signed floor explicitly; negative intercepts cannot round toward zero by mistake. A possible \(g_0=0\) must be tested in exact arithmetic, not discarded.

If \(g_0>0\), put \(\epsilon=E_{\rm err}/Y\). Then
\[
 \left|\frac{N}{g}-\frac{N_0}{g_0}\right|
 \le \frac{\epsilon(g_0+N_0)}{g_0(g_0-\epsilon)}<\frac1{g_0},
\]
using \(N_0\le N_{\max}\) and \(\epsilon<1/[4(1+N_{\max})]\). The true ceiling is therefore unchanged when \(N_0/g_0\) is nonintegral; when integral it is either that integer or the next one. Before constructing \(Y\), each candidate must be odd and \(>R_0\), and must pass the necessary congruences
\[
 H_0 H(r^d)+S_0\sigma(r^d)\equiv0\pmod q,\qquad
 H_0 H(q^c)+S_0\sigma(q^c)\equiv0\pmod r .
\]
These follow by reducing the original identity at the corresponding prime. Any surviving case, and any \(g_0=0\) case, goes through the exact ceiling and final identity. A candidate that is composite cannot yield a false exclusion: the congruences are used as necessary conditions for genuine primes, and exact equality is the last test.

## Exact replay counts

The asserted lower mode is partitioned into the five disjoint integer \(q\) ranges below. “Ordinary” includes both the inherited positive/negative bounded cases and the small-\(c\) exact attempts from the late branch.

| \(q\) range | Prime rows | Ordinary exponent pairs | Large-\(c\) affine interval candidates | Pass mod \(q\) | Pass mod \(r\) |
|---|---:|---:|---:|---:|---:|
| 17–32,535 | 3,485 | 5,606,985 | 0 | 0 | 0 |
| 32,536–36,000 | 333 | 821,139 | 18,475,593 | 317 | 0 |
| 36,001–65,000 | 2,669 | 5,647,545 | 4,124,603 | 48 | 0 |
| 65,001–100,000 | 3,099 | 4,275,617 | 1,926,046 | 9 | 0 |
| 100,001–130,138 | 2,580 | 2,687,193 | 851,004 | 6 | 0 |
| Total | 12,166 | 19,038,479 | 25,377,246 | 380 | 0 |

Exactly 12,577,473 ordinary attempts are the small-\(c\) late calls. There are no \(g_0=0\) events, no surviving terminal cases, and no equality. The 60-million per-shard large-\(c\) guard raises an error if reached; it does not silently stop a proof.
