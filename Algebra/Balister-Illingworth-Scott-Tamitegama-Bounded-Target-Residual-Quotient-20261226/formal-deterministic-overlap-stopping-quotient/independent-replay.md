# Independent exact Lean replay: BISTOverlap deterministic residual reconstruction core
26 December 2026 UTC. Recovery3 referee PASS, fresh independently built proof artifact and separate standalone importer. No public clean-checkout result or entire probabilistic theorem formalization claimed.

## Exact artifact and replay
Recovered text byte-for-byte from frozen note paths /agent_notes/BIST-Group-Robust-Overlap-Common-Stopping-Hamming-Residual-Quotient-Lean-PASS-20261226.lean, corresponding -Check-20261226.lean and -Build-20261226.sh, written to independent fresh temporary stage /tmp/bist-overlap-recovery3.55A6r4. Independently SHA256 and wc -c:
- BISTOverlap.lean 18678 B, 8380a2514bc12e71e44c82a5729b01a59db827ef5f69654bb759785bb9006a44
- Check.lean 3012 B, 4afaad801dd4c7049a4e121dd6a8388fb75beaa2187ee310f5329385b7d9b420
- build.sh 1636 B, e546d467f54df82923774c514b63afc5c817e9d9b24e22a8c13b51bd9c082987
All exactly match parent assignment.
Actual compiler /workspace/scratch/01fd41cb57a8/lean-4.30.0-rc1-linux/bin/lean --version: Lean 4.30.0-rc1 x86_64-unknown-linux-gnu commit 714601baf118066cbf3f282361339c6d06665b2a Release. Local dependencies /workspace/scratch/01fd41cb57a8/simplex-pegden-cold/.lake/packages; independent git rev-parse HEAD confirmed all nine pinned revisions:
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
batteries bf597c77bf9b8e66720d724928207f5911533113
importGraph 4411c5f89c797401c609b3a946c8874569e69731
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf.
Ran exact supplied build.sh with BIST_OVERLAP_DEPS and LEAN_BIN set above; it allocated a unique fresh object directory /tmp/bist-overlap-build.qsfWKp, copied exact sources, LEAN_PATH starts there and then pinned dependencies' cached objects, compiled BISTOverlap with lean -j1 --root=obj -o BISTOverlap.olean BISTOverlap.lean, separately imported with lean -j1 --root=obj Check.lean. Both exit0, wrapper success. This is fresh local proof objects, not fresh rebuild of all dependencies or a clean public repository clone. No repository modified.
Exact fresh artifacts:
- BISTOverlap.olean 885864 B SHA 2f3f6a15a6c4615b79ad8d8cb11343383d5a7cdd797e8fc4f516901021d961a2
- BISTOverlap.log 3245 B SHA 0ca02ac3a6e9df9dbb330490a8a0ddd00fd8dd1668dc3b06db9a17b9bc016ddb
- Check.log 13539 B SHA 1acec8ce3a262b45c3b23a874ffc5dfd1ea939d97d5fd887b5e7167001f0111f.
Independent regex parsed all printed axiom rows, 35 each proof and separate import, union only propext, Quot.sound, Classical.choice. Check file has 35 #check and 35 axiom reports. No sorry, admit, unsafe, axiom declaration, native_decide tokens in exact proof source; no sorryAx or introduced axiom printed transitively.

## Actual statement and scope
Compared against earlier exact audited bounded-target BIST residual proof and linear/projective field-independent VC extension (public group papers 9e85/661888 referenced by root). Formal source genuinely uses arbitrary finite noncommutative groups [Group] [Fintype], actual functions f:G→H and actual MonoidHom G→*H. countOn filters a finite set by f x=z, count over univ, good/bad exact pointwise equal/disagree sets. overlap is finite integer sum of min(count f z,count f(r⁻¹z)), i.e. ordinary overlap with left translate; no abstract assumed overlap. hom_count_translation explicit bijection x↦a⁻¹x when r=h(a), noncommuting factors correct; disjoint_coset_count uses z(r⁻¹z)⁻¹=r and subgroup closure. overlap_lower proves n≤overlap+2b for r in true image; overlap_upper ≤2b for r outside. Therefore threshold 2 overlap>n iff membership under 4b<n, stronger tolerance (quarter) than 0.1n used in prose. retained includes only actually observed f-values passing threshold; good observations retained; closure contained in range. Preimage of closure under h contains every good label, cardinal>n/2, implies entire finite group by index≥2 for any proper subgroup. Thus robust reconstruction really yields h.range, and observedRows filtered finite set equals retained. overlap_on_observed restricts sum to at most actual distinct observations because count outside is zero; no scan of full H required for that formula.

Stopping predicate three implications for positions a.1,a.2,a.1*a.2 exactly excludes a unique marked position, works with repeated labels. Consistent Q f uses all queried products, Q Finset of pairs (duplicates irrelevant to deterministic condition). disagreement_stopping proves via left/right cancellation and product agreement. stopping_union/empty and finite induction prove small-union theorem under forbidden cardinal interval k≤|D|≤2k. commonBad union over all finite stopping sets size<k, stays <k given hypothesis. disagreement_in_common_bad holds for every sampled-consistent f and nearby genuine h across arbitrary targets. Equalizer h₁.eqLocus h₂ is actual subgroup; distinct homs disagree on ≥n/2 labels. hamming_cluster_iff asserts 4*bad(f1,f2)<n iff true homs equal when both agree with them off same U and 4|U|<n; no assuming true correction relation already. It formalizes exact distance test but not full enumeration or connected-components implementation.

Product section allows finite possibly varying groups T(i), actual combined hom h(x)(i)=h_i(x). Combined kernel exactly inf of individual kernels. combined_bad_subset proves same exceptional U bounds whole tuple disagreement independent of coordinate count. combined_recovered_range then applies overlap generation, combined_recovered_quotient supplies actual MulEquiv from quotient by combined kernel to generated retained subgroup via first isomorphism theorem. simultaneous_common_exception and simultaneous_residual_recovered use arbitrary finite indices and f_i satisfying Q, assumed nearby h_i (<k disagreement), forbidden medium stopping sets and 4k≤n to conclude all agree off common U and exact reconstruction of combined range from observed retained rows. When coordinates enumerate all genuine homs this matches residual quotient intersection, but selection of one representative per Hom cluster and whole Hom/Epi counts algorithm are prose consequences rather than separately formalized exact statistical theorem.

Explicit gaps outside module: no majority self-correction theorem to guarantee nearby h from test success; no proof random Q forbids medium stopping sets; no iid uniform pair hit/VC/double-sampling or polynomial projective bound; no query complexity probability estimate, family counting or Ω(n) lower bound; no abelianization hybrid separation theorem or efficiency/canonical computational enumeration claim; no actual end-to-end residual quotient statistical result in Lean. These remain the separately audited mathematical prose. Scope of 35 theorem checks is substantial deterministic backbone only, as claimed.

PASS exact local fresh replay and actual proposition audit. No GitHub writes; no claim of public checkout replay until published and independently fetched.
