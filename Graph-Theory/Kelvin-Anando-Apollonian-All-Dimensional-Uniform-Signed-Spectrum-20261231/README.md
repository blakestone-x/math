# Uniform all-rank adjacency spectrum of deterministic Apollonian growth

For synchronous subdivision of an arbitrary nonempty active family of $(d+1)$-cliques in a fixed finite graph, $d\ge2$, we prove an exponential uniform approximation to both signed adjacency spectra, with all multiplicities. The limiting magnitudes are the square roots of the active-clique incidence weights indexed by vertex birth stages.

- Dimension 2: uniform error $O(2^{-m/4})$.
- Dimensions $d\ge3$: uniform error $O(((d-1)/d)^{m/2})$.
- Arbitrary finite seed, arbitrary designated active family, ordinary adjacency.

For the inner-triangle $K_4$ model, the squared limiting magnitudes are $3$ once, $2$ three times, then $3/2^j$ with multiplicity $3^j$ for $j\ge1$, on each sign. The previous second-eigenvalue limit is credited to the ordinary proof and formalization recorded by [trureturing](https://www.trureturing.org/research/radsarar-anando-2026-apollonian-second-eigenvalue/) for [MO 516405](https://mathoverflow.net/questions/516405). That dossier explicitly leaves further ranks, rates and other face conventions outside its theorem. The cutoff method is prior; the growing-cutoff and weighted-age Gram bounds yield the extension.

The deterministic growth model and random fixed-rank degree/eigenvalue comparison also have older literature, cited in `manuscript.tex`. No claim that the rates are optimal, nor about the interior empirical spectral distribution.

[Proof manuscript (PDF)](manuscript.pdf) · [Verification](VERIFICATION.md)
