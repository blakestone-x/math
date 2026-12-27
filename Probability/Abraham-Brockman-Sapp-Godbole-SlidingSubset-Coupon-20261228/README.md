# Exact sliding-window all-subset coupon-collection law

**Status:** internally audited theorem answering the waiting-time question in the authors' 2009 preprint; that paragraph was omitted from the published version. Priority provisional.

For every alphabet size a→∞ with 1≤k<a, collect all k-element sets by consecutive windows of k distinct letters in iid uniform letters. With N=binom(a,k) and q=(k!/a^k)(1−1/a), the centered time qT−log N converges to standard Gumbel, with all fixed centered moments. Dense windows produce a finite entropy shift if using the naive window probability. The k=a single-target endpoint is prior-derived and not a novelty claim. The proof controls relative rare avoidance across overlapping windows and uses averaged pair covariances for all moments.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Original preprint, page 4](https://arxiv.org/pdf/0905.4517#page=4)
