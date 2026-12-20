# An oscillating heat engine can beat its own steady branch

[Brief](brief.pdf) · [Paper](paper.pdf) · [Six-band engines](engine.md) · [Interior probe temperatures](warm.md) · [Matched comparison](comparison.md)

**Proposed computer-assisted result.** Two floating probes can sustain a varying current while delivering strictly positive average electrical power. A passive circuit with seven fixed reciprocal swap bands has two nearby operating settings with the **same voltage, lead temperatures and mean heat input**. One gives an attracting steady current. The other gives an attracting oscillation with higher mean power. Only the constant energy offset of the filters changes between runs. There is one channel per terminal and no time-varying drive.

This comparison covers every nearby attracting equilibrium of this circuit under the same mean heat cap. It is local in gate and probe state. It does not establish a gain over optimized static designs. The two outcomes require different offsets. Both the amplitude and the gain vanish at onset.

## Four finite examples

Use $k_B=h=1$ and the [instantaneous flat-density inventory law](../2026-12-20-oscillation/two.md). The table shows approximate **limits at onset** for the seven-band examples. $T_C=1$. The current swings remain arbitrarily small near the crossing. A and B have both probe temperatures below the cold lead. C and D have both inside the lead interval. All probe potentials exceed the higher lead potential.

| Case | Hot temperature | Voltage | Power | Heat | Efficiency |
|---|---:|---:|---:|---:|---:|
| A | 2 | 1.79354 | 0.000000178 | 0.000001238 | 14.36% |
| B | 8 | 10.29523 | 0.00032376 | 0.00068045 | 47.58% |
| C | 8 | 12.33159 | 0.000009070 | 0.00003721 | 24.38% |
| D | 20 | 23.48051 | 0.00195621 | 0.00533156 | 36.69% |

[The six-band checks](engine.txt) and [warmer cases](warm.txt) enclose a supercritical Hopf crossing and nonzero current response for four explicit circuits with no direct lead bypass. In a [first comparison](gain.txt), allowing only the hot potential to change, the neighboring equilibrium at matched heat would actually win, but is unstable. This prompted an alternative test at fixed voltage.

The seventh band transmits directly between the two leads near an energy where their occupations coincide. It changes the derivative of hot heat with respect to a common gate offset without altering the probe dynamics. The [slope enclosures](control.txt) put the two stable branches on the same side in heat and on opposite sides in power. The gain is linear to leading order in the heat reduction. The [curvature check](curvature.txt) also isolates a critical width between 99% and 100% of each listed direct width at which the gain has square-root order. Large differential slopes compare small differences. They do not imply high efficiency.

## Checks and limitations

The calculations use integer interval arithmetic, exact polynomial signs, analytic quadrature tails and the [Hopf coefficient in Kuznetsov, equation (2)](https://doi.org/10.4249/scholarpedia.1858). A separate [75-digit test](independent.py) uses 12-node quadrature and finite differences of the rates in temperature and chemical potential. Its [estimates](independent.txt) agree with the signs and differential gain bounds.

The [previous thermal construction](../2026-12-20-thermal-cycle/README.md) works for any unequal temperatures but leaves the contact scales unspecified. Here the gates are finite and explicit. The next test is a finite-amplitude enclosure under a stated heat cap. The usable gate range, noise tolerance and cost of gate control remain unknown. No bench result or priority claim is made.

Run from this directory with Python 3, assertions enabled and the adjacent [interval module](../2026-12-19-nine-poles/exact.py) in place. The independent diagnostic uses mpmath. Rebuilding the two documents uses Pandoc, pdfLaTeX and TikZ.

~~~sh
for p in engine warm gain control curvature
do
    python3 -B "$p.py" > "$p.new" || exit 1
    diff "$p.txt" "$p.new" || exit 1
done
python3 -B independent.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

AI-assisted research draft for independent review.
