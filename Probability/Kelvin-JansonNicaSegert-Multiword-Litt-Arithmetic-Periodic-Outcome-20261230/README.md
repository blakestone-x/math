# Arithmetic spans and periodic outcomes in multiple-pattern Litt games

We give exact integer coordinates for arbitrary integer local scores on the de Bruijn graph, an explicit gcd test for the aperiodicity condition asked about by Janson–Nica–Segert §9.2, exact modular counts, and first-order win/tie probabilities in all lattice classes. An explicit fair binary game with four three-letter words per player has exact signed win counts at every horizon and more likely winners alternating indefinitely.

- [Compiled proof](paper.pdf) ([LaTeX](paper.tex)).
- gauge-checker.py: exact arithmetic diagnostics.
- periodic-winner-checker.py: exact count diagnostics.
- independent-periodic-winner-checker.py: additional independent symbolic and literal-string checks.
- VERIFICATION.md: review and replay summary.

Source [Janson–Nica–Segert (2025)](https://arxiv.org/abs/2503.19035v1), Prop. 6.6, Prop. 6.8, Ex. 6.5 and §9.2. Their abstract modular criterion, variance condition and aperiodic Edgeworth theory are prior. [Ekhad–Zeilberger](https://arxiv.org/abs/2405.13561v1) explicitly give arbitrary same-length multi-pattern rational generating systems; the transfer mechanism is not new. [Grimmett–Grimmett](https://arxiv.org/abs/2612.46520v1) and [Laschos](https://arxiv.org/abs/2612.29309v1) treat single-word comparisons. The oscillating example does not contradict those results. General integer-valued Markov Edgeworth theory is prior. Distinct proposed scope: short-path unimodular coordinates, exact modular counts, explicit endpoint-periodic first-order outcomes, and closed finite-horizon signed-count formula for this balanced example. No full finite-horizon comparison or eventual sign when leading coefficient vanishes.