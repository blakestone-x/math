# Repeated-degree Seidel switching on antiregular graphs

Exact formulas for every order, answering the repeated-degree selector Q question in Section 7 of [Gervacio (2026), arXiv:2612.42550v1](https://arxiv.org/abs/2612.42550v1). This is not the distinct middle-degree selector R or the modular selector family. It gives both labelled and isomorphism preperiods and periods.

- `manuscript.pdf`: standalone proof with the frozen eight-step residual recursion and odd-order interval argument.
- `manuscript.tex`: editable manuscript.
- `check.py`: exact finite base and independent adjacency-bitset replay; Python 3 standard library only. Run `python3 check.py` from this directory.
- `check.log`: replay output: all 499 orders 2 through 500 checked, including isomorphism witnesses.

Two independent internal mathematical reviews reconstructed the proof, and a separate JavaScript replay tested orders through 800. These finite checks supplement the all-order formal proof described below; they do not constitute independent human peer review. Source examples and the earlier general equivariance observation are credited. AI assistance disclosed.


## Complete Lean formalization (30 December 2026)

[**All-order actual labelled and graph-isomorphism classification**](lean/README.md): every even and odd order, exact least preperiod and period, and the singleton. Six even and ten odd source modules contain 406 reported theorems; independent pinned root compilation and distinct importers produce matching 812 standard-or-fewer axiom reports. No admissions or new axioms. [Verification details](lean/VERIFICATION.md), [odd root replay](lean/odd-root-axiom-replay.txt), [portable build](lean/build.sh). This does not claim a hosted clean-checkout CI run, external peer review, or classification for unrelated selectors.

The earlier signed-walk, actual-even, and even-isomorphism releases are now subsumed by the full formal package. The prose proof and exact finite replay remain available above.


**Independent clean-source portable replay:** the coordinating verifier then checked all 33 source, importer and build-script Git blob IDs against immutable commit `cc33e14bea49420e6e3c38674086ccc475d05cfb` and ran the exact portable wrapper in a fresh local source/build directory using prepared pinned dependencies. Exit 0, 406 declarations and 812 matching axiom reports. [Full receipt](lean/clean-source-portable-replay.txt). No hosted CI run is claimed.
