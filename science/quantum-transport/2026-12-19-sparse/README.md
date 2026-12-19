# Sparse rational engines at fixed heat

[One-page brief](brief.pdf) · [Complete paper](paper.pdf) · [Build script](paper.py)

**Proposed theorems.** At lead temperatures 2 and 1 the reciprocal power ceiling with one mode on each external lead is $P_m=0.43162296413\ldots$ at the [reference heat](../2026-12-19-support/matched_saddle.md) $Q_*=1.520925068455\ldots$. The bounds below apply both at this heat and under the same positive cap. All floating probes balance particles and energy separately. All budgets are upper bounds. The scattering matrix is symmetric, rational, passive and lossless. Count a probe pair as linked if any scattering amplitude between its modes is nonzero somewhere.

## One mode at every probe

For $N$ probes, $E$ internal links and at most $k$ internal neighbors per probe, the smallest power loss up to constant factors is
$$
 \left(\min\left\{N,k^2,\sqrt{Ek},E/\log(2+E)\right\}\right)^{-2}.
$$
For example, to reach loss of order $N^{-2}$ the following tradeoff holds.

| Maximum degree of order | Smallest link count in order |
|---|---|
| $\sqrt N$ | $N^{3/2}$ |
| $N^{2/3}$ | $N^{4/3}$ |
| $N/\log N$ | $N\log N$ |

An [ideal ring](../2026-12-19-ring/ring.md) reaches this rate with degree two. Rationality forces a common support at almost every energy. Orthogonality then constrains which probes can contact the leads. In particular, **if the internal graph has no triangle or square, no more than six probes can belong to components touching a lead**. There is a fixed power gap even with arbitrarily many other probes.

## Several modes per probe

With at most $M\ge N$ total probe modes, set $p=\min(N,k^2,\sqrt{Ek},E)$ and $d=\min(k,N,\sqrt E)$. The loss is of order
$$
             \max\{p^{-4},\min(p^{-2},(Md)^{-1/2})\}.
$$
This model allows several ports to share the same floating state. Even with $M=N$, one may use fewer probes and concentrate modes. All order results take $N,k,E$ to infinity at arbitrary relative rates. They impose no pole count, delay or temperature limits. The counts concern scattering amplitudes. Physical circuit connections and measurable crosstalk are separate questions.

## Proofs and limitations

1. [Degree law and grid selector](selector.md) and [improved contact count](packing.md). The leading packing constant remains open.
2. [Total link law](tree.md) by disjoint words and binary trees. The [joint construction](joint.md) varies the branching and tree sizes.
3. [Multiple modes](modes.md) and [all four budgets together](all.md). Two different resolutions let many contacts share fewer high-capacity probes.
4. [Forests and graphs of girth at least six](girth.md), then [the sharp six-probe bound including pentagons](girth5.md).

## Replay

Use Python 3.11 or later with assertions enabled and NumPy for the three scattering diagnostics. The [integer and rational checks](audit.py) use only the standard library. The PDF build uses Pandoc and pdfLaTeX.

~~~sh
export OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
python3 grid.py
python3 tree.py
python3 joint.py
python3 audit.py
python3 paper.py
pdflatex brief.tex
~~~

See [grid](grid.txt), [trees](tree.txt), [combined selectors](joint.txt) and [resource and transfer checks](audit.txt). Floating residuals depend on the linear algebra implementation. These diagnostics test the finite identities and examples. The proofs supply the asymptotic conclusions. AI-assisted research for independent review.
