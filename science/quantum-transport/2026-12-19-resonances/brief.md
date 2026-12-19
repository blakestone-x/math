---
title: "How much can a finite filter recover?"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Four-terminal heat engines can route electrons through two additional
reservoirs while drawing zero net charge and heat from either. Theory
predicts a large relative gain close to the maximum possible efficiency.
A natural objection is that ideal filters turn on and off too sharply for
any physical circuit. We have two proposed results about what survives
with a finite number of resonances.

## Twenty-four resonances go a long way

We compare the leading power near Carnot efficiency with that of the
best direct single-channel engine. Set the direct value to one. With
one mode at each of the four terminals, the project's ideal limit is
three. At most 24 poles counting multiplicity suffice for each of the
following lower bounds.

| Design | Distinct pole locations allowed | Leading power relative to direct |
|---|---:|---:|
| Previous split cascade | 12 | 2.60237 |
| Cascade with two extra static mixers | 12 | 2.85261 |
| Coupled resonances with shared ports | 24 | 2.98394 |

These are asymptotic guarantees in an ideal lossless scattering model.
The finite simulations use less extreme settings and achieve smaller
gains. At hot and cold temperatures of 2 and 1 in model units, one
simulation produced power of only $8.98\times10^{-12}$ and hot heat
of $1.80\times10^{-11}$ in units of $k_B^2T_C^2/h$. Higher relative
performance does not imply useful power at that operating point.

## A cost law and a cheap first test

For a simpler architecture that switches between two prescribed sets
of connections, the ideal coefficient is two. To come within a fraction
$\varepsilon$ of that value requires about
$\log^2(1/\varepsilon)/\pi^2$ poles as $\varepsilon$ tends to zero.
Here poles are counted with multiplicity. The more flexible four-port
has the same growth order, with its exact constant still open.

Test the mixers first with just three microwave stages. The proposed
circuit predicts a 12.45 dB drop in unwanted transmission when the
linewidths halve at the specified settings. Without the mixers the
prediction is 6.37 dB. This tests the proposed interference cancellation.
It cannot verify conversion of heat to power.

No prototype has been tested. Finite linewidth, losses, temperature
control and the cost of thermalizing the probes remain material risks.
