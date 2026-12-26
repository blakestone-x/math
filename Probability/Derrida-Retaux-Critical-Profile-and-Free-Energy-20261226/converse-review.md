# Independent review of the product converse and window necessity

26 December 2026. I checked the arguments in `converse.tex`, `slow.tex` and `windownecessity.tex` against the proof in the stable sections. This was a mathematical reading and independent recalculation of the main estimates. I did not formally verify these sections.

## Product converse

* The hypotheses of Chen and Shi's Lemma 5.1 on the product suffice here. Its denominator starts at two. A nonconstant critical law supported by zero and one acquires mass above one at step one, exactly as treated in the draft. The result is only used in the critical regime.
* The step from regular variation to the compactness bounds uses bounded dyadic product ratios and the one-sided quadratic increment. Neither the input moment asymptotic nor the stable profile is needed for this step.
* After substituting the limiting product $t^r$, the linear difference of two compensated transforms has a growth factor at least $(t/u)^r$ from any positive time $u$. This proves uniqueness by the global upper bound. The reference critical law at index two can indeed be chosen with a logarithmically divergent third moment.
* In reversing the two-frequency telescope, the normalized quadratic terms have exponent $2\min(r,1)-r-3\eta>-1$. For $r>1$ the remainder uses $P_N=o(N^2)$, including at the endpoint two. The bounded moment case was separated before this estimate.
* For the inverse transform, differentiation gives $\int_0^1 v(1-v)e^{-svx}\,dv$, which decays quadratically for positive $s$. Multiplication by $s^3$ and two differentiations then give $s\widehat\eta(s)$. The dyadic mass bound permits differentiation, and vague convergence on the closed half-line keeps the endpoint atom. Only $t>0$ is used for cumulative limits.
* The survival drift for $x_n=a h_n$ expands to $x_n^2/2-a^2 q_n+O_m(x_n^3+q_n^2)$. Both barriers in $z_n=nx_n$ have the stated signs. In the divergent case boundedness of $g_n$ makes the upper drift estimate uniform even without knowing $h_n\to0$.

## Slowly varying endpoint

The first-frequency limit can be tested without uniform integrability at zero. The proposed difference $w(2x)-w(x)$ dominates the error of the sharp cutoff near both endpoints and stays positive on compacts. In the reverse direction the sibling law has mean sum $n$, and conditional on that sum at most $Mn/2$ every label $K=k+S$ with $k>Mn$ has designated value at least $k-n>Mn/2$. The labels for distinct $k$ remain distinct in each realization. For truncation, the shift of the defect from zero is exactly minus $aB_0(n)$ plus $\sum_{k>n}(1-m^{-k})f_0(k)$, of the asserted error order. The truncated third-moment argument gives the required lower bound with constants uniform on any subsequence with a fixed defect margin. Finally the inequality $h_{n+1}\ge h_n-aq_n$ has the right direction to control the sum of the $h_n$ by the first moment of the $q_n$ sequence.

## Window necessity

The lower mesh uses only cumulative convergence on compact label sets. The early product estimate and the late uniform $Nq_i=o(1)$ separately control the factors $A_j/A_d$. The uniform lower bound for $R_d(h)$ uses a disjoint choice of a single nonzero sibling at a time in $[h,2h)$ after a short initial block. Its probability cost for zero siblings is bounded away from zero. For fixed $x=h-v$ the label held at time $i$ is $x+i$, so the comparison to time $h$ indeed sweeps an interval of $h$ consecutive sites. The total variation bound on that interval is arbitrarily small relative to $1/h$ by choosing the time fraction small. In particular a local theorem in the varying mixture is unnecessary. The finite union over consecutive choices of $k$ covers skipped labels even when $t>1$. Indexing the hypothesis by every sufficiently large $N$ is important.

I found no gap in these three sections. The assessment takes the cited critical and near-critical input estimates as established in their own sections. It makes no priority claim.
