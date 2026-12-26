import Mathlib
open Filter Set Finset
open scoped BigOperators Topology
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace SBF
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
abbrev Vec (ι : Type*) := ι→ℝ
abbrev Mat (ι : Type*) := ι→ι→ℝ
def MatrixNonneg (W : Mat ι) : Prop := ∀ i j,0≤W i j
def PositiveRate (lam : Vec ι) : Prop := ∀ i,0<lam i
noncomputable def Wmul (W : Mat ι) (u : Vec ι) (i : ι) : ℝ :=
    ∑ j,W i j*u j
noncomputable def F (W : Mat ι) (lam u : Vec ι) (i : ι) : ℝ :=
    lam i*Wmul W u i/(1+Wmul W u i)
noncomputable def scale (c : ℝ) (u : Vec ι) : Vec ι := fun i=>c*u i
def Fixed (W : Mat ι) (lam u : Vec ι) : Prop := 0≤u ∧ F W lam u=u
theorem Wmul_nonneg {W : Mat ι} (hW : MatrixNonneg W) {u : Vec ι} (hu : 0≤u) (i : ι) :
    0≤Wmul W u i := Finset.sum_nonneg (fun j _=>mul_nonneg (hW i j) (hu j))
theorem Wmul_mono {W : Mat ι} (hW : MatrixNonneg W) {u v : Vec ι} (h : u≤v) (i : ι) :
    Wmul W u i≤Wmul W v i := Finset.sum_le_sum (fun j _=>mul_le_mul_of_nonneg_left (h j) (hW i j))
theorem Wmul_scale (W : Mat ι) (u : Vec ι) (c : ℝ) (i : ι) :
    Wmul W (scale c u) i=c*Wmul W u i := by
  unfold Wmul scale
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring
theorem F_nonneg {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam) (hu : 0≤u) :
    0≤F W lam u := by
  intro i
  have hh := Wmul_nonneg hW hu i
  exact div_nonneg (mul_nonneg (hlam i).le hh) (by linarith)
theorem F_lt_rate {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam) (hu : 0≤u) (i : ι) :
    F W lam u i<lam i := by
  unfold F
  apply (div_lt_iff₀ (show 0<1+Wmul W u i by linarith [Wmul_nonneg hW hu i])).mpr
  nlinarith [hlam i]
theorem F_mono {W : Mat ι} {lam u v : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam)
    (hu : 0≤u) (huv : u≤v) : F W lam u≤F W lam v := by
  intro i
  have hv := hu.trans huv
  have h1 := Wmul_nonneg hW hu i
  have h2 := Wmul_nonneg hW hv i
  have h3 := Wmul_mono hW huv i
  unfold F
  apply (div_le_div_iff₀ (show 0<1+Wmul W u i by linarith) (show 0<1+Wmul W v i by linarith)).mpr
  nlinarith [mul_le_mul_of_nonneg_left h3 (hlam i).le]
theorem fixed_lt_rate {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam) (hu : Fixed W lam u) (i : ι) :
    u i<lam i := by
  have hh := F_lt_rate hW hlam hu.1 i
  rwa [hu.2] at hh
theorem scale_nonneg {u : Vec ι} (hu : 0≤u) {c : ℝ} (hc : 0≤c) : 0≤ scale c u :=
    fun i=>mul_nonneg hc (hu i)
theorem F_strict_subhomogeneous {W : Mat ι} {lam u : Vec ι} (hlam : PositiveRate lam)
    (c : ℝ) (hc : 1<c) (i : ι) (hi : 0<Wmul W u i) :
    F W lam (scale c u) i < c*F W lam u i := by
  unfold F
  rw [Wmul_scale,←mul_div_assoc]
  have hnum : 0<c*lam i*Wmul W u i := mul_pos (mul_pos (by linarith) (hlam i)) hi
  rw [show lam i*(c*Wmul W u i)=c*lam i*Wmul W u i by ring,
    show c*(lam i*Wmul W u i)=c*lam i*Wmul W u i by ring]
  exact div_lt_div_of_pos_left hnum (by linarith) (by nlinarith)
theorem F_scale_small_ge {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam)
    (hu : 0≤u) (c : ℝ) (hc0 : 0≤c) (hc1 : c≤1) :
    scale c (F W lam u) ≤ F W lam (scale c u) := by
  intro i
  unfold F scale
  change c*(lam i*Wmul W u i/(1+Wmul W u i)) ≤ lam i*Wmul W (fun j=>c*u j) i/(1+Wmul W (fun j=>c*u j) i)
  change _ ≤ lam i*Wmul W (scale c u) i/(1+Wmul W (scale c u) i)
  rw [Wmul_scale,←mul_div_assoc,show lam i*(c*Wmul W u i)=c*(lam i*Wmul W u i) by ring]
  have h0 := Wmul_nonneg hW hu i
  exact div_le_div_of_nonneg_left (mul_nonneg hc0 (mul_nonneg (hlam i).le h0))
    (by nlinarith [mul_nonneg hc0 h0]) (by nlinarith [mul_le_mul_of_nonneg_right hc1 h0])

noncomputable def upperIter (W : Mat ι) (lam : Vec ι) : ℕ→Vec ι
| 0 => lam
| n+1 => F W lam (upperIter W lam n)
theorem upperIter_nonneg {W : Mat ι} {lam : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam) (n : ℕ) :
    0≤upperIter W lam n := by
  induction n with
  | zero => exact fun i=>(hlam i).le
  | succ n ih => exact F_nonneg hW hlam ih
theorem upperIter_succ_le {W : Mat ι} {lam : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam) (n : ℕ) :
    upperIter W lam (n+1) ≤ upperIter W lam n := by
  induction n with
  | zero => exact fun i=>(F_lt_rate hW hlam (upperIter_nonneg hW hlam 0) i).le
  | succ n ih => exact F_mono hW hlam (upperIter_nonneg hW hlam (n+1)) ih
theorem upperIter_antitone {W : Mat ι} {lam : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam) :
    Antitone (upperIter W lam) := antitone_nat_of_succ_le (upperIter_succ_le hW hlam)
noncomputable def greatest (W : Mat ι) (lam : Vec ι) (i : ι) : ℝ :=
    ⨅ n : ℕ, upperIter W lam n i
theorem upperIter_bddBelow {W : Mat ι} {lam : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam) (i : ι) :
    BddBelow (range (fun n=>upperIter W lam n i)) := ⟨0,by rintro _ ⟨n,rfl⟩; exact upperIter_nonneg hW hlam n i⟩
theorem greatest_nonneg {W : Mat ι} {lam : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam) :
    0≤ greatest W lam := fun i=>le_ciInf (fun n=>upperIter_nonneg hW hlam n i)
theorem upperIter_converges {W : Mat ι} {lam : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam) (i : ι) :
    Tendsto (fun n=>upperIter W lam n i) atTop (𝓝 (greatest W lam i)) :=
    tendsto_atTop_ciInf (fun _ _ h=>upperIter_antitone hW hlam h i) (upperIter_bddBelow hW hlam i)
theorem Wmul_tendsto {W : Mat ι} {u : ℕ→Vec ι} {v : Vec ι}
    (hu : ∀ i,Tendsto (fun n=>u n i) atTop (𝓝 (v i))) (i : ι) :
    Tendsto (fun n=>Wmul W (u n) i) atTop (𝓝 (Wmul W v i)) := by
  unfold Wmul
  exact tendsto_finset_sum _ (fun j _=>(hu j).const_mul (W i j))
theorem F_tendsto {W : Mat ι} {lam : Vec ι} {u : ℕ→Vec ι} {v : Vec ι}
    (hW : MatrixNonneg W) (hv : 0≤v)
    (hu : ∀ i,Tendsto (fun n=>u n i) atTop (𝓝 (v i))) (i : ι) :
    Tendsto (fun n=>F W lam (u n) i) atTop (𝓝 (F W lam v i)) := by
  have ht := Wmul_tendsto (W:=W) hu i
  have hden : 1+Wmul W v i≠0 := by linarith [Wmul_nonneg hW hv i]
  exact (ht.const_mul (lam i)).div (tendsto_const_nhds.add ht) hden
theorem greatest_fixed {W : Mat ι} {lam : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam) :
    Fixed W lam (greatest W lam) := by
  refine ⟨greatest_nonneg hW hlam,?_⟩
  funext i
  have h1 := F_tendsto (lam:=lam) hW (greatest_nonneg hW hlam) (upperIter_converges hW hlam) i
  have hshift : Tendsto (fun n : ℕ=>n+1) atTop atTop :=
    tendsto_atTop_atTop.mpr (fun b=>⟨b,fun n hn=>by omega⟩)
  have h2 := (upperIter_converges hW hlam i).comp hshift
  exact tendsto_nhds_unique h1 h2
theorem fixed_le_greatest {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam)
    (hu : Fixed W lam u) : u≤ greatest W lam := by
  have h : ∀ n,u≤upperIter W lam n := by
    intro n
    induction n with
    | zero => exact fun i=>(fixed_lt_rate hW hlam hu i).le
    | succ n ih =>
      have hh := F_mono hW hlam hu.1 ih
      rwa [hu.2] at hh
  exact fun i=>le_ciInf (fun n=>h n i)
theorem greatest_fixed_characterization {W : Mat ι} {lam : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam) :
    Fixed W lam (greatest W lam) ∧ (∀ u,Fixed W lam u→u≤ greatest W lam) ∧
    (∀ i,greatest W lam i<lam i) ∧
    ∀ i,Tendsto (fun n=>upperIter W lam n i) atTop (𝓝 (greatest W lam i)) :=
    ⟨greatest_fixed hW hlam,fun _=>fixed_le_greatest hW hlam,
      fixed_lt_rate hW hlam (greatest_fixed hW hlam),upperIter_converges hW hlam⟩
theorem fixed_pos_iff_Wmul_pos {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : Fixed W lam u) (i : ι) :
    0<u i ↔ 0<Wmul W u i := by
  have h := congrFun hu.2 i
  unfold F at h
  have h0 := Wmul_nonneg hW hu.1 i
  constructor
  · intro hi
    by_contra! hni
    have he : Wmul W u i=0 := le_antisymm hni h0
    rw [he,mul_zero,zero_div] at h
    linarith
  · intro hi
    rw [←h]
    exact div_pos (mul_pos (hlam i) hi) (by linarith)
theorem fixed_support_forward {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : Fixed W lam u) (i j : ι) (hij : 0<W i j) (hj : 0<u j) :
    0<u i := by
  apply (fixed_pos_iff_Wmul_pos hW hlam hu i).mpr
  have hterm : 0<W i j*u j := mul_pos hij hj
  exact hterm.trans_le (Finset.single_le_sum (fun k _=>mul_nonneg (hW i k) (hu.1 k)) (Finset.mem_univ j))
theorem fixed_le_linear {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : Fixed W lam u) (i : ι) :
    u i≤lam i*Wmul W u i := by
  have hh := congrFun hu.2 i
  rw [←hh]
  unfold F
  have h0 := Wmul_nonneg hW hu.1 i
  exact div_le_self (mul_nonneg (hlam i).le h0) (by linarith)
theorem fixed_lt_linear_of_pos {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : Fixed W lam u) (i : ι) (hi : 0<u i) :
    u i<lam i*Wmul W u i := by
  have hpos := (fixed_pos_iff_Wmul_pos hW hlam hu i).mp hi
  rw [←congrFun hu.2 i]
  unfold F
  exact div_lt_self (mul_pos (hlam i) hpos) (by linarith)

theorem fixed_same_support_ordered_unique {W : Mat ι} {lam u v : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : Fixed W lam u) (hv : Fixed W lam v)
    (hvu : v≤u) (hs : ∀ i,0<u i ↔ 0<v i) : u=v := by
  classical
  by_contra! hne
  have hquot : ∃ i,v i<u i := by
    by_contra! hh
    exact hne (le_antisymm hh hvu)
  obtain ⟨k,hk⟩ := hquot
  have hkpos : 0<v k := (hs k).mp ((hv.1 k).trans_lt hk)
  let S : Finset ι := univ.filter (fun i=>0<v i)
  have hkS : k∈S := by simp [S,hkpos]
  have hS : S.Nonempty := ⟨k,hkS⟩
  let c := S.sup' hS (fun i=>u i/v i)
  have hc : 1<c := (show 1<u k/v k from (lt_div_iff₀ hkpos).mpr (by linarith)).trans_le (Finset.le_sup' (fun i=>u i/v i) hkS)
  have hscale : u≤ scale c v := by
    intro i
    by_cases hi : 0<v i
    · have hiS : i∈S := by simp [S,hi]
      exact (div_le_iff₀ hi).mp (Finset.le_sup' (fun i=>u i/v i) hiS)
    · have hv0 : v i=0 := le_antisymm (le_of_not_gt hi) (hv.1 i)
      have hu0 : u i=0 := le_antisymm (le_of_not_gt (fun h=>hi ((hs i).mp h))) (hu.1 i)
      simp [scale,hv0,hu0]
  obtain ⟨i,hi,hci⟩ := Finset.exists_mem_eq_sup' hS (fun i=>u i/v i)
  have hi0 : 0<v i := (Finset.mem_filter.mp hi).2
  have he : c*v i=u i := by
    change c=u i/v i at hci
    rw [hci]
    field_simp [hi0.ne']
  have hmono := F_mono hW hlam hu.1 hscale i
  have hstrict := F_strict_subhomogeneous hlam c hc i ((fixed_pos_iff_Wmul_pos hW hlam hv i).mp hi0)
  rw [hu.2] at hmono
  rw [hv.2] at hstrict
  linarith
theorem fixed_same_support_unique {W : Mat ι} {lam u v : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : Fixed W lam u) (hv : Fixed W lam v)
    (hs : ∀ i,0<u i ↔ 0<v i) : u=v := by
  classical
  by_cases hle : u≤v
  · exact (fixed_same_support_ordered_unique hW hlam hv hu hle (fun i=>(hs i).symm)).symm
  · by_contra hne
    have hquot : ∃ i,v i<u i := by
      by_contra! hh
      exact hle hh
    obtain ⟨k,hk⟩ := hquot
    have hkpos : 0<v k := (hs k).mp ((hv.1 k).trans_lt hk)
    let S : Finset ι := univ.filter (fun i=>0<v i)
    have hkS : k∈S := by simp [S,hkpos]
    have hS : S.Nonempty := ⟨k,hkS⟩
    let c := S.sup' hS (fun i=>u i/v i)
    have hc : 1<c := (show 1<u k/v k from (lt_div_iff₀ hkpos).mpr (by linarith)).trans_le (Finset.le_sup' (fun i=>u i/v i) hkS)
    have hscale : u≤ scale c v := by
      intro i
      by_cases hi : 0<v i
      · have hiS : i∈S := by simp [S,hi]
        exact (div_le_iff₀ hi).mp (Finset.le_sup' (fun i=>u i/v i) hiS)
      · have hv0 : v i=0 := le_antisymm (le_of_not_gt hi) (hv.1 i)
        have hu0 : u i=0 := le_antisymm (le_of_not_gt (fun h=>hi ((hs i).mp h))) (hu.1 i)
        simp [scale,hv0,hu0]
    obtain ⟨i,hi,hci⟩ := Finset.exists_mem_eq_sup' hS (fun i=>u i/v i)
    have hi0 : 0<v i := (Finset.mem_filter.mp hi).2
    have he : c*v i=u i := by
      change c=u i/v i at hci
      rw [hci]
      field_simp [hi0.ne']
    have hmono := F_mono hW hlam hu.1 hscale i
    have hstrict := F_strict_subhomogeneous hlam c hc i ((fixed_pos_iff_Wmul_pos hW hlam hv i).mp hi0)
    rw [hu.2] at hmono
    rw [hv.2] at hstrict
    linarith
theorem greatest_ge_subsolution {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : 0≤u) (hsub : u≤F W lam u) :
    u≤ greatest W lam := by
  have h : ∀ n,u≤upperIter W lam n := by
    intro n
    induction n with
    | zero => exact fun i=>(hsub i).trans (F_lt_rate hW hlam hu i).le
    | succ n ih => exact hsub.trans (F_mono hW hlam hu ih)
  exact fun i=>le_ciInf (fun n=>h n i)
theorem subcritical_weighted_no_positive {W : Mat ι} {lam u w : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : Fixed W lam u) (hw : PositiveRate w) {r : ℝ}
    (hr : r≤1) (hleft : ∀ j, (∑ i,w i*lam i*W i j)≤r*w j) : u=0 := by
  classical
  by_contra! hne
  have he : ∃ i,0<u i := by
    by_contra! h
    exact hne (funext (fun i=>le_antisymm (h i) (hu.1 i)))
  obtain ⟨k,hk⟩ := he
  have hstrict : (∑ i,w i*u i)<∑ i,w i*(lam i*Wmul W u i) := by
    apply Finset.sum_lt_sum (fun i _=>mul_le_mul_of_nonneg_left (fixed_le_linear hW hlam hu i) (hw i).le)
    exact ⟨k,mem_univ k,mul_lt_mul_of_pos_left (fixed_lt_linear_of_pos hW hlam hu k hk) (hw k)⟩
  have hswap : (∑ i,w i*(lam i*Wmul W u i))=∑ j,(∑ i,w i*lam i*W i j)*u j := by
    unfold Wmul
    calc
      _ = ∑ i,∑ j,w i*lam i*W i j*u j := by
        apply Finset.sum_congr rfl
        intro i _
        rw [←mul_assoc,Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = _ := by rw [Finset.sum_comm]; simp [Finset.sum_mul]
  have hbound : (∑ i,w i*(lam i*Wmul W u i))≤r*(∑ i,w i*u i) := by
    rw [hswap,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro j _
    simpa [mul_assoc] using mul_le_mul_of_nonneg_right (hleft j) (hu.1 j)
  have hnon : 0≤∑ i,w i*u i := Finset.sum_nonneg (fun i _=>mul_nonneg (hw i).le (hu.1 i))
  have hlast := mul_le_mul_of_nonneg_right hr hnon
  linarith
theorem subcritical_greatest_zero {W : Mat ι} {lam w : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hw : PositiveRate w) {r : ℝ} (hr : r≤1)
    (hleft : ∀ j,(∑ i,w i*lam i*W i j)≤r*w j) : greatest W lam=0 :=
  subcritical_weighted_no_positive hW hlam (greatest_fixed hW hlam) hw hr hleft

theorem supercritical_right_witness {W : Mat ι} {lam w : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hw : 0≤w) {r : ℝ} (hr : 1<r)
    (hright : ∀ i,r*w i≤lam i*Wmul W w i) :
    ∃ c : ℝ, 0<c ∧ scale c w≤greatest W lam := by
  let M : ℝ := 1+∑ i,Wmul W w i
  have hsum : 0≤∑ i,Wmul W w i := Finset.sum_nonneg (fun i _=>Wmul_nonneg hW hw i)
  have hM : 0<M := by unfold M; linarith
  let c := (r-1)/M
  have hc : 0<c := div_pos (by linarith) hM
  have hsub : scale c w≤F W lam (scale c w) := by
    intro i
    have hWi : 0≤Wmul W w i := Wmul_nonneg hW hw i
    have hle : Wmul W w i≤M := by
      unfold M
      linarith [Finset.single_le_sum (fun j _=>Wmul_nonneg hW hw j) (Finset.mem_univ i)]
    have hcm : c*M=r-1 := by unfold c; field_simp
    have hden : 1+c*Wmul W w i≤r := by linarith [mul_le_mul_of_nonneg_left hle hc.le]
    change c*w i≤lam i*Wmul W (scale c w) i/(1+Wmul W (scale c w) i)
    rw [Wmul_scale]
    apply (le_div_iff₀ (show 0<1+c*Wmul W w i by nlinarith [mul_nonneg hc.le hWi])).mpr
    calc
      _ ≤ c*w i*r := mul_le_mul_of_nonneg_left hden (mul_nonneg hc.le (hw i))
      _ = c*(r*w i) := by ring
      _ ≤ c*(lam i*Wmul W w i) := mul_le_mul_of_nonneg_left (hright i) hc.le
      _ = _ := by ring
  exact ⟨c,hc,greatest_ge_subsolution hW hlam (scale_nonneg hw hc.le) hsub⟩
theorem supercritical_witness_positive {W : Mat ι} {lam w : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hw : 0≤w) {r : ℝ} (hr : 1<r)
    (hright : ∀ i,r*w i≤lam i*Wmul W w i) (i : ι) (hi : 0<w i) :
    0<greatest W lam i := by
  obtain ⟨c,hc,hcw⟩ := supercritical_right_witness hW hlam hw hr hright
  exact (mul_pos hc hi).trans_le (hcw i)
inductive Reach (W : Mat ι) : ι→ι→Prop
| refl (i) : Reach W i i
| step {i j k} : Reach W i j→0<W k j→Reach W i k
theorem fixed_support_reachable {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : Fixed W lam u) {i j : ι} (h : Reach W i j) (hi : 0<u i) :
    0<u j := by
  induction h with
  | refl => exact hi
  | step h hij ih => exact fixed_support_forward hW hlam hu _ _ hij ih
theorem supercritical_witness_reachable {W : Mat ι} {lam w : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hw : 0≤w) {r : ℝ} (hr : 1<r)
    (hright : ∀ i,r*w i≤lam i*Wmul W w i) {i j : ι} (hi : 0<w i) (h : Reach W i j) :
    0<greatest W lam j :=
  fixed_support_reachable hW hlam (greatest_fixed hW hlam) h (supercritical_witness_positive hW hlam hw hr hright i hi)
noncomputable def lowerIter (W : Mat ι) (lam u : Vec ι) : ℕ→Vec ι
| 0 => u
| n+1 => F W lam (lowerIter W lam u n)
theorem lowerIter_nonneg {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam)
    (hu : 0≤u) (n : ℕ) : 0≤lowerIter W lam u n := by
  induction n with
  | zero => exact hu
  | succ n ih => exact F_nonneg hW hlam ih
theorem lowerIter_mono {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam)
    (hu : 0≤u) (hsub : u≤F W lam u) : Monotone (lowerIter W lam u) := by
  apply monotone_nat_of_le_succ
  intro n
  induction n with
  | zero => exact hsub
  | succ n ih => exact F_mono hW hlam (lowerIter_nonneg hW hlam hu n) ih
theorem lowerIter_le_greatest {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam)
    (hu : 0≤u) (hsub : u≤F W lam u) (n : ℕ) : lowerIter W lam u n≤greatest W lam := by
  induction n with
  | zero => exact greatest_ge_subsolution hW hlam hu hsub
  | succ n ih =>
    have hh := F_mono hW hlam (lowerIter_nonneg hW hlam hu n) ih
    rwa [(greatest_fixed hW hlam).2] at hh
noncomputable def lowerLimit (W : Mat ι) (lam u : Vec ι) (i : ι) : ℝ :=
    ⨆ n : ℕ, lowerIter W lam u n i
theorem lowerIter_bddAbove {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam)
    (hu : 0≤u) (hsub : u≤F W lam u) (i : ι) :
    BddAbove (range (fun n=>lowerIter W lam u n i)) :=
    ⟨greatest W lam i,by rintro _ ⟨n,rfl⟩; exact lowerIter_le_greatest hW hlam hu hsub n i⟩
theorem lowerLimit_bounds {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam)
    (hu : 0≤u) (hsub : u≤F W lam u) : u≤lowerLimit W lam u ∧ lowerLimit W lam u≤greatest W lam := by
  constructor
  · intro i
    exact le_ciSup (lowerIter_bddAbove hW hlam hu hsub i) 0
  · intro i
    exact ciSup_le (fun n=>lowerIter_le_greatest hW hlam hu hsub n i)
theorem lowerIter_converges {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam)
    (hu : 0≤u) (hsub : u≤F W lam u) (i : ι) :
    Tendsto (fun n=>lowerIter W lam u n i) atTop (𝓝 (lowerLimit W lam u i)) :=
    tendsto_atTop_ciSup (fun _ _ h=>lowerIter_mono hW hlam hu hsub h i) (lowerIter_bddAbove hW hlam hu hsub i)
theorem lowerLimit_fixed {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W) (hlam : PositiveRate lam)
    (hu : 0≤u) (hsub : u≤F W lam u) : Fixed W lam (lowerLimit W lam u) := by
  have hnon := hu.trans (lowerLimit_bounds hW hlam hu hsub).1
  refine ⟨hnon,?_⟩
  funext i
  have h1 := F_tendsto (lam:=lam) hW hnon (lowerIter_converges hW hlam hu hsub) i
  have hshift : Tendsto (fun n : ℕ=>n+1) atTop atTop :=
    tendsto_atTop_atTop.mpr (fun b=>⟨b,fun n hn=>by omega⟩)
  have h2 := (lowerIter_converges hW hlam hu hsub i).comp hshift
  exact tendsto_nhds_unique h1 h2
theorem lowerIter_reaches_greatest_on_support {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : 0≤u) (hsub : u≤F W lam u)
    (hs : ∀ i,0<greatest W lam i→0<u i) :
    ∀ i,Tendsto (fun n=>lowerIter W lam u n i) atTop (𝓝 (greatest W lam i)) := by
  have hb := lowerLimit_bounds hW hlam hu hsub
  have he : lowerLimit W lam u=greatest W lam :=
    fixed_same_support_unique hW hlam (lowerLimit_fixed hW hlam hu hsub) (greatest_fixed hW hlam)
      (fun i=>⟨fun h=>h.trans_le (hb.2 i),fun h=>(hs i h).trans_le (hb.1 i)⟩)
  intro i
  rw [←he]
  exact lowerIter_converges hW hlam hu hsub i
theorem lower_scaled_greatest_converges {W : Mat ι} {lam : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (c : ℝ) (hc0 : 0<c) (hc1 : c≤1) :
    ∀ i,Tendsto (fun n=>lowerIter W lam (scale c (greatest W lam)) n i) atTop (𝓝 (greatest W lam i)) := by
  let u := greatest W lam
  have hs : scale c u≤F W lam (scale c u) := by
    have hh := F_scale_small_ge hW hlam (greatest_nonneg hW hlam) c hc0.le hc1
    rwa [(greatest_fixed hW hlam).2] at hh
  exact lowerIter_reaches_greatest_on_support hW hlam (scale_nonneg (greatest_nonneg hW hlam) hc0.le) hs
    (fun i hi=>mul_pos hc0 hi)
#print axioms lower_scaled_greatest_converges
#print axioms lowerIter_reaches_greatest_on_support
#print axioms supercritical_witness_reachable
#print axioms supercritical_right_witness
#print axioms subcritical_greatest_zero
#print axioms subcritical_weighted_no_positive
#print axioms fixed_same_support_unique
#print axioms greatest_ge_subsolution
#print axioms fixed_support_forward
#print axioms greatest_fixed_characterization
end SBF
