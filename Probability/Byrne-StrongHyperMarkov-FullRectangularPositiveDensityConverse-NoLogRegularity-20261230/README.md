# The strong hyper Markov converse for arbitrary rectangular probability tables

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

Let a random positive probability table have a density positive almost everywhere. Suppose its row margin is independent of the entire row-conditional matrix and its column margin independent of the entire column-conditional matrix. The paper proves, for **every rectangular table size**, that both margins must be Dirichlet and the complete density must be a Dirichlet table density multiplied by an arbitrary measurable integrable odds-ratio weight. The two Dirichlet margins have a common total parameter.

This establishes the converse left open in [Simon Byrne's 2011 Cambridge thesis](https://api.repository.cam.ac.uk/server/api/core/bitstreams/5a9d9e74-51bf-4972-9c69-a2e3f63b983f/content), Theorem 1.7.1, printed p. 16, in the natural positive-density setting. **No continuity, differentiability or local integrability of the log density is assumed.**

The proof derives regularity only of the marginal log densities, by combining shifts along one generic odds fiber. Commuting row and column scaling finite differences then avoid differentiating the potentially nonintegrable full log density. Conditional uniqueness on odds fibers identifies the complete law.

The classical binary converse (Geiger–Heckerman), higher-dimensional sufficient construction (Byrne), and odds reweighting/conditioning (Byrne–Dawid) are credited. This strengthens the [previous log-regularity result](https://github.com/blakestone-x/math/blob/ea625f44a9e799e52eddf9aeea30bcb716ae3105/Probability/Byrne-StrongHyperMarkov-RectangularOddsDirichletConverse-LinAllAlphabetReversibility-20261230/manuscript.pdf). It does not classify arbitrary singular table laws or structural zero patterns.
