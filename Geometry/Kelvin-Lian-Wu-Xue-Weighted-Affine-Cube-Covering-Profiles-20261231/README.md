# Gaussian and non-Gaussian covering profiles for weighted affine sections of cubes

A generalization of the recent cube-section covering asymptotics of Lian, Wu and Xue ([arXiv:2612.48645v1](https://arxiv.org/abs/2612.48645)).

For a cube section
\[
K=[-1,1]^N\cap\{x:w\cdot x=a\},
\]
write \(W=\|w\|_1\), \(\sigma=\|w\|_2\), \(\lambda=\|w\|_\infty/\sigma\), and \(r=\|w\|_3^3/\sigma^3\). If the normal is diffuse (\(\lambda\to0\)) and \(a/\sigma\) stays bounded, then the normalized number of homothets of ratio \(1-\xi\sigma/W\) needed to cover the section converges to
\[
\Phi(a/\sigma+\xi)-\Phi(a/\sigma-\xi).
\]
This shifted Gaussian profile holds uniformly on bounded nonnegative radius intervals, with error \(O(\lambda)\), sharpened to \(O(r)\) away from radius zero. Inverting it gives a quantitative first-order asymptotic for the covering functional over any compact interval of covering fractions.

## Beyond a Gaussian law

Even when the normal is not diffuse, if \(\sigma/W\to0\), \(a/\sigma\to b\), and the normalized weighted sign sum has weak limit \(\mu\), the covering profile tends to \(\mu([b-\xi,b+\xi])\) at any positive radius \(\xi\ge\limsup\lambda\) without endpoint atoms. All such sign-array limits are classical Rademacher series plus an independent residual Gaussian. Every law in this family can occur in a sequence with \(\sigma/W\to0\). A single dominant coefficient yields a smooth non-Gaussian two-normal mixture, so effective dimension alone does not imply a Gaussian covering profile.

## What is new

- Exact finite lower and upper weighted sign-count bounds, valid for arbitrary real weights (including zero weights) and affine offsets within their stated domains.
- A weighted patch-incidence argument and sign-completion construction with discrete weights, exact ties and affine center corrections.
- A universal quantitative shifted-Gaussian law, and quantitative inverse-quantile asymptotics.

The source establishes the equal-weight central asymptotic and supplies the original lower patch/count and projected-center mechanisms. Those results are explicitly credited, not counted again as new.

Independent analytic audits passed the Gaussian and non-Gaussian statements. The converse profile-realization construction is included with its elementary proof. The optional finite exact diagnostic independently checks the sign-completion construction on 113,268 rational grid points; the mathematical proof does not rely on grid testing. No general Hadwiger conjecture resolution, arbitrary higher-codimension theorem, or general below-threshold or endpoint-atom theorem is claimed. External priority and expert acceptance remain provisional.