# Dimension and scale in higher differences of functions of selfadjoint matrices

**27 December 2026 · proposed proofs**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Internal adversarial audit](reviews/ap-joint-audit.md) · [Discovery and stress tests](reviews/ap-second.md) · [Prior results](jprior.tex) · [Exact checks](verify.py) · [First differences](../README.md)

## The result

Suppose the scalar $p$th difference of a bounded continuous function on the line is at most $\min(|t|^p,1)$ at step $t$. For a selfadjoint matrix of size $N$, take a selfadjoint direction of norm at most $h$, with $0<h\le1$. Set $m=1+\lfloor\log_2 N\rfloor$ and $L=\lfloor\log_2(1/h)\rfloor$. Theorem 1 gives the sharp order of the largest $p$th operator difference as

$$h^p\min\{1+L,\ m^p,\ m(1+\log_2^+((1+L)/m))^{p-1}\}.$$

The constants may depend on the positive integer $p$. **One compactly supported real function** attains this order at every size and step with spectra in $[-1,1]$. For instance, at $p=2$ and $L$ comparable to $m^2$, the loss is of order $m\log(m+1)$. Using the better of the size and step estimates alone gives order $m^2$.

More generally, let $\omega$ be a nonnegative nondecreasing bound on scalar $p$th differences, tending to zero at zero, constant above one and satisfying $\omega(2t)\le2^p\omega(t)$. Put $\lambda_i=2^{p(L-i)}\omega(2^{i-L})$. The answer is of order $h^p$ times

$$\sum_{i=0}^{\min(m,L)}\lambda_i+
 m\max_{m\le s\le L}\lambda_s\min\{m,1+\log_2(s/m)\}^{p-1},$$

where an empty maximum contributes zero. [Theorem 8](jderivative.tex) treats functions whose $p$th derivative is continuous on $[-1,1]$, bounded by one, with modulus at most $\eta$. Add one to the displayed expression and take $\lambda_i=\min(1,\eta(2^{-i}))$ in the opposite order of scales. This yields the Dini criterion for the full class and a necessary and sufficient condition for a joint lower target to be realizable by a single $C^p$ function.

## Approach

1. [Triangular sums](jchains.tex) use a binary tree determined by the spectral masses of two test vectors. We bound the cost by entropy and count the remaining triangular truncations.
2. [Local Fourier expansions](jlocal.tex) separate the variables in a divided difference away from the full diagonal. [The scale allocation](jupper.tex) groups the levels before charging the entropy.
3. [The lower test](jlower.tex) uses centered finite Hilbert matrices on orthogonal spaces of child contrasts in a tree. Equal-level contributions add. For mixed levels, collapsing all arguments to the previous depth makes the term vanish. A Hölder estimate controls the accumulated error.
4. [Binary tests and disjoint placement](jbinary.tex) supply the other term and give one symbol for all parameters.

Aleksandrov and Peller proved the upper estimate independent of dimension. The size-only upper bound follows from Caspers and Reimann and their Schatten lower estimate uses related triangular multipliers. [Our recovery of the latter](jschatten.tex) is an alternative argument for a known result. The proposed contribution is the sharp simultaneous dependence, particularly the intermediate regime. Priority is provisional.

## Replay

Run the following from this directory with Python 3.10 or newer and LaTeX.

```sh
set -o pipefail
python3 -B verify.py | diff -u checks.txt -
latexmk -pdf -halt-on-error -outdir=/tmp/joint-operator paper.tex
```

The computations check small paths and exact cancellations. The sign can reverse for small branching numbers. The one-level lower estimate explicitly requires sufficiently large branching depending on $p$. There is no Lean proof of the higher-order statements here.

## Continuation

The next problem is a simultaneous bound when the direction is measured in a Schatten norm. In the chain proof, replace the dimensional cutoff on triangular sums by the relevant Schatten bounds and check whether the mass count can be localized to an effective number of singular directions. The lower model has $p+1$ blocks and most of the fine-level singular directions incur an input cost, which must be included. See the [research handoff](../HANDOFF.md) for publication instructions.
