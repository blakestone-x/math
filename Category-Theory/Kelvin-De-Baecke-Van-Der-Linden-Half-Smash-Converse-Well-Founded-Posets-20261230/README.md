# Algebraic exponentiability need not imply half-smash exponentiability

**Source question:** Lennert De Baecke and Tim Van der Linden, [When the half-smash product is closed](https://arxiv.org/html/2612.46780v1), arXiv:2612.46780v1, December 29, 2026, Final Remark 6(6).

We give a negative answer to the converse question in Final Remark 6(6). In the finitely complete category of well-founded posets, every internal group is a discretely ordered ordinary group. The internal group category is therefore the familiar locally algebraically cartesian closed category of groups. Nevertheless an infinite discrete group does not have a half-smash hom into the pointed two-element chain. In fact, a pointed well-founded poset is half-smash exponentiable precisely when its underlying poset is finite.

The key obstruction is representability on ambient test objects: two small finite pointed posets force any putative half-smash hom to have exactly the pointwise order on the monotone functions into the target. For an infinite well-founded domain this produces an infinite descending sequence when the target is the two-element chain. The primary counterexample is the discrete group of integers; the general finite/infinite criterion follows by successively removing minimal elements and taking the indicators of the remaining upsets. The half-smash products for this discrete group themselves exist as wedges of copies of the pointed poset, but the resulting functor has no right adjoint.

The result concerns the converse only. It is consistent with, and does not alter, the source's sufficient condition and embedding theorem. No claim is made under stronger ambient regularity or semi-abelian hypotheses, nor about Final Remark 6(7). The ordinary group coinduction adjunction and pointwise function-poset construction are classical and credited.

- [Manuscript (LaTeX)](manuscript.tex)
- [Verification](VERIFICATION.md)

The argument is analytic and self-contained; no computation or Lean formalization is required. External review and originality assessment remain pending.
