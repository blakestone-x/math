# Exact contacts for edge-extremal partition quotients in small-clique-minor-free graphs

Companion to the [exact bounded treewidth/pathwidth contact theorem](https://github.com/blakestone-x/math/tree/fc3fc7557763e85544aa65a343d73dfff39d9b70/Graph-Theory/Kelvin-Wawrzyniak-Exact-Bounded-Treewidth-Pathwidth-Contacts-High-Thresholds-20270101).

Let G exclude K_(k+2) as a minor, 1≤k≤5, with connected q-part partition and simple quotient Q. For q≥k, write δ=kq−k(k+1)/2−e(Q) for its edge deficit. A rooted deficit estimate, applied separately to each active part, retains the selected vertices of that part and all other quotient edges in a minor. It gives explicit near-extremal upper bounds, including (k−1)m+(k+1)q−k(k+1)+(q−2)δ when q≥k+1.

If the quotient is edge-extremal (δ=0, or complete when q<k), the exact class-wide maximum contact sum of m selected vertices is the three-branch bounded-width profile:
- m(q−1) if min(m,q)≤k;
- k(m+q−k−1) if k≤m≤q, q≥k+1;
- (k−1)m+(k+1)q−k(k+1) if m≥q≥k+1.

The ambient graph need not have bounded treewidth. The theorem does not assert each particular extremal quotient attains all maxima or that positive deficit has a sharp bound. In particular the source's K6 lower value 3m+5q−20 is sharp in this restricted quotient class only. Without quotient restrictions we obtain C≤(k−1)m+2k²q, hence 3m+32q for the K6-free class. The full unrestricted exact K6 and large-order coefficient questions remain unresolved here.

Source: [Wawrzyniak arXiv:2612.49321v1](https://arxiv.org/html/2612.49321v1), §5. Classical Dirac–Mader edge bounds, source contraction mechanism and prior fan attainment are credited. See paper.tex and VERIFICATION.md.

[PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
