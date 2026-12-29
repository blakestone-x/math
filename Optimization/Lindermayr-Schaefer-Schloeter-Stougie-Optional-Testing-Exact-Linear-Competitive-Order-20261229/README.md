# Optimal competitive order for optional testing in online flow-time scheduling

In the optional-testing flow model of Lindermayr–Schäfer–Schlöter–Stougie, the competitive ratio is Θ(n) for n jobs, even randomized against oblivious input and with unit test times. Staggered pairs of independent hidden types force expected wasted work accumulating over time; a fixed-mode work-conserving algorithm gives matching linear upper order. This improves the source's deterministic lower bound and does not answer its distinct obligatory-testing machine-count question.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

**Status:** dual independent internal hard audits; novelty provisional, not external peer review.

**Lean coverage:** [Finite hidden-pair workload and discrete randomized bound](Lean/README.md) with 25 checked declarations. The general scheduler-history and continuous-time extensions remain prose.
