# Exact weighted CP marker and real target factor/extraction core — author fresh Lean replay PASS

Source manuscript Shitov-Linear-Order-Nonnegative-Rank-To-Positive-Definite-CP-Rank-Excess-Supplied-Rational-Factor-Common-Real-Rational-Width-Reduction-Reviewed-v2-20261225.md, real weighted K_{2,3} construction §§2–4. This machine-checks actual finite all-dimension weighted marker and entire explicit real Gram block assembly and extraction mechanism for the ℓ=1 construction, including the supplied square-M Gram factor. It does not machine-check the residual PSD existence/square-root argument, full-target Schur complement positive definiteness, rational factor transfer or computational complexity; those are separately prose-audited. Not a claim of formal verification of full rank/hardness Theorem A or C.

Actual finite representations: Marker = Fin 2 ⊕ Fin 3, Edge = Fin 2 × Fin 3 (weighted B1 rows/columns in lexicographic source order); Row L R = (L ⊕ R) ⊕ ((L ⊕ R) × Marker), exactly six times s=|L|+|R| rows. Gram F x y = sum_k F(x,k)F(y,k). Actual B1 equals source weighted incidence, proven nonnegative and cross-edge positivity, same-side off-diagonal zeros, transpose kernel trivial and quadratic form positive, exact six required columns in every nonnegative marker Gram factor. w1 exact source vector in these coordinates, sum zero, squared sum four, B1w1=0. flexibleRow c t e = c+t w1(e), nonnegative if |t|≤c, fixed cross inner products with B1, base Gram 6c²+4tu, arbitrary finite collective sum. 

Actual sourceBase and target are the precise base formula Eq(11) ℓ=1 and all marker/cross/zero blocks. buildFactor uses actual unmarked U,V columns plus private six columns per marker, zero cross-support and nonnegative flexible coefficients. buildFactor_exact_target proves equality of ALL Gram blocks. exact_target_extract accepts EVERY arbitrary finite nonnegative exact target factor F (not merely the constructed factor); by six positive edges and prescribed zeros, it proves injection of all marker edge witnesses into distinct columns, and exactly removes 6s of these with a zero contribution to cross block A. Remaining finite set D has cardinality |C|−6s and yields A(i,j)=Σ_{k in D} F(baseL i,k) F(baseR j,k), which is actual nonnegative factorization. No presumed marker uniqueness. This lower theorem has no residual assumptions.

Final actual source_target_factor_and_extract combines upper and lower for the exact source target and any given U,V factors of A with bounded real residual Gram factors T,S satisfying gram(U)+4gram(T)=MI+gram(U0), gram(V)+4gram(S)=MI+gram(V0). Upper width |K|+6s, exact nonnegative target Gram. Lower quantifies ANY finite C and extracts exact D and A; source unconditional lower available separately as exact_target_extract. source_supplied_factor constructs exact source square-M certificate from known U0,V0 factor (source m0 square and c≥|m|/2) by explicit diagonal residual m/2, width |K0|+6s, no residual Gram search. Although formula uses only rational operations when inputs rational, Lean module uses ℝ, not a formal rational-domain statement.

Actual 13 source axiom reports and 5 separately imported axiom reports all exactly [propext, Classical.choice, Quot.sound]. Source reports B1_kernel_w1, w1_square_sum, B1_six_columns, marker_extract_nonnegative_factor, flexibleRow_nonnegative, flexible_marker_cross, collective_flexible_gram, B1_quadratic_positive, buildFactor_nonnegative, buildFactor_exact_target, exact_target_extract, source_target_factor_and_extract, source_supplied_factor. Importer checks B1_quadratic_positive, marker_extract_nonnegative_factor, collective_flexible_gram, source_target_factor_and_extract, source_supplied_factor. No sorry, admit, added axioms or proof bypass. Compile warnings are unused simp argument or sequence focusing only.

Exact source files (durable staging prefix Shitov-Weighted-CP-Marker-Exact-Target-Factor-Extraction-Lean- plus each filename and date suffix):
- CPMarker.lean 26997 B d73ea62a2af76b821781ebb11fd6cb9fafadff0cc0f7f6b7e26cbe925f57e78c
- Check.lean 593 B b652c860e4fccbdfd3f2076f604590aa784cdf81a4d334f2fd45f06fa3bc1887
- build.sh 1627 B 84b1b4cb60c03468566221169815b12612b2a876244e00a4969e960e5211121a
- lean-toolchain 29 B 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
- lakefile.lean 238 B c6f7db745129c9797c7cd23ddd2790a27b62bdad84744ca2e3c31ae2091d14e3
- lake-manifest.json 3186 B 81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0

Lean4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Fresh wrapper verifies all nine dependency pins, copies sources to a new object dir, compiles with lean -j1, then separate modern module/public import Check.lean. Actual EXIT0 proof and standalone importer, proof object SHA2b7fe4c9b6fc49451766b5634908b91e4cb2ba21255aee07f8daee9db492eec4. Public reproducibility: pinned checkout lake exe cache get; chmod +x build.sh; ./build.sh. Alternatively set CP_MARKER_DEPS to exact pinned package directory and LEAN_BIN to pinned executable. Independent public replay required before independent public-source label. Author verification only; no external expert acceptance.

Actual final source printed independently by standalone importer:
source_target_factor_and_extract takes c,M,A,U₀,V₀,U,V,T,S, and hypotheses 0≤c, U,V nonnegative, |T i j|,|S i j|≤c, Σ U_i V_j=A_ij and both exact base Gram residual equations. Its conclusion is
  (∃ F,
      (∀ (x : CPMarker.Row L R) (k : K ⊕ (L ⊕ R) × CPMarker.Edge), 0 ≤ F x k) ∧
        ∀ (x y : CPMarker.Row L R), CPMarker.gram F x y = CPMarker.target c (CPMarker.sourceBase c M A U₀ V₀) x y) ∧
    ∀ {C : Type u_5} [inst : Fintype C] (F : CPMarker.Row L R → C → ℝ),
      (∀ (x : CPMarker.Row L R) (k : C), 0 ≤ F x k) →
        (∀ (x y : CPMarker.Row L R), CPMarker.gram F x y = CPMarker.target c (CPMarker.sourceBase c M A U₀ V₀) x y) →
          ∃ D,
            D.card + 6 * (Fintype.card L + Fintype.card R) = Fintype.card C ∧
              ∀ (i : L) (j : R), A i j = ∑ k ∈ D, F (CPMarker.baseL i) k * F (CPMarker.baseR j) k

Separate source_supplied_factor has c,m,A,U₀,V₀ and only |m|/2≤c, U0/V0 nonnegative and known cross factor of A; existential exact target with M=m², finite column index K0⊕(base×edges).

Actual PASS proof and standalone importer, scope clearly partial for total manuscript. 
