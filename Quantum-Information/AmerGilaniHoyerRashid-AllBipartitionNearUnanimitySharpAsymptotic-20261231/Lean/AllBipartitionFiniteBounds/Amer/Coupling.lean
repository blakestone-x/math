import Amer.LargeBounds
import Mathlib.GroupTheory.Perm.Basic

namespace Amer
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] [DecidableEq V]

def preserving (S : Finset V) : Subgroup (Equiv.Perm V) where
  carrier := {e | ∀ v, v∈S ↔ e v∈S}
  one_mem' := by intro v; rfl
  mul_mem' := by
    intro a b ha hb v
    exact (hb v).trans (ha (b v))
  inv_mem' := by
    intro a ha v
    simpa using (ha (a.symm v)).symm

theorem permSet_mem (e : Equiv.Perm V) (D : Finset V) (v : V) :
    v ∈ permSet e D ↔ e.symm v ∈ D := by
  simp [permSet]

theorem permSet_mul (e f : Equiv.Perm V) (D : Finset V) :
    permSet (e*f) D = permSet e (permSet f D) := by
  ext v
  rw [permSet_mem,permSet_mem,permSet_mem]
  rfl

theorem permSet_card (e : Equiv.Perm V) (D : Finset V) :
    (permSet e D).card = D.card := by simp [permSet]

theorem preserving_inter (S : Finset V) (e : preserving S) (D : Finset V) :
    permSet e.val (D∩S) = permSet e.val D ∩ S := by
  ext v
  simp only [permSet_mem,Finset.mem_inter]
  have he := e.property (e.val.symm v)
  simp only [Equiv.apply_symm_apply] at he
  rw [he]

theorem swap_preserving (S : Finset V) (a b : V) (h : a∈S ↔ b∈S) :
    Equiv.swap a b ∈ preserving S := by
  intro v
  by_cases ha : v=a
  · subst v; simpa using h
  by_cases hb : v=b
  · subst v; simpa using h.symm
  · simp [Equiv.swap_apply_of_ne_of_ne ha hb]

theorem swap_finset (A : Finset V) (a b : V) (ha : a∈A) (hb : b∉A) :
    permSet (Equiv.swap a b) A = insert b (A.erase a) := by
  have hn : a≠b := fun h => hb (h ▸ ha)
  ext v
  rw [permSet_mem]
  by_cases hv : v=a
  · subst v; simp [hn,hb]
  by_cases hv' : v=b
  · subst v; simp [ha]
  · simp [Equiv.swap_apply_of_ne_of_ne hv hv',hv,hv']

theorem complement_card (A S : Finset V) : (A∩Sᶜ).card = A.card-(A∩S).card := by
  have he : A∩Sᶜ = A\S := by ext v; simp
  rw [he]
  have h := Finset.card_sdiff_add_card_inter A S
  omega

theorem exists_same_side (A B S : Finset V) (ha : A.card=B.card)
    (hs : (A∩S).card=(B∩S).card) (a : V) (hA : a∈A) (hB : a∉B) :
    ∃ b, b∈B ∧ b∉A ∧ (a∈S ↔ b∈S) := by
  let C := if a∈S then S else Sᶜ
  have hC : a∈C := by by_cases h : a∈S <;> simp [C,h]
  have hc : (A∩C).card=(B∩C).card := by
    by_cases h : a∈S
    · simpa [C,h] using hs
    · simp [C,h,complement_card,ha,hs]
  have hnot : ¬(B∩C ⊆ A∩C) := by
    intro hsub
    have heq := Finset.eq_of_subset_of_card_le hsub (by omega)
    have hh : a∈B∩C := heq ▸ Finset.mem_inter.mpr ⟨hA,hC⟩
    exact hB (Finset.mem_inter.mp hh).1
  obtain ⟨b,hb,hb'⟩ := Finset.not_subset.mp hnot
  have hbc := (Finset.mem_inter.mp hb).2
  refine ⟨b,(Finset.mem_inter.mp hb).1,fun h => hb' (Finset.mem_inter.mpr ⟨h,hbc⟩),?_⟩
  by_cases h : a∈S
  · simp [C,h] at hbc ⊢; exact hbc
  · simp [C,h] at hbc ⊢; exact hbc

theorem preserving_transitive (S A B : Finset V) (hcard : A.card=B.card)
    (hside : (A∩S).card=(B∩S).card) :
    ∃ e : preserving S, permSet e.val A = B := by
  classical
  induction h : (A\B).card using Nat.strong_induction_on generalizing A with
  | h n ih =>
    by_cases h0 : n=0
    · have hsub : A⊆B := by
        intro v hv
        by_contra hn
        have hh : v∈A\B := Finset.mem_sdiff.mpr ⟨hv,hn⟩
        have hc := Finset.card_pos.mpr ⟨v,hh⟩
        omega
      have heq := Finset.eq_of_subset_of_card_le hsub (by omega)
      refine ⟨1,?_⟩
      change permSet (Equiv.refl V) A = B
      simpa [permSet] using heq
    · obtain ⟨a,ha⟩ := Finset.card_pos.mp (show 0<(A\B).card by omega)
      obtain ⟨b,hb,hb',hs⟩ := exists_same_side A B S hcard hside a (Finset.mem_sdiff.mp ha).1 (Finset.mem_sdiff.mp ha).2
      let e : preserving S := ⟨Equiv.swap a b,swap_preserving S a b hs⟩
      let A' := permSet e.val A
      have hcard' : A'.card=B.card := (permSet_card _ _).trans hcard
      have hside' : (A'∩S).card=(B∩S).card := by
        rw [← preserving_inter S e A,permSet_card]
        exact hside
      have he : A'\B = (A\B).erase a := by
        dsimp [A',e]
        rw [swap_finset A a b (Finset.mem_sdiff.mp ha).1 hb']
        ext v
        simp only [Finset.mem_sdiff,Finset.mem_insert,Finset.mem_erase]
        by_cases hv : v=b <;> by_cases hv' : v=a <;> simp_all
      have hlt : (A'\B).card<n := by
        rw [he,Finset.card_erase_of_mem ha,h]
        omega
      obtain ⟨f,hf⟩ := ih _ hlt A' hcard' hside' rfl
      exact ⟨f*e,by rw [show (f*e).val=f.val*e.val from rfl,permSet_mul]; exact hf⟩


noncomputable instance preserveFintype (S : Finset V) : Fintype (preserving S) := by
  classical
  exact Fintype.ofFinite _

noncomputable def uniformLaw (X : Type*) [Fintype X] [Nonempty X] : Law X where
  mass := fun _ => (Fintype.card X:ℝ)⁻¹
  nonneg _ := by positivity
  total := by
    simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
    exact mul_inv_cancel₀ (by exact_mod_cast Fintype.card_ne_zero)

noncomputable def orbitMass (S A : Finset V) (D : Finset V) : ℝ :=
  pushMass (uniformLaw (preserving S)).mass (fun e => permSet e.val A) D

theorem orbitMass_total (S A : Finset V) : ∑ D,orbitMass S A D = 1 := by
  rw [show (∑ D,orbitMass S A D) = ∑ D,pushMass (uniformLaw (preserving S)).mass
    (fun e => permSet e.val A) D from rfl,push_total]
  exact (uniformLaw (preserving S)).total

theorem orbitMass_invariance (S A D : Finset V) (f : preserving S) :
    orbitMass S A D = orbitMass S A (permSet f.val D) := by
  classical
  unfold orbitMass pushMass
  apply Fintype.sum_equiv (Equiv.mulLeft f)
  intro e
  by_cases h : permSet e.val A = D
  · simp [h,permSet_mul,uniformLaw]
  · simp [h,permSet_mul]

theorem orbitMass_off (S A D : Finset V)
    (h : ¬(D.card=A.card ∧ (D∩S).card=(A∩S).card)) : orbitMass S A D = 0 := by
  classical
  unfold orbitMass pushMass
  apply Finset.sum_eq_zero
  intro e _
  have hn : permSet e.val A ≠ D := by
    intro he
    apply h
    rw [← he,← preserving_inter S e A,permSet_card,permSet_card]
    exact ⟨rfl,rfl⟩
  simp [hn]

theorem orbitMass_eq_condition (S A : Finset V) (m a : ℕ)
    (hm : A.card=m) (ha : (A∩S).card=a) :
    orbitMass S A = conditionMass m (fun D => (D∩S).card=a) := by
  classical
  let Q : Finset (Finset V) := Finset.univ.filter (fun D => D.card=m ∧ (D∩S).card=a)
  have hA : A∈Q := by simp [Q,hm,ha]
  have hu : 0 < U m A := by
    have hbound : m ≤ Fintype.card V := by rw [← hm]; exact Finset.card_le_univ _
    simp [U,hm]
    exact_mod_cast Nat.choose_pos hbound
  have hev : 0 < event m (fun D : Finset V => (D∩S).card=a) := by
    unfold event
    apply lt_of_lt_of_le hu
    have hh := Finset.single_le_sum (f := fun D : Finset V => if (D∩S).card=a then U m D else 0)
      (fun D _ => by by_cases hD : (D∩S).card=a <;> simp [hD,U_nonneg]) (Finset.mem_univ A)
    calc
      U m A ≤ ∑ D : Finset V, if (D∩S).card=a then U m D else 0 := by simpa [ha] using hh
      _ = _ := by
        apply Finset.sum_congr rfl
        intro D _
        by_cases hD : (D∩S).card=a <;> simp [hD]
  have hconst (D : Finset V) (hD : D∈Q) : orbitMass S A D = orbitMass S A A := by
    have hh : D.card=m ∧ (D∩S).card=a := by simpa [Q] using hD
    obtain ⟨e,he⟩ := preserving_transitive S A D (hm.trans hh.1.symm) (ha.trans hh.2.symm)
    rw [← he,← orbitMass_invariance S A A e]
  have hoff (D : Finset V) (hD : D∉Q) : orbitMass S A D = 0 := by
    apply orbitMass_off
    simpa [Q,hm,ha] using hD
  have hcconst (D : Finset V) (hD : D∈Q) :
      conditionMass m (fun D => (D∩S).card=a) D =
        conditionMass m (fun D => (D∩S).card=a) A := by
    have hh : D.card=m ∧ (D∩S).card=a := by simpa [Q] using hD
    simp [conditionMass,U,hm,ha,hh.1,hh.2]
  have hcoff (D : Finset V) (hD : D∉Q) :
      conditionMass m (fun D => (D∩S).card=a) D = 0 := by
    by_cases h : (D∩S).card=a
    · have hm' : D.card≠m := fun he => hD (by simp [Q,he,h])
      simp [conditionMass,h,U_off m D hm']
    · simp [conditionMass,h]
  have hsum1 : (∑ D,orbitMass S A D) = ∑ D∈Q,orbitMass S A A := by
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro D _
    by_cases hD : D∈Q
    · have hh : D.card=m ∧ (D∩S).card=a := by simpa [Q] using hD
      simp [hh,hconst D hD]
    · have hh : ¬(D.card=m ∧ (D∩S).card=a) := by simpa [Q] using hD
      simp [hh,hoff D hD]
  have hsum2 : (∑ D,conditionMass m (fun D => (D∩S).card=a) D) =
      ∑ D∈Q,conditionMass m (fun D => (D∩S).card=a) A := by
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro D _
    by_cases hD : D∈Q
    · have hh : D.card=m ∧ (D∩S).card=a := by simpa [Q] using hD
      simp [hh,hcconst D hD]
    · have hh : ¬(D.card=m ∧ (D∩S).card=a) := by simpa [Q] using hD
      simp [hh,hcoff D hD]
  have h1 := orbitMass_total S A
  rw [hsum1,Finset.sum_const,nsmul_eq_mul] at h1
  have h2 := condition_total m (fun D : Finset V => (D∩S).card=a) hev
  rw [hsum2,Finset.sum_const,nsmul_eq_mul] at h2
  have hcard : (Q.card:ℝ) ≠ 0 := by exact_mod_cast (Finset.card_pos.mpr ⟨A,hA⟩).ne'
  have hEq := mul_left_cancel₀ hcard (h1.trans h2.symm)
  funext D
  by_cases hD : D∈Q
  · rw [hconst D hD,hcconst D hD,hEq]
  · rw [hoff D hD,hcoff D hD]


def mapRectangle {S : Finset V} {d : ℕ} (R : Rectangle S d) (e : preserving S) : Rectangle S d where
  D := permSet e.val R.D
  i := e.val R.i
  B := permSet e.val R.B
  cardD := (permSet_card _ _).trans R.cardD
  memS := (e.property R.i).mp R.memS
  notD := by simp [permSet_mem,R.notD]
  Bnonempty := by
    obtain ⟨v,hv⟩ := R.Bnonempty
    exact ⟨e.val v,by simp [permSet_mem,hv]⟩
  Bsubset := by
    intro v hv
    have h := R.Bsubset ((permSet_mem _ _ _).mp hv)
    have hn : e.val.symm v ∉ S := Finset.mem_compl.mp h
    exact Finset.mem_compl.mpr (fun hv => hn ((e.property (e.val.symm v)).mpr (by simpa using hv)))
  Bdisjoint := by
    rw [Finset.disjoint_left]
    intro v hv hb
    exact Finset.disjoint_left.mp R.Bdisjoint ((permSet_mem _ _ _).mp hv) ((permSet_mem _ _ _).mp hb)

theorem mapRectangleX {S : Finset V} {d : ℕ} (R : Rectangle S d) (e : preserving S) :
    (mapRectangle R e).X = permSet e.val R.X := by
  simp [mapRectangle,Rectangle.X,permSet,Finset.map_insert]

theorem mapRectangleY {S : Finset V} {d : ℕ} (R : Rectangle S d) (e : preserving S) :
    (mapRectangle R e).Y = permSet e.val R.Y := by
  simp [mapRectangle,Rectangle.Y,permSet,Finset.map_union]

theorem mapRectangleZ {S : Finset V} {d : ℕ} (R : Rectangle S d) (e : preserving S) :
    (mapRectangle R e).Z = permSet e.val R.Z := by
  simp [mapRectangle,Rectangle.Z,permSet,Finset.map_union,Finset.map_insert]

theorem small_rectangle_exists (S : Finset V) (d r : ℕ) (hk : S.Nonempty)
    (hr : 0<r) (hbound : d+r ≤ Sᶜ.card) :
    ∃ R : Rectangle S d, R.D ⊆ Sᶜ ∧ R.B.card=r := by
  obtain ⟨D,hD,hDc⟩ := Finset.exists_subset_card_eq (show d ≤ Sᶜ.card by omega)
  have hBsize : r ≤ (Sᶜ\D).card := by
    rw [Finset.card_sdiff_of_subset hD,hDc]; omega
  obtain ⟨B,hB,hBc⟩ := Finset.exists_subset_card_eq hBsize
  obtain ⟨i,hi⟩ := hk
  have hBsub : B⊆Sᶜ := hB.trans Finset.sdiff_subset
  have hnotD : i∉D := fun h => (Finset.mem_compl.mp (hD h)) hi
  have hdj : Disjoint D B := by
    rw [Finset.disjoint_left]
    intro v hv hb
    exact (Finset.mem_sdiff.mp (hB hb)).2 hv
  exact ⟨⟨D,i,B,hDc,hi,hnotD,Finset.card_pos.mp (by omega),hBsub,hdj⟩,hD,hBc⟩

theorem small_corner_counts {S : Finset V} {d : ℕ} (R : Rectangle S d)
    (hD : R.D ⊆ Sᶜ) :
    (R.D∩S).card=0 ∧ (R.X∩S).card=1 ∧ (R.Y∩S).card=0 ∧ (R.Z∩S).card=1 := by
  have h1 : R.D∩S=∅ := by
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro v hv
    exact (Finset.mem_compl.mp (hD (Finset.mem_inter.mp hv).1)) (Finset.mem_inter.mp hv).2
  have h2 : R.X∩S={R.i} := by
    ext v; simp [Rectangle.X,Finset.mem_inter]
    constructor
    · rintro ⟨rfl | h,hs⟩
      · rfl
      · exact False.elim ((Finset.mem_compl.mp (hD h)) hs)
    · rintro rfl; simp [R.memS]
  obtain ⟨_,hy,hz,_⟩ := R.restrictions
  simp [h1,h2,hy,hz]

theorem source_small_coupling (S : Finset V) (d r : ℕ) (hk : S.Nonempty)
    (hr : 0<r) (hbound : d+r ≤ Sᶜ.card) :
    ∃ (rect : preserving S → Rectangle S d),
      (pushMass (uniformLaw (preserving S)).mass (fun e => (rect e).D) =
        conditionMass d (fun D => (D∩S).card=0)) ∧
      (pushMass (uniformLaw (preserving S)).mass (fun e => (rect e).X) =
        conditionMass (d+1) (fun D => (D∩S).card=1)) ∧
      (pushMass (uniformLaw (preserving S)).mass (fun e => (rect e).Y) =
        conditionMass (d+r) (fun D => (D∩S).card=0)) ∧
      (pushMass (uniformLaw (preserving S)).mass (fun e => (rect e).Z) =
        conditionMass (d+1+r) (fun D => (D∩S).card=1)) := by
  obtain ⟨R,hD,hB⟩ := small_rectangle_exists S d r hk hr hbound
  obtain ⟨h0,h1,h2,h3⟩ := small_corner_counts R hD
  obtain ⟨hx,hy,hz⟩ := R.cards
  refine ⟨mapRectangle R,?_,?_,?_,?_⟩
  · exact orbitMass_eq_condition S R.D d 0 R.cardD h0
  · simp_rw [mapRectangleX]
    exact orbitMass_eq_condition S R.X (d+1) 1 hx h1
  · simp_rw [mapRectangleY]
    exact orbitMass_eq_condition S R.Y (d+r) 0 (hy.trans (by rw [hB])) h2
  · simp_rw [mapRectangleZ]
    exact orbitMass_eq_condition S R.Z (d+1+r) 1 (by rw [hz,hB]; omega) h3


theorem source_small_hard_lower (S : Finset V) (H : Finset ℕ) (d r : ℕ) (eta : ℝ)
    (hn : 4 ≤ Fintype.card V) (hk : S.Nonempty)
    (he : eta = ((d+1:ℕ):ℝ)/Fintype.card V)
    (heta : eta ≤ 1/32) (hw : 0 ≤ wz H eta)
    (hz : d+1 ∉ H) (hr : 1 ≤ r) (hd : d ∈ H) (hZ : d+1+r ∈ H)
    (hY : r ≠ 1 → d+r ∈ H)
    (hbound : ∀ m ∈ insert (d+1) H,m ≤ Fintype.card V)
    (hfit : d+r ≤ Sᶜ.card)
    (hmu : (S.card:ℝ)*(d+1:ℕ)/Fintype.card V ≤ 1/4)
    (hr1 : 1/8 ≤ (S.card:ℝ)*r/Fintype.card V)
    (hr2 : (S.card:ℝ)*r/Fintype.card V ≤ 1/4)
    (a b : Finset V → Bool) :
    wz H eta*eta ≤ ∑ D,hardMass H (d+1) eta D * err d S a b D := by
  have hpos : 0 < eta := by rw [he]; positivity
  have hcard : d+1+r ≤ Fintype.card V := hbound _ (Finset.mem_insert_of_mem hZ)
  obtain ⟨rect,hD,hX,hY',hZ'⟩ := source_small_coupling S d r hk (by omega) hfit
  obtain ⟨hdD,hdX,hdY,hdZ⟩ := small_condition_bounds d r S hn (Finset.card_pos.mpr hk) hcard hmu hr1 hr2
  rw [← he] at hdX
  let law := hardLaw H (d+1) eta hz hbound hpos.le hw
  apply source_domination (uniformLaw (preserving S)) rect law _ (mul_nonneg hw hpos.le) _ a b
  intro D
  change (wz H eta*eta)*cornerMass (uniformLaw (preserving S)) rect D ≤ hardMass H (d+1) eta D
  rw [cornerMass,hD,hX,hY',hZ']
  exact small_domination H d r eta hpos heta hw hz hr hd hZ hY _ _ _ _
    (conditionLaw d _ (by
      have hh := source_zero_event d (by omega) S
      have hle : (S.card:ℝ)*d/Fintype.card V ≤ (S.card:ℝ)*(d+1:ℕ)/Fintype.card V := by
        apply div_le_div_of_nonneg_right _ (by positivity)
        push_cast; nlinarith [show 0 ≤ (S.card:ℝ) by positivity]
      linarith)).nonneg
    (conditionLaw (d+1) _ (by rw [he] at hpos; exact hpos.trans_le (small_X_probability _ (by omega) S hn (Finset.card_pos.mpr hk) hmu))).nonneg
    (conditionLaw (d+r) _ (by
      have hh := source_zero_event (d+r) (by omega) S
      have hle : (S.card:ℝ)*(d+r:ℕ)/Fintype.card V ≤ 1/2 := by
        push_cast; rw [mul_add,add_div]
        have hle' : (S.card:ℝ)*d/Fintype.card V ≤ (S.card:ℝ)*(d+1:ℕ)/Fintype.card V := by
          apply div_le_div_of_nonneg_right _ (by positivity)
          push_cast; nlinarith [show 0 ≤ (S.card:ℝ) by positivity]
        linarith
      linarith)).nonneg
    (conditionLaw (d+1+r) _ (by
      have ha : 1/8 ≤ (S.card:ℝ)*(d+1+r:ℕ)/Fintype.card V := by
        push_cast; rw [mul_add,add_div]
        have hh : 0 ≤ (S.card:ℝ)*(d+1)/Fintype.card V := by positivity
        linarith
      have hb : (S.card:ℝ)*(d+1+r:ℕ)/Fintype.card V ≤ 1/2 := by
        push_cast at hmu ⊢; rw [mul_add,add_div]; linarith
      linarith [small_Z_probability _ hcard S hn ha hb])).nonneg
    hdD hdX hdY hdZ (small_condition_disjoint (d+1) (d+r) S) D

end Amer
#print axioms Amer.permSet_mem
#print axioms Amer.permSet_mul
#print axioms Amer.permSet_card
#print axioms Amer.preserving_inter
#print axioms Amer.swap_preserving
#print axioms Amer.swap_finset
#print axioms Amer.complement_card
#print axioms Amer.exists_same_side
#print axioms Amer.preserving_transitive
#print axioms Amer.orbitMass_total
#print axioms Amer.orbitMass_invariance
#print axioms Amer.orbitMass_off
#print axioms Amer.orbitMass_eq_condition
#print axioms Amer.mapRectangleX
#print axioms Amer.mapRectangleY
#print axioms Amer.mapRectangleZ
#print axioms Amer.small_rectangle_exists
#print axioms Amer.small_corner_counts
#print axioms Amer.source_small_coupling
#print axioms Amer.source_small_hard_lower
