# Sharp log-log width for correlated offspring with a weighted joint exponential moment

## Theorem

Let the iid offspring family at each parent be an arbitrary finite nonempty point process \(\{X_1,\ldots,X_J\}\), with labels assigned measurably, \(1<\mathbb EJ<\infty\). Retain globally the \(N\) rightmost children per generation (ties using revealed history). The displacements may be dependent and count-dependent within a family. Suppose \(\psi(t)=\log\mathbb E\sum_i e^{tX_i}\) is finite near a finite \(\theta>0\) with \(\psi(\theta)=\theta\psi'(\theta)\), and let \(v=\psi'(\theta)\), \(\sigma^2=\theta^2\psi''(\theta)>0\). Assume the best child \(X_*=\max_i X_i\) has \(\mathbb E[(X_*^-)^2]<\infty\), and for some \(\epsilon>0\)
\[
 A_\epsilon=\mathbb E\sum_{i\ne j}\exp\{\theta(X_i+X_j)+\epsilon(|X_i|+|X_j|)\}<\infty.
\]
With \(L=\log N,\ W=L+3\log L,\ K=\pi^2\sigma^2/2\), the limiting rightmost speed satisfies
\[
  \theta(v-v_N)=K/W^2+O(W^{-3}),\qquad
  \sqrt{K/[\theta(v-v_N)]}=W+O(1).
\]
Examples include fixed \(j\ge2\) identical sibling jumps \(X_1=\cdots=X_j\) with a Gaussian law. No separate raw second moment of \(J\) is needed. There is no claim for all integrable reproduction processes or without the explicit weighted pair condition.

## First-moment estimates

[4238](https://github.com/blakestone-x/math/blob/3f90e0e4ae9cf950e14afe907ebc89aba39a40e7/science/computational-time/audits/4238-unbounded-light-tail-upper/theorem.md) gives existence of finite \(v_N\) and the upper-speed inequality since \(\mathbb E X_*^-<\infty\) and the marked child tilt \(Q\) has an exponential moment by the mgf assumption. Let the extra centered tilt, tested speed \(v_w=v-a/\theta\), \(\gamma=K/w^2\), \(a=K/w^2+O(w^{-4})\), \(\lambda=1+O(w^{-2})\) be as in [4241](https://github.com/blakestone-x/math/blob/3f90e0e4ae9cf950e14afe907ebc89aba39a40e7/science/computational-time/audits/4241-independent-light-tail-width/theorem.md). The child's actual step in the reversed coordinate is \(Z_i=\theta(v_w-X_i)\). The expected descendant mean measure of the strip-killed process from \(x\) after \(h\) steps is \(e^{\lambda(y-x)}K_h(x,dy)\), with \(K_h=e^{\gamma h}P^h\) for the centered killed tilted-step kernel \(P\). These identities and all first-moment walk bounds in 4241 require only the one-child mean intensity, not sibling independence. In particular with \(D(x)=1+\min(x,w-x)\) and \(f_h=(1+\min(h,w^2))^{-3/2}\), for unit bins \(I_b\) and \(0\le h\le5w^3\)
\[
 K_h(x,I_b)\le C D(x)D(b) f_h,\qquad
 K_h(x,I_b)\le C_\delta D(x)D(b)w^{-3}\ \ \text{if }|x-b|\ge\delta w,
\]
and \(K_h(0,[0,A_*])\ge c w^{-3}\) for \(w^3/2\le h\le4w^3\), for fixed \(A_*\). At \(h=0\), the killed kernel is a point mass. Also \(\sum_{h\le5w^3} f_h=O(1)\).

## Correlated splits, including early large jumps

For fixed small \(\kappa>0\) and all sufficiently large \(w\), the hypothesis gives the uniform bound
\[
 \mathbb E\sum_{i\ne j}e^{-\lambda(Z_i+Z_j)}
 (1+|Z_i|)(1+|Z_j|)e^{\kappa(|Z_i|+|Z_j|)}\le C.
\tag{1}
\]
Indeed, \(v_w\) stays bounded, \(Z_i=\theta(v_w-X_i)\), and \(e^{-\lambda Z_i}\le C e^{\theta X_i+\theta|1-\lambda||X_i|}\). Choose \(\theta\kappa<\epsilon/4\) and absorb each polynomial factor by an additional exponential of rate at most \(\epsilon/4\) in \(|X_i|\); for large \(w\), \(\theta|1-\lambda|\le\epsilon/4\). In particular the weighted sum without the last exponential, restricted to \(|Z_i|>w/16\), is \(O(e^{-\kappa w/16})\).

For a split at \(x\), condition on the entire child list. For distinct \(i,j\), the two descendant trees below the children are independent conditional on that list, whether or not their first jumps were dependent. Include only children lying in the strip. Conditional on first child coordinate \(u=x+Z_i\), the mean for bin \(b\) after \(h-1\) more steps is bounded by \(C e^{\lambda(b-u)}D(u)D(b)f_{h-1}\); bounded bin width costs a constant. Use \(D(u)\le D(x)(1+|Z_i|)\), since \(D\) is 1-Lipschitz and at least one. Thus the ordered distinct-child pair mean after \(h\ge1\) steps into bins \(b,l\) is bounded by
\[
 C e^{\lambda(b+l-2x)}D(x)^2D(b)D(l) f_{h-1}^2 .
\tag{2}
\]
If \(x\le w/4+1\) and \(b\ge w/2\), split (2) according to the candidate child's \(|Z_i|\). On \(|Z_i|\le w/16\), the first \(h-1\)-step factor is separated from \(I_b\) by a fixed positive fraction of \(w\) for all large \(w\), so replace its \(f_{h-1}\) by \(Cw^{-3}\). On the complement keep both short-time factors but use the exponentially small weighted pair tail in (1), which gives the desired bound \(Cw^{-3}f_{h-1}\) because \(f_{h-1}\le1\). This includes \(h=1\): in the small-jump case the time-zero separated kernel is actually zero.

For a single-tree hit count, the expected completions from \(u\) at any allowable future times are \(\le C e^{-\lambda u}D(u)\), by summing the bin bound over time (including a possible immediate hit). Applying the product of these completion estimates to siblings and (1) bounds all distinct-child hit pairs at each common ancestor \(x\) by \(Ce^{-2\lambda x}D(x)^2\). Pairs where a hit is an ancestor of another cost \(O(1)\), since \(\mathbb E\#\) hits is bounded and each hit's expected later completions are bounded. Summing the first bound against the time-summed ancestor measures in bins gives \(C\sum_{i\ge0}e^{-\lambda i}(1+i)^3=O(1)\). Thus the hit second moment is bounded and one tree hits the target window \(\mathcal J\subset[w^3/2,4w^3]\) with probability at least \(c(|\mathcal J|/w^3)^2\).

The first-selection-deletion charge of [4240](https://github.com/blakestone-x/math/blob/3f90e0e4ae9cf950e14afe907ebc89aba39a40e7/science/computational-time/audits/4240-gaussian-sharp-width/theorem.md) now uses (2), with \(f_{h-1}\), instead of an exact Gaussian first-split product. To spell out its powers, if a full pruned candidate's ancestral line first loses selection at \(y\), there are at least \(N\) distinct full-pruned competitors \(z\le y\) then. Charge its future hits to those ordered pairs divided by \(N\), taking expectations of candidate completions conditional on history through the loss generation. Sum over ancestor bin \(i\), candidate bin \(b\) and competitor bin \(l\le b\). The time-summed ancestor measure costs \(\le Ce^{\lambda i}D(i)\) and completion \(\le Ce^{-\lambda b}D(b)\). The same-seed charge is bounded by
\[
 \frac C N\sum_i e^{-\lambda i}D(i)^3
     \sum_{l\le b} e^{\lambda l}D(b)^2D(l)
     \sum_{h=1}^{\lfloor5w^3\rfloor} f_{h-1}^2
\]
with the \(w^{-3}\) extra factor in \(i\le w/4,\ b\ge w/2\) (replace one factor by \(w^{-3}\), and the remaining \(f_{h-1}\) still sums to \(O(1)\)). The inner bin sum without region restrictions is \(O(e^w)\), summing first \(b\ge l\) and using \(D(b),D(l),\#\{b\ge l\}\le1+w-l\). In the complementary region \(l-i\le3w/4+O(1)\), so polynomial factors cost less than the exponential saving and the charge remains \(O(e^w/(Nw^3))\). Separate seed pairs use the independent two-seed first-moment product, with \(f_h\), and the same bounds at \(i=0\). For \(M\) independent seed trees this proves total expected lost hits at most \(CM^2e^w/(Nw^3)\). Rank-wise monotone coupling to the actual walk gives window failure probability \(\exp[-cM(|\mathcal J|/w^3)^2]+CM^2e^w/(Nw^3)\), provided \(M\) particles start at or above the seed floor.

## Seeding without identical or count-independent marginals

At each timestep of an auxiliary thinned tree from the leader, retain the best child of every retained parent. Choose one designated parent by past information alone; while the population is smaller than \(M\), also retain its second-best child if it exists and its jump is at least \(-B\). Choose fixed \(B\) large enough that this occurs with probability \(\rho>0\), since \(\Pr(J\ge2)>0\). Each trial conditional on the past has probability \(\rho\) before saturation, and can be extended after saturation by unused independent Bernoulli trials. Therefore by \(H=\lceil2M/\rho\rceil\) steps, the chance of fewer than \(M\) retained particles is \(O(e^{-cM})\). The process retains at most \(M\le N\), and ordered-position coupling with the actual selected population preserves its pathwise rank lower bound.

Let \(S\) be the sum of the squares of all negative parts of retained child jumps over those \(H\) steps. Before any step, conditional on past history, the sum of best-child contributions has expected value at most \(M\mathbb E[(X_*^-)^2]\); the accepted extra child costs at most \(B^2\). Thus \(\mathbb E S\le CMH\), with no conditioning on the resulting genealogy or future counts. For any endpoint individually and jointly, the squared sum of its negative increments is bounded by \(H S\) by Cauchy–Schwarz. With \(M=r^6\) the probability that any endpoint lies below the leader minus \(r^{26}\) is therefore at most \(CMH^2/r^{52}=Cr^{-34}\). This proof requires no raw moment of the second-best child, and allows any dependence between offspring count, child jumps and admission of the extra child.

## Stopping estimates

Follow 4241's windows with \(R=\lfloor L^{1/4}\rfloor\), \(w=W-r\), \(M=r^6\), \(1\le r\le R\), using the present seed floor \(-r^{26}\) relative to block start. With \(H=O(r^6)\le O(L^{3/2})\), the test ages in the windows minus \(H\) remain inside \([w^3/2,4w^3]\) and their number is at least \(cw^3/r^2\). Also \(e^w/(Nw^3)\le C e^{-r}\). The forest failure after good seeding is \(O(e^{-c r})\) and unconditional window failure is \(O(r^{-34})\), conditional only on block-start history. A successful test loses at most \(C(1+r^{26})\) relative to speed \(v-K/(\theta W^2)\), since \(|v_w-(v-K/(\theta W^2))|=O((1+r)L^{-3})\). Reaching window \(r>1\) requires failure of window \(r-1\), so the expected success cost is uniformly bounded by summing \(r^{26}(r-1)^{-34}\). On total failure after \(\lceil2L^3\rceil\) generations, the positive loss is bounded by \(CL^3\) plus the sum of the best-child negative jumps from the consecutive actual leaders. These fresh increments have a uniform second moment of their negative parts, giving an \(O(L^3)\) norm in \(L^2\). Cauchy–Schwarz times the square root of the failure probability costs \(O(L^3R^{-17})=O(1)\). Count completed blocks by conditioning on their block-start histories, with at most \(1+n/L^3\) started through deterministic time \(n\). The unfinished block costs \(O(L^3)\) in expectation via best-child negatives in the last deterministic \(O(L^3)\) steps. Divide by \(n\) then take the limit at fixed \(N\) using 4238, yielding the lower speed bound.

## Prior scope

[Bérard–Gouéré](https://arxiv.org/abs/0811.2782) and [Mallein](https://arxiv.org/abs/1503.03762) concern leading-order laws; [Mallein Habilitation (5.2)](https://www.math.univ-paris13.fr/~mallein/publications/hdrBMallein.pdf#page=103) and [conjecture (7.11)](https://www.math.univ-toulouse.fr/~bmallein/publications/barak.pdf#page=21) record the sharper log-log prediction. The present deduction uses audited 4238/4240/4241 dependencies and extends the class by replacing the independent split formula with the weighted correlated pair estimate and using annealed seeded-population control. No external peer review or priority claim.

## Checks on the theorem class

If conditioned on \(J\) the children are iid \(X\) independent of the count, 4241's finite \(\mathbb E J^2\) and mgf neighborhood of \(\theta\) imply
\[
 A_\epsilon=\mathbb E[J(J-1)]\big(\mathbb E e^{\theta X+\epsilon|X|}\big)^2<\infty
\]
for small \(\epsilon>0\), without an mgf at \(2\theta\). The best child's negative-square moment is no larger than the first labeled child's.

There are families in the stated class whose raw \(\mathbb E J^2\) is infinite. Choose \(J\ge2\) with \(\Pr(J=2)=p>1/2\), finite mean and infinite second moment, and let all children in the family share \(X_i=G-c\log J\), where \(G\) is independent standard normal. For \(g(t)=\log\mathbb E J^{1-ct}\), \(\psi(t)=t^2/2+g(t)\). For \(t>0\), the tilted count moment is smooth (choose, for instance, \(\Pr(J=j)\) proportional to \(j^{-5/2}\) for \(j\ge3\)). The function \(t g'(t)-g(t)\) increases from \(-\log\mathbb EJ\) to \(-\log(2p)\). The latter limit follows by extracting the term \(p\,2^{1-ct}\), with both the remaining normalized sum and its first derivative exponentially small as \(t\to\infty\), because other counts are at least \(3\) and \(\mathbb EJ<\infty\). Hence the critical tilt exists uniquely and \(\theta\ge\sqrt{2\log(2p)}>0\). Choose \(c>2/\sqrt{2\log(2p)}\), then choose small \(\epsilon>0\) so that \(2c(\theta-\epsilon)>2\). Using \(|G-c\log J|\le |G|+c\log J\), the joint weighted pair moment is bounded by a finite Gaussian exponential moment times \(\mathbb E[J^{2-2c(\theta-\epsilon)}]\), which is finite. Also \(\mathbb E[(X_*^-)^2]<\infty\) from the normal moment and \((\log J)^2=O(J)\). This example has completely dependent siblings and count-dependent raw increments.

Additional prior comparison: [Maillard's continuous-time branching Brownian motion theorem](https://arxiv.org/abs/1304.0562) uses the same log-log scale for a centered finite-dimensional limit at times of order \((\log N)^3\); that model and those limiting quantifiers are different from the discrete walk's fixed-\(N\) asymptotic speed here. Targeted searches for the bounded-width remainder in discrete branching-selection located the stated conjecture, leading-order results, and the continuous Brownian result, but no subsuming primary theorem. No exhaustive priority claim.

A fresh independent internal audit reconstructed the weighted split bounds, including one-step competitors, the rank-based low-seed failure, and the count-dependent infinite-variance example. Not externally peer reviewed.
