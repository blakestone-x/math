# When does time sharing improve thermoelectric power?

**19 December 2026 · Proposed analytic results and a computer-assisted example**

[One page](brief.pdf) · [Paper](paper.pdf) · [Direct frontier](direct.md) · [Time sharing](variation.md) · [Second proof and uniform heat interval](width.md) · [Example](example.md)

Consider one elastic channel with no probes, fixed hot and cold temperatures, a full energy line and a cap on average heat. With arbitrary transmission, a single setting is optimal. With a bound on the total variation of transmission along the energy axis, **there is a heat interval where every static strategy loses to two alternating settings**. The established result on the rectangular passband is due to Whitney. The [proof](direct.md) identifies the prior work and states our separate claims.

### The resource matters

* Unrestricted transmission gives a strictly concave power curve up to the heat needed for maximum power. Each interior budget has a unique optimal voltage and band up to reflection and null sets. A joint log-concavity argument treats the bias globally. The scaled voltage increases with fractional heat price, and at fixed fractional price it increases with the cold-to-hot temperature ratio.
* Near maximum power, the best finite band beats every monotone filter by a quantity smaller than every power of the heat reduction. The paper gives its sharp leading equivalent.
* Now charge for both rises and falls in transmission and allow total variation one per setting. The optimal time-sharing frontier has exactly one straight segment below maximum power, at **every temperature ratio**. At its endpoints a step and a half-height band use distinct voltages. The larger heat is more than 1.2 times the smaller one. The theorem scales to every positive variation budget at most one. The variation assumption is separate from pole count or fabrication cost.
* At temperatures 2 and 1, the segment runs approximately from heat 0.145023 to 0.250904. At heat 0.185, power rises from 0.06762752 to 0.06812327 under time sharing, **0.73306%** before extra costs. Use the higher voltage about 37.76% of the time. Five distinct price bounds cover all static voltages. A single common price would miss the strict advantage.

The example needs average heat accounting and equilibrated settings. It allows different transmission functions at the two voltages. Switching costs, heat buffering and finite transition times are excluded. Holding the voltage fixed and mixing only transmission functions cannot produce this improvement. The exact static curve inside the segment remains of interest. The pointwise support already suggests how to treat intermediate variation budgets between one and two.

### Challenge the claim

The critical steps are preservation of strict bias curvature after integrating over energies, a unique crossing of the two optimized objectives, and exclusion of a sequence of static settings approaching the straight segment. The proof of the crossing uses a comparison with exponential random variables. The [second proof](width.md) instead differentiates in the temperature ratio and compares the endpoints. The numerical examples only test these analytic arguments.

Run with Python 3.11+ in this folder. The first three use only the standard library and the sibling matched-heat interval library. The diagnostic uses mpmath for 56 operating points, nine small excesses and an independent physical-energy quadrature. The final command needs Pandoc and pdfLaTeX.

~~~sh
python3 -B constants.py
python3 -B width_check.py
python3 -B example.py
python3 -B diagnostic.py
python3 -B paper.py
~~~

[Recorded bounds](example.txt) · [Diagnostic values](diagnostic.txt) · [Related finite-load sensitivity](../2026-12-19-loss/break_even.md). AI-assisted work for independent review.
