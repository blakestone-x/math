# Exact exclusion of the q271 negative-near family at \(v_2=36\)

**Theorem.** If \(v_2(n)=36\) and the distinct odd prime divisors of \(n\) are exactly \(43,271,r\), where \(r>271\) is prime, then \(H(n)+\sigma(n)\ne2n\tau(n)\). This does not exclude any other pair of smallest odd prime divisors at this dyadic exponent.

The independently reproduced candidate-free p43 partition in [review batch 419](../p43-preflight/README.md) gives a necessary cap \(r\le5827\) for this negative-near branch and the complete 707-support ordered cover. The nine original blocks, reviewed bound manifests, and owned exponent windows are authenticated by the [separate arithmetic-only packet plan](../p43-q271-remainder/README.md) (whole manifest SHA `932efd8f636456817bdf73c0ec424bd887dcfed93bf471b4602ceba3fe54c9b3`). This completion uses only the frozen 56 packets of original blocks 1–8, covering 640 supports at ordinals \([0,640)\). No computation in this batch enters block 9 or repeats the earlier isolated support. The remaining ordinals \([640,707)\) are covered by the separately verified block9/packet1 (66 supports, omitting 649) and the [standalone support at ordinal 649](../p43-terminal-pilots/README.md).

## Certificate

For any slot, two odd exponents are fixed by its unique first/second owner. Let \(P,Q,W\) be the corresponding normalized prefix products of \(H,\sigma,n\tau(n)\), with the dyadic factor included and \(W\) multiplied by two. For the remaining known odd prime \(v\), put \(w=v-1\), \(d\ge1\), \(B=d+1\), \(Y=v^d\), \(Z=wQ-P\), \(\Theta=wW-vP\). The identity would imply
\[
 (vY-1)Z=wBY\Theta \quad\text{and hence}\quad v^d\mid Z.
\]
Both coefficients cannot vanish by the fixed-ray argument; if one vanishes or their signs disagree, equality is impossible. Otherwise the only possible \(B\) is the integer floor of \(vZ/(w\Theta)\), since the difference from \(B\) is \(B/(v^B-1)\in(0,1)\) at equality. The checker enforces the exact owner floor and both necessary bit-size inequalities, including \((\ell(v)-1)d<\ell(|Z|)\) before any last prime power. It then checks ordinary prime divisibility and, only when needed, exact \(v^d\) divisibility. Any survivors would undergo both signed residual forms, \(PH_v(d)+QS_v(d)-WU_v(d)\) and \((vY-1)Z-wBY\Theta\), whose scaling is \(w^2\).

Each primary exact packet uses the previously frozen worker, matching its original full block and complete pinned packet model before entering any terminal slot. The separate Python audit reconstructs \(H_v(e)=\sum_{j=0}^e(j+1)v^j\) and \(\sigma(v^e)=\sum_{j=0}^e v^j\) by explicitly accumulating divisor powers, rather than using the primary geometric quotients. The audit uses positive-denominator integer divmod for the same signed quotient and repeated prime division independently checked against the large modulus when that gate is reached. It rebuilds and matches all signed ray digests and all per-owner gate streams on every support, including the exact slot counts and any explicit signed residuals. Thus none of the primary rejection cases is merely an unaudited numerical assertion. No final equality comparison was reached: there are zero signed residual rows and zero witnesses.

| New original block | Original ordinals | Exact packets | Windows | Prospective slots entirely checked | Summary SHA-256 |
|--:|:--|--:|--:|--:|:--|
| 1 | [0,80) | 1 | 2,877 | 20,546 | `af05953b5116d5e02ee999fee20b9676500702431dfe6ab6ee77052b38594266` |
| 2 | [80,160) | 2 | 5,616 | 66,277 | `0efd44363503f23c7d7943db902fa4f836451a349aab6704e3545e523ef673cd` |
| 3 | [160,240) | 4 | 8,686 | 157,337 | `1db8f8c3aff6607ac5c7279f31ed6b559588e6b59c719dddb74276aa9abc753a` |
| 4 | [240,320) | 6 | 11,994 | 311,707 | `76a48ae4b1dd886d4ae9fca803ecb9e59fd8c23b7fcf1a3970b214059c3ee1d3` |
| 5 | [320,400) | 10 | 11,971 | 495,327 | `1672fda27114ea5b444d6368da5914e234030837046a4c9e6e0d976b9423b490` |
| 6 | [400,480) | 15 | 9,111 | 722,038 | `d4c21f35626100a165579129adc90df76b32e38d37af8e3a8c63eeabf4a5bf44` |
| 7 | [480,560) | 12 | 4,516 | 576,535 | `087d8822a0656a3057ae98337103386581ba29dbfffba9d7bbffa6967f5b88bb` |
| 8 | [560,640) | 6 | 2,788 | 271,582 | `681a2231a080998e7cde65019d1b159d4c80c65c9894d2e20216a0a825cf28f8` |
| **New exact union** | **[0,640)** | **56** | **57,559** | **2,621,349** | `3f6f9857a8316716134d15f1ebf909be98c8494cd41f7bdc84bd6680393fb97b` |

The complete precise primary/independent gate totals for this new union are:
- Outside the disjoint owner floor: 11,609.
- Last exponent at least the coefficient bit length: 480,498.
- Stronger necessary prime-size versus bit-length inequality failed: 1,353,386.
- Modulo the last prime: 771,048.
- Full prime-power divisibility failed: 4,808.
- Every other gate and every exact equality or unresolved residual: zero.

The separately independently audited block9/packet1 covered 66 supports, of which 57 had zero slots, and rejected its 2,824 terminal slots in 91 windows at the bit gate. Its exact receipt is `7e673497b07f9ede39c3e4817a93b4eb76d7631847d56d3def8306292cad5193`. The originally isolated support \((43,271,5351)\) at ordinal 649 rejected all 50 slots in four windows at the same gate; its exact receipt is `2db86b2446620da816572d9ba27bc2de847ac0122bf6e1a87f81dbc539482059`. Together the three disjoint scopes account for exactly **707 prime supports, 57,654 windows and 2,624,223 rejected slots**, the entire original candidate-free q271 census.

## Reproduce and verify

Use unchanged `worker.js` SHA `f025e01eb8509e14f2ea8616ee8ce380481cc4d6693a72eaccde5cdf3aedf4ee` together with its authenticated `original-blockB.ndjson` and `blockB-manifest.ndjson` from the candidate-free packet plan. In the directory passed to `audit-run.py`, also place `owner-export.js` at its historical pinned SHA listed below. The combined exact/audit replay for an approved selector takes two separate guarded subprocesses: the exact worker and then a candidate-free owner exporter (no second-exponent slot results in the exporter). Its Python check runs afterwards. For example:
```bash
python3 audit-run.py preflight "$INPUT_DIR" 1 1
python3 audit-run.py run "$INPUT_DIR" 1 1 > replay-1-1.ndjson
# For an already preserved exact receipt, audit raw solver bytes again without rerunning it:
python3 audit-run.py resume "$INPUT_DIR" 1 1 < receipt-1-1-resumed.ndjson
```
The driver authorizes only blocks 1–8 and their exact nonempty frozen selections, not block 9. It initially verifies hashes and ranges in full; window geometry and signed coefficients are checked again independently. A stable wrapper includes gzip/base64 of the literal canonical primary stdout, its SHA, stdout byte count, stderr, complete independent summary, and exporter bytes SHA. Recover the primary record with Python `gzip.decompress(base64.b64decode(wrapper["stdoutGzip"],validate=True))`, verify the resulting `stdoutSHA`, and require outer and inner receipt digest consistency. Per-block compact summaries are the sorted packet audit summaries augmented by `lo,hi,stdoutSHA,stdoutBytes,ownerExportSHA`; concatenate them in block order without any additional separators. The union is 45,460 bytes. Unstable telemetry is intentionally excluded from this deterministic union.

The first primary block1/packet1 run returned exit zero. An asynchronous write in the historical audit-only owner exporter truncated large stdout at 65,536 bytes when followed by explicit process exit; this was detected as a malformed export, with computation paused and the exact primary raw bytes preserved. The new exporter substitutes only synchronous `fs.writeFileSync(1,...)` for that one write, leaving all original arithmetic unchanged. The driver authenticates bytes on both sides of this single substitution. The resumed audit read the original preserved primary raw SHA `8f4ca011ebda983562ea31b521cf937b696cf391da6b433bb427986d54534acd` with no primary rerun, reproduced all 20,546 signed rays and per-owner gates, and then the other packets proceeded.

The exact child limits were external 45 s, internal <44 s, 64 MiB Node old heap, peak 150 MiB RSS, and strict <20,000 for every constructed prime-power exponent. There were at most two disjoint packet workers concurrently. Peak terminal RSS was 63,216 KiB, maximum measured terminal duration 3,365 ms, and highest actual prime-power exponent 1,069; the Python explicit-sum replay also retains its own <44 s and 150 MiB checks. No non-q271 computation is part of the certificate.

| Additional artifact | SHA-256 |
|:--|:--|
| audit-run.py | `a7e7fe767180b9c1ba8f402e0319dfb2cb4db86ded8a3fd4a54697c36f312adf` |
| Historical owner-export.js | `34678d381717c75664acd8039169caa19bca7818884bd29a239f41d16f54538b` |
| Transport-only owner-export-sync.js | `55ae77d4eb0a4ff65aadf1a39315b62cd19e04e98b5624f4b1f736359b8dd362` |
| Ordered new exact summary.ndjson | `3f6f9857a8316716134d15f1ebf909be98c8494cd41f7bdc84bd6680393fb97b` |

## Independent coverage reconciliation and preserved samples

The separate `audit-coverage.py` re-enumerates the primes under the original strict nominal bound, checks every support ordinal, owner and ordered-source digest, and reconciles all packet gate and quota totals against the independently generated canonical model. It also checks the literal saved receipt bytes for block 1/packet 1, block 6/packet 8 and block 8/packet 6; all three selected raw receipts were separately re-audited against exported owners using the resume mode, without rerunning the exact worker. `coverage.ndjson` (SHA-256 `667dedf0144e29fa2e0f0d94feb9e70225327625b824b298eda4d3cab299a9df`) contains the full-scope reconciliation, including the two earlier certificates. The ordered summary has all 56 new packets; the three compressed raw wrappers here are samples, not the entire raw log. The rest can be reproduced with the committed worker and audit code.

Use the staging instructions in the [candidate-free plan](../p43-q271-remainder/README.md) to regenerate all original blocks; place its nine manifests, combined `manifests.ndjson`, frozen worker, and two `packet-9-1` input files in `INPUT_DIR`. Also copy this folder's historical `owner-export.js` to that input directory. From this folder run:

```sh
python3 audit-coverage.py "$INPUT_DIR" . receipt-1-1-resumed.ndjson receipt-6-8.ndjson receipt-8-6.ndjson | cmp - coverage.ndjson
python3 audit-run.py resume "$INPUT_DIR" 6 8 < receipt-6-8.ndjson
```
