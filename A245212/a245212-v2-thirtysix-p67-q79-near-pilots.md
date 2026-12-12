# A245212 at \(v_2=36\): two exact pilots on the positive-near pair \((67,79)\)

**Theorem (exact computer-assisted enumeration).** There is no solution \(n=2^{36}67^f79^e r^d\) of \(H(n)+\sigma(n)=2U(n)\) with \(r>79\) prime, \(f\ge74,\ d\ge1\), and \(e\in\{15,71\}\). These are exactly the two authorized disjoint prefixes with frozen base \(79\) and partner exponent \(f\ge74\) in the [positive-near arithmetic preflight](a245212-v2-thirtysix-p67-q79-positive-near-preflight.md). Neither the other 142 prefixes nor any fixed p67 support is terminal-tested here.

## Immutable owner windows

Use \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). The proved disjoint split \(b<74\) or \(c<72,\ b\ge74\) places both selected prefixes in its second orientation, where \(b=f,\ c=e,\ u=79,\ v=67\). The checker rebuilds the exact normalized prefix signs, the analytic caps and signed affine endpoints from the preflight, and checks their full immutable row and owner digest **before any** last-base recovery. For these two prefixes the exact intervals for shifted last exponent \(D=d+1\) are:

| Fixed \(e\) at 79 | \(f\) at 67 | Inclusive \(D\) interval | Last-prime range/ceiling | Prospective slots |
|---:|:---|:---|:---|---:|
| 15 | 74 through 79 | \(2\le D\le30\), separately for each \(f\) | \(83\le r\le2360\), 12-bit ceiling | \(6\cdot29=174\) |
| 71 | 74 only | \(3\le D\le159\) | \(r\ge83\), 29-bit ceiling | 157 |

The per-column last-power bit ceilings are 348 and 4,582 respectively. The reconstruction uses the signed affine inequalities \(g>0,\,N>82g\) and, on the negative branch, \(N\le Rg\). It checks ownership \(f\ge74\) again before any last-base recovery.

## Exact last-base and terminal tests

Let \(P,Q,W'\) be the exact \(H,\sigma,2U\) prefix data after freezing both lower exponents, and \(\eta=W'-P\). For \(D\) in the pinned window, write \(g=\eta D-Q\), \(N=(D-1)P+Q\). The unique possible last prime is \(r=\lceil N/g\rceil\) by the preflight last-base argument. The checker asserts \(g>0,\ r\ge83\), the numeric upper limit if present, the bit limit and \((r-1)g<N\le rg\) after recovering \(r\). Any discrepancy stops the run.

The exact composite gate tests evenness and then odd divisors up through the square root with a strict divisor bound; it records and verifies a proper factor for each rejected composite. It uses no probable-prime assumption. The returned integers are small enough for exact trial division (each is bounded by 29 bits). A remaining prime satisfies \(r\nmid W'=A t(e+1)(f+1)79^e67^f\) since \(r\ge83\) while \(e+1\le72,\ f+1\le80\). Hence \(\Theta=W'(r-1)-rP\ne0\). Put \(w=r-1,\ Z=wQ-P,\ Y=r^{D-1}\); the cleared equation implies \(Y\mid Z\). A zero \(Z\) with \(\Theta\ne0\) is impossible. The script checks the necessary bit bound on the exponent before forming \(Y\), then uses exact divisibility. Any survivor would be compared via both signed residuals
\[
 \mathrm{direct}=P H(r^{D-1})+Q\sigma(r^{D-1})-W'U(r^{D-1}),\qquad
 \mathrm{scaled}=(rY-1)Z-w D Y\Theta .
\]
It also asserts \(\mathrm{scaled}=w^2\mathrm{direct}\). An inconsistency or an exact solution with certified prime \(r\) halts. No last exponent above the authorized cap or actual exponent at or above 20,000 can be materialized.

## Canonical exact results

| Prefix \((u,e)\) | Columns / slots | Proper composite exits | Exact nondivisibility exits | Original / scaled comparisons | Surviving solutions |
|:---|:---|---:|---:|:---|---:|
| (79,15) | 6 / 174 | 153 | 21 | 0 / 0 | 0 |
| (79,71) | 1 / 157 | 148 | 9 | 0 / 0 | 0 |
| **Total** | **7 / 331** | **301** | **30** | **0 / 0** | **0** |

For \(e=15\) the per-column triples (slot count, composites, nondivisibility), in \(f=74,\ldots,79\) order, are \((29,26,3),(29,24,5),(29,27,2),(29,27,2),(29,24,5),(29,25,4)\). All other gates and both comparison counts are zero. Observed maxima for \(e=15\) are recovered \(r=1,579,\ \ell(|Z|)=627\), last power 309 bits and actual exponent 80; for \(e=71\) they are recovered \(r=1,403,919,\ \ell(|Z|)=952\), last power 2,747 bits and actual exponent 256. The largest recovered integer is counted regardless of primality. No remaining candidate reached either signed residual.

The public compact rays are ordered tuples of \(f,D,r\), proper factor if any, gate name, \(Z\)-bit length, power bit length, and both signed residual strings if evaluated. The pinned separate exact ray digest also hashes the exact signed \(g,N,Z,\Theta\), not just their bit lengths, with an ordered gate record. The source verifies both exact owner windows and complete terminal receipt digests.

## Replay and hashes

Use two independent sequential processes with the exact allowed selectors:

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_p67_q79_near_pilots.js 79,15
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_p67_q79_near_pilots.js 79,71

The source enforces 44 seconds internally, peak RSS at most 150 MiB, strict actual exponents \(<20000\) before exponentiation or local multiply-by-base, and exact owner/window and per-slot caps. Observed final wall/RSS is 0.101 s/36,480 KiB for e15 and 0.085 s/36,352 KiB for e71. Timing/RSS are not part of the canonical proofs.

- Source SHA-256 (includes final newline): f56af4b4cbe192c71573d4f315f99aed1f3c5f3b896cdd9c5b74af85e563b544.
- e15 owner digest 065bed2d87b6b8ddce67445bd78a9535faab44435745010e9cc1b9bd4a192af9; exact ray digest 13aa1073eb568abf5d3c371b811a88604bb62bbd66eb5e79114daf3f193e6856; full summary receipt digest b571dc0e0cb5a0cade02f3b1fe7778da7837e59dfecc09a867f3cdc7d48a8d05.
- e71 owner digest 932e23de5fb215598c0905161eb3f530e0a52ade27e2d0853ed47920d3f20726; exact ray digest acb528cbf11b3ffad448ac9e8378babac9ae722ad28213c22dc8ae02664f0ee8; full summary receipt digest 076bc17e0de76aeb4ebcd21d470b8fee1fc9f78fde5af8ea13c6c5cc64b69bf8.
- Canonical two-line manifest, omitting per-ray rows and timings/RSS, final newline included: 2,272 bytes, SHA-256 2445fb35d9d85345ba830d15f8396f1e27116a6a8f8d29e3b58bc0d6f62bd875.
- Complete canonical receipts, including ordered compact rays but no timings/RSS: e15 7,959 bytes, SHA-256 5caf21ad3f8e0dec47659df3f718edb75ba694538ee817c85be76d85d359f5e4; e71 7,158 bytes, SHA-256 829db8218d404924d8dcf29557ce3d9875fec059bbe7fee6556410b332567c29.

The remaining 142 prefix rows, including the arithmetically empty ones, remain outside this exact terminal result. They account for 10,105 nonempty columns and 994,891 prospective slots in the separately frozen preflight; these were not executed here.
