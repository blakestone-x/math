# Explicit polynomial output-size bounds for the Pinwheel covering reduction in Lean

The exact mathematical equivalence package now has an explicit frame selection and polynomial bounds on label alphabet size and each transformed positive gap's binary magnitude. 11 new declarations and 22 direct-plus-importer axiom reports (14 standard-three, 2 propext/Quot.sound, 4 propext, 2 none). Both author and research director clean replay succeeded after the previous 33-module equivalence rebuild; no warnings/errors/admissions. Cumulative five packages: 228 names / 456 axiom reports.

- `PinwheelSize.explicit_polynomial_choice`: for input size bound B satisfying exactly stated n,w≤B, period and ascent upper bounds ≤2^B and L≤2^(Bn), uses k=2Bn+6B+20 and proves the actual one-sided covering equivalence, with all strict frame inequalities discharged.
- `polynomial_alphabet_size`: actual number of labels ≤ B+B(2B²+6B+20).
- `literal_all_gaps_bound`: every output gap is <2^(k+2B+1), with explicit stated hypotheses.
- `period_product_bound`: period product bound.

The mathematical equivalence and these quantitative output magnitude bounds are formalized; the source hardness compiler, machine encoding/run-time implementation and PSPACE-class inference remain prose. No assertion that the entire complexity theorem is formalized. 

Replay after the [fourth equivalence package](../Lean-Exact-Covering-Equivalence/README.md) has been freshly built: run `PINWHEEL_DAILY_OBJ=/path/to/fresh/fourth/object/dir CLONECHAIN_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/pinned/lean bash build.sh`. The pin and dependency checks are identical. Director root log SHA-256 8cb9ccd00da7a151e84dd40a86410e82b9b4c7f0fb86d5639c56dccc8d92e3f2. No local compiled proof objects. AI-assisted proof; external review remains pending.
