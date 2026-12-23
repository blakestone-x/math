# The missing Moore graph

**FAILED** — screened only. No new result or Lean file.

[Open Problem Garden, Hoffman and Singleton](https://www.openproblemgarden.org/op/57_regular_moore_graph) asks “Does there exist a 57-regular graph with diameter 2 and girth 5?” The graph is finite, simple and undirected. Counting from a root gives $1+57+57\cdot56=3250$ vertices. A witness can be checked by degrees and the numbers of common neighbors for every pair.

This is the remaining existence case for diameter-two Moore graphs. The other possible degrees 2, 3 and 7 give the pentagon, Petersen graph and Hoffman–Singleton graph. Even ruling out a new symmetry type would shrink the possible constructions.

### Three independent references

- [Ducey, §1](https://arxiv.org/abs/1509.00327) studies possible critical groups.
- [Ishida, abstract and §1](https://arxiv.org/abs/2606.29183) studies the automorphism group and reports an exclusion of involutions.
- [Stankovski Wagner, abstract and §4](https://arxiv.org/abs/2610.04815) describes an AI-assisted computational search and explicitly calls the degree-57 case open.

### Resolution check · 2026-12-23 UTC

I searched arXiv for “Moore graph”, “3250” with “graph”, and “Moore graph” with AI model terms, plus Crossref for “Moore graph 57 existence”. Two 2026 exclusions apply to [cyclic groups of derangements](https://doi.org/10.3390/axioms15050332) and [groups of derangements](https://doi.org/10.3390/math14234318), respectively. The latter abstract still describes existence as unresolved. I found no general resolution in the records searched.

**First expert check.** Look for an unjustified closure assumption on the permutations representing matchings between the root branches. Ruling out groups leaves arbitrary sets of permutations.
