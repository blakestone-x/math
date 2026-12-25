# Independent actual Lean replay, four-module finite hull capture

**PASS**. Independent serialized compiler replay of all four exact author sources, from new object directory, using the separate previous independently rebuilt fifteen predecessor modules. No source edits. All successful exit 0, not a simulated build. The author manifest is author-manifest.md. 

## Verification setup
Lean executable: <pinned-Lean>/bin/lean. Actual `--version`: Lean 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release. Mathlib package actual git HEAD c44e0c8ee63ca166450922a373c7409c5d26b00b, path <pinned-dependency-cache>/mathlib. Used all available dependency .lake/build/lib/lean subdirs of that pinned cache. Predecessor object directory <independent-predecessor-object-directory> contains independent replay objects. I verified all fifteen predecessor .lean byte counts and SHA256 against author manifest ../pointwise-depth/author-manifest.md, and checked each corresponding .olean exists. I did not freshly recompile the fifteen in this run; their previous independent replay is reused, not mislabeled as a second fresh complete predecessor compile.

Four exact source files staged from exact frozen source files in fresh <fresh-replay-directory>. All bytes and source SHA256 independently matched. A preliminary command failed before any compiler invocation because /usr/bin/time was unavailable; corrected to Bash time and ran all four sequentially. Reproducible command pattern after staging (replace angle-bracket path placeholders with your paths; the public build.sh automates this):

```sh
cd <fresh-replay-directory>
P=<pinned-dependency-cache>
LEANBIN=<pinned-Lean>/bin/lean
export LEAN_PATH="$PWD:<independent-predecessor-object-directory>"
for path in "$P"/*/.lake/build/lib/lean; do LEAN_PATH="$LEAN_PATH:$path"; done
for file in FPTStripAndMargin.lean FPTGridCapture.lean FPTCaptureProbability.lean FPTCaptureExponential.lean; do
  name=${file%.lean}
  { time "$LEANBIN" -o "$name.olean" "$file"; } > "$name.log" 2>&1 || exit 1
done
```

No sorry/admit/axiom/unsafe declaration tokens located in the four exact sources or fifteen predecessor sources. Actual Lean axiom reports likewise contain only standard foundational axioms below.

## Exact modules and compiler results
1. FPTStripAndMargin.lean, 11,357 bytes, source SHA256 2aca8eb5b1d876372a206ec82c826675acefdfa27c16b8d07b444d61b5c051ca. Exit 0, elapsed 59.492s. Object SHA256 223a602056eb44d46138459424e2acc0a416d4d5e88c1e6152675bb6d0ee7c75. Warnings unused hx, hxsum; unnecessary sequencing. Actual compiler:
   - 'FPT.unit_exp_linear_strip_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
   - 'FPT.unit_exp_margin_hit' depends on axioms: [propext, Classical.choice, Quot.sound]
2. FPTGridCapture.lean, 8,066 bytes, source SHA256 cbd69853de785fe438c56bcd9521613bdbff5028d3005aba228ce7a54b23a25e. Exit 0, elapsed 69.324s. Object SHA256 7573ba042880d037cc1f498e4e6ca4ea2c396b327cc0dca73116f0f4535b1848. Warning unused hq. Actual compiler:
   - 'FPT.finite_grid_witness_capture' depends on axioms: [propext, Classical.choice, Quot.sound]
3. FPTCaptureProbability.lean, 5,384 bytes, source SHA256 2de86ebc1859d7ac56ab7b13347b18047a20c5afbd8cad418de62101efb743a2. Exit 0, elapsed 50.324s. Object SHA256 c448a44a5ac1b4e7bb05b1f57f4b6729321b7c187d967db383b6faae38cec2ea. Actual compiler:
   - 'FPT.normalized_exp_hull_miss_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
4. FPTCaptureExponential.lean, 2,838 bytes, source SHA256 f5133fd380d7c9e5d24e8c3a91230503f8597454a321a1f49d5bd5ce3cb5e1b9. Exit 0, elapsed 53.578s. Object SHA256 c2b5b06230136fd48a033aa7d6d42365ae15e051bb9b14ffa877f74adb16400f. Lean suggestion "Try this: ring_nf". Actual compiler:
   - 'FPT.normalized_exp_hull_miss_exponential_bound' depends on axioms: [propext, Classical.choice, Quot.sound]

## Statement scope and independent inspection
The checked final theorem is exactly `FPT.normalized_exp_hull_miss_exponential_bound`: every positive integer m,N, x:Fin m→ℝ with every x_i>0 and sum x_i=1, real q satisfying 0<q≤1 and ENNReal.ofReal q≤exponentialSimplexDepth x. Then the measure under unitExpSample m N of samples Y where x∉convexHull ℝ (range of simplexNormalize(Y_n)) is at most ENNReal.ofReal(exp(m log(131 m/q²)−N q/2)). Here unitExpSample is the actual N-fold finite product of actual m-fold Exp(1) probability measures. simplexNormalize divides each coordinate by total sum, with actual positivity almost everywhere proved; exponentialSimplexDepth is the infimum of actual unit exponential halfspace probabilities over recentered zero-dot-x direction coefficients, and independently checked predecessor theorem identifies it with normalized affine through-point depth.

Strip theorem proves actual independent exponential linear strip bound, with measurable maps and positive coordinate distribution; margin theorem bounds probability q/2 of positive coordinate points with dot-product >q/8 and sum≤4m/q. Grid theorem proves deterministic grid coverage via normalized separating direction and actual finite convex hull separation, with explicit K and approximation margin. CaptureProbability uses product independence, actual measurable grid hit sets and union bound over finite grid, absorbing almost-everywhere positivity failure of measure zero, not an abstract HLO/VC sampling assumption. CaptureExponential removes K by choosing a concrete sufficient integer discretization and simplifying to displayed constants. All actual quantified statements match author summary.

No claim here that the normalized exponential measure has been formally identified with intrinsic uniform simplex Lebesgue volume, or that asymptotic Gaussian critical profile, random target volume law, first-order thresholds, or full original FPT theorem are formally proved by these four modules. This is an exact machine-checked finite-sample capture theorem in the normalized exponential probability model, using the previously checked depth comparison. Public clean repository checkout not tested in this standalone replay; exact notes and pinned dependencies were tested.

Compiler slot released to Geometry2 immediately after successful final exit, 25 December 2026.
