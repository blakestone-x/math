# Exact result for q269 block 6 packet 13

**Result (isolated support only).** No solution of the A245212 identity \(H(n)+\sigma(n)=2n\tau(n)\) with \(v_2(n)=36\) has its three distinct odd prime bases equal to \((43,269,3877)\). That tuple is original ordinal 479, the sole support in block 6 / packet 13. No other q269 packet or support is excluded by this run.

Use the previously frozen candidate-free cover, owner export, signed forecast, and staging proof for this one packet. The original row's three whole-window retirements (268 prospective slots) were already proved analytically, so the exact owner cover has **122 disjoint windows / 9,004 slots**. The separately frozen worker was invoked in exact mode once, against the three authenticated canonical original/model/owner inputs. It exited zero. Canonical stdout and exact stderr were saved before independent arithmetic replay. The frozen Python checker then replayed the saved result using explicit divisor sums, independent positive integer divmod for the signed quotient, and repeated division for divisibility. It reconstructed the full ordered signed ray stream and every owner gate stream, and matched both digests. There were no residual rows or equality witnesses; divisibility or owner/bit arguments excluded every slot.

| Last-ray outcome | Slots |
|:--|--:|
| Below the disjoint owner floor | 13 |
| Coefficient bit-length gate | 1,036 |
| Sharper last-prime size gate | 4,610 |
| Last-prime divisibility failed | 3,313 |
| Full last-prime-power divisibility failed | 32 |
| All other gates or exact signed comparisons | 0 |
| **Total** | **9,004** |

Highest observed signed coefficient lengths were \(\ell(|Z|)=4700,\ \ell(|\Theta|)=4694\). The largest tested last exponent was 321 and the largest tested last power was 1,742 bits. The highest actual materialized exponent, including the fixed second-axis local operations, was 788. Terminal duration was 281 ms and peak child RSS was 51,440 KiB, under the original external 45 s / Node old heap 64 MiB / internal <44 s and peak <=150 MiB RSS / actual exponent <20,000 guards.

| Frozen evidence | SHA-256 |
|:--|:--|
| Canonical exact stdout `exact.ndjson` | `c8c40929853372b708ea4fbcbec918170aed494b46f70df6a37fe29fca81d02b` |
| Literal exact stderr `exact-stderr.ndjson` | `2d0fc8a2d4323c724ef27460c7fa114cfefe74933ebf723aba4fda42f1efbb65` |
| Independent result `independent-exact.ndjson` | `0deb38c82ec575c98e1d9f0e521df419b6f37a94300da017fc25ed981d96761f` |
| Exact inner receipt | `c056f49737d12286811f00415a2dd420dcc415d06fad38b719d7dbbaf5789178` |
| Signed ray stream | `854b0755739061a7ba05a1a73cd9bc98782a1411a53ebb0bb265b113c51c7271` |
| Owner gate stream | `b957c33431512cca1c807bdd4e77b544bf80fe022b59dd4c20a3f6e6f5d63232` |

The raw transport `exact-transport.ndjson` preserves literal stdout and stderr as base64 plus both raw SHA values and child exit code. The full audit can be repeated without repeating the primary exact invocation:
```bash
set -euo pipefail
cat original-block6.ndjson block6-manifest.ndjson owners.ndjson exact.ndjson |
  timeout -k 1 45 python3 audit.py audit
```
Use the staged independent audit SHA `9f5f0e28f5034cf515333c0ce892012881bcc38b4981b1062a76fa8ebc0cbf6a`. The exact worker source SHA was `b4c7bec5cae391b7f2d1fade1e31cb624328d9165c43ef60214b710b134dfdc7`. No other terminal invocation occurred.

## Reproduction and scope

For the original authenticated block and model, follow the [candidate-free plan](../p43-q269-remainder/README.md). This folder ships the canonical 8,320-byte ownership record. Run the independent replay against the saved literal exact stdout; root did so and it matched `independent-exact.ndjson` byte-for-byte. The [worker staging record](staging.md) documents the input and the separately preserved preflights. Of the 68 nonempty planned packets, only this single packet has been tested; 67 still remain. No other support is newly excluded here.
