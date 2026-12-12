# A245212 v2=36, p47: all positive-mixed envelopes and a strict-corner fallback

**Scope.** Exact candidate-free exponent bounds for n=2^36·47^b q^c r^d, with r>q prime, b,c,d≥1, and q one of the 24 positive-mixed second primes in the p47 support partition. This includes all 22 ordinary positive pairs and the two near pairs q163/q167. No terminal candidate is recovered, no last-prime order loop beyond identifying the smallest permissible prime, no terminal congruence, and no equality evaluation.

## Exact thin split and nonvanishing precautions

Let A=37, t=2^37, G=36t+1, J=t−1. Local h_v increases strictly to L_v=v/(v−1). The first doubled E₀ with \(G h_{47}(E_0) h_q(E_0)>At\) supplies the historical classification E₀≤64 ordinary vs. E₀>64 near. Independently, take the minimum positive cap sum (b₀+c₀) passing \(G h_{47}(b_0)h_q(c_0)>At\), choosing the least imbalance at that sum and then the smaller b₀ on ties. This is exact for the H-only cap criterion; it is not optimization over every possible proof. For an actual solution \(b<b_0\), or \(b\ge b_0,\ c<c_0\), is the unique orientation: if both caps hold, even the H-only term exceeds target.

In a frozen prefix set \(H=G H(u^e)\), \(S=J\sigma(u^e)\), \(W=AtU(u^e)\), \(v\) the other lower prime, \(w=v-1\), \(\gamma=HL_v\). Every exact mixed gap differs from zero. All ordinary pairs and q163 satisfy \(e+1<r_{\min}\), the least odd prime above q, so \(r\nmid W\) as \(r>A,u\). For q167 the cap (284,162) admits 112 prefixes with \(e+1\ge r_{\min}=173\); that condition denotes only the opportunity for an exceptional divisor, not existence. For any genuine prime r dividing W, \(r\mid e+1\), hence \(H/S>e\ge r-1>v-1\). The two-free-factor expansion with \(C=f+1,D=d+1,X=v^f,Y=r^d,z=r-1\) has form \(IXY+LX+NY+E=0\), with
\[
 L=v[H(wC-1)-Swz],\quad
 N=r[H(zD-1)-Swz],\quad E=H+Swz.
\]
Since \(H/S>z>w\), both L and N are strictly positive (\(wC-1>w\), \(zD-1>z\)), and E>0. Therefore I is nonzero at a solution. The two necessary mutual prime-power divisibility brackets are also strictly negative in this case, so they are nonzero; e.g. \(zS\sigma(v^f)-H H(v^f)<0\). Thus the earlier (59,97) exceptional positivity proof transfers unchanged. For \(r\nmid W\) use the established uniform theorem under its original hypotheses. Both branches receive the same certified envelope; there is no exceptional prime sieve or presumption of coprimality.

## New corner fallback when the low-sigma bound fails

For a negative mixed prefix \(\gamma<W\), the usual sufficient slope criterion \(Sv\le2\gamma\) yields \(W<\gamma L_r\) from \(h_r<L_r\) and \(s_r<L_r/2\). This criterion is **not** assumed uniformly at p47.

More generally, for fixed r consider
\[
 F(x,y)=H\left(L_v-\frac{x}{v-1}\right)
          \left(L_r-\frac{y}{r-1}\right)+Sxy,
 \quad (x,y)=\bigl(s_v(f),s_r(d)\bigr).
\]
This is separately affine on the rectangle \(0\le x\le s_v(1),\ 0\le y\le s_r(1)\), since each local s decreases with exponent. The two mixed corners (one coordinate zero) are no larger than the double-infinite corner \((0,0)\), whose value is \(\gamma L_r\). The all-one corner has value \(H h_v(1)h_r(1)+S s_v(1)s_r(1)\). Both \(h_r(1)=1+1/(2r)\) and \(s_r(1)=(1+1/r)/2\) strictly decrease with r. Thus if this last corner is already below W at \(r_{\min}\), it remains strict for every possible r. At finite f and d its interpolation weight \(x y/[s_v(1)s_r(1)]\) is positive, so if \(\gamma L_r\le W\) then the entire exact finite expression is below W, a contradiction. This proves the **same** last-base bound \(r\le1+\lfloor\gamma/(W-\gamma)\rfloor\), without the slope criterion.

Exactly five prefixes fail the older test, all with (u,e)=(47,1):
| v | Least r | Exact positive all-one margin after clearing local denominators |
|---:|---:|---:|
| 149 | 151 | 284491486853947141 |
| 151 | 157 | 307466881827552245 |
| 157 | 163 | 343750765543533053 |
| 163 | 167 | 375504661353161353 |
| 167 | 173 | 408270107860330293 |

The signs are tested by \(W U(v) U(r_{\min})-H H(v)H(r_{\min})-S\sigma(v)\sigma(r_{\min})>0\). This rules out a late negative branch in all five new cases, not merely at a chosen numerical r. Every other negative prefix uses the original slope test.

## Exact candidate-free finite windows

For each prefix the earlier relaxed 2-adic product sieve bounds \((f+1)(d+1)\) from below. For negative gap use the proved upper r bound R, the previously proved two-exponent logarithmic cutoff at R, and the mutual prime-power estimates to cap both axes. For positive gap the cap starts at \(F=\lfloor\gamma/[w(\gamma-W)]\rfloor-1\); the mutual estimate \(d\le f+1+\lceil\log_v(2(H+S)(f+1))\rceil\) applies. Each positive prefix passes the fresh \(H>S w\) condition for the signed positive-tail improvement (including both proof cases above). In its notation \(C_+=F+1\), \(D_+=F+2+\lceil\log_v(2(H+S)(F+1))\rceil\), \(E_+=D_+H+Sw\), \(N_+=(D_+-1)HvwC_+ + Svw\), \(R_+=2(N_++1)+1\), \(Z_*=8(Hv^2C_++SwvR_+)\); hence require \(v^f\le\max(2E_+,8E_+R_+^2,8E_+Z_*)\). This cutoff is checked logarithmically, not by constructing the symbolic maximal positive F.

For each bounded column f, use \(P=H H(v^f)\), \(Q=S\sigma(v^f)\), \(W'=W U(v^f)\), \(\eta=W'-P\), \(g(D)=D\eta-Q\), \(N(D)=(D-1)P+Q\). At any solution \(g>0,\ N/r\le g<N/(r-1)\); integral \(r=\lceil N/g\rceil\) gives a single potential candidate, but **the checker never recovers it**. Affine halfspaces enforce \(g>0,\ N>(r_{\min}-1)g\), and \(N\le Rg\) when applicable. Because the derivative of \(N/g\) has constant numerator, the two endpoint powers of two bound all possible r without computing any candidate. At a solution \(r^d\mid Z=(r-1)Q-P\ne0\). If Z=0, the original equation forces \(W'=rQ\), whence r divides e+1 or f+1; the local strict H/σ ratio on that factor would then force P/Q>r−1, contradiction. If \(2^L\le r<2^U\), the necessary \(d L<\max(\ell(P),U+\ell(Q))\) clips the upper endpoint by integer arithmetic. Reapply until stable; the observed maximum is four passes.

| q | E₀ | (b₀,c₀) | Prefixes | Columns | Prospective slots |
|---:|---:|:---|---:|---:|---:|
| 53 | 4 | (2,3) | 3 | 7 | 21 |
| 59 | 4 | (3,3) | 4 | 38 | 484 |
| 61 | 4 | (3,3) | 4 | 43 | 482 |
| 67 | 4 | (3,4) | 5 | 41 | 398 |
| 71 | 4 | (4,3) | 5 | 49 | 479 |
| 73 | 4 | (4,3) | 5 | 61 | 642 |
| 79 | 8 | (5,3) | 6 | 96 | 1,195 |
| 83 | 8 | (5,4) | 7 | 106 | 1,369 |
| 89 | 8 | (6,4) | 8 | 147 | 1,883 |
| 97 | 8 | (7,5) | 10 | 176 | 2,394 |
| 101 | 8 | (7,7) | 12 | 199 | 2,500 |
| 103 | 8 | (8,6) | 12 | 223 | 2,953 |
| 107 | 8 | (8,8) | 14 | 249 | 3,382 |
| 109 | 16 | (10,6) | 14 | 261 | 3,774 |
| 113 | 16 | (10,8) | 16 | 297 | 4,434 |
| 127 | 16 | (16,10) | 24 | 524 | 8,581 |
| 131 | 16 | (17,13) | 28 | 675 | 12,145 |
| 137 | 32 | (23,13) | 34 | 951 | 19,118 |
| 139 | 32 | (24,15) | 37 | 1,035 | 21,861 |
| 149 | 64 | (38,23) | 59 | 2,178 | 61,873 |
| 151 | 64 | (43,25) | 66 | 2,567 | 79,028 |
| 157 | 64 | (63,40) | 101 | 5,205 | 214,785 |
| 163 | 128 | (123,71) | 192 | 16,663 | 1,141,358 |
| 167 | 256 | (284,162) | 444 | 81,406 | 11,389,562 |

The 22 ordinary pairs total 474 prefixes (446 nonempty), 15,128 columns and 443,781 slots. Their maxima are f=144, d=95, 31 r bits, 1,339 Z bits and 1,856 last-power bits. The two positive-near pairs total 636 prefixes (562 nonempty), 98,069 columns and 12,530,920 slots. Max f=595, d=314, 40 r bits, 5,508 Z bits and 6,734 last-power bits. The largest symbolic raw positive f cap is 250,531, never made into that exponent. The largest actual preflight exponent is 682. None of these prospective slots has been scanned. Candidate-free suggested scopes are q53/u53/e2 (one slot), q163/u47/e3 (six columns/11 slots), and q167/u167/e161 (one column/127 slots).

    timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js all
    timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js ordinary
    timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js near
    timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js 163 rows
    timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js 167 columns 0 100

Every invocation verifies all included ordered row and column digests before rendering; optional q-local column fragments have at most 500 rows. Every prospective window has ownership and last-power bounds but is not a terminal test.

## Immutable artifacts

- Candidate-free positive source SHA-256 bdd854c0e421efe93c585ba1b14d62f0cc7172c0e1c6f1e3ca520acf2ec26867.
- Canonical all-positive manifest SHA-256 dba700ddd924234e61e372c457c24586f2fc012715318b031304968efff6ca1d, 30,546 bytes including final LF, no telemetry.
- Final pinned all-positive run: 2462 ms / peak 91304 KiB. The optional q-local views are bounded by the same 44s/150 MiB internal and 45s/64 MiB outer constraints. Entire proof remains arithmetic-only.
