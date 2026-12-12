# Merging two pendant paths

[Proof](merging.pdf) · [Editable source](merging.tex) · [Check](check-merge.py) · [Output](merge-checks.txt)

[Palacios and Petojević](https://doi.org/10.3390/math14142525) treat a leaf and a path of length $b$ when $n\ge2b+2$. Their concluding remarks propose replacing any two pendant paths at a common vertex with one of their combined length. We obtain a quantitative bound with no length restriction. For lengths $a,b\ge1$, write $p=n-a-b-1$ for the number of vertices outside the two arms and their junction. After the replacement,

$$
HT(T')-HT(T)\ge W(T')-W(T)=pab ,
$$

where $W$ sums distances over unordered pairs. Thus the hitting time index strictly increases if the junction has any other neighbor. The proof separates the transmission changes into a nonnegative shift and transfers between symmetric positions on the path. It yields another proof of the path maximum by eliminating one leaf per step.

Run `python3 check-merge.py` to compare the predicted gain with directed hitting times. The checks cover every rooted attachment with up to seven outside vertices and all positive pairs of lengths giving total order at most twelve, allowing duplicate tree shapes, plus ten larger examples. The proof is independent of those checks.

## Scope and verification

This 12 December 2026 proof proposal answers the operation suggested in the concluding remarks of [Palacios and Petojević, *An Edge Operation That Increases the Hitting Time Index of Trees*, Mathematics 14 (2026), 2525](https://doi.org/10.3390/math14142525). It is a proposed direction in that paper, without a conjecture number. The identity relating hitting times to transmissions is from [Tamura, Palacios and Petojević](https://arxiv.org/abs/2612.03860). The [earlier path comparison](https://www.trureturing.org/research/tamura-palacios-petojevic-conjecture-7-2/) already implies the global path maximum. Here the result concerns each individual merge. Priority and independent human review are unconfirmed.

When checking directed hitting times with a fixed target as root, the expected time from a vertex to its parent equals its degree plus the sum of the child-to-parent times from all of its children. This follows from conditioning on the first move and returning from any child before moving to the parent. Add these expectations along the path to the target. The verification then sums the larger of the two directed values over unordered pairs, independently of the transmission formula.
