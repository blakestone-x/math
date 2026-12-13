# Independent review: annular endpoint 2082

**Verdict: PASS.** Reviewed the endpoint argument as a nonauthor. I treat 2075 (which I authored) only as the already audited input forcing the golden ratio. Its hypotheses hold since the upper bound on the width plus $2/r$ is at most $\sin72^\circ+2.2/600<.955$. The present proof of $\mu(\varphi)\le N$ for second distance $\varphi$ is independent of the 2075 counting argument.

Pinned input SHA-256:

* theorem.md: f3fec70a69aa6b7265978a61a9bea8a6f6e03e1ad97fcc3e3533a748d9228d36
* verify.py: 41c3bdb6e1825293a24b9d2939b4f5b21719b1b66d038d2edea815a1b819d580
* replay.txt: ceb87af4bc639ca743e2f1b22210105769338e861bc9e68eabf398270c39939f

I cold-replayed `python3 -IB verify.py`; its output agreed byte-for-byte. Independently, the first-component span excludes a 60° opening of two outgoing golden edges. Thus they subtend 36°; reflecting the radial sign as needed and using $\cos17^\circ>.955$ puts the near-tangential edge within one degree. No third edge is possible by separation.

The bracket lower envelope is the maximum of $2st+s^2$ and $-2qt+q^2$, minimized at $1/2$ with value $sq=\varphi/4$. Subtracting the loss $t^2/(.997r)$ leaves more than .404082, whereas the permitted increase over $(r+h)^2$ is less than .400635 even at the inclusive upper endpoint. Reflection about the high point and then the test at $Y$ use the two reversed pairs of offsets, with $b-h>.997r$ and both horizontal offsets below $.025r$. This forces the outward role of $Z$ and excludes the upper virtual successor. A nonnegative-angle successor at $Z$ is even farther out. A negative angle forces $YW=1$ and hence $W=(2q,0)$; now a successor at $Y$ has only the two signed 36° options, rejected by that virtual test or the squared-radial difference $4bh+f(2a-2q-f)>3r$.

Finally the receiver bands $|OY|<r+.08$ and $|OZ|>r+.92$ are disjoint. At a common receiver of one role the candidate reverse directions are within a single open interval of width 4°: centered at the reversed tangent for the low role, or 36° toward the inward radial axis for the high role. The latter sign is fixed by the bracket test, not independently chosen by each predecessor. Distinct golden-radius starts require 36° separation. This proves injection even when triples overlap; a receiver has no outgoing golden edges, so the outdegree sum is at most $N$. No extension to larger margins or any priority claim is needed.
