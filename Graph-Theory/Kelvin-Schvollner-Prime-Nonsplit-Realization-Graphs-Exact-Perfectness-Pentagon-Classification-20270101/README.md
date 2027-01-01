# Prime nonsplit realization graphs: exact perfectness and pentagon classification

Complete nonsplit prime branch of Schvöllner [arXiv:2612.50819v1, Question 6.1](https://arxiv.org/pdf/2612.50819v1). A prime nonsplit degree sequence has a perfect realization graph iff it has at most five terms, iff the realization graph is induced-C5-free. More strongly, every prime nonsplit graph of order at least six contains an induced six-vertex graph whose own realization graph contains an induced pentagon.

The proof reduces all orders to a finite obstruction lemma at orders 6–8 using the connected alternating-4-switch coactivity graph, then embeds the finite realization graph by freezing all exterior adjacencies. Exact finite checker: 102 six-vertex degree buckets, 936 sorted masks, 28 explicit pentagon witnesses, 14,080 and 87,808 one-vertex extension trials, zero coactivity-connected nonsplit nonobstructed survivors. Eight small prime nonsplit sequences are perfect. Independent direct switch and split-partition replay passed. Run `node checker.js` and compare to `checker-output.txt` (recorded output). No split-prime or full nonprime claim, no formalization or external acceptance claim.

