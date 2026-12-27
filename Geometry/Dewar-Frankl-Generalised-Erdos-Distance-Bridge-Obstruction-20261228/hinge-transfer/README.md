# How many different pairs of lengths can meet at one point?

**Branching follow-up.** [Three arms at one center](star/README.md) gives a conditional sharp count assuming a supply of pins below the sharp scale. [Entrance to an arithmetic box](star/entry.md) gives other sufficient conditions for paths and subdivided three-arm stars. The [orientation estimate](star/orientation.md) separately treats arbitrary planar sets with an explicit dependence on radial multiplicities.

**Follow-up.** [Three bridges in series and two with arbitrary attachments](next/README.md) extends the conditional argument to a path of three bridges with intervening bridgeless components. It also gives a second route for two bridges, including separate middle attachment vertices, and records which further inputs yield bounds on the entire set.

**27 December 2026 · AI-assisted research drafts for independent review**

Let $P$ be $n\ge3$ distinct points in the Euclidean plane, $L=\log(2n)$, and write

$$
 H(P)=\#\{(|x-y|,|x-z|):x,y,z\in P\text{ pairwise distinct}\}.
$$

The center $x$ may vary. The two arms are labeled. This counts distinct records, so repeated realizations of the same two lengths count just once.

**Main candidate, conditional on the intermediate arguments specified below.** For arbitrary planar sets,

$$
                     H(P)\gg n^2/L .
$$

Moreover, if $H(P)\le C n^2/L$, then $P$ contains a subset of at least $c(C)n$ points with additive doubling bounded in terms of $C$. The [square grid](../Every-Fixed-Graph-Exact-Square-Grid-Law.md) gives the matching upper order. This would remove the logarithmic gap in the [previous operator paper](../beyond-bridgeless/operator.pdf) for unrestricted hinge records.

**Status.** This is a proposed transfer of substantial parts of [Liam Price, *A proof of the planar Erdős distinct distances conjecture*, v1](https://hexagonmath.org/2612.03581v1) ([PDF](https://hexagonmath.org/pdf/2612.03581v1), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)). Price's paper is itself an AI-generated preprint. We have checked substitutions and developed additional arguments. We have not independently certified that manuscript or every dependency in this transfer. In particular its statement about the total number of lengths would not suffice. The [verification record](verification.md) distinguishes direct proofs, conditional arguments and finite tests. No external peer review, formal proof or priority claim is implied.

## Why hinges are different from pins

The sharp pinned question asks whether some single center must see $\gg n/\sqrt L$ radii. Such a center would give the proposed hinge lower bound by taking pairs of its radii. The converse does not follow by counting. Many centers can contribute different records to the union. The general strong pinned problem and the formula for all graphs on arbitrary point sets remain open in this work.

## What can be read independently

1. **[Restricted energy and walks](hinges.pdf) · [Source](hinges.tex).** This part uses the earlier incidence lemma and classical incidence results, independently of the arithmetic reduction. For *any* family $U$ of directed nonzero segments of $P$, put $\alpha=|U|/n^2$ and $q=n^{-3}\sum_r m_r(U)^2$ where $m_r$ counts segments at length $r$. Then

   $$
       H(P)\gg \frac{n^2\alpha^4}{q(\sqrt L+L^{2/3}q^{1/3})}.
   $$

   Thus just one positive-density family with $q=O(L^{1/4})$ suffices for the sharp lower bound. A hypothetical sequence with $H=o(n^2/L)$ would have all but $o(n^2)$ of its segments in classes of size greater than $A n L^{1/4}$ for each fixed $A$, even when multiplicities are recomputed in any chosen family. See also the [parallel motion-profile criterion](../pinned-604-additive-sets/paths.md), which reaches the same threshold for the full family and allows dense drawing restrictions. The $7/4$ calculation in §5 of the PDF is an illustrative truncation, superseded in the transfer below by the endpoint calculation.
2. **[Colors and motion counts](short-scales.md), §§1–4.** For comparisons confined to very small or very large motion multiplicities we pay a much smaller norm cost. We use all lengths for the first step of a walk, and auxiliary labels only for the later entropy estimate. This saves one power of the number of labels.
3. **[Pins anywhere in the plane](exterior.md).** A separate extension of the [bounded-doubling work](../pinned-604-additive-sets/README.md). For every fixed $K,\epsilon>0$ and $|Y+Y|\le K|Y|$, fewer than $\epsilon |Y|$ locations in the entire plane see fewer than $c(K,\epsilon)|Y|/\sqrt{\log(2|Y|)}$ positive distances to $Y$ for $|Y|\ge 2$. This draft uses the four specified arithmetic notes there. It does not rely on the proposed general hinge result or the full Price reduction.

## Proof map for the conditional result

We argue under $H(P)\le Cn^2/L$. Restrictions to a fixed positive fraction and similarities preserve this with a changed fixed constant. The steps below are in dependency order, with Price v1 section numbers for comparison.

| Step | What changes |
|---|---|
| [Compression](compression.md) · §§2–21 | The first estimate controls equal-length comparisons inside arbitrary segment sets. We adjust thresholds and obtain the low-degree, small-height configuration. |
| [First sieve](direct-sieve.md) · §§23–25 | The [colored walk bound](short-scales.md) controls segments with exceptional large prime allocations. We retain many segments with few labels per length and one list of rotations. Sections 3–4 give a shorter conditional proof of $\Omega_p(n^2/L^p)$ for every fixed $p>1$. |
| [Box construction](improve.md) · §22 and §§31–32 | We count comparisons at pairs of centers outside the relation (22.12). A third-moment bound keeps rare exceptions negligible after squaring. This produces a first box and will also permit each improvement. |
| [Paired centers](terminal-hinges.md) and [weighted matrix](boxnorm.md) · §§26–27 | The first gives the terminal estimate in a box. The second controls arbitrarily weighted pairs of centers, even on subfamilies of passing segments. |
| [Mixtures and iteration](iteration.md) · §§28–32 | Sample a sieve choice with probability proportional to its surviving count. Entropy gives a lower bound on the energy of the averaged length counts. This recovers the comparison estimate on unions of rectangles and lets us repeat the parameter improvement down to a constant. |

The key point for review is [equation (2) and its use in §3](iteration.md). Averaging lower bounds on energies would give an inequality in the wrong direction. Conditioning the second step of a walk on the chosen sieve preserves a usable entropy bound while its first step has the required averaged distribution.

## Graph consequences

Assume the conditional hinge result and the separate [dense bridgeless drawing theorem](../beyond-bridgeless/dense.pdf). For every fixed connected simple graph with **two bridges incident to the same vertex**, the number of injective edge-length records on any sufficiently large planar set is $\gg_G n^{v-1}/L$, where $v$ counts vertices.

Indeed deleting the bridges leaves three bridgeless components. In each, designate the endpoint of its bridge, using the shared vertex in the middle. For a component of size $w$, outside fewer than $n/6$ bad images of its designated point, there are $\gg_G n^{w-1}$ different local records even after forbidding any bounded number (at most $v$) of additional points distinct from that image. To see this, use Theorem 1 of the dense paper with loss $1/24$, omit pins losing at least half the assignments and charge the forbidden images $O_G(n^{w-2})$ assignments. Singletons are immediate. The three good sets have intersection of size at least $n/2$. Realize each hinge record on that intersection, fixing all three pins. Extend each component in turn, avoiding the other pins and all occupied points. The product of local record counts is $\gg_G n^{v-3}$. Distinct choices at each stage give different global records. Multiplying by the hinge count proves the assertion. This argument requires the two middle attachment vertices to coincide.

If the inverse conclusion holds, the [external pin argument, §7](exterior.md) also gives the full graph order $n^{v-1}/L^{b/2}$ as a lower bound for every fixed connected graph with $b$ bridges on configurations with $H(P)\le Cn^2/L$. That conclusion is limited to this class of point sets and depends on the additional pin and drawing arguments.

[Project index](../README.md) · [Verification and open checks](verification.md)
