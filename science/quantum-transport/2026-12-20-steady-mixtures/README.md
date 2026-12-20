# Can a passive cycle beat even a mixture of steady engines?

[Brief](brief.pdf) · [Paper](paper.pdf) · [First circuit](cap.md) · [Larger relative gain](thin.md) · [Finite passive filters](rational.md)

**Proposed computer-assisted theorem.** In a four-terminal engine, the mean output of an attracting periodic orbit lies strictly outside the closed convex hull of **all** equilibrium outputs of the same circuit at fixed voltage. Even a competitor allowed to alternate freely among stable and unstable equilibria at arbitrary constant gate offsets, and to spend less heat, produces less mean power. Idling is allowed. This rules out explaining the output by a steady mixture in the model. Such a comparison gives no bound on energy transferred during transitions.

The [previous 20.9% example](../2026-12-20-gate/README.md) loses to a lower-heat steady point. We move just the direct lead-to-lead band. Both new designs keep the same six probe bands and the same [attracting motion](../2026-12-20-gate/cycle.md), with a fundamental period between 3,217,264,857 and 3,217,264,858. Total mean power and heat change because the direct path bypasses both probes. There is no external drive.

## A strict inequality with a very small margin

Use temperatures 2 and 1, voltage 1.793536931414427, one mode per terminal, two floating Fermi probes and $k_B=h=1$. At the cycle the lead potentials are −0.969815384814427 and 0.8237215466. All competitors may shift both potentials by any common amount. The two rows are separate devices. Values of mean power $P_c$, heat $Q_c$ and their ratio are rounded.

| Direct center | Full width | Power | Heat | Efficiency | Certified margin as fraction of cycle power |
|---|---:|---:|---:|---:|---:|
| 3.60862386 | 0.001 | 0.00006092223 | 0.00015626880 | 38.99% | Over 4.9 parts per billion |
| 4.00878415 | 0.0000045 | 0.00000046520 | 0.00000200394 | 23.21% | Over 0.706 parts per million |


For the second design every steady output $(Q,P)$ satisfies
$$
 P-0.23Q\le 4.293664\cdot10^{-9}
 <4.2939928\cdot10^{-9}< P_c-0.23Q_c .
$$
A linear inequality survives mixing and taking limits. If $Q\le Q_c$, the difference in power exceeds $3.288\cdot10^{-13}$ plus 23% of the unused heat. The [wider contact](cap.md) uses a heat price of 0.25. The effect is far too small here to treat as a commercial performance claim.

## What to challenge

* Could an equilibrium escape to extreme potential or temperature? The global proof excludes distant gates by entropy and supply bounds. Conservation then bounds averages in separate bands, which bound both probe logits.
* Could rounding reverse the sign? The [first sweep](gates.txt) and [second sweep](thin.txt) use outward arithmetic, checked quadrature tails and analytic bounds on the score derivative. Both start with 77,440 central cells. They certify the score with 352 and 348 tests respectively.
* Are perfectly sharp filters essential? A [stability proof](rational.md) treats all sufficiently small integrated spectral errors weighted by $1+|E|$. It includes an explicit sequence of symmetric causal rational scatterers. The proof gives no practical pole count.

## Replay

Use Python 3 with SymPy, C++17 and the binary64 assumptions in [the first proof](cap.md). Keep assertions enabled and the neighboring project directories available. The first command rechecks the common periodic orbit. Rebuilding the documents requires Pandoc, pdfLaTeX and TikZ.

~~~sh
set -e
(cd ../2026-12-20-gate && python3 -B cycle.py)
python3 -B nodes.py
python3 -B thin_nodes.py
for p in gates thin
do
    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
      -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
      "$p.cpp" -o "$p"
    "./$p"
done
python3 -B stages.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The closest comparison here is the [single steady setting at exact heat](../2026-12-20-gate/comparison.md). The larger [stationary optimum](../2026-12-19-two-probe-optimum/README.md) optimizes the filters themselves at a different heat budget. The next test is to let the competitor also change voltage. The physical model assumes instantaneous Fermi equilibration at unit flat density, even when a passive rational scatterer has a long delay. No practical timing, power resolution or experimental validation is claimed. AI-assisted research draft for independent review.
