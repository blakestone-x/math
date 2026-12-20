# Six probes at two temperatures, with a mode-count stress test

Numerical illustration of the stable completion argument. The same prescribed external currents, probe states and two fixed probe temperatures admit quite different channel costs. These tests illustrate conditioning and a tradeoff in the lower bound on local decay. They give neither an interval proof nor a physical design.

## Reproduce

Use Python 3 with mpmath and assertions enabled. Run in this directory.

```sh
python3 -B check.py > results.new
diff results.txt results.new
```

The program uses 60 decimal digits. The amplitudes are solved using endpoint primitives of Fermi functions, including the dilogarithm. A separate 24-node Gauss–Legendre integration recomputes the full balance residual and outgoing Jacobian. The result is a floating-point diagnostic. Last digits of residuals may change with library versions.

## Model

Use one external mode per lead, unit inventory densities and units with Planck's and Boltzmann's constants equal to one. Set hot and cold temperatures to 2 and 1, potentials to 0 and 3. Let S = π²/3, P = 0.02, I = P/3, Q = 2P/0.95. Over the full energy line exchange the hot lead with probe A and the cold lead with B, each on its own mode. Set

    μA = −I                 TA² = 4 − (2Q + I²)/S
    μB = 3 + I              TB² = 1 + (2(Q − P) − I²)/S.

The inventory moments relative to a filled negative half-line are (μ, (μ² + ST²)/2), so the required outgoing internal moments are (I,Q) at A, (−I,−Q) at B, and zero at four auxiliary probes. The load receives 0.02 power at 95% of Carnot efficiency.

Use logit y·(1,E) with y = (μ/T, −1/T). Give each temperature group two more probes with intercepts +2 and −2. For each cross edge i,j between groups let x be its crossing, D = 1/TB − 1/TA, and s = (u_i + u_j)/D for intercepts u. A current (J,U) on that edge costs q = D(U − xJ) in the first scalar budget and s q in the second. Thus R = D(Q − x_AB I), M = s_AB R.

## Two ways of spending the same budget

Give each of the nine edges a fast contribution q = ηR, plus an optional amount base_share × R on A–B. Divide the remainder of R between the two equal-intercept auxiliary edges to satisfy the M constraint, using extra bands of width 0.02 centered where the two logits are opposite. For the nine fast contributions the divergence equations have a one-dimensional nullspace. Realize each current with two nonnegative transmission levels on opposite sides of its crossing. Assign a separate bank of ceil(t) channel pairs to each level t, using probability t/ceil(t) on each pair. Count both ends and the two lead-contact probe modes.

* With zero base share choose the minimum Euclidean norm particle flow. At η = 0.025 this allocation uses 76,326 probe modes. At η = 0.00001 it uses 481,166,237,538. The ratio of the fifth to fourth smallest eigenvalues of the symmetric Jacobian reaches about 18.48. This illustrates the separation of four slow directions from the rest.
* With nonzero base share set η = (1 − base_share)/40 and adjust the free circulation so the A–B fast contribution carries particle current I. At base share 0.999 only 86 probe modes suffice in this numerical construction. This deliberately nonuniform variant exploits the special two-contact demand of this example. Its local decay bound is much weaker. It does not replace the general construction or establish the best mode count.

All bands stay fixed when differentiating the model. The program calls the Jacobian of outgoing probe residuals H and the inventory Jacobian C. It reports eigenvalues of sym H and the smallest generalized eigenvalue of (sym H,C). Positivity of the latter would imply local exponential attraction for the differential equation C(y) dy/dt = −F(y) with F the outgoing residual. The figures describe a neighborhood of an ideal operating point. No global convergence, finite fabrication margin, noise tolerance or physical settling time is inferred.
