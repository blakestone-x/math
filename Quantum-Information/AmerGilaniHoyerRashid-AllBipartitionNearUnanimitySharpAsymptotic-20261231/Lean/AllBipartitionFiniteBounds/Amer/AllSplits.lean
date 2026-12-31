import Amer.LargeCoupling

namespace Amer
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {V K : Type*} [Fintype V] [DecidableEq V] [Fintype K]

noncomputable def dyadics (n z : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range (n+1)).filter (fun r => (∃ j : ℕ,r=2^j) ∧ z≤2*r ∧ 4*r≤n)

def levels (d : ℕ) (R : Finset ℕ) : Finset ℕ :=
  ({d,d+2} ∪ R.image (fun r => d+r) ∪ R.image (fun r => d+r+1)).erase (d+1)

noncomputable def hardLevels (n d : ℕ) : Finset ℕ := levels d (dyadics n (d+1))

theorem dyadic_exists (n k z : ℕ) (hk : 0<k) (hz : 0<z) (hmu : 4*k*z≤n) :
    ∃ r ∈ dyadics n z, 1≤r ∧ n≤8*k*r ∧ 4*k*r≤n := by
  classical
  have hex : ∃ j : ℕ, n≤8*k*2^j := by
    refine ⟨n,?_⟩
    have hp : ∀ j : ℕ,j≤2^j := by
      intro j
      induction j with
      | zero => simp
      | succ j ih =>
        rw [pow_succ]
        have hh : 0 < (2:ℕ)^j := by positivity
        omega
    nlinarith [hp n]
  let j := Nat.find hex
  let r := 2^j
  have hr : 1≤r := by
    have hh : 0<r := by dsimp [r]; positivity
    omega
  have hlo : n≤8*k*r := Nat.find_spec hex
  have hup : 4*k*r≤n := by
    by_cases h : j=0
    · have hr1 : r=1 := by simp [r,h]
      rw [hr1]; nlinarith
    · have hh : ¬ n≤8*k*2^(j-1) := Nat.find_min hex (show j-1 < Nat.find hex by dsimp [j] at h ⊢; omega)
      have hr2 : r=2^(j-1)*2 := by
        dsimp [r]
        nth_rw 1 [show j=(j-1)+1 by omega]
        rw [pow_succ]
      rw [hr2]
      nlinarith
  have hz2 : z≤2*r := by nlinarith
  have hrn : 4*r≤n := by nlinarith
  refine ⟨r,?_,hr,hlo,hup⟩
  simp [dyadics]
  exact ⟨by omega,⟨j,rfl⟩,hz2,hrn⟩

theorem levels_members (d : ℕ) (R : Finset ℕ) :
    d+1 ∉ levels d R ∧ d ∈ levels d R ∧ d+2 ∈ levels d R ∧
    (∀ r∈R, 1≤r → d+1+r ∈ levels d R) ∧
    (∀ r∈R, r≠1 → d+r ∈ levels d R) := by
  simp only [levels,Finset.mem_erase]
  refine ⟨fun h => h.1 rfl,⟨by omega,by simp⟩,⟨by omega,by simp⟩,?_,?_⟩
  · intro r hr hp
    refine ⟨by omega,?_⟩
    apply Finset.mem_union_right
    exact Finset.mem_image.mpr ⟨r,hr,by omega⟩
  · intro r hr hp
    refine ⟨by omega,?_⟩
    apply Finset.mem_union_left
    apply Finset.mem_union_right
    exact Finset.mem_image_of_mem _ hr

theorem levels_bounds (n d : ℕ) (hn : 4≤n) (hd : 32*(d+1)≤n) :
    ∀ m∈insert (d+1) (hardLevels n d),m≤n := by
  classical
  intro m hm
  simp only [hardLevels,levels,Finset.mem_insert,Finset.mem_erase,Finset.mem_union,
    Finset.mem_singleton,Finset.mem_image] at hm
  rcases hm with rfl | ⟨_,h⟩
  · omega
  · rcases h with ((rfl | rfl) | ⟨r,hr,rfl⟩) | ⟨r,hr,rfl⟩
    · omega
    · omega
    · have hh : 4*r≤n := by
        have h := Finset.mem_filter.mp hr
        exact h.2.2.2
      omega
    · have hh : 4*r≤n := by
        have h := Finset.mem_filter.mp hr
        exact h.2.2.2
      omega

theorem source_all_smallside (S : Finset V) (d : ℕ) (hn : 4≤Fintype.card V)
    (hk : 0<S.card) (hsmall : 2*S.card≤Fintype.card V)
    (hd : 32*(d+1)≤Fintype.card V)
    (hw : 0≤wz (hardLevels (Fintype.card V) d) (((d+1:ℕ):ℝ)/Fintype.card V))
    (a b : Finset V → Bool) :
    wz (hardLevels (Fintype.card V) d) (((d+1:ℕ):ℝ)/Fintype.card V) *
      (((d+1:ℕ):ℝ)/Fintype.card V) ≤
      ∑ D,hardMass (hardLevels (Fintype.card V) d) (d+1) (((d+1:ℕ):ℝ)/Fintype.card V) D * err d S a b D := by
  classical
  let n := Fintype.card V
  let eta : ℝ := (d+1:ℕ)/n
  let H := hardLevels n d
  have hn' : 0 < (n:ℝ) := by exact_mod_cast (show 0<n by omega)
  have heta : eta≤1/32 := by
    dsimp [eta]
    apply (div_le_iff₀ hn').mpr
    have hh : (32:ℝ)*(d+1:ℕ)≤n := by exact_mod_cast hd
    linarith
  obtain ⟨hz,hdH,hZH,hRZ,hRY⟩ := levels_members d (dyadics n (d+1))
  have hbound := levels_bounds n d hn hd
  have hl : n≤2*Sᶜ.card := by
    rw [Finset.card_compl]; dsimp [n] at *; omega
  change wz H eta*eta ≤ _
  by_cases hm : (S.card:ℝ)*eta≤1/4
  · have hmu : 4*S.card*(d+1)≤n := by
      have hh : (S.card:ℝ)*(d+1:ℕ)/n≤1/4 := by simpa [eta,mul_div_assoc] using hm
      have h := (div_le_iff₀ hn').mp hh
      exact_mod_cast (show (4:ℝ)*S.card*(d+1:ℕ)≤n by linarith)
    obtain ⟨r,hr,hr1,hlo,hup⟩ := dyadic_exists n S.card (d+1) hk (by omega) hmu
    have hfit : d+r≤Sᶜ.card := by
      have hh : 4*r≤n := (Finset.mem_filter.mp hr).2.2.2
      omega
    have hlo' : 1/8≤(S.card:ℝ)*r/n := by
      apply (le_div_iff₀ hn').mpr
      have hh : (n:ℝ)≤8*S.card*r := by exact_mod_cast hlo
      linarith
    have hup' : (S.card:ℝ)*r/n≤1/4 := by
      apply (div_le_iff₀ hn').mpr
      have hh : (4:ℝ)*S.card*r≤n := by exact_mod_cast hup
      linarith
    exact source_small_hard_lower S H d r eta hn (Finset.card_pos.mp hk) rfl heta hw hz hr1 hdH
      (hRZ r hr hr1) (hRY r hr) hbound hfit (by simpa [eta,mul_div_assoc] using hm) hlo' hup' a b
  · exact source_large_hard_lower S H d eta hk hl rfl heta (lt_of_not_ge hm) hw hz hdH hZH hbound a b

theorem err_swap (d : ℕ) (S : Finset V) (a b : Finset V → Bool) (D : Finset V) :
    err d S a b D = err d Sᶜ b a D := by
  simp [err,parity,Bool.xor_comm]

theorem source_all_bipartitions (S : Finset V) (d : ℕ) (hn : 4≤Fintype.card V)
    (hk : S.Nonempty) (hl : Sᶜ.Nonempty) (hd : 32*(d+1)≤Fintype.card V)
    (hw : 0≤wz (hardLevels (Fintype.card V) d) (((d+1:ℕ):ℝ)/Fintype.card V))
    (a b : Finset V → Bool) :
    wz (hardLevels (Fintype.card V) d) (((d+1:ℕ):ℝ)/Fintype.card V) *
      (((d+1:ℕ):ℝ)/Fintype.card V) ≤
      ∑ D,hardMass (hardLevels (Fintype.card V) d) (d+1) (((d+1:ℕ):ℝ)/Fintype.card V) D * err d S a b D := by
  by_cases h : 2*S.card≤Fintype.card V
  · exact source_all_smallside S d hn (Finset.card_pos.mpr hk) h hd hw a b
  · have h' : 2*Sᶜ.card≤Fintype.card V := by rw [Finset.card_compl]; omega
    simp_rw [err_swap d S a b]
    exact source_all_smallside Sᶜ d hn (Finset.card_pos.mpr hl) h' hd hw b a

theorem source_finite_strategy_lower (seed : Law K) (S : K → Finset V) (a b : K → Finset V → Bool)
    (d : ℕ) (hn : 4≤Fintype.card V) (hk : ∀ k,(S k).Nonempty) (hl : ∀ k,(S k)ᶜ.Nonempty)
    (hd : 32*(d+1)≤Fintype.card V)
    (hw : 0≤wz (hardLevels (Fintype.card V) d) (((d+1:ℕ):ℝ)/Fintype.card V)) :
    ∃ D : Finset V,
      wz (hardLevels (Fintype.card V) d) (((d+1:ℕ):ℝ)/Fintype.card V) *
        (((d+1:ℕ):ℝ)/Fintype.card V) ≤
      ∑ k,seed.mass k*err d (S k) (a k) (b k) D := by
  let H := hardLevels (Fintype.card V) d
  have hz := (levels_members d (dyadics (Fintype.card V) (d+1))).1
  have hb := levels_bounds (Fintype.card V) d hn hd
  let hard := hardLaw H (d+1) (((d+1:ℕ):ℝ)/Fintype.card V) hz hb (by positivity) hw
  exact source_mixture_lower hard seed (fun k D => err d (S k) (a k) (b k) D) _
    (fun k => source_all_bipartitions (S k) d hn (hk k) (hl k) hd hw (a k) (b k))


theorem dyadics_card_bound (n z : ℕ) (hn : 0<n) (hz : 0<z) :
    (dyadics n z).card ≤ n.log2 - z.log2 + 2 := by
  classical
  let R := dyadics n z
  have hinj : Set.InjOn Nat.log2 R := by
    intro a ha b hb he
    have ha' : ∃ j : ℕ,a=2^j := (Finset.mem_filter.mp ha).2.1
    have hb' : ∃ j : ℕ,b=2^j := (Finset.mem_filter.mp hb).2.1
    obtain ⟨j,rfl⟩ := ha'
    obtain ⟨i,rfl⟩ := hb'
    simp only [Nat.log2_two_pow] at he
    rw [he]
  have hsub : R.image Nat.log2 ⊆ Finset.Icc (z.log2-1) n.log2 := by
    intro a ha
    obtain ⟨r,hr,rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨⟨j,rfl⟩,hzr,hrn⟩ := (Finset.mem_filter.mp hr).2
    rw [Nat.log2_two_pow,Finset.mem_Icc]
    constructor
    · have hzpow := Nat.log2_self_le hz.ne'
      have hpow : 2^z.log2 ≤ 2^(j+1) := by rw [pow_succ]; omega
      have hh := (Nat.pow_le_pow_iff_right (show 1<2 by decide)).mp hpow
      omega
    · exact (Nat.le_log2 hn.ne').mpr (by omega)
  have hh := Finset.card_le_card hsub
  rw [Finset.card_image_of_injOn hinj,Nat.card_Icc] at hh
  dsimp [R] at hh
  omega

theorem levels_card_bound (d : ℕ) (R : Finset ℕ) :
    (levels d R).card ≤ 2+2*R.card := by
  have h := Finset.card_le_card (Finset.erase_subset (d+1)
    ({d,d+2} ∪ R.image (fun r => d+r) ∪ R.image (fun r => d+r+1)))
  have h1 := Finset.card_union_le ({d,d+2} ∪ R.image (fun r => d+r)) (R.image (fun r => d+r+1))
  have h2 := Finset.card_union_le ({d,d+2} : Finset ℕ) (R.image (fun r => d+r))
  have h3 := Finset.card_image_le (s := R) (f := fun r => d+r)
  have h4 := Finset.card_image_le (s := R) (f := fun r => d+r+1)
  have h5 : ({d,d+2}:Finset ℕ).card=2 := by simp
  change (levels d R).card ≤ _ at h
  omega

theorem source_logarithmic_count (n d : ℕ) (hn : 0<n) :
    (hardLevels n d).card ≤ 6+2*(n.log2-(d+1).log2) := by
  have hh := levels_card_bound d (dyadics n (d+1))
  have hd := dyadics_card_bound n (d+1) hn (by omega)
  exact hh.trans (by omega)

def omitErr (d : ℕ) (D : Finset V) (i : V) : ℝ :=
  if target d (D.erase i)=target d D then 0 else 1

theorem omit_error_exact (d : ℕ) (D : Finset V) (i : V) :
    omitErr d D i = if D.card=d+1 ∧ i∈D then 1 else 0 := by
  unfold omitErr target
  by_cases hi : i∈D
  · rw [Finset.card_erase_of_mem hi]
    by_cases hD : D.card=d+1
    · simp [hD,hi]
    · by_cases h : D.card≤d
      · have h' : D.card-1≤d := by omega
        simp [h,h',hD]
      · have h' : ¬ D.card-1≤d := by omega
        simp [h,h',hD]
  · rw [Finset.erase_eq_of_notMem hi]
    simp [hi]

theorem source_uniform_omission (d : ℕ) (D : Finset V) (hn : 0<Fintype.card V) :
    (∑ i : V, ((Fintype.card V:ℝ)⁻¹)*omitErr d D i) ≤ (d+1:ℕ)/Fintype.card V := by
  classical
  by_cases hD : D.card=d+1
  · simp_rw [omit_error_exact,hD,true_and,mul_ite,mul_one,mul_zero]
    have he : (Finset.univ.filter fun i => i∈D) = D := by ext i; simp
    rw [← Finset.sum_filter,he,Finset.sum_const,nsmul_eq_mul,hD]
    exact le_of_eq (by ring)
  · simp [omit_error_exact,hD]
    positivity


theorem source_finite_strategy_lower_unconditional (seed : Law K) (S : K → Finset V)
    (a b : K → Finset V → Bool) (d : ℕ) (hn : 4≤Fintype.card V)
    (hk : ∀ k,(S k).Nonempty) (hl : ∀ k,(S k)ᶜ.Nonempty)
    (hd : 32*(d+1)≤Fintype.card V) :
    ∃ D : Finset V,
      wz (hardLevels (Fintype.card V) d) (((d+1:ℕ):ℝ)/Fintype.card V) *
        (((d+1:ℕ):ℝ)/Fintype.card V) ≤
      ∑ k,seed.mass k*err d (S k) (a k) (b k) D := by
  by_cases h : 0≤wz (hardLevels (Fintype.card V) d) (((d+1:ℕ):ℝ)/Fintype.card V)
  · exact source_finite_strategy_lower seed S a b d hn hk hl hd h
  · refine ⟨∅,?_⟩
    exact (mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge h) (by positivity)).trans
      (Finset.sum_nonneg (fun k _ => mul_nonneg (seed.nonneg k) (err_nonneg d (S k) (a k) (b k) ∅)))

theorem omit_is_split (d : ℕ) (D : Finset V) (i : V) :
    omitErr d D i = err d {i} (fun _ => false) (target d) D := by
  have he : D∩({i}:Finset V)ᶜ = D.erase i := by ext v; simp [and_comm]
  simp [omitErr,err,parity,he]

theorem source_uniform_singleton_strategy (d : ℕ) (D : Finset V) (hn : 2≤Fintype.card V) :
    (∑ i : V, ((Fintype.card V:ℝ)⁻¹)*err d {i} (fun _ => false) (target d) D) ≤
      (d+1:ℕ)/Fintype.card V := by
  simp_rw [← omit_is_split]
  exact source_uniform_omission d D (by omega)

theorem source_explicit_finite_bound (seed : Law K) (S : K → Finset V)
    (a b : K → Finset V → Bool) (d : ℕ) (hn : 4≤Fintype.card V)
    (hk : ∀ k,(S k).Nonempty) (hl : ∀ k,(S k)ᶜ.Nonempty)
    (hd : 32*(d+1)≤Fintype.card V) :
    let n := Fintype.card V
    let eta : ℝ := ((d+1:ℕ):ℝ)/n
    ∃ D : Finset V,
      eta*(1-100*eta*(6+2*(n.log2-(d+1).log2):ℕ)) ≤
      ∑ k,seed.mass k*err d (S k) (a k) (b k) D := by
  dsimp
  obtain ⟨D,hD⟩ := source_finite_strategy_lower_unconditional seed S a b d hn hk hl hd
  refine ⟨D,?_⟩
  have hcard := source_logarithmic_count (Fintype.card V) d (by omega)
  have hc : ((hardLevels (Fintype.card V) d).card:ℝ) ≤ (6+2*((Fintype.card V).log2-(d+1).log2):ℕ) := by exact_mod_cast hcard
  let eta : ℝ := ((d+1:ℕ):ℝ)/Fintype.card V
  have he : 0≤eta := by positivity
  change eta*(1-100*eta*(6+2*((Fintype.card V).log2-(d+1).log2):ℕ)) ≤ _
  change wz (hardLevels (Fintype.card V) d) eta*eta ≤ _ at hD
  apply le_trans _ hD
  unfold wz
  nlinarith [mul_nonneg (sub_nonneg.mpr hc) (show 0 ≤ eta*eta by positivity)]

end Amer
#print axioms Amer.dyadic_exists
#print axioms Amer.levels_members
#print axioms Amer.levels_bounds
#print axioms Amer.source_all_smallside
#print axioms Amer.err_swap
#print axioms Amer.source_all_bipartitions
#print axioms Amer.source_finite_strategy_lower
#print axioms Amer.dyadics_card_bound
#print axioms Amer.levels_card_bound
#print axioms Amer.source_logarithmic_count
#print axioms Amer.omit_error_exact
#print axioms Amer.source_uniform_omission
#print axioms Amer.source_finite_strategy_lower_unconditional
#print axioms Amer.omit_is_split
#print axioms Amer.source_uniform_singleton_strategy
#print axioms Amer.source_explicit_finite_bound
