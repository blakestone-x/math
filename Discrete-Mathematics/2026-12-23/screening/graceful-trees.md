# Graceful trees

**FAILED** — screened only. No new result or Lean file.

[Open Problem Garden, Graceful Tree Conjecture](https://www.openproblemgarden.org/op/graceful_tree_conjecture) asks whether “All trees are graceful”. For every finite tree with $m$ edges, must there be a bijection from its vertices onto $\{0,\dots,m\}$ whose absolute differences on edges are exactly $1,\dots,m$?

A graceful labeling generates a cyclic decomposition of the complete graph on $2m+1$ vertices into copies of the tree. A specific tree with a certificate excluding all labelings would refute the conjecture. A construction for an uncovered infinite family would give partial progress.

### Three independent references

- [Letzter, Pokrovskiy and Williams, Conjecture 1.1](https://arxiv.org/abs/2511.11331) distinguish obtaining almost all differences from obtaining every one.
- [Shan and Zhong, abstract and introduction](https://arxiv.org/abs/2605.14295) give constructions for two families of spiders.
- [Okechukwu, abstract and Theorem 1.1](https://arxiv.org/abs/2611.01340) embeds a tree in a larger graceful tree and credits AI assistance in the acknowledgments.

### Resolution check · 2026-12-23 UTC

I searched arXiv for “graceful tree”, “graceful labeling”, “graceful tree conjecture” with “proof”, and “graceful tree” with AI model terms, plus Crossref for “proof graceful tree conjecture”. Two apparent resolutions have been withdrawn. [Gilbert](https://arxiv.org/abs/0709.2201) withdrew in 2010. [Chalise, Clark and Gnang](https://arxiv.org/abs/2409.01981v3) withdrew in September 2026 over a composition lemma. The July 2026 version of the first reference calls the full problem open. I found no subsequent resolution in the records searched.

**First expert check.** Ensure any construction uses exactly the original vertex set and label range. Extra vertices or one missing difference change the claim.
