# Longest paths and the depth hidden by noise

**Research drafts · 20 December 2026**  
[Longest paths in sparse ordered graphs, 33 pages](Longest-paths.pdf) · [How much sequential work can noise hide?, 30 pages](Hidden-depth.pdf) · [Checkpoint](../CHECKPOINT-2026-12-20-review.md) · [Conjectures I–X](CONJECTURES.md) · [Verification log](verification.txt)

The strongest case for specialist review is a probability question. Give each possible forward edge of an ordered graph an independent chance $p$ of existing. Starting at vertex one, how many edges can a path traverse? This is a minimal model for the length of a sequence of dependent operations. No metric or physical dynamics is needed to pose it. **An order is already supplied.** The model cannot itself prove that physical time originates in computation.

## 1. A question posed in Probability Surveys

Foss, Konstantopoulos, Mallein and Ramassamy formulate [Conjecture 5.16 on journal page 122](https://pure.hw.ac.uk/ws/portalfiles/portal/141236438/24-PS28.pdf#page=57) of their [2024 survey](https://doi.org/10.1214/24-PS28). Their coupling and their discussion of Brownian excursions motivate this work. Read [the two candidate proofs](rooted.md) with [the long-regime argument, §6](stone-iii.md). We interpret (69) as convergence in probability of the normalized correction and also propose convergence in mean absolute deviation. We claim no almost-sure result.

Let $R_n$ count edges from vertex one to any endpoint, $T=np\to\infty$, $p\to0$, $L=\log(1/p)$, and $F_s$ be the largest generation by time $s$ in a tree where everyone gives birth at rate one forever. Let $Q$ be the distribution function of the maximum of a unit Brownian excursion.

| Range | Proposed conclusion | Proof to inspect |
|---|---|---|
| $T=o((\log n)^2)$ | $R_n$ and $F_T$ agree with probability tending to one in a coupling. This implies (67). | [Fastest genealogy](rooted.md) |
| $T/L^2\to c$ with $0<c<\infty$ | Compare in total variation to $F_{T-\Delta(c)}$, where $\Delta(c)=-\log Q(1/\sqrt{\mathrm e c})/\mathrm e$. The unshifted comparison fails. | [Two barriers](critical-window.md) and [weighted cutoff](prefix.md) |
| $T/(L^2(\log L)^3)\to\infty$ | $L^2(1-R_n/(\mathrm e T))\to\pi^2/2$. This includes the second range in the published conjecture. | [Moving interval and overlaps](stone-iii.md), [endpoint estimate](endpoint.md) |

A slowly diverging $T/L^2$ remains a gap. A freely chosen starting point gives a different formula. In a fixed $D$-dimensional cone, with $H$ the maximum vertex count and normalization $t$ of [Stone III](stone-iii.md), the proposed correction at $t/L^3\to c>0$ is $\pi^2/2-1/(Dc)$. The extra term quantifies the benefit of choosing where to start.

## 2. Extensions that could fail separately

- [Which genealogies survive?](race.md) Two thinnings of a shared tree with limiting barriers $a<b$ select exactly the same earliest generation-$j$ individual with limiting probability $Q(a)/Q(b)$. The coupling is part of the result.
- [Permuting a thin layer](layer.md) Keeping the same multiset of arrival probabilities can still change the limiting law. The delay is expressed through a weighted occupation time of an excursion.
- [Where to put the layers](placement.md) The proposed worst limiting placement is unique, symmetric and has no atoms. No fixed finite collection of layers attains it. The argument for the variational problem can be checked independently of the graph limit.
- [Expected lengths](means.md) A tail calculation bounds the limiting oscillation from integer rounding by 0.00021 edges. No convergence rate follows.

**Adverse evidence.** The [finite tests](evidence.md) cover 18,900 homogeneous graphs and 11,425 additional pairs. The homogeneous shift reduced the maximum empirical cumulative-probability gap in eight of nine settings. The more ambitious layer calculation predicted the direction of all 13 sample means but substantially missed their sizes. At 875,341 vertices the predicted loss was 0.605 edges and the observed loss was 1.273 with paired standard error 0.169. The discrepancy grew across the four follow-up point estimates. The original two conjecture arguments do not use the layer calculation.

![Nine finite comparisons with the proposed shift](rooted-cdf.png)

## 3. A second paper on quantum information

The [schedule model and game](game.md) specify what counts as a round. Each unknown laboratory is invoked exactly once. The simulator must reproduce the joint private records for arbitrary interventions. External processing and memory between batches are free. The model allows interference between schedules in specified orthogonal sectors. The graph is acyclic and the noise is a classical hidden mixture of products of Weyl unitaries.

| Question | Candidate answer |
|---|---|
| Can every isolated wire pair look completely random while the whole process needs almost every round? | [Two bits of stationary memory](memory.md) achieve the sharp $n-2$ batches for every tolerance below $1/2$. At 100 labs the 98 versus 1 separation still holds at tolerance 0.40 after independent replacement at rate 0.001 per wire. |
| How many batches can $k$-wire marginals miss? | [Exact worst case](exact.md) of $n-k$ batches for all $1\le k\le n-1$. The general witness uses exact simulation. |
| How does independent noise alter the answer? | [Refresh and replacement](robust.md) give two different scaling laws. |
| Can a fixed test length certify two batches for all lengths? | [Strict decrease](two-batches.md) gives a negative answer. [Overlapping windows](overlap.md) give a separate obstruction for higher budgets. |

**A correction to a broad interpretation.** A marginal test discards or independently replaces every unselected wire. A [three-live-wire experiment](quantum-review.md) transmits a bit perfectly for the stationary source and gives a random bit for the reference. Describing these networks as indistinguishable to every local observer would be false. The last two chapters of the PDF reproduce the earlier [one-round](../v5/oneround.md) and [amplification](../v5/amplification.md) arguments.

## 4. Audit and reproduction

The internal reviews cover [earlier speed claims](speed-review.md), [quantum scheduling](quantum-review.md), [uniform clock accuracy](clock-review.md) and [curvature with missing readings](geometry-review.md). They identify hypotheses and proof steps to challenge. The high-dimensional chain correction is a separate high-risk result. Searches of the literature have not established priority. All arguments are research drafts prepared with AI assistance. No external referee, journal acceptance or formal proof certificate is represented here.

Run in this directory with Python 3.12, NumPy, SciPy and a C++17 compiler available as g++. The reference run used Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0 and g++ 14.2.0. For the optional figure use Matplotlib 3.10.8. The scripts compile two temporary samplers. No network or downloaded observations are needed.

~~~sh
sha256sum -c SHA256SUMS
python3 verify.py > /tmp/computational-time-v6.txt
diff -u verification.txt /tmp/computational-time-v6.txt
~~~

[verify.py](verify.py) runs seven programs with assertions enabled. [path_check.py](path_check.py) and [sample.cpp](sample.cpp) check homogeneous graphs. [layer_check.py](layer_check.py) tests reorderings with paired random ranks. [memory_check.py](memory_check.py) and [exact_check.py](exact_check.py) exercise independent finite optimizations. [robust_check.py](robust_check.py) checks factorizations, [twobatch_check.py](twobatch_check.py) verifies integer inequalities, and [geometry_check.py](geometry_check.py) gives modular minor witnesses. Floating calculations can differ across platforms. To redraw the panel, run `python3 path_check.py --plot` in a working copy. See [the recorded output](verification.txt) for the distinction between exact arithmetic, numerical integration and simulation.
