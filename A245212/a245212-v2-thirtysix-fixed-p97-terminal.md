# A245212 at \(v_2=36\): exact fixed terminal check for \(p=97\)

**Theorem (exact computer-assisted enumeration).** None of the 20 fixed negative-mixed ordered supports with smallest prime \(97\) in the \(A=37\) support partition gives a solution \(2^{36}97^b q^c r^d\) of \(H(n)+\sigma(n)=2U(n)\) with \(b,c,d\ge1\). This is exactly the \(p=97\) fixed portion of the partition, not a claim about other prime supports, the resonant prime, other dyadic valuations, or more or fewer than three odd prime divisors.

The [immutable high fixed preflight](a245212-v2-thirtysix-fixed-high.md) proves the initial axis floors, the first and second caps, and the finite resource envelope. Its p97 selector contains 20 support rows, 706 first slots (11 H-only cuts), and 1,017 nonempty second windows carrying 15,312 prospective ray slots. The terminal checker embeds these **same** 20 rows, regenerates the support list and each exact preflight row, and performs the same ownership and arithmetic steps as the [p101/p103 checker](a245212-v2-thirtysix-fixed-high-terminal.md), but has only one legal selector, 97. It checks the verified per-support first-slot, H-only-cut, second-window, second-cap, coefficient-bit, last-power-bit and terminal-slot guards before executing the corresponding work. All terminal modes for other smallest primes are absent.

## Coverage and exact gates

Each exponent tuple is assigned to the first axis below its certified cap; every earlier axis must meet its cap. The same least-index assignment applies to the remaining two axes after fixing one exponent. The last exponent must be in that owner's interval before the terminal power is formed; otherwise the ray is recorded as an owner-floor exit. A solution cannot be dropped by this check because its true owner is among the disjoint windows exhaustively visited.

After fixing two local factors let \(H',S',D'\) denote the exact remaining prefix for the normalized identity, so that \(H'H_v+S'S_v=A D'U_v\) at last prime \(v\). Put \(w=v-1\), \(Z=wS'-H'\) and \(\Theta=A D'w-vH'\). For shifted last exponent \(B\) and \(Y=v^{B-1}\), the exact scaled residual is \((vY-1)Z-wBY\Theta\). The proof for the high bounds excludes both coefficients vanishing together. One zero or opposite signs are impossible in a solution. With nonzero same signs, the necessarily unique shifted exponent is \(B=\lfloor vZ/(w\Theta)\rfloor\), since its exact ratio correction is \(B/(v^B-1)\in(0,1)\). It must satisfy the owner floor, \(B\ge2\), and \(Y\mid Z\). In particular \(B-1<\operatorname{bitlength}|Z|\) before a last power is needed. If exact division by \(Y\) succeeds, evaluate the two original and scaled residuals independently and check the stronger identity
\[
 (vY-1)Z-wBY\Theta=w^2(H'H_v+S'S_v-A D'U_v).
\]
A disagreement, or a valid witness, stops the replay. No ray reaches that equality-form gate in this scoped run. The exhausted residues include zero in both equality-comparison counters and zero survivors.

## Frozen support and selector receipts

| \((p,q,r)\) | Slots | Owner floor | Bit obstruction | Exact nondivisibility | Per-support terminal SHA-256 |
|:---|---:|---:|---:|---:|:---|
| 97, 101, 103 | 264 | 5 | 15 | 244 | a0304910f30a3aaa2dc5e0841b72cf32d1d9a242c6468ceaaaa446e1532b2ee2 |
| 97, 101, 107 | 318 | 5 | 25 | 288 | 0808ca183aa8e3934ddb6cf988db59834a32b1c85047ff425775bcc9e527d1c6 |
| 97, 101, 109 | 363 | 10 | 23 | 330 | 347a7504a880732e70858b48d1c2616e43680363973a6888aff3bb068db16f4e |
| 97, 101, 113 | 473 | 8 | 36 | 429 | 52e1cc4fac64a9c5a13f3bd7669654e0955e9bbf8d61992997a6098fa4c6933e |
| 97, 101, 127 | 1718 | 13 | 129 | 1576 | cd17a374adf154a6bee1b219988f6b3d222aaad80b794371fc1cbac9443ba641 |
| 97, 101, 131 | 3089 | 18 | 233 | 2838 | 2b5d24e173a08c1be79e833940a9ddce9da1ce53be4007ec9e850d89dd928ad1 |
| 97, 101, 137 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| 97, 101, 139 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| 97, 103, 107 | 371 | 8 | 27 | 336 | 57b86e6b2c3a8a913b1c6c2c37b334b79c772e699f47922124a3647511bbf2fb |
| 97, 103, 109 | 422 | 7 | 34 | 381 | 9c7a0a7c56224e1e0565477213650832e22f682322c1eca6b78fdeed24dffe17 |
| 97, 103, 113 | 561 | 9 | 41 | 511 | 2e7e5374980636f64352cd72669adc89ef07a69a745d75e4447eab41f5510f50 |
| 97, 103, 127 | 2728 | 16 | 197 | 2515 | 69fef543f6c2cf9c6f9714b8eef4b96e87cbad1563b51a1920fb506233e13a3e |
| 97, 103, 131 | 2460 | 5 | 393 | 2062 | 59525cde956384557315892b919b7d29fd8ed2ada8662ebaf3b05b503f8d6872 |
| 97, 103, 137 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| 97, 107, 109 | 588 | 12 | 40 | 536 | 0f5ddc35bae309df2a9b9cdf00e4be86198c1b08e3096069f23421d4cea1d48a |
| 97, 107, 113 | 859 | 13 | 66 | 780 | 5c23a9e31e0c91997ec3cd8b7c85d17393d42912b1186fd1a65b2df7e453527d |
| 97, 107, 127 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| 97, 107, 131 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| 97, 109, 113 | 1098 | 15 | 75 | 1008 | 8e5177b2e6b4e8b56d6049e7dca9e73537c6c87fbfdab18146686ef3e3697ec8 |
| 97, 109, 127 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| **Total** | **15,312** | **144** | **1,334** | **13,834** | — |

All other gates have count zero. Six supports have zero second slots by the arithmetic plan, four already having zero first slots. For rays remaining after the arithmetic checks, the largest observed \(\operatorname{bitlength}|Z|\) is 1,098, the largest tested last exponent is 851, and its tested power size has maximum 5,944 bits. These are below the frozen prospective 1,202, 1,201 and 9,008 caps respectively. The largest materialized exponent anywhere in the replay (including the multiply-by-base local guard) is 851.

The source asserts every support hash together with the full selector digest, gate counts and absence of witnesses. Each support digest hashes its ordered newline-terminated terminal records, as for the previous p101/p103 frozen tranche; the selector digest hashes its ordered exact support receipts (bounds, terminal statistics and per-support digest).

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p97_terminal.js 97

The source has a 44-second internal check and 150 MiB process peak RSS check; the command adds the 45-second external timeout and 64 MiB old-heap cap. Actual materializations are strictly below the 20,000 guard. The final asserted run was 0.323 s wall and 47,924 KiB peak RSS.

- Source SHA-256 with final newline: 330c4f112f52e3f1db795376370b331249958e6554e0a1c784399f1eaccb7d63.
- Ordered support receipt digest: 1ddf173464e0652f0f241fc65e2c0ed70ec0ad5208751745f35097d36dab0041.
- Canonical one-line receipt SHA-256 with timings/RSS omitted and final newline included: 12831d27cc7b28ac4ed773d9e2684ccf9d32747a45b90beb20d54299546a9951.

This computation did not rerun p101, p103 or p107, and it did not execute any smaller first-prime or resonant arithmetic or terminal lane.
