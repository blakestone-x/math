# Dense-band nonexistence for adjacent-pair-shock reliability

With $n$ vertices, $m$ edges and $f=\binom n2-m$ missing edges, there is no uniformly most $2$-reliable graph in Romero's adjacent-edge-pair shock model in either range:

- $n\ge6,\ 3\le f\le\lfloor n/2\rfloor$;
- $n\ge8,\ \lfloor n/2\rfloor+1\le f\le n$.

**Combined consequence:** For every $n\ge12$ and $\lceil3n/2\rceil\le m\le\binom n2-3$, there is no uniform optimizer for all survival probabilities $0<p<1$.

The proof uses the existing near-$1$ almost-regularity theorem to constrain a potential uniform optimum. The high-failure exponent is then bounded below by a concave packing argument over spanning-tree degree sequences. Explicit competing double stars, with missing edges allocated at the two centers and among leaves, achieve strictly smaller exponents in both bands. The moderate-density capacity theorem fills the remaining portion of the combined interval.

- [Standalone proof (PDF)](manuscript.pdf)
- [LaTeX](manuscript.tex)
- [Verification](VERIFICATION.md)
- [Independent finite checker](checker.js) and [expected output](checker-output.json)
- [All-degree almost-regularity theorem](../Final-Cubic-Floor-Complete-Conjecture/README.md)
- [Moderate-density nonexistence and leaf capacity](../Near-Zero-Nonexistence-Floor-Three-Capacity/README.md)

Two independent internal analytical audits passed. The independent checker performed 388 finite integer packing tests and built 19,688 explicit comparator graphs, checking each spanning tree and cost. The arbitrary-order result is analytical, not inferred from this finite run.

[Romero, arXiv:2612.20479v1](https://arxiv.org/html/2612.20479v1) introduced the model. The preceding degree and capacity theorems are credited, and external mathematical acceptance and priority remain provisional. The result does not assert existence or nonexistence for the last three missing-edge counts $f=0,1,2$ or for arbitrary lower edge counts.
