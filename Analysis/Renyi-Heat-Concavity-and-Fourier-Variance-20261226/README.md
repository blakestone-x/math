# Sharp concavity under Gaussian smoothing

**Research checkpoint, 26 December 2026.** [Manuscript](paper.pdf) · [Editable LaTeX](paper.tex) · [Main audit](review.md) · [Transition audit](review-transition.md) · [Exact checks](verify.py) · [Lean scope](formal/README.md)

The statements below are proposed mathematical results, with internal review of the core arguments. The last spherical calculation was added separately. No external peer review, worldwide priority determination or complete formalization is claimed.

## Main results

How quickly does adding independent Gaussian noise increase uncertainty? For Shannon entropy the increase slows with time, even after exponentiating the entropy in a prescribed way. Rényi entropy changes how strongly regions of high density count. On the line this slowdown survives over a surprisingly wide range of orders. In high dimension it can fail for a smooth radial density. Restricting to log-concave inputs removes the obstruction on just one side of order one.

Take the heat generator $\Delta$, finite order $\alpha>0$ and finite entropy at positive times. In $\exp(\beta h_\alpha/n)$ interpret $\beta=0$ as asking about $h_\alpha$ itself.

| Scope | Result |
| --- | --- |
| Every dimension at once | Exactly $1\leq\alpha\leq2$ and $0\leq\beta\leq2(2-\alpha)$ for all inputs. |
| Log-concave inputs across dimensions | Exactly $0<\alpha\leq2$ and $0\leq\beta\leq2\min(\alpha,2-\alpha)$. |
| Dimension one | Exact power curve in Theorem 2 through $\alpha=3$, sharp already on log-concave inputs. |
| Fixed dimension, arbitrary inputs | Sharp lower entropy order $a_n=2(n-1)^2/(2n^2+1)$, subject to positive order. The full entropy interval ends at 3 for $n\leq4$. The same lower endpoint and upper endpoint 3 hold for Tsallis entropy in every dimension. |
| Finite-dimensional transition | The largest admissible Rényi order minus 2 and the largest exponent at order 2 both have sharp order $n^{-1/3}$ in either input class. |
| Fourier consequence | Among nonzero nonnegative $H^2$ functions the minimum possible *order* of the relative variance of squared frequency under normalized Fourier energy is $n^{-4/3}$. |
| Sphere | The stronger differential estimate (1.9) in Cai–Wang fails for both additional ranges in their Remark 5.1. |

The proof compares the squared Hessian of the log density with the variance of a Laplacian quotient. In high dimension a radial power in the exponential tunes these quantities almost independently. The sharp transition rate needs an additional estimate. Testing a weighted Bochner identity with an arctangent controls fluctuations near the mean of the squared gradient without requiring an extra high moment. Another mechanism suppresses the positive normalization term in the Rényi second derivative by diluting a negative Tsallis test inside a broad density.

## What was known

[Wu and Yu](https://arxiv.org/abs/2611.13040), Theorems 5 and 8, give the all-input sufficient region. Their Remark 1 asks if the order interval can be extended. Theorem 1 answers this in the Euclidean arbitrary-input setting. It leaves their separate fundamental-solution question untouched. The log-concave lower-order extension uses the classical Brascamp–Lieb inequality. [Wu, Yu and Guo](https://arxiv.org/abs/2312.01819) prove one-dimensional entropy concavity through order 3 and several sufficient powers. [Wu and Li](https://arxiv.org/abs/2612.24538) study dimension-uniform sharpness for independent sums. Their radial tests are an important precedent in a different optimization problem.

[Sun](https://arxiv.org/abs/2601.12944) gives the Tsallis upper endpoint and the square identity used in the proof. [Cai and Wang](https://arxiv.org/abs/2512.15525) obtain the lower endpoint for a stronger estimate on compact positively curved manifolds, and [Dolbeault, Esteban and Loss](https://arxiv.org/abs/1509.09099) discuss the underlying Bakry–Émery threshold on spheres. The endpoint and the use of trace-free Hessians have substantial prior history. In particular, failure of a stronger estimate alone would not settle the Euclidean sign.

The two audit reports refer to source snapshots before final scope edits and integration. The first covers the two uniform classifications, scalar curve, Tsallis comparison and fixed-dimensional lower endpoint. The second covers the transition and Fourier estimates. The final version uses $c_n$ for the upper order in place of $u_n$ and cites the earlier Jensen bound in dimension one. The added sphere calculation has only author-side review. Additional searches of arXiv and OpenAlex under heat-flow concavity, entropy power, nonlinear diffusion, Fourier concentration, nonnegative quasimodes and interpolation inequalities were inconclusive on broader priority, especially for the standalone Fourier inequality. Some queries were rate-limited. The higher-derivative studies indexed under [Zenodo 24549406](https://doi.org/10.5281/zenodo.24549406) and [Zenodo 24001602](https://doi.org/10.5281/zenodo.24001602) were compared at abstract level only.

## Reproduction

From this directory run the following commands with Python 3.12.14, SymPy 1.14.0, pdfLaTeX and Lean 4.37.1.

~~~sh
python verify.py
sh formal/replay.sh
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
~~~

The [Python receipt](checks.txt) includes exact signs for the radial profile with dimension 94, radial exponent 8, entropy order 3, and for the limiting unsmoothed profile with dimension 20, exponent 1/2, order 1/2. The latter requires smoothing as in the proof. These examples supplement the all-dimensional argument. [Lean](formal/README.md) checks conditional ordered-ring steps in the transition argument and exact integer arithmetic for the first sign.

## Resume here

The [continuation note](handoff.md) records the main remaining obstruction, an alternative spectral trial and unsuccessful approaches. The leading asymptotic constants and general fixed-dimensional optimal exponent curves remain open in this work.
