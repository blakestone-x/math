import Quadratic.Basis
import Mathlib.Data.Fintype.Option
open scoped BigOperators
namespace Quadratic
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def pureEff (Q : Quad F) (h : V F) : Prop :=
    det F h (homogeneous F Q h)=0 ∧ det F h (linear F Q h)=0
instance pureEffDec (Q : Quad F) (h : V F) : Decidable (pureEff F Q h) := inferInstanceAs (Decidable (_∧_))

def good (Q : Quad F) (h : V F) : Prop := h≠0 ∧ C F Q h=0
instance goodDec (Q : Quad F) (h : V F) : Decidable (good F Q h) := inferInstanceAs (Decidable (_∧_))

def goodSet (Q : Quad F) : Finset (V F) := Finset.univ.filter (good F Q)
def effSet (Q : Quad F) : Finset (V F) := (goodSet F Q).filter (pureEff F Q)
def nonEffSet (Q : Quad F) : Finset (V F) := (goodSet F Q).filter (fun h=>¬pureEff F Q h)

omit [Fintype F] [DecidableEq F] in
theorem homogeneous_smul (Q : Quad F) (h : V F) (t : F) :
    homogeneous F Q (t•h)=t^2•homogeneous F Q h := by
  apply Prod.ext <;> simp [homogeneous,smul_eq_mul] <;> ring

omit [Fintype F] [DecidableEq F] in
theorem linear_smul (Q : Quad F) (h : V F) (t : F) :
    linear F Q (t•h)=t•linear F Q h := by
  apply Prod.ext <;> simp [linear,smul_eq_mul] <;> ring

omit [Fintype F] [DecidableEq F] in
theorem C_add (Q : Quad F) (h : V F) :
    C F Q h=det F h (homogeneous F Q h)+det F h (linear F Q h) := by
  unfold C det
  simp
  ring

omit [Fintype F] [DecidableEq F] in
theorem pureEff_smul (Q : Quad F) (h : V F) (t : F) (ht : t≠0) :
    pureEff F Q (t•h) ↔ pureEff F Q h := by
  unfold pureEff
  rw [homogeneous_smul,linear_smul]
  have h1 : det F (t•h) (t^2•homogeneous F Q h)=t^3*det F h (homogeneous F Q h) := by
    unfold det; simp [smul_eq_mul]; ring
  have h2 : det F (t•h) (t•linear F Q h)=t^2*det F h (linear F Q h) := by
    unfold det; simp [smul_eq_mul]; ring
  rw [h1,h2]
  simp [mul_eq_zero,ht]

omit [Fintype F] [DecidableEq F] in
theorem pureEff_good (Q : Quad F) (h : V F) (he : pureEff F Q h) (hh : h≠0) : good F Q h := by
  exact ⟨hh,by rw [C_add,he.1,he.2,zero_add]⟩

def dir (h : V F) : Option F := if h.1=0 then none else some (h.2/h.1)

omit [Fintype F] in
theorem dir_eq_det_zero (h k : V F) (_hh : h≠0) (_hk : k≠0) (he : dir F h=dir F k) : det F h k=0 := by
  unfold dir at he
  by_cases h1 : h.1=0 <;> by_cases k1 : k.1=0
  · simp [det,h1,k1]
  · simp [h1,k1] at he
  · simp [h1,k1] at he
  · simp [h1,k1] at he
    field_simp [h1,k1] at he
    unfold det
    linear_combination -he

omit [Fintype F] [DecidableEq F] in
theorem good_scale_single (Q : Quad F) (h : V F) (t : F) (ht : t≠0)
    (hh : good F Q h) (htg : good F Q (t•h)) (hne : ¬pureEff F Q h) : t=1 := by
  have hH : det F h (homogeneous F Q h)≠0 := by
    intro he
    apply hne
    refine ⟨he,?_⟩
    have hc := hh.2
    rw [C_add,he,zero_add] at hc
    exact hc
  have h1 : det F (t•h) (t^2•homogeneous F Q h)=t^3*det F h (homogeneous F Q h) := by
    unfold det; simp [smul_eq_mul]; ring
  have h2 : det F (t•h) (t•linear F Q h)=t^2*det F h (linear F Q h) := by
    unfold det; simp [smul_eq_mul]; ring
  have he := hh.2
  rw [C_add] at he
  have he2 := htg.2
  rw [C_add,homogeneous_smul,linear_smul,h1,h2] at he2
  have hm : t^2*(t-1)*det F h (homogeneous F Q h)=0 := by linear_combination he2-t^2*he
  have hz : t-1=0 := ((mul_eq_zero.mp hm).resolve_right hH |> mul_eq_zero.mp).resolve_left (pow_ne_zero _ ht)
  exact sub_eq_zero.mp hz

theorem nonEff_dir_injective (Q : Quad F) :
    Set.InjOn (dir F) (nonEffSet F Q : Set (V F)) := by
  intro h hh k hk he
  have hh' := Finset.mem_filter.mp (Finset.mem_coe.mp hh)
  have hk' := Finset.mem_filter.mp (Finset.mem_coe.mp hk)
  have hgood := (Finset.mem_filter.mp hh'.1).2
  have kgood := (Finset.mem_filter.mp hk'.1).2
  have hd := dir_eq_det_zero F h k hgood.1 kgood.1 he
  obtain ⟨t,ht⟩ := det_zero_parallel F h k hgood.1 hd
  have ht0 : t≠0 := by intro he; apply kgood.1; simp [ht,he]
  have hsingle := good_scale_single F Q h t ht0 hgood (ht ▸ kgood) hh'.2
  rw [ht,hsingle,one_smul]

theorem eff_nonEff_partition (Q : Quad F) :
    (goodSet F Q).card=(effSet F Q).card+(nonEffSet F Q).card := by
  unfold effSet nonEffSet
  exact (Finset.card_filter_add_card_filter_not (s:=goodSet F Q) (pureEff F Q)).symm

theorem pure_count_good (Q : Quad F)
    (hcol : ∀ u v : V F,pureEff F Q u→pureEff F Q v→det F u v=0) :
    (goodSet F Q).card≤2*Fintype.card F-1 := by
  let q := Fintype.card F
  have hq : 2≤q := Fintype.one_lt_card
  by_cases hex : ∃ c : V F,c≠0 ∧ pureEff F Q c
  · obtain ⟨c,hc,he⟩ := hex
    have hsub : effSet F Q ⊆ (Finset.univ.filter (fun h:V F=>det F h c=0)).erase 0 := by
      intro h hh
      obtain ⟨hg,heh⟩ := Finset.mem_filter.mp hh
      have hgood := (Finset.mem_filter.mp hg).2
      exact Finset.mem_erase.mpr ⟨hgood.1,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hcol h c heh he⟩⟩
    have hcount : (Finset.univ.filter (fun h : V F=>det F h c=0)).card=q := by
      have hh := det_zero_count F c hc
      rw [Finset.sum_ite] at hh
      simpa [q] using hh
    have heff : (effSet F Q).card≤q-1 := by
      have h0 : (0:V F)∈Finset.univ.filter (fun h : V F=>det F h c=0) := by simp [det]
      have hcard := Finset.card_le_card hsub
      rwa [Finset.card_erase_of_mem h0,hcount] at hcard
    have hdir : (nonEffSet F Q).image (dir F) ⊆ Finset.univ.erase (dir F c) := by
      intro d hd
      obtain ⟨h,hh,rfl⟩ := Finset.mem_image.mp hd
      have hh' := Finset.mem_filter.mp hh
      have hg := (Finset.mem_filter.mp hh'.1).2
      apply Finset.mem_erase.mpr
      refine ⟨?_,Finset.mem_univ _⟩
      intro hdc
      apply hh'.2
      have hdet := dir_eq_det_zero F c h hc hg.1 hdc.symm
      obtain ⟨t,ht⟩ := det_zero_parallel F c h hc hdet
      have ht0 : t≠0 := by intro ht';apply hg.1;simp [ht,ht']
      rw [ht,pureEff_smul F Q c t ht0]
      exact he
    have hn : (nonEffSet F Q).card≤q := by
      rw [←Finset.card_image_of_injOn (nonEff_dir_injective F Q)]
      have hh := Finset.card_le_card hdir
      simpa [q,Finset.card_erase_of_mem (Finset.mem_univ (dir F c)),Fintype.card_option] using hh
    rw [eff_nonEff_partition]
    omega
  · have heff : effSet F Q=∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro h hh
      have hg := (Finset.mem_filter.mp (Finset.mem_filter.mp hh).1).2
      exact hex ⟨h,hg.1,(Finset.mem_filter.mp hh).2⟩
    have hn : (nonEffSet F Q).card≤q+1 := by
      rw [←Finset.card_image_of_injOn (nonEff_dir_injective F Q)]
      simpa [q,Fintype.card_option] using Finset.card_le_univ ((nonEffSet F Q).image (dir F))
    rw [eff_nonEff_partition,heff,Finset.card_empty,zero_add]
    omega

theorem pure_collision_bound (Q : Quad F) (h2 : (2:F)=0) (hc : Q.c=0)
    (hcol : ∀ u v : V F,pureEff F Q u→pureEff F Q v→det F u v=0) :
    ∑ h : V F,∑ w : V F,slopeCount F (eval F Q) w h≤(Fintype.card F)^2*(3*Fintype.card F-1) := by
  let q := Fintype.card F
  have he (h : V F) : (∑ w : V F,slopeCount F (eval F Q) w h)=
      if h=0 then q^3 else if good F Q h then q^2 else 0 := by
    by_cases hh : h=0
    · subst h; rw [zero_count,if_pos rfl]
    · simp_rw [slope_count_nonzero F (eval F Q) _ h hh,polar_identity,polar_char_two F Q _ h h2,hc,smul_zero,zero_add]
      by_cases hC : C F Q h=0
      · simp [good,hh,C] at hC ⊢
        simp [hC,q,pow_two]
      · have hd : det F h (homogeneous F Q h+linear F Q h)≠0 := hC
        simp [good,hh,hC,hd]
  simp_rw [he]
  have hzero : ¬ good F Q 0 := fun h=>h.1 rfl
  have hsum (h : V F) : (if h=0 then q^3 else if good F Q h then q^2 else 0)=
      (if h=0 then q^3 else 0)+(if good F Q h then q^2 else 0) := by
    by_cases hh : h=0
    · subst h; simp [hzero]
    · simp [hh]
  simp_rw [hsum,Finset.sum_add_distrib]
  have hcard : (∑ h : V F,if good F Q h then q^2 else 0)=q^2*(goodSet F Q).card := by
    rw [Finset.sum_ite]
    simp [goodSet,mul_comm]
  rw [hcard]
  have hsum0 : (∑ h : V F,if h=0 then q^3 else 0)=q^3 := by simp
  rw [hsum0]
  have hbound : q^2*(goodSet F Q).card≤q^2*(2*q-1) := Nat.mul_le_mul_left _ (pure_count_good F Q hcol)
  have hq : 0<q := Fintype.card_pos
  have hq1 : 1≤2*q := by omega
  have hq2 : 1≤3*q := by omega
  have hEq : q^3+q^2*(2*q-1)=q^2*(3*q-1) := by
    rw [Nat.mul_sub,Nat.mul_sub]
    have hq3 : q^2*(2*q)=2*q^3 := by ring
    have hq4 : q^2*(3*q)=3*q^3 := by ring
    rw [hq3,hq4]
    have hh : q^2≤2*q^3 := by nlinarith
    omega
  change _≤q^2*(3*q-1)
  omega

omit [Fintype F] [DecidableEq F] in
theorem pure_effective_diagonal (Q : Quad F) (u v : V F) (h : det F u v≠0)
    (hu : pureEff F Q u) (hv : pureEff F Q v) (h2 : (2:F)=0) (hc : Q.c=0) :
    ∃ alpha beta a c : F,∀ x : V F, eval F Q (T F u v x)=T F u v (diagonal F alpha beta a c x)+Q.k := by
  apply eval_diag F Q u v h _ hu.1 hv.1 hu.2 hv.2
  rw [polar_char_two F Q u v h2,hc,smul_zero]

end Quadratic

#print axioms Quadratic.pureEff
#print axioms Quadratic.pureEffDec
#print axioms Quadratic.good
#print axioms Quadratic.goodDec
#print axioms Quadratic.goodSet
#print axioms Quadratic.effSet
#print axioms Quadratic.nonEffSet
#print axioms Quadratic.homogeneous_smul
#print axioms Quadratic.linear_smul
#print axioms Quadratic.C_add
#print axioms Quadratic.pureEff_smul
#print axioms Quadratic.pureEff_good
#print axioms Quadratic.dir
#print axioms Quadratic.dir_eq_det_zero
#print axioms Quadratic.good_scale_single
#print axioms Quadratic.nonEff_dir_injective
#print axioms Quadratic.eff_nonEff_partition
#print axioms Quadratic.pure_count_good
#print axioms Quadratic.pure_collision_bound
#print axioms Quadratic.pure_effective_diagonal
