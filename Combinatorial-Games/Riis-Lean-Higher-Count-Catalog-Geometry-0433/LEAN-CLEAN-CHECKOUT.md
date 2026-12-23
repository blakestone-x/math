# Official clean-checkout verification of the actual low-count theorem

[Independent GitHub Actions PASS, run 51254502341](https://github.com/blakestone-x/math/actions/runs/51254502341), job 158321539893, completed 2026-12-23 05:35:39 UTC at exact commit `6cdee7698d3912723544440aa009cfb9dcc2d3a3`. 103 locked Riis modules compiled from scratch with the pinned Lean4.19.0 and Mathlib.

The actual theorem is `RiisLowCountFullActual.strict_triangle_high_count`, with only [propext, Classical.choice, Quot.sound]. Every strict equal-length p=1/16 source-game triangle would have the same one-count in all three words, at least four ones, and at least one zero. The remaining higher counts and the full conjecture are not asserted.

See [exact reproduction](../../Verification/Riis-Low-Count/README.md) and [official log excerpt](official-ci-log-51254502341.txt).
