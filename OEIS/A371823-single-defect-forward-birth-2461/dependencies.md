# Exact inputs and logical boundaries

SHA-256 of the cited repository sources:

* [1350-theorem.md](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-positive-greedy-density-1350/theorem.md): `deff0c44db72a03214755051215258e9817d61d7dffdd999b80827d100ef7987`.
* [1615, §3, (1)](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-logarithmic-exception-bound-1615/theorem.md): `777ba5ffc5a8d790fd5cf231c927e09eb6e1ece9f1717b5560041fc026ab8b93`.
* [2452, (1)–(2)](https://github.com/blakestone-x/math/blob/78da67d00e5a31fa0b5cfa67015a8f2f57e217ac/OEIS/A371823-forward-birth-pressure-2452/theorem.md): `8360d352f2fa0acb475984b59fa96348e3b0ac2bc05fb91e5ad9d6066fe0ab2b`.

The finite-host proof, including its weighted bond estimate, needs none of these inputs. The individual forward witness uses positivity from 1350 and the rank-excess part of 2452 for the full-rotation maximizing rule on the actual chosen row. Only the interval and run corollaries additionally invoke 1615, whose fixed-parameter birth estimate in §3 is uniform in the interval start. The visibility estimates later in 1615 have a weighted exceptional set; those estimates are not used here.

For the identification of a two-deletion failure with linear breadth at most three see [David Bevan, Cheyne Homberger and Bridget Eileen Tenner, *Prolific permutations and permuted packings: downsets containing many large patterns*, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25). This is the linear, not circular, metric.

The problem is recorded in [OEIS A371823](https://oeis.org/A371823) for the greedy construction [A371822](https://oeis.org/A371822). The result here is not an all-row or eventual solution.
