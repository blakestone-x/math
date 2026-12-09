# Matching forces several long common distances in the seventeen-point forest residual

Normalize diameter to one. Let a planar 17-point set have exactly eight distances, with every nondiameter distance occurring at least 18 times. Write its seven common distances as \(d_1<\cdots<d_7<1\), and let \(m\) be its number of diameter pairs. Suppose \(r\) pairwise disjoint diameter edges are given. Then at least
\[
                 r(17-r)-m
\]
common pairs have length at least \(1/2\).

Indeed, for each of the \(17-2r\) points outside the matching and each matched diameter, at least one of the two distances to its endpoints is at least \(1/2\), by the triangle inequality. These pairs contribute at least \(r(17-2r)\) distinct incidences. For every pair of matched diameters, apply that argument to each endpoint of one diameter and the two endpoints of the other. This gives at least two distinct pairs between the two matched edges of length at least \(1/2\), for \(2\binom r2\) further incidences. The two collections of counted pairs do not overlap. At most \(m-r\) counted pairs are diameters, as the \(r\) matching edges themselves were never counted. The claimed bound follows.

If there are at most \(\ell\) common labels at least \(1/2\), the other \(7-\ell\) labels consume at least \(18(7-\ell)\) pairs, so the number of common pairs at least \(1/2\) is at most \(136-m-18(7-\ell)\). In particular:
- If \(r\ge4\), the lower bound is at least \(52-m>46-m\), the upper bound for at most two long labels. Thus \(d_5\ge1/2\).
- If \(r\ge6\), the lower bound is at least \(66-m>64-m\), the upper bound for at most three long labels. Thus \(d_4\ge1/2\).

A forest is bipartite, so the known cover bound of four gives a matching of size four. The [consecutive distance-ratio theorem](n17-strict-distance-ratios.md) now yields \(d_1>1/32\) in the forest residual, and \(d_1>1/16\) if the matching size is at least six. The ratio theorem is strict, but the corresponding weak inequalities suffice for outward interval checks. The long-pair count itself requires no forest hypothesis and applies to any matching of size \(r\).
