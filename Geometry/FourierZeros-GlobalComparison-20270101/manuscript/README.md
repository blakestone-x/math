# The regular dodecagon and the first real Fourier zero in the plane

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

[Read the complete paper (PDF)](review.pdf) · [Editable LaTeX](review.tex) · [Vector figure](contact.pdf) · [Figure source](diagram.py)

This review copy combines the [proposed global proof](../README.md), the [explicit stability estimate](../../FourierZeros-ExplicitStability-20270101/README.md) and the prerequisite arguments. The notation and equation numbering in the appendices follow the source notes. There are 35 pages, including a linked guide on page 2. The results are computer-assisted and external to Lean.

To typeset the paper run `tectonic review.tex` with `contact.pdf` alongside it. An optional `python diagram.py` regenerates the figure using ReportLab. No typesetting package is needed for the mathematical checks. Run the following commands with Python 3.10+ and assertions enabled from this directory.

    python -B ../verify_all.py
    python -B ../../FourierZeros-ExplicitStability-20270101/stability.py

The code links in the PDF point to the verified snapshots of the [main comparison](https://github.com/blakestone-x/math/commit/5e7e6553a57cd160b796cdc965297c288988d275) and the [stability margins](https://github.com/blakestone-x/math/commit/8e18aac33b5d109834567026f492375a72ae7c69). The checks establish the numerical estimates used by the mathematical reductions. Both the reductions and the code remain open for independent review.
