# Dispersable book thickness parameterized by feedback-edge number

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

Dispersable Book Thickness, with arbitrary target page count, is fixed-parameter tractable in the feedback-edge number (f). The proof gives an equivalent reduced instance per nontrivial connected component of size ((f+2)^{O(f+1)}). A separate theorem gives XP membership by vertex-cover number (t), with time ((n+2)^{2^{O(tlog(t+2))}}). Both recover layouts, compute the optimum and test (operatorname{dbt}(G)=Delta(G)).

This answers the feedback-edge part of Pupyrev's [open-problem list](https://spupyrev.github.io/layoutproblems.html), adapting the ordinary book-thickness skeleton reduction with matching-preserving path expansion and simultaneous gap routing. Vertex-cover FPT and treewidth-plus-page-bound FPT remain open here.
