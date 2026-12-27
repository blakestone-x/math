# Sparse and exact-density contiguity and encoding separation

**Status:** Two independent internal mathematical/source audits passed. Historical priority and peer review provisional.

This [companion](paper.md) answers the further two-parameter questions in Christophe Crespelle's [2017 HDR, p.107](https://webusers.i3s.unice.fr/~ccrespelle/publications/T03_HDR.pdf). With n vertices and exactly m edges, put s=min(m,nonedges) and B=min(n,1+s/log(s+2)). Worst closed contiguity is Theta(B), and worst contiguity/linearity ratio is Theta(B log log(B+e^e)/log(B+2)). For at most m edges the same formulas use s=m. The theorem also gives the sharp order O(1+r/log(r+2)) for a bipartite graph with side of size r regardless of the other side's size, via a common all-pattern partition construction.

The earlier unrestricted theorem is in the parent packet. No claim here of sharp general two-parameter linearity; that is a separate question. [Audit A](audit-a.md) and [Audit B](audit-b.md) verify exact edge-count padding, complement handling, shared orders and partition construction. No separate unrestricted named count.
