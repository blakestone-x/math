# Choosing two probe temperatures

**19 December 2026 · Proposed analytic and computer-assisted results**

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [One-mode proof](pair.md) · [Multiple modes](modes.md) · [Joint link budgets](joint.md) · [Certificate](pair.py)

Any two distinct prescribed probe temperatures suffice to approach the [reciprocal contact limit](../2026-12-19-contacts/README.md). The choice affects how many probes and links it takes. We propose a complete classification of the rate for fixed pairs, with one mode per probe. Both cases occur strictly between the two lead temperatures. A single common probe temperature leaves a uniform positive gap, even if it varies with the design, lies outside the lead temperatures and each probe can use arbitrarily many modes.

## A quadratic moment decides the rate

Use lead temperatures 2 and 1, one external mode per lead and $k_B=h=1$. Fix heat at the direct maximum-power value or use its positive cap. Let $Z_l(x)$ and $j_l^*(x)$ be the return logit and signed current of lead $l$ at the [matched optimum](../2026-12-19-support/matched_saddle.md), on its contact region $\Omega$. For the two prescribed **inverse temperatures** $b\ne c$ form
$$
 \mathcal J(b,c)=\sum_l\int_\Omega (Z_l-bx)(Z_l-cx)j_l^*(x)\,dx .
$$

| Fixed inverse temperatures | One-mode probes needed for loss $\epsilon$ | Internal links needed |
|:---|:---:|:---:|
| $\mathcal J=0$ | order $\epsilon^{-1}$ | order $\epsilon^{-2}$ |
| $\mathcal J\ne0$ | order $\epsilon^{-3}$ | order $\epsilon^{-5}$ |

Each row gives simultaneous upper bounds and necessary lower bounds up to constants depending on the pair. A link is an unordered pair of probes transmitting on a set of positive measure. At $b=.57$ there is a unique zero $c_*\in(.755,.80)$, defined exactly by the integral. Thus $(.57,c_*)$ and $(.57,.80)$ illustrate the two different rates. Exact tuning matters. No uniformity in $c\to c_*$ is claimed.

When the slopes on an internal link differ, its entropy determines a fourth pairing in addition to the two conserved moments and the entropy pairing. At a zero, small local exchanges can satisfy all four conditions efficiently. Away from a zero, our construction carries this extra quantity through progressively more distant probe potentials. A truncated quadratic test shows that the resulting rate cannot be improved even using links between equal-temperature probes.

## Multiple modes per probe

With $N$ probes and $M\ge N$ total probe modes, allow unrestricted internal links. At a zero of the moment, reaching order $N^{-2}$ loss takes order $N^3$ modes. Every other fixed pair requires exponentially many modes for the same order. Its [loss law](modes.md) has three regimes.

* For $N\le M\le N^5$ the loss has order $(NM)^{-1/6}$.
* For $M\ge N^5$ the rate becomes $1/[N(1+\log(M/N^5))]$ until it reaches order $N^{-2}$.
* More modes beyond that threshold cannot improve the order in $N$.

The [joint budget theorem](joint.md) also limits the internal link count. With order $N$ links, a tuned pair can reach inverse-square loss using order $N^4$ modes. At an untuned pair, even unrestricted links cannot reduce the required mode count for that rate below exponential.

These are ideal reciprocal constructions with individual particle and energy balance. The results do not limit probe potentials, bandwidth or rational order and do not assert practical stability.

## Replay

Run with Python 3.11 or later, assertions enabled, from this folder.

~~~sh
PYTHONPATH=../2026-12-19-support python3 -B pair.py
~~~

The [checker](pair.py) uses the sibling [integer interval arithmetic](../2026-12-19-support/single_band.py) and [matched prices](../2026-12-19-support/matched_saddle.py). See [pair.txt](pair.txt) for the transcript and Section 2 for the analytic tail bounds. The construction uses the [temperature and link law](../2026-12-19-thermal/README.md), [forest concentration argument](../2026-12-19-ring/forest.md) and [contact mesh estimates](../2026-12-19-resource-rates/resources.md). Rebuild the paper using **python3 paper.py** with Pandoc and pdfLaTeX installed, and the brief using **pdflatex brief.tex**.

AI-assisted mathematical research for independent review.
