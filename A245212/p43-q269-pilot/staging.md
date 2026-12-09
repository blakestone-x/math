# Staged isolated q269 pilot, block 6 packet 13

**Status and scope.** Candidate-free certification only; the staged worker's exact mode and its independent terminal audit were **not run**. The sole planned raw support is \((43,269,3877)\), original ordinal 479 in original block 6, packet 13, at \(v_2(n)=36\) and exactly three distinct odd prime divisors. The candidate-free packet has 122 disjoint prospective windows and exactly 9,004 slots. This scope includes neither ordinal 766 (the previously closed pilot) nor any other block, packet, \(q\), or first prime.

## Unmodified anchored plan

The authenticated q269 packet model and synchronous owner exporter are inherited unmodified. The model source SHA is `1bab1a195110283b1c7f89033b072dc05f308c94c8c808ba9bdb81a95afd9aac`; it independently regenerated block6/13's whole owner and signed-forecast digests for this stage. The prospective terminal worker accepts precisely three canonical JSONL records concatenated with no extra separators. It checks whole byte lengths, SHA, row positions, original row digest, and packet identity before recalculating only the candidate-free forecast commitments.

| Input in order | Exact bytes | SHA-256 |
|:--|--:|:--|
| Original `original-block6.ndjson` | 23974 | `f76cfe197558c0780e4cc44ecdf562406c0b894d5529400f50efefa99099471d` |
| Frozen `block6-manifest.ndjson` | 8700 | `cb477609bc74d89d0dcc0819bd655f0bfe191bdd863521387505f92802b88744` |
| Unmodified `owners.ndjson` | 8320 | `5c44373f29b7cf88c5fe900134a0da97a7cd5eb12ea4c5564ce338cec78874b9` |

The sole row digest is `061adbff6622dfb7553038149361bd08caca7fe775b2de0856c40ca2d86d4bc4`. The complete owner digest is `6df41234970d555bf036d9ab54ed0e4fdd71dfb5332c8f7637af76b90b6c3483`, the separate signed forecast digest `fe6823660fb41b31a04c68de4240e2cbbdba93386fac7a2d44bcaab317b37ea0`. Candidate-free checkpoints check exact half-open disjointness, per-row and whole-support slot counts, and every signed bound against fixed first-axis products and interval endpoints. In the candidate-free JS preflight, the maximum actual exponent was only 64, elapsed 11 ms, and peak 36,324 KiB RSS. An independent Python preflight checked all 122 interval and forecast bounds and the exact pinned JS preflight receipt. No second exponent inside an interval was tested by any of these steps.

## Staged exact gates, not executed

For a permitted future slot, denote the three already-fixed (including dyadic) divisor products by \(P,Q,W\), where \(W\) includes the factor 2. With \(d\ge1\) the last exponent at prime \(v\), put \(Y=v^d,\ B=d+1,\ w=v-1,\ Z=wQ-P,\ \Theta=wW-vP\). The signed identity is
\[
 w^2\big(PH_v(d)+Q\sigma(v^d)-WU_v(d)\big)=(vY-1)Z-wBY\Theta.
\]
Thus \(v^d\mid Z\) at equality. The both-zero case is excluded by the fixed-ray argument: \(\Theta=0\) forces \(v\mid W\), so this distinct last prime, which exceeds 37, divides one of the shifted fixed odd exponents. That fixed exponent is at least \(v-1\), and \(H_u(e)/\sigma(u^e)>e\) forces \(P/Q>v-1\), hence \(Z<0\). The staged worker treats any both-zero state as an invariant failure. If one coefficient is zero or their signs disagree, equality is impossible. Otherwise the only possible \(B\) is the integer floor of \(vZ/(w\Theta)\), because at equality it differs from \(B\) by \(B/(v^B-1)\in(0,1)\).

The other staged gates are the exact owner floor, the coefficient-bit cutoff and the stricter \((\ell(v)-1)d<\ell(|Z|)\), divisibility by \(v\), then exact \(v^d\) divisibility. Both signed residual forms and consistency are required for any survivor. An equality is logged with its exact ordered exponent tuple and both residuals, and stops the process immediately. Both worker and independent audit fail closed on malformed raw bytes, unrecognized scope, or guard mismatch. Stdout (and an equality receipt on stderr) is written synchronously, not with an asynchronous flush.

The pinned maximum forecast is \(U_Z=5152,\ U_\Theta=5164,\ U_{\rm scaled}=10802,\ d_{\max}=489\), last power bits at most 5616, and inclusive local last-power bits at most 5628. Every per-owner cap is checked before relevant future construction, and all actual exponents must be strictly below 20,000. The independent terminal audit, when permitted, uses explicit divisor-power accumulation for \(H\) and \(\sigma\), exact positive-denominator divmod, and repeated prime division cross-checked against the large modulus. It will require the exact primary order and hashes for all signed rays and every owner gate stream. No residual or gate counts are represented as observed here.

## Replay

With the three pinned inputs in a staging directory, the following are candidate-free verification commands:
```bash
set -euo pipefail
cat original-block6.ndjson block6-manifest.ndjson owners.ndjson |
  timeout -k 1 45 node --max-old-space-size=64 worker.js preflight > preflight.ndjson
cat original-block6.ndjson block6-manifest.ndjson owners.ndjson preflight.ndjson |
  timeout -k 1 45 python3 audit.py preflight
```
Regenerate the exact owner input, without terminal computation, using the previous worker's `owners 6 13` mode on the concatenated original block and model. The earlier unmodified exporter and exact old originals already exist in the q269 remainder package.

**Only upon separate approval**, a primary exact run uses the same three inputs with `timeout -k 1 45 node --max-old-space-size=64 worker.js exact`; preserve stdout and stderr before parsing. Feed those same three inputs plus complete exact stdout to `timeout -k 1 45 python3 audit.py audit`. The Node child has external 45 s, 64 MiB old heap, internal <44 s and peak <=150 MiB RSS; the Python audit retains the independent arithmetic wall/RSS checks. Do not use a partial output as evidence.

| Staged/candidate-free artifact | SHA-256 |
|:--|:--|
| worker.js | `b4c7bec5cae391b7f2d1fade1e31cb624328d9165c43ef60214b710b134dfdc7` |
| audit.py | `9f5f0e28f5034cf515333c0ce892012881bcc38b4981b1062a76fa8ebc0cbf6a` |
| owners.ndjson | `5c44373f29b7cf88c5fe900134a0da97a7cd5eb12ea4c5564ce338cec78874b9` |
| candidate-free-owner-audit.ndjson | `04467f482823dcd64a12a37c41b9285f3f16d9d08a19927bf12b6404fb82d141` |
| preflight.ndjson | `78dabf8f50b354d5870d356145f51d0488375183ea945bc1d110f0e4ea78bb31` |
| independent-preflight.ndjson | `9851ea056cd51c93072630cedc28bf25ad3c3fe1f69fc28b0bab6f0e141ee579` |

The primary preflight's inner receipt digest is `c365a5a0d5eb3738986e2beb0ce0a87669ecfceff9da2e100e9fc81e68bd9233`. The separate independent preflight reports exactly block 6 / packet 13 / ordinal 479, 122 windows, 9,004 slots, and zero terminal tests.
