# Independent finite diagnostics

Run `node finite-check.js`. The three counts printed per group are unordered nonempty set pairs, positive-deficit pair-threshold cases, and positive cases attaining the outlier-and-hole upper bound on the deficit.

The independent exhaustive replay checked 2,990,364 set pairs and 1,476,514 positive-deficit threshold cases across thirteen groups of orders 3–11; 1,476,314 of the positive cases attained the refined bound. For each positive case the checker recomputes the top stabilizer, reconstructs both filled sets from the opposite degree functions, and tests the error bound, the filled degree and count identities, the missing threshold level, and the reduced sumset. This is a diagnostic replay, not a part of the general proof and not formal verification.
