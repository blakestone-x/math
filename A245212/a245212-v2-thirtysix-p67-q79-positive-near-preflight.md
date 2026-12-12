# A245212 at \(v_2=36\): arithmetic-only positive-near \((67,79)\) preflight

**Scope.** For \(n=2^{36}67^b79^c r^d\) with \(r>79\) prime and \(b,c,d\ge1\), this certifies an exact finite disjoint window cover with an exact single possible last-base ceiling per slot. It does **not** recover any last-base candidate, test any candidate last-base congruence or perform the terminal equality. It does not prove exclusion of \((67,79)\). Neither ordinary-positive p67 pair, the p67 fixed scopes, nor any other first prime is evaluated.

## Fresh mixed sign and optimal disjoint thin ownership

Use \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). For an odd prime \(v\), set \(h_v(f)=H(v^f)/U(v^f)\), \(s_v(f)=\sigma(v^f)/U(v^f)\), \(L_v=v/(v-1)\), so \(h_v=L_v-s_v/(v-1)>1\) is strictly increasing. The raw all-infinite mixed sign is positive (\(30\cdot79-2442=-72\) nominally), and the first doubled \(E\) with \((G/t)h_{67}(E)h_{79}(E)>A\) is 128. Thus this is the **positive-near** pair of the p67 strip.

The non-symmetric H-only test is stronger: \((G/t)h_{67}(74)h_{79}(72)>A\), so no solution has both \(b\ge74\) and \(c\ge72\). The executable verifies this and that every positive-integer cap pair summing to 145 fails the same H-only test. Monotonicity means no lower sum can pass it; the sum 146 is minimal for this specific criterion. This yields disjoint prefixes:
\[
 1\le b<74,\ c\ge1;\qquad\text{or}\qquad 1\le c<72,\ b\ge74.
\]
There are 73+71=144 frozen prefix calls, versus 254 overlapping symmetric doubled-cutoff calls. No putative last prime is evaluated in these cutoff comparisons.

For each prefix let \(u\) be its fixed prime with exponent \(e\), \(v\) the other lower prime with free exponent \(f\), and \(H=G H(u^e),\ S=J\sigma(u^e),\ W=A t U(u^e),\ M=H+S,\ \gamma=H L_v\). Set \(C=f+1,\ D=d+1\). The target is \(W=Hh_v(f)h_r(d)+S s_v(f)s_r(d)\); \(r\ge83>A,u,e+1\), so \(r\nmid W\) and there is no exceptional fixed-prime call. For all prefixes \(\gamma-W\ne0\) by direct integer comparison. The [2-adic product-floor theorem](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/v2-twentyfour-parity.md), applied with this \(H,S,W\), strengthens the necessary \(CD\ge\max(4,1+\lfloor S/(W-H)\rfloor)\) to an exact computed floor \(F_2\). Each column then starts with \(D\ge\max(2,\lceil F_2/C\rceil)\).

## Exact finite exponent caps

**Negative \(\gamma-W\).** Every such prefix satisfies \(Sv\le2\gamma\). Using \(h_v=L_v(1-s_v/v)\), \(h_r<L_r\), and \(s_r<L_r/2\) gives
\[
 H h_vh_r+S s_vs_r<\gamma L_r+s_v L_r(S/2-\gamma/v)\le\gamma L_r.
\]
Thus \(r\le R=1+\lfloor\gamma/(W-\gamma)\rfloor\), and there is **no late branch**. The [uniform last-two theorem](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/uniform-last-two.md) applies since \(r\nmid W\). Put
\[
 K=3+\ell(2M(v+R+1))+\ell(R),\quad
 k=\min\{i\ge1:v^i>MR^2((K+1)(i+1)+2R+1)\}.
\]
Its \(\min(f,d)<k\) and mutual divisibilities give the common \(f\) cap \(\lceil\log_v(2M(v+k+1) R^{k-1})\rceil\). For \(f<k\), use \(D\le k+\lceil\log_v(2M(R+k+1))\rceil\), and for \(f\ge k\), use \(D\le k\). Here \(\ell\) denotes bit length. All lower floors—including \(f\ge74\) in the raised second orientation—are intersected with these bounds. The maximum \(R=1,074,480\) occurs at \(u=67,e=39\). No last-prime sieve is instantiated.

**Positive \(\gamma-W\).** The inequality \(Hh_v<W\) gives \(C<\gamma/((v-1)(\gamma-W))\), so conservatively
\(F=\lfloor\gamma/((v-1)(\gamma-W))\rfloor-1\) bounds \(f\). From the first mutual divisibility, \(r+f+1\le r(f+1)\) and \(r>v\) give \(d\le f+1+\lceil\log_v(2M(f+1))\rceil\). Initially let \(C_+=F+1,\ D_+=F+2+\lceil\log_v(2M(F+1))\rceil\). The exact prefixes satisfy \(H>S(v-1)\). Consequently the [strict signed positive-tail cutoff](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/v2-eighteen-other.md) applies, with proof detailed also in the [A37 \((71,73)\) preflight](v2-thirtysix-p71-q73-preflight.md). Specifically, with \(w=v-1\) put
\[
 E_+=D_+H+Sw,\quad N_+=(D_+-1)Hvw C_+ + S v w,\quad
 R_+=2(N_++1)+1,\quad Z_*=8(Hv^2 C_++Swv R_+).
\]
As \(H>Sw\), the exact gap is less than its frozen integer; for \(v^f>2E_+\), the positive true gap is \(>1/2\) and the last prime is \(<R_+\). If additionally \(v^f>8E_+R_+^2\) and \(v^f>8E_+Z_*\), either the doubly frozen coefficient when \(r^d\ge Z_*\), or the coefficient with just \(v\) frozen otherwise, is a nonzero integer with correction of absolute size \(<1\), impossible. Thus cap \(f\) by the largest exponent satisfying
\[
 v^f \le \max(2E_+,8E_+R_+^2,8E_+Z_*).
\]
All hypotheses are checked with fresh \(A=37\) prefixes, including the absence of exceptional primes dividing \(W\). The critical \(u=79,e=33\) raw \(f\) cap of **19,326** falls to **142**, without forming any power to the raw cap. The maximum positive shortened cap is 172; global maximum \(f\) over both branches is 218.

## Exact affine window refinement, without recovering \(r\)

For each bounded \(f\)-column, form the two fixed local factors \(P=H H(v^f)\), \(Q=S\sigma(v^f)\), \(W'=W U(v^f)\) and \(\eta=W'-P\). Necessarily \(\eta>0\), since \(h_r>1\). Define
\[
 g(D)=\eta D-Q,\qquad N(D)=(D-1)P+Q.
\]
If the last-base identity holds, then
\[
 g(D)=\sum_{j=1}^{d} (P(D-j)+Q)\,r^{-j}.
\]
The first coefficient is \(N(D)\), all coefficients are positive and nonincreasing, so \(N(D)/r\le g(D)<N(D)/(r-1)\) and \(r=\lceil N(D)/g(D)\rceil\). **The checker does not evaluate that ceiling.** It merely intersects the previously proved \(D\) interval with exact signed affine halfspaces:
\[
 \begin{split}
 D&\ge\lfloor Q/\eta\rfloor+1,\qquad
 (P-82\eta)D\ge P-83Q+1;\\
 (R\eta-P)D&\ge (R+1)Q-P\qquad\text{when the negative branch supplies }R.
 \end{split}
\]
The first line is \(g>0,\,N>82g\), the necessary ordering condition \(r\ge83\); the second is \(N\le Rg\), equivalent to ceiling \(\le R\). Positive, negative and zero halfspace slopes are all handled by exact signed integer rounding. The source counts widths and hashes each nonempty column's exact endpoints, never loops over any \(D\) candidate in it.

This also provides a much sharper forecast for positive-branch last-power size without recovering any last prime. For a clipped inclusive interval \([D_{\min},D_{\max}]\), put \(a=\ell(N(D_{\max})),\,b=\ell(g(D_{\min}))\). From monotonicity and the bit bounds, \(N(D)/g(D)<2^{a-b+1}\), so \(r\le2^{a-b+1}\) and its bit length is at most \(a-b+2\). The negative numeric \(R\) can sharpen this; the source also keeps the earlier coarse numerator-only bound. Multiplying the last-base bit ceiling by \(D_{\max}-1\) bounds the prospective power size. This drops the largest projected positive \(r\) length from 1,560 to **37 bits** and the projected last power from 357,240 to **7,524 bits**. Neither number is a materialized exponent or a measured terminal runtime.

## Exact arithmetic receipt

| Frozen \(u\) | Mixed gap | Prefixes / nonempty | Nonempty columns | Prior / affine slots | Max \(f/d\) | Max last-base / power bits |
|---:|:---|:---|---:|:---|:---|:---|
| 67 | negative | 39 / 39 | 3,600 | 178,398 / 178,329 | 218 / 103 | 21 / 2,060 |
| 67 | positive | 34 / 34 | 4,022 | 509,369 / 508,968 | 172 / 229 | 37 / 7,524 |
| 79 | negative | 32 / 18 | 809 | 34,032 / 34,032 | 176 / 49 | 17 / 833 |
| 79 | positive | 39 / 39 | 1,681 | 274,272 / 273,893 | 168 / 223 | 36 / 7,072 |
| **Total** | | **144 / 130** | **10,112** | **996,071 / 995,222** | **218 / 229** | **37 / 7,524** |

No \(r\) candidate, terminal power or terminal equality was evaluated. The largest actual arithmetic exponent is 256, including logarithmic cutoffs. A later explicitly authorized pilot could select the smallest positive prefix \((u,e)=(79,71)\), one column/157 slots, or separately the smallest negative prefix \((79,15)\), six columns/174 slots. Neither was terminal tested.

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_p67_q79_positive_near_preflight.js

The source accepts no alternate arguments and asserts the compact summary, exact 144 prefix-row digest and the ordered affine-column digest. It guards actual materialized exponents strictly below 20,000, internal wall at 44 seconds and 150 MiB RSS, with the command's 45 seconds and 64 MiB old heap. Observed final arithmetic preflight wall/peak RSS: 0.182 s/43,520 KiB. The canonical manifest omits raw rows and timing/RSS. The two compact row fragments are consecutive 72-row ranges; concatenate their LF-terminated NDJSON without adding a separator.

- Source SHA-256: 36a2e76aeb9450c88109817fb2787e2f0b0d22fa634c3716032c02659aa318e0.
- Compact manifest SHA-256 (1,285 bytes): 716cb8ee8a991bf001326d7923ba7b0e7e2029928f4bcdbc346f79cc93edcd95.
- Ordered affine columns digest (fields \(u,e,v,f,D_{\min},D_{\max},r\)-bit cap, power bit cap; commas and newline): 3002a15c67bc7860a491c7baef6804107f245932e48844b17a037f45624ad34d.
- Ordered 144 prefix rows digest (all NDJSON rows): 11b5cb93424a9e869656a59bcff89f98f4480d1829fc7d981a699650cffc7269.
- Fragment 1: 15,799 bytes, SHA-256 bf95ceb1e28c3caaaf24c07e49f353c9901266a62221d9fe3cb41ec437fddea3. Fragment 2: 15,593 bytes, SHA-256 6a32d1eed2b061284b71a47cd8fc5f8e158b2767d9db2661eb4208cce76acb98.
