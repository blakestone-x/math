# Exact fixed-law small-gap asymptotics for Gaussian near-optimal clusters

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For every fixed finite Gaussian vector, with arbitrary mean and possibly singular covariance, the probability that at least k coordinates lie within η of the maximum is either zero for all sufficiently small η, or Cη^d+O(η^(d+1)), with C>0. Exactly determine d as the minimum codimension of an attainable k-fold top-tie face in the Gaussian support. The coefficient is an alternating subset sum of Gaussian face integrals times bounded transverse polytope volumes. In the full-rank case this reduces to a difference-density and conditional-probability formula.

Includes singular, perfectly duplicated and deterministic coordinates without arbitrary tie-breaking. An example shows why mere rank of selected pairwise differences does not always determine the exponent.

Primary [Shen, arXiv:2612.44832v1](https://arxiv.org/abs/2612.44832), whose high-dimensional uniform anti-concentration problem is distinct. Classical polyhedral tube/coarea techniques are credited. Fixed-distribution only, no uniform constants as dimension or covariance degenerates. Two independent audits passed. Run `node checker.js` for exact indicator/interval diagnostics.