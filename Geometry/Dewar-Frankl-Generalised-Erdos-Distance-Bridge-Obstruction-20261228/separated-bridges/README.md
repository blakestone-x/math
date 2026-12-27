# Bridges and pinned distances in the plane

**27 December 2026 · AI-assisted research drafts for independent review**

[36-page manuscript](bridges.pdf) · [TeX body](notes.tex) · [PDF assembly](assemble.py) · [Geometry project](../README.md)

A bridge is an edge whose deletion disconnects the graph. Write $L=\log(2n)$ and $R=n/\sqrt L$. For a fixed connected simple graph $G$ with $v$ vertices and $k$ bridges, let $\mathcal D_G(P)$ be the set of distinct lists of lengths on its labeled edges, using injective drawings on an $n$-point planar set $P$. The proposed worst-case order is $n^{v-1}/L^{k/2}$. The [grid](../Every-Fixed-Graph-Exact-Square-Grid-Law.md) gives the corresponding upper example.

The main new case is a graph with **two bridges attached at different vertices** of the intervening component, such as a triangle with leaves at different corners. The upper example and the proposed lower bound now match for that case too, conditional on the cited arguments. The longer-chain estimate needs fewer of the arithmetic reductions and still has a gap. **Neither unrestricted strong [Erdős #604](https://www.erdosproblems.com/604) nor the universal graph formula is proved here.**

## What is claimed

| Setting | Proposed conclusion | Dependencies |
|---|---|---|
| Exactly two bridges, arbitrary attachments, arbitrary $P$ | $\lvert\mathcal D_G(P)\rvert\gg_G n^{v-1}/L$. A matching-order upper bound forces a subset of positive density and bounded doubling. | [Two bridges](two-bridges.md), [mixed terminals](mixed-terminals.md), [joining the arms](connector.md), dense drawings and the conditional [hinge reductions](../hinge-transfer/README.md) including the box iteration |
| Contracting the bridgeless components gives a path of $k\ge3$ edges | $\lvert\mathcal D_G(P)\rvert\gg_G n^{v-1}/L^{(4k-3)/5}$ | [Longer paths](long-path.md), conditional through the first arithmetic sieve, with the weighted incidence estimate |
| One vertex of a bridgeless graph $J$ fixed anywhere in the plane | $\gg_J n^{\lvert V(J)\rvert-1}$ lists with all free vertices in a normalized arithmetic core | [Prescribed roots](core-root.md), §§1–4. The hypothesis on the core is essential to this proof. |
| A normalized core and $O(R^2)$ hinge records | All but $O(\sqrt{L/\log L})$ pins see $\gg R/(\log L)^{\log 2-1/2+o(1)}$ radii into the core. The whole set determines $O(R(\log L)^{\log 2-1/2+o(1)})$ distances. | [Inverse estimates](inverse-upgrade.md), §§3–4. Additional structure in §2 uses Goel's arguments. |
| Rows at arbitrary real heights with $m_j\ge n^\alpha$ integer horizontal coordinates in intervals of length $C m_j$ and total horizontal span $\le n^C$ | $\sum_{x\in P}D_x(P)\gg n^2/\sqrt L$, where $D_x(P)$ counts positive distances from $x$. Also the sharp graph order on these sets. | [Real heights](rows-real.md). The pin proof uses the split-prime and sieve estimates in the [arithmetic notes](../pinned-604-additive-sets/README.md). The general graph consequence adds the bridgeless theorem. |

Constants can depend on all fixed graph, density, field and row parameters. A normalized core means that after a similarity at least $cn$ points are algebraic integers of a fixed nonreal conjugation-stable number field $K$ and have modulus at most $A n^{1/[K:\mathbb Q]}$ at every embedding, with $c,A$ fixed. A finite list of fields is also allowed.

## Why the two-bridge result is stronger than a hinge count

A hinge uses one center for both lengths. In a triangle with leaves at different corners the two centers must also realize a prescribed part of the record. We cannot multiply the number of free hinge records by the number of triangles. Instead we insert drawings between successive segments, choosing the two terminal positions so the next segment still has the desired probability law. The mixed terminal lemma handles the possibility that the allowable positions occupy a shrinking fraction of the ambient set.

For longer chains we repeat the ordered list of intervening components. Consecutive blocks share just one edge. Its length entropy accounts for the single energy factor in (3) of the longer-path proof. For three bridges this reduces the logarithmic exponent in the earlier general chain estimate from $3$ to $9/5$, conditionally. The target is $3/2$. Substitution of $3/2$ in the argument would break the comparison estimates used to produce the arithmetic structure.

There is a further distinction when the upper bound is of the conjectured order and a normalized core is available. With **different** attachment vertices, every distance of the whole set can be used on one bridge and the other bridge can start inside the core. This gives $D(P)=O(R)$ on all points, even if some endpoints are exceptional. With **coincident** attachment vertices we get $O(R^2)$ hinge records on all points, then the inverse estimates above. See [§§5–7 of the prescribed-root proof](core-root.md) for the extension to connected groups of bridge edges.

## What this leaves for strong pins

A single point seeing $\gg R$ distances gives $\gg R^2$ hinge records. The reverse inference would confuse a union over all centers with the records at one center. Our conditional inverse argument applies when the union has **at most** a constant times $R^2$ records. It gives no corresponding upper bound on that union just from low pin counts.

More explicitly, consider a hypothetical sequence with $\max_x D_x(P)=o(R)$. Subject to the proposed reductions, **on every sequence of subsets of fixed positive density** the number of hinge records must be $\omega(R^2)$ and every fixed two-bridge graph must have $\omega(n^{v-1}/L)$ records. Otherwise the corresponding inverse theorem would give a bounded-doubling subset of positive density on a subsequence. The [bounded-doubling pin argument](../pinned-604-additive-sets/bounded-doubling.md) there contradicts the maximum pin bound. Already the separate row result excludes a fixed positive fraction arranged in rows with the stated parameters. The outstanding case allows many distinct records distributed across centers with individually few radii.

## Sources, status and reproduction

The [hinge proof map](../hinge-transfer/README.md) records the dependence on Liam Price, [*A proof of the planar Erdős distinct distances conjecture*, v1](https://hexagonmath.org/2612.03581v1), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The numerical substitutions are set out in each proof. Price's scalar statement about ordinary distances alone would be insufficient. The normalized-core passage and additional structural conclusions cite Dave Goel, [*Planar sets with few distinct distances have number-field structure, rich lines and sharp line covers*](https://hexagonmath.org/pdf/2612.04101v2), Lemma 4.8 and §5. These preprints and the companion manuscripts have not been independently certified here. The separate row proof uses the uniform prime-sum argument from Price §23 without the global compression or hinge transfer.

Internal reviews checked the terminal argument, the entropy and power calculations, the anchored component induction and the branching and sieve steps for the rows. The following finite diagnostics check identities and examples. No finite computation here establishes a uniform asymptotic estimate, priority, formal verification or external peer review.

Use Python 3.10 or newer, with assertions enabled, in this directory. The four diagnostics use only the standard library.

```bash
set -eo pipefail
python3 check_connector.py | diff -u connector-results.txt -
python3 check_long_path.py | diff -u long-path-results.txt -
python3 check_core_root.py | diff -u core-root-results.txt -
python3 check_rows_real.py | diff -u rows-real-results.txt -
```

| Check | Recorded output |
|---|---|
| [Two arms](check_connector.py) · irregular edge marginals, terminal couplings, triangle and opposite-terminal square cases, mixture and crossings | [Results](connector-results.txt) |
| [Mixed chains](check_long_path.py) · paired matrix versus direct count, first orientation, shared and separate terminals, exponent identities | [Results](long-path-results.txt) |
| [Prescribed roots](check_core_root.py) · 6,912 unequal-chord comparisons and nine rooted-cycle cases | [Results](core-root-results.txt) |
| [Rows](check_rows_real.py) · 9,984 row triples, 30,208 horizontal matches and 15,872 quadratic-map comparisons | [Results](rows-real-results.txt) |

To rebuild the collection, compile [notes.tex](notes.tex) twice with pdfLaTeX, then run [assemble.py](assemble.py) with ReportLab and pypdf installed. The assembly script reads the section pages from the auxiliary file and adds the linked cover. Each note maintains its own notation and equation numbers.
