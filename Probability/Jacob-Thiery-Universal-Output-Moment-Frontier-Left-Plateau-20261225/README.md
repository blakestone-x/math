# Universal finite variance and all-moment frontier for nonnegative unbiased factories

**Status:** candidate exact theorem, two independent mathematical reviews passed. Priority remains provisional, no external peer review or Lean verification. This imposes a different requirement than the earlier mean-existence characterization.

A universal nonnegative unbiased estimator working for all nonnegative finite-mean input laws can have finite output p-th moment for every law (for any one fixed p>1) if and only if the target satisfies the mean-existence criterion and is locally constant from the left at each positive mean. Conversely such plateau targets admit a single factory with every positive exponential moment finite for each law. If the plateau condition fails, every universal nonnegative factory has a single integrable input law causing all higher moments to diverge. This includes smooth bounded increasing targets like 1−exp(−μ). Thus the earlier expected-two-sample disproof does not imply universal finite variance.

The positive moment construction gives a.s.-finite sample count selected independently of data, **not a finite expected input count guarantee**, and moment bounds are pointwise in the input law, not uniform over laws. Prior Bahadur–Savage contamination and Jacob–Thiéry/Paes Leme–Schneider mechanisms credited.

- [Exact manuscript](manuscript.md)
- [PDF](paper.pdf)
- [Fresh independent mathematical audit](audit-predual.md)
- [Director mathematical audit](audit-director.md)
