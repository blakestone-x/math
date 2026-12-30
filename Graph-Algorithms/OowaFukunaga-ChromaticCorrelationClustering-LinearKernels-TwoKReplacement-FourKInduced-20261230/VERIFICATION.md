# Verification record

## Primary source and prior work

- Oowa and Fukunaga, *Weighted Chromatic Correlation Clustering and a Parameterized Algorithm*, IPEC 2026, DOI [10.4230/LIPIcs.IPEC.2026.17](https://doi.org/10.4230/LIPIcs.IPEC.2026.17). Section 2.5 specifies the ordinary colored Hamming problem, and the concluding question asks about kernelization.
- Cao and Chen, *Cluster Editing: Kernelization Based on Edge Cuts*, Algorithmica 64 (2012), 152–169, [arXiv:1008.4250v3](https://arxiv.org/abs/1008.4250v3), §3 and Step 3(U), gives the antecedent closed-neighborhood replacement and half-charge machinery for ordinary one-color cluster editing.
- Chen and Meng, *A 2k kernel for the cluster editing problem*, JCSS 78 (2012), 211–220, is further ordinary one-color prior. The manuscript credits these results; its new setting is colored correlation clustering.
- The integer/rational encoding uses conventional clipping, palette renumbering and Frank–Tardos coefficient compression.

Exact searches of the source identifier, authors and problem name in the repository and public research index, plus focused historical and current literature checks, found no matching colored kernel. The mathematical checks independently reconstructed the neighborhood split cost, one beneficial external attachment, exact gadget lifts, half-charge bound, and pure-twin charge; the induced and replacement theorems both passed two independent proof audits.

## Reproduce the finite checks

Run with Python 3, no external packages:

```
python verify.py
python verify_two.py
```

The committed logs record exact small-instance comparisons using an independent subset-partition optimum solver. The first checker covers 2,340 weighted colored instances, including all three-label graphs through order four. The second covers 2,860 cases, including 1,166 weighted cases, and tests the replacement normalization and budget offset as well as the final size bound. These diagnostics supplement the proofs rather than replace them.

The six-page PDF was compiled from the source and all six pages were visually checked.
