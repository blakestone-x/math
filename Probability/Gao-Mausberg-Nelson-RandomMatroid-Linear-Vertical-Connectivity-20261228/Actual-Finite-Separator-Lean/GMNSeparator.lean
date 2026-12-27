import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic

open scoped BigOperators
open Set Finset
namespace GMNSeparator

variable {F V E : Type*} [Field F] [AddCommGroup V] [Module F V]
variable [FiniteDimensional F V] [Fintype E] [DecidableEq E]
variable (v : E→V)

noncomputable def colSpan (S : Finset E) : Submodule F V :=
  Submodule.span F (v '' (↑S : Set E))

noncomputable def rank (S : Finset E) : ℕ := Module.finrank F (colSpan (F:=F) v S)

noncomputable def support (y : Module.Dual F V) : Finset E := by
  classical
  exact Finset.univ.filter (fun i=>y (v i)≠0)

def MinSupport (d : ℕ) : Prop :=
  ∀ y : Module.Dual F V,y≠0 → d≤(support v y).card

omit [FiniteDimensional F V] [DecidableEq E] in
theorem mem_support (y : Module.Dual F V) (i : E) :
    i∈support v y ↔ y (v i)≠0 := by
  classical
  simp [support]

omit [FiniteDimensional F V] [Fintype E] [DecidableEq E] in
theorem col_mem_span {S : Finset E} {i : E} (hi : i∈S) :
    v i∈colSpan (F:=F) v S := Submodule.subset_span ⟨i,hi,rfl⟩

omit [FiniteDimensional F V] [Fintype E] [DecidableEq E] in
theorem colSpan_mono {S T : Finset E} (h : S⊆T) :
    colSpan (F:=F) v S≤colSpan v T :=
  Submodule.span_mono (Set.image_mono h)

omit [Fintype E] [DecidableEq E] in
theorem rank_mono {S T : Finset E} (h : S⊆T) :
    rank (F:=F) v S≤rank (F:=F) v T := Submodule.finrank_mono (colSpan_mono v h)

omit [FiniteDimensional F V] [Fintype E] [DecidableEq E] in
theorem rank_le_card (S : Finset E) : rank (F:=F) v S≤S.card := by
  classical
  have he : (v '' (↑S : Set E)) = (↑(S.image v) : Set V) := by simp
  unfold rank colSpan
  rw [he]
  exact (finrank_span_finset_le_card (R:=F) (S.image v)).trans Finset.card_image_le

omit [Fintype E] [DecidableEq E] in
theorem rank_le_dim (S : Finset E) : rank (F:=F) v S≤Module.finrank F V :=
  Submodule.finrank_le _

omit [FiniteDimensional F V] [Fintype E] [DecidableEq E] in
theorem annihilator_zero (S : Finset E) (y : Module.Dual F V)
    (hy : y∈(colSpan (F:=F) v S).dualAnnihilator) :
    ∀ i∈S,y (v i)=0 := by
  intro i hi
  exact ((Submodule.mem_dualAnnihilator _).mp hy) _ (col_mem_span v hi)

omit [FiniteDimensional F V] [Fintype E] [DecidableEq E] in
theorem annihilator_of_zero (S : Finset E) (y : Module.Dual F V)
    (hy : ∀ i∈S,y (v i)=0) :
    y∈(colSpan (F:=F) v S).dualAnnihilator := by
  apply (Submodule.mem_dualAnnihilator _).mpr
  intro w hw
  have hle : colSpan (F:=F) v S≤LinearMap.ker y := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i,hi,rfl⟩
    exact LinearMap.mem_ker.mpr (hy i hi)
  exact LinearMap.mem_ker.mp (hle hw)

omit [FiniteDimensional F V] [DecidableEq E] in
theorem support_nonempty (hfull : colSpan (F:=F) v Finset.univ=⊤)
    (y : Module.Dual F V) (hy : y≠0) :
    (support v y).Nonempty := by
  classical
  by_contra hn
  have he : support v y=∅ := Finset.not_nonempty_iff_eq_empty.mp hn
  have hz : ∀ i∈(Finset.univ : Finset E),y (v i)=0 := by
    intro i _
    by_contra h
    have hh := (mem_support v y i).mpr h
    simp [he] at hh
  have ha := annihilator_of_zero v Finset.univ y hz
  rw [hfull,Submodule.dualAnnihilator_top,Submodule.mem_bot] at ha
  exact hy ha


omit [FiniteDimensional F V] in
theorem support_subset_compl (S : Finset E) (y : Module.Dual F V)
    (hy : y∈(colSpan (F:=F) v S).dualAnnihilator) :
    support v y⊆Finset.univ \ S := by
  intro i hi
  refine Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,?_⟩
  intro his
  exact (mem_support v y i).mp hi (annihilator_zero v S y hy i his)

omit [FiniteDimensional F V] in
theorem support_min_compl (S : Finset E) (d : ℕ) (hd : MinSupport (F:=F) v d)
    (y : Module.Dual F V) (hne : y≠0)
    (hy : y∈(colSpan (F:=F) v S).dualAnnihilator) :
    d≤(Finset.univ \ S).card :=
  (hd y hne).trans (Finset.card_le_card (support_subset_compl v S y hy))

def evalAt (W : Submodule F (Module.Dual F V)) (x : V) : W→ₗ[F]F where
  toFun f := f.val x
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

set_option maxHeartbeats 1000000 in
theorem min_support_hyperplane (hfull : colSpan (F:=F) v Finset.univ=⊤)
    (d : ℕ) (hd : MinSupport (F:=F) v d)
    (y : Module.Dual F V) (hy : y≠0) (hmin : (support v y).card=d) :
    rank (F:=F) v (Finset.univ \ support v y)+1=Module.finrank F V := by
  classical
  let X := Finset.univ \ support v y
  let W := (colSpan (F:=F) v X).dualAnnihilator
  have hyW : y∈W := by
    apply annihilator_of_zero v X y
    intro i hi
    have hn := (Finset.mem_sdiff.mp hi).2
    exact Classical.not_not.mp (fun h=>hn ((mem_support v y i).mpr h))
  have hWpos : 0<Module.finrank F W :=
    Module.finrank_pos_iff_exists_ne_zero.mpr ⟨⟨y,hyW⟩,fun he=>hy (congrArg Subtype.val he)⟩
  have hsum := Subspace.finrank_add_finrank_dualAnnihilator_eq (colSpan (F:=F) v X)
  change rank (F:=F) v X + Module.finrank F W = Module.finrank F V at hsum
  by_contra! hfail
  change rank (F:=F) v X+1≠Module.finrank F V at hfail
  have hWtwo : 2≤Module.finrank F W := by omega
  obtain ⟨i,hi⟩ := support_nonempty v hfull y hy
  let e : W→ₗ[F]F := evalAt W (v i)
  have hr : Module.finrank F e.range≤1 := by
    simpa using (Submodule.finrank_le e.range)
  have hker := LinearMap.finrank_range_add_finrank_ker (K:=F) (V:=W) (V₂:=F) e
  have hkpos : 0<Module.finrank F e.ker := by omega
  have hkne : e.ker≠⊥ := by
    intro he
    rw [he,finrank_bot] at hkpos
    omega
  obtain ⟨z,hzk,hzne⟩ := (Submodule.ne_bot_iff e.ker).mp hkne
  let ψ : Module.Dual F V := z.val
  have hψ : ψ≠0 := fun he=>hzne (Subtype.ext he)
  have hψW : ψ∈W := z.property
  have hψi : ψ (v i)=0 := LinearMap.mem_ker.mp hzk
  have hsub : support v ψ⊆(support v y).erase i := by
    intro j hj
    have hj' := (mem_support v ψ j).mp hj
    have hji : j≠i := fun he=>hj' (he.symm ▸ hψi)
    have hjs : j∈support v y := by
      by_contra hn
      have hjX : j∈X := Finset.mem_sdiff.mpr ⟨mem_univ _,hn⟩
      exact hj' (annihilator_zero v X ψ hψW j hjX)
    exact Finset.mem_erase.mpr ⟨hji,hjs⟩
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_erase_of_mem hi,hmin] at hcard
  have hmin' := hd ψ hψ
  have hpositive : 0<d := by rw [← hmin]; exact Finset.card_pos.mpr ⟨i,hi⟩
  omega


section FiniteField
variable [Fintype F]

theorem projective_eval_count (a b : F) : (by
    classical
    exact ((if a≠0 then (1:ℕ) else 0) +
      (∑ c:F, if b+c*a≠0 then (1:ℕ) else 0) =
    if a≠0∨b≠0 then Fintype.card F else 0)) := by
  classical
  by_cases ha:a=0
  · subst a
    by_cases hb:b=0 <;> simp [hb]
  · have he : ∀ c:F, b+c*a≠0 ↔ c≠ -b/a := by
      intro c
      apply not_congr
      constructor
      · intro h
        apply (eq_div_iff ha).mpr
        linear_combination h
      · intro h
        have hh := (eq_div_iff ha).mp h
        linear_combination hh
    simp only [if_pos ha,if_pos (Or.inl ha : a≠0∨b≠0)]
    simp_rw [he]
    have hh : (∑ c:F, if c≠ -b/a then (1:ℕ) else 0) =
        (Finset.univ.erase (-b/a)).card := by
      rw [← Finset.card_filter]
      congr 1
      ext c
      simp
    rw [hh,Finset.card_erase_of_mem (mem_univ _),card_univ]
    have hp : 0<Fintype.card F := Fintype.card_pos
    omega

noncomputable def jointSupport (y z : Module.Dual F V) : Finset E := by
  classical
  exact Finset.univ.filter (fun i=>y (v i)≠0∨z (v i)≠0)

omit [FiniteDimensional F V] [DecidableEq E] in
theorem support_line_sum (y z : Module.Dual F V) :
    (support v y).card + (∑ c:F,(support v (z+c•y)).card) =
      Fintype.card F*(jointSupport v y z).card := by
  classical
  unfold support jointSupport
  simp_rw [Finset.card_filter,LinearMap.add_apply,LinearMap.smul_apply,smul_eq_mul]
  rw [Finset.sum_comm,← Finset.sum_add_distrib]
  simp_rw [projective_eval_count]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  split_ifs <;> simp

omit [FiniteDimensional F V] in
theorem two_support_bound (S : Finset E) (d : ℕ) (hd : MinSupport (F:=F) v d)
    (y z : Module.Dual F V) (hy : y≠0) (hz : ∀ c:F,z+c•y≠0)
    (hyS : y∈(colSpan (F:=F) v S).dualAnnihilator)
    (hzS : z∈(colSpan (F:=F) v S).dualAnnihilator) :
    (Fintype.card F+1)*d≤Fintype.card F*(Finset.univ \ S).card := by
  classical
  have hlow : (Fintype.card F+1)*d ≤
    (support v y).card + (∑ c:F,(support v (z+c•y)).card) := by
    have h1 := hd y hy
    have h2 : (∑ c:F,d)≤∑ c:F,(support v (z+c•y)).card :=
      Finset.sum_le_sum (fun c _=>hd _ (hz c))
    have h2' : Fintype.card F*d≤∑ c:F,(support v (z+c•y)).card := by
      simpa using h2
    calc
      (Fintype.card F+1)*d=d+Fintype.card F*d := by ring
      _≤_ := Nat.add_le_add h1 h2'
  have hsub : jointSupport v y z⊆Finset.univ \ S := by
    intro i hi
    have he := (mem_filter.mp hi).2
    refine mem_sdiff.mpr ⟨mem_univ _,?_⟩
    intro his
    exact he.elim (fun hn=>hn (annihilator_zero v S y hyS i his))
      (fun hn=>hn (annihilator_zero v S z hzS i his))
  rw [support_line_sum v y z] at hlow
  exact hlow.trans (Nat.mul_le_mul_left _ (card_le_card hsub))


set_option maxHeartbeats 1000000 in
omit [Fintype E] [DecidableEq E] [Fintype F] in
theorem two_forms_of_codim (S : Finset E)
    (hc : rank (F:=F) v S+2≤Module.finrank F V) :
    ∃ y z : Module.Dual F V,
      y∈(colSpan (F:=F) v S).dualAnnihilator ∧
      z∈(colSpan (F:=F) v S).dualAnnihilator ∧ y≠0 ∧ ∀ c:F,z+c•y≠0 := by
  classical
  let W := (colSpan (F:=F) v S).dualAnnihilator
  have hsum := Subspace.finrank_add_finrank_dualAnnihilator_eq (colSpan (F:=F) v S)
  change rank (F:=F) v S + Module.finrank F W = Module.finrank F V at hsum
  have hWtwo : 2≤Module.finrank F W := by omega
  have hWne : W≠⊥ := by
    intro he
    rw [he,finrank_bot] at hWtwo
    omega
  obtain ⟨y,hyW,hy⟩ := (Submodule.ne_bot_iff W).mp hWne
  have hxy : ∃ x:V,y x≠0 := by
    by_contra! hn
    apply hy
    ext x
    exact hn x
  obtain ⟨x,hx⟩ := hxy
  let e : W→ₗ[F]F := evalAt W x
  have hr : Module.finrank F e.range≤1 := by
    simpa using (Submodule.finrank_le e.range)
  have hker := LinearMap.finrank_range_add_finrank_ker (K:=F) (V:=W) (V₂:=F) e
  have hkpos : 0<Module.finrank F e.ker := by omega
  have hkne : e.ker≠⊥ := by
    intro he
    rw [he,finrank_bot] at hkpos
    omega
  obtain ⟨z,hzk,hzne⟩ := (Submodule.ne_bot_iff e.ker).mp hkne
  let ψ : Module.Dual F V := z.val
  have hψ : ψ≠0 := fun he=>hzne (Subtype.ext he)
  have hψW : ψ∈W := z.property
  have hψx : ψ x=0 := LinearMap.mem_ker.mp hzk
  refine ⟨y,ψ,hyW,hψW,hy,?_⟩
  intro c hzero
  have hh : ψ x+c*y x=0 := by
    have hh' := congrArg (fun f : Module.Dual F V=>f x) hzero
    simpa [LinearMap.add_apply,LinearMap.smul_apply,smul_eq_mul] using hh'
  rw [hψx,zero_add] at hh
  have hc0 := (mul_eq_zero.mp hh).resolve_right hx
  subst c
  exact hψ (by simpa using hzero)

theorem codim_two_support_bound (S : Finset E) (d : ℕ) (hd : MinSupport (F:=F) v d)
    (hc : rank (F:=F) v S+2≤Module.finrank F V) :
    (Fintype.card F+1)*d≤Fintype.card F*(Finset.univ \ S).card := by
  obtain ⟨y,z,hy,hz,hyne,hzne⟩ := two_forms_of_codim v S hc
  exact two_support_bound v S d hd y z hyne hzne hy hz

omit [Fintype F] in
theorem proper_side_support_bound (S : Finset E) (d : ℕ) (hd : MinSupport (F:=F) v d)
    (hc : rank (F:=F) v S<Module.finrank F V) :
    d≤(Finset.univ \ S).card := by
  let W := (colSpan (F:=F) v S).dualAnnihilator
  have hsum := Subspace.finrank_add_finrank_dualAnnihilator_eq (colSpan (F:=F) v S)
  change rank (F:=F) v S + Module.finrank F W = Module.finrank F V at hsum
  have hne : W≠⊥ := by
    intro he
    rw [he,finrank_bot] at hsum
    omega
  obtain ⟨y,hy,hyn⟩ := (Submodule.ne_bot_iff W).mp hne
  exact support_min_compl v S d hd y hyn hy


noncomputable def outside (S : Finset E) : Finset E := by
  classical
  exact Finset.univ.filter (fun i=>v i∉colSpan (F:=F) v S)

omit [Fintype F] in
omit [FiniteDimensional F V] in
theorem outside_subset_compl (S : Finset E) :
    outside (F:=F) v S⊆Finset.univ \ S := by
  classical
  intro i hi
  refine mem_sdiff.mpr ⟨mem_univ _,?_⟩
  intro his
  exact (mem_filter.mp hi).2 (col_mem_span v his)

omit [Fintype F] in
omit [FiniteDimensional F V] [DecidableEq E] in
theorem support_subset_outside (S : Finset E) (y : Module.Dual F V)
    (hy : y∈(colSpan (F:=F) v S).dualAnnihilator) :
    support v y⊆outside (F:=F) v S := by
  classical
  intro i hi
  refine mem_filter.mpr ⟨mem_univ _,?_⟩
  intro hh
  exact (mem_support v y i).mp hi ((Submodule.mem_dualAnnihilator _).mp hy _ hh)

omit [Fintype F] [DecidableEq E] in
theorem proper_side_outside_bound (S : Finset E) (d : ℕ)
    (hd : MinSupport (F:=F) v d)
    (hc : rank (F:=F) v S<Module.finrank F V) :
    d≤(outside (F:=F) v S).card := by
  let W := (colSpan (F:=F) v S).dualAnnihilator
  have hsum := Subspace.finrank_add_finrank_dualAnnihilator_eq (colSpan (F:=F) v S)
  change rank (F:=F) v S + Module.finrank F W = Module.finrank F V at hsum
  have hne : W≠⊥ := by
    intro he
    rw [he,finrank_bot] at hsum
    omega
  obtain ⟨y,hy,hyn⟩ := (Submodule.ne_bot_iff W).mp hne
  exact (hd y hyn).trans (card_le_card (support_subset_outside v S y hy))

def VerticalSep (j : ℕ) (X : Finset E) : Prop :=
  0<j ∧ j≤rank (F:=F) v X ∧ j≤rank (F:=F) v (Finset.univ \ X) ∧
    rank (F:=F) v X + rank (F:=F) v (Finset.univ \ X)+1≤Module.finrank F V+j

theorem compl_compl_finset (X : Finset E) : Finset.univ \ (Finset.univ \ X)=X := by
  ext i
  simp

omit [FiniteDimensional F V] [Fintype F] in
theorem verticalSep_symm (j : ℕ) (X : Finset E) (h : VerticalSep (F:=F) v j X) :
    VerticalSep (F:=F) v j (Finset.univ \ X) := by
  unfold VerticalSep at h ⊢
  rw [compl_compl_finset]
  omega

omit [FiniteDimensional F V] [Fintype F] in
theorem verticalSep_ranks_proper (j : ℕ) (X : Finset E)
    (h : VerticalSep (F:=F) v j X) :
    rank (F:=F) v X<Module.finrank F V ∧
    rank (F:=F) v (Finset.univ \ X)<Module.finrank F V := by
  unfold VerticalSep at h
  omega

omit [Fintype F] in
omit [DecidableEq E] in
theorem support_rank_pos (y : Module.Dual F V)
    (hs : (support v y).Nonempty) : 0<rank (F:=F) v (support v y) := by
  obtain ⟨i,hi⟩ := hs
  by_contra! hn
  have hz : rank (F:=F) v (support v y)=0 := by omega
  unfold rank at hz
  have hzero := Submodule.finrank_eq_zero.mp hz
  have hm := col_mem_span (F:=F) v hi
  rw [hzero,Submodule.mem_bot] at hm
  exact (mem_support v y i).mp hi (by rw [hm,map_zero])

omit [Fintype F] in
theorem min_support_separator (hfull : colSpan (F:=F) v Finset.univ=⊤)
    (d : ℕ) (hd : MinSupport (F:=F) v d) (hsmall : d<Module.finrank F V)
    (y : Module.Dual F V) (hy : y≠0) (hmin : (support v y).card=d) :
    ∃ j, j≤d ∧ VerticalSep (F:=F) v j (support v y) := by
  have hX := min_support_hyperplane v hfull d hd y hy hmin
  have hY := rank_le_card (F:=F) v (support v y)
  rw [hmin] at hY
  have hpos := support_rank_pos (F:=F) v y (support_nonempty v hfull y hy)
  refine ⟨rank (F:=F) v (support v y),hY,?_⟩
  unfold VerticalSep
  omega

def DeficitFree (R L : ℕ) : Prop :=
  ∀ S:Finset E, rank (F:=F) v S≤R → S.card<rank (F:=F) v S+L

def NearHyperplaneIndependent (U : ℕ) : Prop :=
  ∀ S:Finset E, rank (F:=F) v S+1=Module.finrank F V →
    (outside (F:=F) v S).card≤U →
    rank (F:=F) v (outside (F:=F) v S)=(outside (F:=F) v S).card

theorem no_small_separator_low_codim (d c L U R j : ℕ) (X : Finset E)
    (hmin : MinSupport (F:=F) v d) (hj : j<d)
    (hsep : VerticalSep (F:=F) v j X)
    (hnear : Module.finrank F V≤rank (F:=F) v X+c)
    (hdef : DeficitFree (F:=F) v R L)
    (hhyper : NearHyperplaneIndependent (F:=F) v U)
    (hR : d+c≤R) (hU : d+L≤U)
    (hmargin : Fintype.card F*(d+c+L)≤(Fintype.card F+1)*d) : False := by
  let Y := Finset.univ \ X
  have hproper := (verticalSep_ranks_proper v j X hsep).1
  have hsum : rank (F:=F) v X+rank (F:=F) v Y+1≤Module.finrank F V+j := hsep.2.2.2
  have hrY : rank (F:=F) v Y≤d+c := by omega
  have hrYR : rank (F:=F) v Y≤R := hrY.trans hR
  have hhdef := hdef Y hrYR
  by_cases ha : rank (F:=F) v X+1=Module.finrank F V
  · have hrY' : rank (F:=F) v Y<d := by omega
    have hout := proper_side_outside_bound v X d hmin hproper
    have houtY := outside_subset_compl (F:=F) v X
    by_cases hsmall : (outside (F:=F) v X).card≤U
    · have hI := hhyper X ha hsmall
      have hmono := rank_mono (F:=F) v houtY
      change rank (F:=F) v (outside (F:=F) v X) ≤ rank (F:=F) v Y at hmono
      omega
    · have hcard := Finset.card_le_card houtY
      change (outside (F:=F) v X).card≤Y.card at hcard
      omega
  · have hcodim : rank (F:=F) v X+2≤Module.finrank F V := by omega
    have htwo := codim_two_support_bound v X d hmin hcodim
    have hq : 0<Fintype.card F := Fintype.card_pos
    have hYbig : d+c+L≤Y.card := by
      apply Nat.le_of_mul_le_mul_left (hmargin.trans htwo)
      exact hq
    omega

/-- Actual deterministic separator exclusion on a realized matrix, with the three
explicit finite events supplied by the manuscript's probabilistic estimates. -/
theorem exact_separator_order (d c L U R : ℕ)
    (hfull : colSpan (F:=F) v Finset.univ=⊤)
    (hmin : MinSupport (F:=F) v d) (hsmall : d<Module.finrank F V)
    (y : Module.Dual F V) (hy : y≠0) (hminy : (support v y).card=d)
    (hhigh : ∀ j X, j<d → VerticalSep (F:=F) v j X →
      Module.finrank F V≤rank (F:=F) v X+c ∨
      Module.finrank F V≤rank (F:=F) v (Finset.univ \ X)+c)
    (hdef : DeficitFree (F:=F) v R L)
    (hhyper : NearHyperplaneIndependent (F:=F) v U)
    (hR : d+c≤R) (hU : d+L≤U)
    (hmargin : Fintype.card F*(d+c+L)≤(Fintype.card F+1)*d) :
    (∃ X,VerticalSep (F:=F) v d X) ∧
      ∀ j X, j<d → ¬VerticalSep (F:=F) v j X := by
  have hnone : ∀ j X, j<d → ¬VerticalSep (F:=F) v j X := by
    intro j X hj hsep
    rcases hhigh j X hj hsep with hnear|hnear
    · exact no_small_separator_low_codim v d c L U R j X hmin hj hsep hnear
        hdef hhyper hR hU hmargin
    · exact no_small_separator_low_codim v d c L U R j (Finset.univ \ X) hmin hj
        (verticalSep_symm v j X hsep) hnear hdef hhyper hR hU hmargin
  obtain ⟨j,hj,hsep⟩ := min_support_separator v hfull d hmin hsmall y hy hminy
  have he : j=d := by
    by_contra hn
    exact hnone j (support v y) (by omega) hsep
  subst j
  exact ⟨⟨support v y,hsep⟩,hnone⟩

end FiniteField



section Deletion

omit [FiniteDimensional F V] [Fintype E] in
theorem colSpan_union (S T : Finset E) :
    colSpan (F:=F) v (S∪T)=colSpan v S ⊔ colSpan v T := by
  simp [colSpan,Set.image_union,Submodule.span_union]

omit [FiniteDimensional F V] [Fintype E] in
theorem colSpan_insert (S : Finset E) (i : E) :
    colSpan (F:=F) v (insert i S)=Submodule.span F {v i} ⊔ colSpan v S := by
  simp [colSpan,Set.image_insert_eq,Submodule.span_insert]

omit [Fintype E] in
theorem rank_insert_le (S : Finset E) (i : E) :
    rank (F:=F) v (insert i S)≤rank (F:=F) v S+1 := by
  classical
  unfold rank
  rw [colSpan_insert]
  have hf := Submodule.finrank_sup_add_finrank_inf_eq (Submodule.span F {v i}) (colSpan (F:=F) v S)
  have hs : Module.finrank F (Submodule.span F {v i})≤1 := by
    simpa using (finrank_span_finset_le_card (R:=F) ({v i}:Finset V))
  omega

omit [Fintype E] in
theorem rank_erase_bounds (S : Finset E) (i : E) :
    rank (F:=F) v (S.erase i)≤rank (F:=F) v S ∧
    rank (F:=F) v S≤rank (F:=F) v (S.erase i)+1 := by
  refine ⟨rank_mono v (erase_subset _ _),?_⟩
  by_cases hi:i∈S
  · have h := rank_insert_le (F:=F) v (S.erase i) i
    rw [insert_erase hi] at h
    exact h
  · simp [erase_eq_of_notMem hi]

def VerticalOn (M X Y : Finset E) (j : ℕ) : Prop :=
  X∪Y=M ∧ Disjoint X Y ∧ 0<j ∧
    j≤rank (F:=F) v X ∧ j≤rank (F:=F) v Y ∧
    rank (F:=F) v X+rank (F:=F) v Y+1≤rank (F:=F) v M+j

omit [FiniteDimensional F V] [Fintype E] in
theorem verticalOn_swap (M X Y : Finset E) (j : ℕ)
    (h : VerticalOn (F:=F) v M X Y j) : VerticalOn (F:=F) v M Y X j := by
  rcases h with ⟨hu,hd,hj,hx,hy,hs⟩
  exact ⟨(Finset.union_comm Y X).trans hu,hd.symm,hj,hy,hx,by omega⟩

omit [Fintype E] in
theorem verticalOn_delete_left (M X Y : Finset E) (j : ℕ) (i : E)
    (hi : i∈X) (h : VerticalOn (F:=F) v M X Y j)
    (hkeep : rank (F:=F) v (M.erase i)=rank (F:=F) v M) :
    ∃ j'≤j, VerticalOn (F:=F) v (M.erase i) (X.erase i) Y j' := by
  rcases h with ⟨hu,hd,hj,hx,hy,hs⟩
  have hiy : i∉Y := fun hiy=>Finset.disjoint_left.mp hd hi hiy
  have hu' : X.erase i ∪ Y = M.erase i := by
    rw [← hu,Finset.erase_union_distrib,erase_eq_of_notMem hiy]
  have hd' : Disjoint (X.erase i) Y := Finset.disjoint_left.mpr
    (fun z hz hyz=>Finset.disjoint_left.mp hd (mem_of_mem_erase hz) hyz)
  obtain ⟨hle,hge⟩ := rank_erase_bounds (F:=F) v X i
  by_cases hcase : j≤rank (F:=F) v (X.erase i)
  · exact ⟨j,le_rfl,hu',hd',hj,hcase,hy,by omega⟩
  · have hr : rank (F:=F) v X=j := by omega
    have hr' : rank (F:=F) v (X.erase i)=j-1 := by omega
    have hj2 : 2≤j := by
      by_contra! hn
      have he : j=1 := by omega
      have hzero : rank (F:=F) v (X.erase i)=0 := by omega
      have hbot : colSpan (F:=F) v (X.erase i)=⊥ := Submodule.finrank_eq_zero.mp hzero
      have hspan : colSpan (F:=F) v (M.erase i)=colSpan v Y := by
        rw [← hu',colSpan_union,hbot,bot_sup_eq]
      have hrank : rank (F:=F) v (M.erase i)=rank (F:=F) v Y := by
        unfold rank
        rw [hspan]
      omega
    exact ⟨j-1,by omega,hu',hd',by omega,by omega,by omega,by omega⟩

omit [Fintype E] in
theorem verticalOn_delete (M X Y : Finset E) (j : ℕ) (i : E)
    (hi : i∈M) (h : VerticalOn (F:=F) v M X Y j)
    (hkeep : rank (F:=F) v (M.erase i)=rank (F:=F) v M) :
    ∃ j'≤j, VerticalOn (F:=F) v (M.erase i) (X.erase i) (Y.erase i) j' := by
  have hi' : i∈X∨i∈Y := by rw [← h.1] at hi; exact mem_union.mp hi
  rcases hi' with hix|hiy
  · obtain ⟨j',hj',hs⟩ := verticalOn_delete_left v M X Y j i hix h hkeep
    have hiy : i∉Y := fun hh=>Finset.disjoint_left.mp h.2.1 hix hh
    exact ⟨j',hj',by simpa [erase_eq_of_notMem hiy] using hs⟩
  · obtain ⟨j',hj',hs⟩ := verticalOn_delete_left v M Y X j i hiy (verticalOn_swap v M X Y j h) hkeep
    have hix : i∉X := fun hh=>Finset.disjoint_left.mp h.2.1 hh hiy
    have hs' := verticalOn_swap v (M.erase i) (Y.erase i) X j' hs
    exact ⟨j',hj',by simpa [erase_eq_of_notMem hix] using hs'⟩

end Deletion
end GMNSeparator




#print axioms GMNSeparator.mem_support
#print axioms GMNSeparator.col_mem_span
#print axioms GMNSeparator.colSpan_mono
#print axioms GMNSeparator.rank_mono
#print axioms GMNSeparator.rank_le_card
#print axioms GMNSeparator.rank_le_dim
#print axioms GMNSeparator.annihilator_zero
#print axioms GMNSeparator.annihilator_of_zero
#print axioms GMNSeparator.support_nonempty
#print axioms GMNSeparator.support_subset_compl
#print axioms GMNSeparator.support_min_compl
#print axioms GMNSeparator.min_support_hyperplane
#print axioms GMNSeparator.projective_eval_count
#print axioms GMNSeparator.support_line_sum
#print axioms GMNSeparator.two_support_bound
#print axioms GMNSeparator.two_forms_of_codim
#print axioms GMNSeparator.codim_two_support_bound
#print axioms GMNSeparator.proper_side_support_bound
#print axioms GMNSeparator.outside_subset_compl
#print axioms GMNSeparator.support_subset_outside
#print axioms GMNSeparator.proper_side_outside_bound
#print axioms GMNSeparator.compl_compl_finset
#print axioms GMNSeparator.verticalSep_symm
#print axioms GMNSeparator.verticalSep_ranks_proper
#print axioms GMNSeparator.support_rank_pos
#print axioms GMNSeparator.min_support_separator
#print axioms GMNSeparator.no_small_separator_low_codim
#print axioms GMNSeparator.exact_separator_order
#print axioms GMNSeparator.colSpan_union
#print axioms GMNSeparator.colSpan_insert
#print axioms GMNSeparator.rank_insert_le
#print axioms GMNSeparator.rank_erase_bounds
#print axioms GMNSeparator.verticalOn_swap
#print axioms GMNSeparator.verticalOn_delete_left
#print axioms GMNSeparator.verticalOn_delete
