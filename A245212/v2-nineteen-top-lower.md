# Dyadic exponent nineteen: exact replay below the high fringe at \(p=b=19\)

**Theorem.** No \(524288\cdot19^{19}q^cr^d\) with distinct odd primes \(19<q<r\), \(q\le521{,}791\), and \(c,d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). The [high-fringe proof](v2-nineteen-high.md) separately excludes \(q\ge521{,}792\), so together these close the entire \(p=b=19\) row.

Use the exact cofactor \(H,S,W=2U\), \(\Delta=W-H\), \(\lambda=H/W,\ \nu=S/W\), and the [parity-guarded exponent bounds](v2-nineteen-top-envelope.md). Put \(C=c+1,D=d+1\). The ordered sign requires \(CD\ge345\), as proved in the [high-fringe note](v2-nineteen-high.md).

## Two product cutoffs

For \(\gamma=\lambda L_q>1\), the positive gap gives \(C<Hq/[(q-1)(W-\Delta q)]\). The mutual prime-ray bound gives
\[
 r^{d-1}\le 2(H+S)(C+1)q^c .
\]
Therefore, if \(q^k>2(H+S)(C+1)\), then \(D\le C+k\). On \(q\le100{,}000\) we have \(C\le4\), and \(q\ge23,\ 23^{26}>10(H+S)\) give \(CD\le4(4+26)<345\). On \(100{,}000<q\le122{,}295\) the positive gap gives \(C\le15\), and \(100000^7>32(H+S)\) gives \(CD\le15(15+7)<345\). The bound on \(C\) is monotone on this latter range, as in the envelope proof. Thus only positive primes \(122{,}296\le q\le130{,}447\) require an exact replay.

For \(\gamma<1,\ r\le R=1+\lfloor2Hq/(\Delta q-W)\rfloor\), the uniform bounds are \(C\le32,\ D\le22,\ \min(c,d)<13\). If \(C\le13\) then \(CD<345\), so \(D\le13\); now \(C\ge27\) is necessary. For \(q\ge131{,}752\), the bound \(c\le\lceil\log_q(2(H+S)(q+14)R^{12})\rceil\) improves to \(c\le25\): use \(q+14\le521805\), the decreasing \(R\), and the exact comparison
\[
 2(H+S)\cdot521805\, R(131752)^{12}\le131752^{25}.
\]
Thus only \(130{,}457\le q\le131{,}751,\ 26\le c\le31,\ D\le13\) need a bounded-branch replay. The intervening integers after the last positive prime and before 130,457 are exactly checked composite.

## Slab-wise exponent switch

In the [parity-guarded argument](v2-nineteen-top-envelope.md), for \(Y=q^c\) write \(Y_{\rm large}\) for the maximum defining \(Y_0\) without its last term:
\[
 Y_{\rm large}=\max\{2(D_+H+SQ),W,C_+,2(S+HC_+),4(HD_++SQ)\bar R^2\}.
\]
For \(Y>Y_{\rm large}\) the gap still gives \(r<\bar R\), and the two-tail argument already excludes all \(d\ge d_0\); the final term of \(Y_0\) was needed only in \(d<d_0\). Thus at \(c\ge\lceil\log_{q_{\min}}(Y_{\rm large}+1)\rceil\), require \(D\le d_0\), and at \(c\ge\lceil\log_{q_{\min}}(Y_0+1)\rceil\) there is no solution. For the remaining positive interval use the same \(C_+,D_+,K=CD\) caps as the envelope proof with increased \(q_{\min}=R_{\min}=122296\). In each late slab \([q_1,q_2]\) use
\[
 D_+=\left\lfloor\frac{S(q_2-1)}{H}\right\rfloor,\qquad
 K=\left\lfloor\frac{4S q_1}{\Delta q_1-W}\right\rfloor,\qquad
 C_+=\lfloor K/2\rfloor,\quad R_{\min}=R(q_2)+1.
\]
The checker asserts each resulting switch and cap:

| Branch and \(q\) interval | \(c_{\max}\) | If \(c\) is at least | Require \(D\le\) |
|---|---:|---:|---:|
| Positive 122296–130447 | 101 | 29 | 10 |
| Late 130457–132000 | 66 | 27 | 7 |
| Late 132001–140000 | 73 | 27 | 8 |
| Late 140001–180000 | 81 | 26 | 9 |
| Late 180001–250000 | 79 | 26 | 9 |
| Late 250001–350000 | 77 | 25 | 9 |
| Late 350001–521791 | 75 | 24 | 9 |

## Affine last-exponent sweep

For each prime \(q\) and remaining \(c\) let \(H',S',U'\) denote the exact cofactor \(H,\sigma,U\) at \(m q^c\). Set \(E=2U'-H'\), \(g=DE-S'\), \(N=(D-1)H'+S'\). A solution requires \(E>0,\ g>0\), and the exact ceiling is \(r=\lceil N/g\rceil\). Intersect \(D\ge\max(2,\lceil345/C\rceil,1+\lfloor S'/E\rfloor)\) and the branch's upper bounds with \(N-r_{\mathrm{lo}}g\ge1\), where \(r_{\mathrm{lo}}=q\) in the positive and bounded branch and \(\max(R,q)\) in the late branch. In the bounded branch also use \(R g-N\ge0\). These are integer affine inequalities, so the computed closed interval includes both valid endpoints. In the late branch the upper bound also includes \(\lfloor 4S q/((\Delta q-W)C)\rfloor\) and \(\lfloor S(q-1)/H\rfloor\), the local versions of the slab caps.

The [exact ceiling-run method](v2-sixteen-p17.md) recovers each successive ceiling and screens \(r\mid H'+S'\); when that holds, it tests the unique inverse exponent in the run, or explicitly handles the algebraic degenerate case. Even ceilings are impossible; composites can be safely tested without weakening the exclusion.

Run [the exact replay](verify_v2_nineteen_top_lower.js) with Node.js 18+, with modes `positive`, `bounded`, `late 1`, …, `late 6` (or aggregate `late`). The positive and bounded modes find no nonempty last-exponent interval, from 696 and 106 prime supports, respectively. The late modes cover 31,001 prime supports and 33,905,940 affine \(D\)-values, of which 96 pass to inverse terminal equality tests. All 96 fail. The per-slab counters are asserted in source.
