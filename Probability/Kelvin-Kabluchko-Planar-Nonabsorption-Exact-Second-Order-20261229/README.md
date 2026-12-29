# Second-order nonabsorption asymptotics for planar symmetric random walks

For **every fixed** symmetric i.i.d. increment law spanning R², including singular and atomic laws with no moment assumption, this manuscript gives the exact second term of both origin-hull nonabsorption probabilities, with remainder O(log(n+1)/n). The correction consists of the known zero-return term and new explicit sums over atoms of unoriented directions of cycle sums.

For nonatomic laws, the probability that the origin lies in the hull's ambient boundary is asymptotic to an explicit strictly positive constant times n^(-1/2) exactly when some affine line carries positive increment probability. If every affine line is null, the boundary event has probability zero at every n by the classical general-position theorem.

- [Standalone manuscript](manuscript.pdf) ([LaTeX](manuscript.tex))
- [Independent audit 1](audit-1.md), [independent audit 2](audit-2.md)

**Attribution and scope.** [Kabluchko, arXiv:2612.39201v1](https://arxiv.org/abs/2612.39201) already gives the leading fixed-dimensional asymptotics, retained-cycle rank identities, Poissonization and the uniform subspace concentration estimate used here. The earlier general-position theorem of Kabluchko–Vysotsky–Zaporozhets and Bolotin–Zaporozhets' ordinary-hull cycle identity are also prior. Gusakova–Wachtel–Zaporozhets (2025) published a related planar absorption generating function; its indexed abstract was consulted, but not its full text. The repository's earlier exact finite rational-lattice algorithm and high-dimensional lattice phase results are credited separately. This manuscript does not claim first planar generating functions, first leading law, a higher-dimensional secondary term, or uniform estimates for changing laws.

Two independent internal analytic audits passed, including direct coefficient bounds and an alternative ordinary-hull generating-function derivation. No numerical testing or formal proof verification is claimed. External expert acceptance and priority remain unverified.
