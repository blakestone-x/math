import Mathlib.Data.Rat.Defs
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Image
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

open scoped BigOperators
namespace AuteKernel

def R (k : ℕ) (α β : ℚ) : ℕ := if 0≤α ∨ β≤0 then 2*k+1 else 3*k+1
def lo (k : ℕ) (α : ℚ) : ℚ := k*min 0 α
def hi (k : ℕ) (β : ℚ) : ℚ := k*max 0 β
def outside (k : ℕ) (α β x : ℚ) : Prop := x<lo k α ∨ hi k β<x

def candidate (α β b : ℚ) (m : ℕ) (upper : Bool) (j : ℕ) : ℚ :=
  if upper then b+m*β-j*(β-α) else b+m*α+j*(β-α)

theorem R_ge (k : ℕ) (α β : ℚ) : k≤R k α β := by unfold R; split <;> omega

theorem candidate_inj (α β b : ℚ) (hab : α<β) (m : ℕ) (u : Bool) :
    Function.Injective (candidate α β b m u) := by
  intro i j he
  cases u <;> simp [candidate] at he <;> exact he.resolve_right (by linarith)

theorem family_exists (k m : ℕ) (α β b : ℚ) (hab : α<β) (hm : R k α β≤m)
    (hpos : 0≤α → 0≤b) (hneg : β≤0 → b≤0) :
    ∃ u : Bool, ∀ j≤k, outside k α β (candidate α β b m u j) := by
  by_cases hp : 0≤α
  · have hβ : 0<β := lt_of_le_of_lt hp hab
    have hm' : 2*k+1≤m := by simpa [R,hp] using hm
    refine ⟨true,fun j hj=>Or.inr ?_⟩
    simp [hi,max_eq_right (le_of_lt hβ),candidate]
    have hj' : (j:ℚ)≤k := by exact_mod_cast hj
    have hm'' : (2:ℚ)*k+1≤m := by exact_mod_cast hm'
    have hb := hpos hp
    nlinarith [mul_nonneg hp (by positivity : 0≤(j:ℚ)),
      mul_nonneg (sub_nonneg.mpr hj') (le_of_lt hβ),
      mul_nonneg (sub_nonneg.mpr hm'') (le_of_lt hβ)]
  · by_cases hn : β≤0
    · have hα : α<0 := lt_of_lt_of_le hab hn
      have hm' : 2*k+1≤m := by simpa [R,hn] using hm
      refine ⟨false,fun j hj=>Or.inl ?_⟩
      simp [lo,min_eq_right (le_of_lt hα),candidate]
      have hj' : (j:ℚ)≤k := by exact_mod_cast hj
      have hm'' : (2:ℚ)*k+1≤m := by exact_mod_cast hm'
      have hb := hneg hn
      nlinarith [mul_nonneg (neg_nonneg.mpr hn) (by positivity : 0≤(j:ℚ)),
        mul_nonneg (sub_nonneg.mpr hj') (neg_nonneg.mpr (le_of_lt hα)),
        mul_nonneg (sub_nonneg.mpr hm'') (neg_nonneg.mpr (le_of_lt hα))]
    · have hα : α<0 := lt_of_not_ge hp
      have hβ : 0<β := lt_of_not_ge hn
      have hm' : 3*k+1≤m := by simpa [R,hp,hn] using hm
      have hm'' : (3:ℚ)*k+1≤m := by exact_mod_cast hm'
      by_cases he : candidate α β b m false k < lo k α
      · refine ⟨false,fun j hj=>Or.inl ?_⟩
        have hj' : (j:ℚ)≤k := by exact_mod_cast hj
        simp [candidate] at he ⊢
        nlinarith [mul_nonneg (sub_nonneg.mpr hj') (sub_nonneg.mpr (le_of_lt hab))]
      · refine ⟨true,fun j hj=>Or.inr ?_⟩
        have hj' : (j:ℚ)≤k := by exact_mod_cast hj
        simp [candidate,lo,min_eq_right (le_of_lt hα)] at he
        simp [candidate,hi,max_eq_right (le_of_lt hβ)]
        nlinarith [mul_nonneg (sub_nonneg.mpr hj') (sub_nonneg.mpr (le_of_lt hab)),
          mul_nonneg (sub_nonneg.mpr hm'') (sub_nonneg.mpr (le_of_lt hab))]

variable {V : Type*} [DecidableEq V]

omit [DecidableEq V] in
theorem incident_range (N : Finset V) (k : ℕ) (hN : N.card≤k)
    (w : V→ℚ) (α β : ℚ) (hw : ∀ u∈N,α≤w u ∧ w u≤β) :
    lo k α≤∑ u∈N,w u ∧ (∑ u∈N,w u)≤hi k β := by
  have hlow : (N.card:ℚ)*min 0 α≤∑ u∈N,w u := by
    rw [←nsmul_eq_mul,←Finset.sum_const]
    exact Finset.sum_le_sum (fun u hu=>(min_le_right _ _).trans (hw u hu).1)
  have hhigh : (∑ u∈N,w u)≤(N.card:ℚ)*max 0 β := by
    rw [←nsmul_eq_mul,←Finset.sum_const]
    exact Finset.sum_le_sum (fun u hu=>(hw u hu).2.trans (le_max_right _ _))
  have hcard : (N.card:ℚ)≤k := by exact_mod_cast hN
  exact ⟨(mul_le_mul_of_nonpos_right hcard (min_le_left _ _)).trans hlow,
    hhigh.trans (mul_le_mul_of_nonneg_right hcard (le_max_left _ _))⟩

omit [DecidableEq V] in
theorem core_sign (N : Finset V) (w : V→ℚ) (α β : ℚ)
    (hw : ∀ u∈N,α≤w u ∧ w u≤β) :
    (0≤α → 0≤∑ u∈N,w u) ∧ (β≤0 → (∑ u∈N,w u)≤0) := by
  exact ⟨fun h=>Finset.sum_nonneg (fun u hu=>h.trans (hw u hu).1),
    fun h=>Finset.sum_nonpos (fun u hu=>(hw u hu).2.trans h)⟩

theorem realize_candidate (N : Finset V) (W : Finset ℚ) (α β b : ℚ)
    (ha : α∈W) (hb : β∈W) (u : Bool) (j : ℕ) (hj : j≤N.card) :
    ∃ w : V→ℚ, (∀ v∈N,w v∈W) ∧ b+∑ v∈N,w v=candidate α β b N.card u j := by
  obtain ⟨T,hsub,hcard⟩ := Finset.exists_subset_card_eq hj
  let w : V→ℚ := fun v=>if v∈T then (if u then α else β) else (if u then β else α)
  refine ⟨w,?_,?_⟩
  · intro v hv
    cases u <;> by_cases h : v∈T <;> simp [w,h,ha,hb]
  · unfold w
    rw [Finset.sum_ite,Finset.sum_const,Finset.sum_const]
    have hT : N.filter (fun v=>v∈T)=T := by
      ext v
      simp only [Finset.mem_filter]
      exact ⟨And.right,fun hv=>⟨hsub hv,hv⟩⟩
    have hTc : N.filter (fun v=>v∉T)=N\T := by
      ext v; simp
    rw [hT,hTc,Finset.card_sdiff_of_subset hsub]
    simp only [hcard,nsmul_eq_mul,Nat.cast_sub hj]
    cases u <;> simp [candidate] <;> ring

theorem attainable_family (N : Finset V) (W : Finset ℚ) (k : ℕ) (α β b : ℚ)
    (ha : α∈W) (hb : β∈W) (hab : α<β)
    (hm : R k α β≤N.card) (hpos : 0≤α → 0≤b) (hneg : β≤0 → b≤0) :
    ∃ C : Finset ℚ, C.card=k+1 ∧ ∀ c∈C,
      outside k α β c ∧ ∃ w : V→ℚ, (∀ v∈N,w v∈W) ∧ b+∑ v∈N,w v=c := by
  obtain ⟨u,hu⟩ := family_exists k N.card α β b hab hm hpos hneg
  let C := (Finset.range (k+1)).image (candidate α β b N.card u)
  refine ⟨C,?_,?_⟩
  · unfold C
    rw [Finset.card_image_of_injective _ (candidate_inj α β b hab _ _),Finset.card_range]
  · intro c hc
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hc
    have hj' : j≤k := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
    exact ⟨hu j hj',realize_candidate N W α β b ha hb u j (hj'.trans ((R_ge k α β).trans hm))⟩

theorem greedy_totals (S H : Finset V) (hH : H⊆S) (b : V→ℚ)
    (C : V→Finset ℚ) (hC : ∀ v∈H,S.card<(C v).card) :
    ∃ s : V→ℚ, (∀ v∉H,s v=b v) ∧ (∀ v∈H,s v∈C v) ∧
      ∀ v∈H,∀ u∈S,u≠v → s u≠s v := by
  classical
  have haux : ∀ T : Finset V, T⊆H →
      ∃ s : V→ℚ, (∀ v∉T,s v=b v) ∧ (∀ v∈T,s v∈C v) ∧
        ∀ v∈T,∀ u∈((S\H)∪T),u≠v → s u≠s v := by
    intro T
    induction T using Finset.induction_on with
    | empty =>
      intro h
      exact ⟨b,by simp,by simp,by simp⟩
    | @insert v T hv ih =>
      intro hsub
      have hvH := hsub (Finset.mem_insert_self _ _)
      have hTH : T⊆H := fun u hu=>hsub (Finset.mem_insert_of_mem hu)
      obtain ⟨s,hs,hsC,hsD⟩ := ih hTH
      let F := (S\H)∪T
      have hFS : F⊆S := Finset.union_subset (Finset.sdiff_subset) (hTH.trans hH)
      have hc : (F.image s).card < (C v).card :=
        lt_of_le_of_lt ((Finset.card_image_le).trans (Finset.card_le_card hFS)) (hC v hvH)
      have he : ∃ c∈C v,c∉F.image s := by
        by_contra! hh
        have hle := Finset.card_le_card (show C v⊆F.image s from hh)
        omega
      obtain ⟨c,hcC,hcF⟩ := he
      let s' : V→ℚ := Function.update s v c
      refine ⟨s',?_,?_,?_⟩
      · intro u hu
        have hu' : u≠v ∧ u∉T := by simpa using hu
        simp [s',hu'.1,hs u hu'.2]
      · intro u hu
        rcases Finset.mem_insert.mp hu with rfl|hu
        · simp [s',hcC]
        · have hne : u≠v := fun h=>hv (h ▸ hu)
          simp [s',hne,hsC u hu]
      · intro a ha u hu hne
        have hu' : u∈F ∨ u=v := by
          simp [F,Finset.mem_union,Finset.mem_insert] at hu ⊢
          tauto
        rcases Finset.mem_insert.mp ha with rfl|haT
        · have huf : u∈F := hu'.resolve_right hne
          have hneq : s u≠c := fun h=>hcF (Finset.mem_image.mpr ⟨u,huf,h⟩)
          simp [s',hne,hneq]
        · have hneq : a≠v := fun h=>hv (h ▸ haT)
          rcases hu' with huf|rfl
          · have huv : u≠v := by
              intro h
              subst u
              simp [F,hvH,hv] at huf
            simp [s',huv,hneq,hsD a haT u huf hne]
          · have hneq' : s a≠c := fun h=>hcF (Finset.mem_image.mpr ⟨a,Finset.mem_union_right _ haT,h⟩)
            simp [s',hneq,Ne.symm hneq']
  obtain ⟨s,hs,hsC,hsD⟩ := haux H (by rfl)
  refine ⟨s,hs,hsC,?_⟩
  intro v hv u hu hne
  apply hsD v hv u _ hne
  by_cases h : u∈H
  · exact Finset.mem_union_right _ h
  · exact Finset.mem_union_left _ (Finset.mem_sdiff.mpr ⟨hu,h⟩)

section Graph
variable {A B : Type*} [DecidableEq A] [DecidableEq B]

/-- The core contains the vertex cover S and retained independent vertices.
The high cover vertices H are the only vertices with external attachments. -/
structure Core (A : Type*) [DecidableEq A] where
  S : Finset A
  H : Finset A
  N : A→Finset A
  high_sub : H⊆S
  symm : ∀ a b,b∈N a ↔ a∈N b
  loopless : ∀ a,a∉N a
  cover : ∀ a b,b∈N a → a∈S ∨ b∈S

structure Attachment (C : Core A) (B : Type*) [DecidableEq B] where
  N : A→Finset B
  back : B→Finset A
  symm : ∀ a b,b∈N a ↔ a∈back b
  high : ∀ a b,b∈N a → a∈C.H

def coreSum (C : Core A) (w : A→A→ℚ) (a : A) : ℚ := ∑ b∈C.N a,w a b

def total (C : Core A) (G : Attachment C B) (w : A→A→ℚ) (z : A→B→ℚ) (a : A) : ℚ :=
  coreSum C w a+∑ b∈G.N a,z a b

def extTotal {C : Core A} (G : Attachment C B) (z : A→B→ℚ) (b : B) : ℚ :=
  ∑ a∈G.back b,z a b

def coreWeight (C : Core A) (W : Finset ℚ) (w : A→A→ℚ) : Prop :=
  ∀ a b,b∈C.N a → w a b∈W ∧ w a b=w b a

def coreFeasible (C : Core A) (W : Finset ℚ) (w : A→A→ℚ) : Prop :=
  coreWeight C W w ∧ ∀ a b,b∈C.N a → a∉C.H → b∉C.H → coreSum C w a≠coreSum C w b

def proper (C : Core A) (G : Attachment C B) (W : Finset ℚ)
    (w : A→A→ℚ) (z : A→B→ℚ) : Prop :=
  coreWeight C W w ∧
    (∀ a b,b∈G.N a → z a b∈W ∧ total C G w z a≠extTotal G z b) ∧
    ∀ a b,b∈C.N a → total C G w z a≠total C G w z b

theorem low_empty (C : Core A) (G : Attachment C B) {a : A} (ha : a∉C.H) :
    G.N a=∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro b hb
  exact ha (G.high a b hb)

theorem restriction_feasible (C : Core A) (G : Attachment C B) (W : Finset ℚ)
    (w : A→A→ℚ) (z : A→B→ℚ) (hp : proper C G W w z) : coreFeasible C W w := by
  refine ⟨hp.1,?_⟩
  intro a b hab ha hb
  have h := hp.2.2 a b hab
  simpa [total,low_empty C G ha,low_empty C G hb] using h

theorem back_sub_cover (C : Core A) (G : Attachment C B) (b : B) :
    G.back b⊆C.S := by
  intro a ha
  exact C.high_sub (G.high a b ((G.symm a b).mpr ha))

theorem independent_core_neighbors (C : Core A) (a : A) (ha : a∉C.S) :
    C.N a⊆C.S := by
  intro b hb
  exact (C.cover a b hb).resolve_left ha

theorem extension_proper (C : Core A) (G : Attachment C B) (W : Finset ℚ)
    (α β : ℚ) (hα : α∈W) (hβ : β∈W) (hab : α<β)
    (hW : ∀ x∈W,α≤x ∧ x≤β)
    (hsize : ∀ a∈C.H,R C.S.card α β≤(G.N a).card)
    (w : A→A→ℚ) (hw : coreFeasible C W w) :
    ∃ z : A→B→ℚ, proper C G W w z := by
  classical
  let k := C.S.card
  let b := coreSum C w
  have hbounds : ∀ a v, v∈C.N a → α≤w a v ∧ w a v≤β :=
    fun a v h=>hW _ (hw.1 a v h).1
  have hfamilies : ∀ a,∃ D : Finset ℚ, a∈C.H →
      D.card=k+1 ∧ ∀ c∈D,outside k α β c ∧
        ∃ z : B→ℚ, (∀ u∈G.N a,z u∈W) ∧ b a+∑ u∈G.N a,z u=c := by
    intro a
    by_cases ha : a∈C.H
    · have hsign := core_sign (C.N a) (w a) α β (hbounds a)
      obtain ⟨D,hcard,hD⟩ := attainable_family (G.N a) W k α β (b a)
        hα hβ hab (hsize a ha) hsign.1 hsign.2
      exact ⟨D,fun _=>⟨hcard,hD⟩⟩
    · exact ⟨∅,fun h=>False.elim (ha h)⟩
  choose D hD using hfamilies
  obtain ⟨s,hsLow,hsHigh,hsDiff⟩ := greedy_totals C.S C.H C.high_sub b D
    (fun a ha=>by rw [(hD a ha).1]; omega)
  have hrows : ∀ a, ∃ z : B→ℚ, (∀ u∈G.N a,z u∈W) ∧ b a+∑ u∈G.N a,z u=s a := by
    intro a
    by_cases ha : a∈C.H
    · exact ((hD a ha).2 _ (hsHigh a ha)).2
    · have he := low_empty C G ha
      refine ⟨fun _=>α,fun _ _=>hα,?_⟩
      rw [he,Finset.sum_empty,add_zero,hsLow a ha]
  choose z hzW hzTotal using hrows
  have ht : ∀ a,total C G w z a=s a := hzTotal
  have ho : ∀ a∈C.H,outside k α β (s a) := fun a ha=>((hD a ha).2 _ (hsHigh a ha)).1
  have hExt : ∀ u,lo k α≤extTotal G z u ∧ extTotal G z u≤hi k β := by
    intro u
    exact incident_range (G.back u) k (Finset.card_le_card (back_sub_cover C G u))
      (fun a=>z a u) α β (fun a ha=>hW _ (hzW a u ((G.symm a u).mpr ha)))
  have hCore : ∀ a∉C.S,lo k α≤s a ∧ s a≤hi k β := by
    intro a ha
    rw [hsLow a (fun h=>ha (C.high_sub h))]
    exact incident_range (C.N a) k (Finset.card_le_card (independent_core_neighbors C a ha))
      (w a) α β (hbounds a)
  refine ⟨z,hw.1,?_,?_⟩
  · intro a u hu
    refine ⟨hzW a u hu,?_⟩
    rw [ht]
    have h := ho a (G.high a u hu)
    have hh := hExt u
    rcases h with h|h <;> linarith
  · intro a u hu
    rw [ht,ht]
    have hne : a≠u := fun h=>C.loopless u (h ▸ hu)
    by_cases ha : a∈C.H
    · by_cases huS : u∈C.S
      · exact Ne.symm (hsDiff a ha u huS (Ne.symm hne))
      · have h := ho a ha
        have hh := hCore u huS
        rcases h with h|h <;> linarith
    · by_cases huH : u∈C.H
      · by_cases haS : a∈C.S
        · exact hsDiff u huH a haS hne
        · have h := ho u huH
          have hh := hCore a haS
          rcases h with h|h <;> linarith
      · rw [hsLow a ha,hsLow u huH]
        exact hw.2 a u hu ha huH

theorem proper_iff_core (C : Core A) (G : Attachment C B) (W : Finset ℚ)
    (α β : ℚ) (hα : α∈W) (hβ : β∈W) (hab : α<β)
    (hW : ∀ x∈W,α≤x ∧ x≤β)
    (hsize : ∀ a∈C.H,R C.S.card α β≤(G.N a).card) :
    (∃ w z,proper C G W w z) ↔ ∃ w,coreFeasible C W w := by
  constructor
  · rintro ⟨w,z,hp⟩
    exact ⟨w,restriction_feasible C G W w z hp⟩
  · rintro ⟨w,hw⟩
    obtain ⟨z,hz⟩ := extension_proper C G W α β hα hβ hab hW hsize w hw
    exact ⟨w,z,hz⟩

def PendantVertex (C : Core A) (r : ℕ) := {a : A // a∈C.H} × Fin r

instance pendantDecEq (C : Core A) (r : ℕ) : DecidableEq (PendantVertex C r) := inferInstanceAs (DecidableEq ({a : A // a∈C.H} × Fin r))
instance pendantFintype (C : Core A) (r : ℕ) : Fintype (PendantVertex C r) := inferInstanceAs (Fintype ({a : A // a∈C.H} × Fin r))

def pendantN (C : Core A) (r : ℕ) (a : A) : Finset (PendantVertex C r) :=
  if ha : a∈C.H then Finset.univ.image (fun i : Fin r=>(⟨a,ha⟩,i)) else ∅

theorem pendantN_mem (C : Core A) (r : ℕ) (a : A) (b : PendantVertex C r) :
    b∈pendantN C r a ↔ b.1.val=a := by
  unfold pendantN
  split
  · rename_i ha
    constructor
    · intro h
      obtain ⟨i,hi,he⟩ := Finset.mem_image.mp h
      exact congrArg (fun b : PendantVertex C r => b.1.val) he |>.symm
    · intro h
      refine Finset.mem_image.mpr ⟨b.2,Finset.mem_univ _,?_⟩
      exact Prod.ext (Subtype.ext h.symm) rfl
  · rename_i ha
    simp only [Finset.notMem_empty,false_iff]
    intro h
    exact ha (h ▸ b.1.property)

def pendants (C : Core A) (r : ℕ) : Attachment C (PendantVertex C r) where
  N := pendantN C r
  back := fun b=>{b.1.val}
  symm := fun a b=>by rw [pendantN_mem,Finset.mem_singleton,eq_comm]
  high := fun a b hb=>((pendantN_mem C r a b).mp hb) ▸ b.1.property

theorem pendant_count (C : Core A) (r : ℕ) {a : A} (ha : a∈C.H) :
    ((pendants C r).N a).card=r := by
  change (pendantN C r a).card=r
  rw [pendantN,dif_pos ha,Finset.card_image_of_injective]
  · simp
  · intro i j h
    exact congrArg Prod.snd h

theorem reduced_equivalence (C : Core A) (G : Attachment C B) (W : Finset ℚ)
    (α β : ℚ) (hα : α∈W) (hβ : β∈W) (hab : α<β)
    (hW : ∀ x∈W,α≤x ∧ x≤β)
    (hsize : ∀ a∈C.H,R C.S.card α β≤(G.N a).card) :
    (∃ w z,proper C G W w z) ↔
      ∃ w z,proper C (pendants C (R C.S.card α β)) W w z := by
  rw [proper_iff_core C G W α β hα hβ hab hW hsize]
  symm
  apply proper_iff_core C _ W α β hα hβ hab hW
  intro a ha
  rw [pendant_count C _ ha]

theorem pendant_vertex_card (C : Core A) (r : ℕ) :
    Fintype.card (PendantVertex C r)=C.H.card*r := by
  change Fintype.card ({a : A // a∈C.H} × Fin r)=_
  rw [Fintype.card_prod,Fintype.card_coe,Fintype.card_fin]

section Peeling
variable [Fintype A]

theorem peel (N : A→Finset B) (r : ℕ) (hr : 0<r) :
    ∃ L : Finset A, ∃ U : Finset B, (∀ a∈L,N a⊆U) ∧
      (∀ a∉L,r≤(N a\U).card) ∧ U.card≤L.card*(r-1) := by
  classical
  have haux : ∀ fuel : ℕ, ∀ (L : Finset A) (U : Finset B),
      Fintype.card A-L.card=fuel → (∀ a∈L,N a⊆U) → U.card≤L.card*(r-1) →
      ∃ L' : Finset A, ∃ U' : Finset B, (∀ a∈L',N a⊆U') ∧
        (∀ a∉L',r≤(N a\U').card) ∧ U'.card≤L'.card*(r-1) := by
    intro fuel
    induction fuel using Nat.strong_induction_on with
    | h fuel ih =>
      intro L U hcount hlow hU
      by_cases hhigh : ∀ a∉L,r≤(N a\U).card
      · exact ⟨L,U,hlow,hhigh,hU⟩
      · push Not at hhigh
        obtain ⟨a,ha,hdeg⟩ := hhigh
        let L' := insert a L
        let U' := U∪N a
        have hlow' : ∀ b∈L',N b⊆U' := by
          intro b hb
          rcases Finset.mem_insert.mp hb with rfl|hb
          · exact Finset.subset_union_right
          · exact (hlow b hb).trans Finset.subset_union_left
        have hL' : L'.card=L.card+1 := by simp [L',ha]
        have hcard : L'.card≤Fintype.card A := Finset.card_le_univ _
        have hfuel : Fintype.card A-L'.card<fuel := by omega
        have hU' : U'.card≤L'.card*(r-1) := by
          have he : U'=U∪(N a\U) := by ext b; simp [U']
          rw [he,hL']
          have hh := Finset.card_union_le U (N a\U)
          rw [Nat.add_mul,one_mul]
          omega
        exact ih _ hfuel L' U' rfl hlow' hU'
  exact haux (Fintype.card A) ∅ ∅ (by simp) (by simp) (by simp)

theorem peel_vertex_bound (k r L U H : ℕ)
    (hL : L≤k) (hH : H≤k) (hU : U≤L*(r-1)) (hr : 0<r) :
    k+U+H*r≤2*k*r := by
  have hU' : U≤k*(r-1) := hU.trans (Nat.mul_le_mul_right _ hL)
  have hH' : H*r≤k*r := Nat.mul_le_mul_right _ hH
  have he : k*(r-1)=k*r-k := by simpa using Nat.mul_sub_left_distrib k r 1
  have hk : k≤k*r := by exact Nat.le_mul_of_pos_right _ hr
  rw [show 2*k*r=k*r+k*r by ring]
  omega

theorem quadratic_bound (k L U H : ℕ) (α β : ℚ)
    (hL : L≤k) (hH : H≤k) (hU : U≤L*(R k α β-1)) :
    k+U+H*R k α β≤6*k^2+2*k ∧
      (0≤α ∨ β≤0 → k+U+H*R k α β≤4*k^2+2*k) := by
  have hr : 0<R k α β := by unfold R; split <;> omega
  have h := peel_vertex_bound k (R k α β) L U H hL hH hU hr
  by_cases hs : 0≤α ∨ β≤0
  · simp [R,hs] at h ⊢
    constructor <;> nlinarith
  · simp [R,hs] at h ⊢
    nlinarith

end Peeling
end Graph
section Original
variable [Fintype V]

structure Graph (V : Type*) [DecidableEq V] where
  N : V→Finset V
  symm : ∀ a b,b∈N a ↔ a∈N b
  loopless : ∀ a,a∉N a

def Cover (G : Graph V) (S : Finset V) : Prop :=
  ∀ a b,b∈G.N a → a∈S ∨ b∈S

def origSum (G : Graph V) (w : V→V→ℚ) (a : V) : ℚ := ∑ b∈G.N a,w a b

def origProper (G : Graph V) (W : Finset ℚ) (w : V→V→ℚ) : Prop :=
  ∀ a b,b∈G.N a → w a b∈W ∧ w a b=w b a ∧ origSum G w a≠origSum G w b

def within (K N : Finset V) : Finset {v : V // v∈K} :=
  K.attach.filter fun v=>v.val∈N

omit [Fintype V] in
theorem within_mem (K N : Finset V) (v : {v : V // v∈K}) :
    v∈within K N ↔ v.val∈N := by simp [within]

omit [Fintype V] in
theorem within_image (K N : Finset V) :
    (within K N).image Subtype.val = K∩N := by
  ext v
  constructor
  · intro h
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp h
    exact Finset.mem_inter.mpr ⟨u.property,(within_mem K N u).mp hu⟩
  · intro h
    obtain ⟨hK,hN⟩ := Finset.mem_inter.mp h
    exact Finset.mem_image.mpr ⟨⟨v,hK⟩,(within_mem _ _ _).mpr hN,rfl⟩

omit [Fintype V] in
theorem within_card (K N : Finset V) : (within K N).card=(K∩N).card := by
  rw [←within_image,Finset.card_image_of_injective _ Subtype.val_injective]

omit [Fintype V] in
theorem within_sum (K N : Finset V) (f : V→ℚ) :
    (∑ v∈within K N,f v.val)=∑ v∈K∩N,f v := by
  rw [←within_image,Finset.sum_image]
  exact fun _ _ _ _ h=>Subtype.ext h

theorem sum_split (K N : Finset V) (f : V→ℚ) :
    (∑ v∈within K N,f v.val)+(∑ v∈within (Finset.univ\K) N,f v.val)=∑ v∈N,f v := by
  rw [within_sum,within_sum]
  have hdis : Disjoint (K∩N) ((Finset.univ\K)∩N) := by
    apply Finset.disjoint_left.mpr
    intro v hv hu
    exact (Finset.mem_sdiff.mp (Finset.mem_inter.mp hu).1).2 (Finset.mem_inter.mp hv).1
  rw [←Finset.sum_union hdis]
  congr 1
  ext v
  simp only [Finset.mem_union,Finset.mem_inter,Finset.mem_sdiff,Finset.mem_univ,true_and]
  tauto

def origCore (G : Graph V) (S H K : Finset V) (_hS : S⊆K) (hH : H⊆S)
    (hcover : Cover G S) : Core {v : V // v∈K} where
  S := within K S
  H := within K H
  N := fun a=>within K (G.N a.val)
  high_sub := fun a ha=>(within_mem K S a).mpr (hH ((within_mem K H a).mp ha))
  symm := fun a b=>by rw [within_mem,within_mem,G.symm]
  loopless := fun a h=>G.loopless a.val ((within_mem _ _ _).mp h)
  cover := fun a b hb=>by
    rw [within_mem,within_mem]
    exact hcover a.val b.val ((within_mem _ _ _).mp hb)

def origAttach (G : Graph V) (S H K : Finset V) (hS : S⊆K) (hH : H⊆S)
    (hcover : Cover G S) (hhigh : ∀ a b,b∈G.N a → a∈K → b∉K → a∈H) :
    Attachment (origCore G S H K hS hH hcover) {v : V // v∈Finset.univ\K} where
  N := fun a=>within (Finset.univ\K) (G.N a.val)
  back := fun b=>within K (G.N b.val)
  symm := fun a b=>by rw [within_mem,within_mem,G.symm]
  high := fun a b hb=>by
    apply (within_mem K H a).mpr
    exact hhigh a.val b.val ((within_mem _ _ _).mp hb) a.property
      (Finset.mem_sdiff.mp b.property).2

omit [Fintype V] in
theorem origCore_card (G : Graph V) (S H K : Finset V) (hS : S⊆K) (hH : H⊆S)
    (hcover : Cover G S) :
    (origCore G S H K hS hH hcover).S.card=S.card ∧
      (origCore G S H K hS hH hcover).H.card=H.card := by
  constructor
  · change (within K S).card=S.card
    rw [within_card,Finset.inter_eq_right.mpr hS]
  · change (within K H).card=H.card
    rw [within_card,Finset.inter_eq_right.mpr (hH.trans hS)]

theorem origAttach_degree (G : Graph V) (S H K : Finset V) (hS : S⊆K) (hH : H⊆S)
    (hcover : Cover G S) (hhigh : ∀ a b,b∈G.N a → a∈K → b∉K → a∈H)
    (a : {v : V // v∈K}) :
    ((origAttach G S H K hS hH hcover hhigh).N a).card=(G.N a.val\K).card := by
  change (within (Finset.univ\K) (G.N a.val)).card=_
  rw [within_card]
  congr 1
  ext b
  simp only [Finset.mem_inter,Finset.mem_sdiff,Finset.mem_univ,true_and]
  tauto

theorem restrict_total (G : Graph V) (S H K : Finset V) (hS : S⊆K) (hH : H⊆S)
    (hcover : Cover G S) (hhigh : ∀ a b,b∈G.N a → a∈K → b∉K → a∈H)
    (w : V→V→ℚ) (a : {v : V // v∈K}) :
    total (origCore G S H K hS hH hcover) (origAttach G S H K hS hH hcover hhigh)
      (fun u v=>w u.val v.val) (fun u v=>w u.val v.val) a=origSum G w a.val := by
  change (∑ b∈within K (G.N a.val),w a.val b.val)+
    (∑ b∈within (Finset.univ\K) (G.N a.val),w a.val b.val)=_
  exact sum_split K _ _

theorem restrict_ext_total (G : Graph V) (S H K : Finset V) (hS : S⊆K) (hH : H⊆S)
    (hcover : Cover G S) (hhigh : ∀ a b,b∈G.N a → a∈K → b∉K → a∈H)
    (w : V→V→ℚ) (hsym : ∀ a b,b∈G.N a → w a b=w b a)
    (b : {v : V // v∈Finset.univ\K}) :
    extTotal (origAttach G S H K hS hH hcover hhigh) (fun u v=>w u.val v.val) b=origSum G w b.val := by
  change (∑ a∈within K (G.N b.val),w a.val b.val)=_
  rw [within_sum K (G.N b.val) (fun a=>w a b.val)]
  have hsub : G.N b.val⊆K := by
    intro a ha
    exact hS ((hcover b.val a ha).resolve_left (fun hb=>(Finset.mem_sdiff.mp b.property).2 (hS hb)))
  rw [Finset.inter_eq_right.mpr hsub]
  apply Finset.sum_congr rfl
  intro a ha
  exact (hsym b.val a ha).symm

theorem original_to_decomp (G : Graph V) (S H K : Finset V) (hS : S⊆K) (hH : H⊆S)
    (hcover : Cover G S) (hhigh : ∀ a b,b∈G.N a → a∈K → b∉K → a∈H)
    (W : Finset ℚ) (w : V→V→ℚ) (hp : origProper G W w) :
    proper (origCore G S H K hS hH hcover) (origAttach G S H K hS hH hcover hhigh)
      W (fun u v=>w u.val v.val) (fun u v=>w u.val v.val) := by
  refine ⟨?_,?_,?_⟩
  · intro a b hab
    have h := hp a.val b.val ((within_mem _ _ _).mp hab)
    exact ⟨h.1,h.2.1⟩
  · intro a b hab
    have h := hp a.val b.val ((within_mem _ _ _).mp hab)
    refine ⟨h.1,?_⟩
    rw [restrict_total,restrict_ext_total G S H K hS hH hcover hhigh w
      (fun u v huv=>(hp u v huv).2.1)]
    exact h.2.2
  · intro a b hab
    have h := hp a.val b.val ((within_mem _ _ _).mp hab)
    rw [restrict_total,restrict_total]
    exact h.2.2

def mergeWeight (K : Finset V) (w : {v : V // v∈K}→{v : V // v∈K}→ℚ)
    (z : {v : V // v∈K}→{v : V // v∈Finset.univ\K}→ℚ) (a b : V) : ℚ :=
  if ha : a∈K then
    if hb : b∈K then w ⟨a,ha⟩ ⟨b,hb⟩
    else z ⟨a,ha⟩ ⟨b,Finset.mem_sdiff.mpr ⟨Finset.mem_univ b,hb⟩⟩
  else if hb : b∈K then z ⟨b,hb⟩ ⟨a,Finset.mem_sdiff.mpr ⟨Finset.mem_univ a,ha⟩⟩
  else 0

theorem merge_core (K : Finset V) (w : {v : V // v∈K}→{v : V // v∈K}→ℚ)
    (z : {v : V // v∈K}→{v : V // v∈Finset.univ\K}→ℚ) (a b : {v : V // v∈K}) :
    mergeWeight K w z a.val b.val=w a b := by
  simp [mergeWeight,a.property,b.property]

theorem merge_cross (K : Finset V) (w : {v : V // v∈K}→{v : V // v∈K}→ℚ)
    (z : {v : V // v∈K}→{v : V // v∈Finset.univ\K}→ℚ)
    (a : {v : V // v∈K}) (b : {v : V // v∈Finset.univ\K}) :
    mergeWeight K w z a.val b.val=z a b ∧ mergeWeight K w z b.val a.val=z a b := by
  have hb := (Finset.mem_sdiff.mp b.property).2
  simp [mergeWeight,a.property,hb]

theorem decomp_to_original (G : Graph V) (S H K : Finset V) (hS : S⊆K) (hH : H⊆S)
    (hcover : Cover G S) (hhigh : ∀ a b,b∈G.N a → a∈K → b∉K → a∈H)
    (W : Finset ℚ)
    (w : {v : V // v∈K}→{v : V // v∈K}→ℚ)
    (z : {v : V // v∈K}→{v : V // v∈Finset.univ\K}→ℚ)
    (hp : proper (origCore G S H K hS hH hcover) (origAttach G S H K hS hH hcover hhigh) W w z) :
    origProper G W (mergeWeight K w z) := by
  let ww := mergeWeight K w z
  have hsym : ∀ a b,b∈G.N a → ww a b=ww b a := by
    intro a b hab
    by_cases ha : a∈K
    · by_cases hb : b∈K
      · have he := (hp.1 ⟨a,ha⟩ ⟨b,hb⟩ ((within_mem K _ _).mpr hab)).2
        simpa [ww,mergeWeight,ha,hb] using he
      · simp [ww,mergeWeight,ha,hb]
    · by_cases hb : b∈K
      · simp [ww,mergeWeight,ha,hb]
      · exact False.elim ((hcover a b hab).elim (fun h=>ha (hS h)) (fun h=>hb (hS h)))
  have hc : (fun u v : {v : V // v∈K}=>ww u.val v.val)=w := by
    funext u v
    exact merge_core K w z u v
  have hz : (fun (u : {v : V // v∈K}) (v : {v : V // v∈Finset.univ\K})=>ww u.val v.val)=z := by
    funext u v
    exact (merge_cross K w z u v).1
  have ht : ∀ a : {v : V // v∈K}, total (origCore G S H K hS hH hcover)
      (origAttach G S H K hS hH hcover hhigh) w z a=origSum G ww a.val := by
    intro a
    rw [←hc,←hz]
    exact restrict_total G S H K hS hH hcover hhigh ww a
  have hext : ∀ b : {v : V // v∈Finset.univ\K},
      extTotal (origAttach G S H K hS hH hcover hhigh) z b=origSum G ww b.val := by
    intro b
    rw [←hz]
    exact restrict_ext_total G S H K hS hH hcover hhigh ww hsym b
  intro a b hab
  refine ⟨?_,hsym a b hab,?_⟩
  · by_cases ha : a∈K
    · by_cases hb : b∈K
      · have h := (hp.1 ⟨a,ha⟩ ⟨b,hb⟩ ((within_mem K _ _).mpr hab)).1
        simpa [ww,mergeWeight,ha,hb] using h
      · have hb' : b∈Finset.univ\K := Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hb⟩
        have h := (hp.2.1 ⟨a,ha⟩ ⟨b,hb'⟩ ((within_mem _ _ _).mpr hab)).1
        simpa [ww,mergeWeight,ha,hb] using h
    · by_cases hb : b∈K
      · have ha' : a∈Finset.univ\K := Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,ha⟩
        have h := (hp.2.1 ⟨b,hb⟩ ⟨a,ha'⟩ ((within_mem _ _ _).mpr ((G.symm a b).mp hab))).1
        simpa [ww,mergeWeight,ha,hb] using h
      · exact False.elim ((hcover a b hab).elim (fun h=>ha (hS h)) (fun h=>hb (hS h)))
  · by_cases ha : a∈K
    · by_cases hb : b∈K
      · have h := hp.2.2 ⟨a,ha⟩ ⟨b,hb⟩ ((within_mem K _ _).mpr hab)
        rwa [ht,ht] at h
      · have hb' : b∈Finset.univ\K := Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hb⟩
        have h := (hp.2.1 ⟨a,ha⟩ ⟨b,hb'⟩ ((within_mem _ _ _).mpr hab)).2
        rwa [ht,hext] at h
    · by_cases hb : b∈K
      · have ha' : a∈Finset.univ\K := Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,ha⟩
        have h := (hp.2.1 ⟨b,hb⟩ ⟨a,ha'⟩ ((within_mem _ _ _).mpr ((G.symm a b).mp hab))).2
        rw [ht,hext] at h
        exact Ne.symm h
      · exact False.elim ((hcover a b hab).elim (fun h=>ha (hS h)) (fun h=>hb (hS h)))

theorem decomposition_equivalence (G : Graph V) (S H K : Finset V) (hS : S⊆K) (hH : H⊆S)
    (hcover : Cover G S) (hhigh : ∀ a b,b∈G.N a → a∈K → b∉K → a∈H)
    (W : Finset ℚ) :
    (∃ w,origProper G W w) ↔ ∃ w z,
      proper (origCore G S H K hS hH hcover) (origAttach G S H K hS hH hcover hhigh) W w z := by
  constructor
  · rintro ⟨w,hp⟩
    exact ⟨_,_,original_to_decomp G S H K hS hH hcover hhigh W w hp⟩
  · rintro ⟨w,z,hp⟩
    exact ⟨_,decomp_to_original G S H K hS hH hcover hhigh W w z hp⟩

omit [Fintype V] in
theorem original_peel (G : Graph V) (S : Finset V) (hcover : Cover G S)
    (r : ℕ) (hr : 0<r) :
    ∃ H K : Finset V, ∃ _hS : S⊆K, ∃ _hH : H⊆S,
      (∀ a b,b∈G.N a → a∈K → b∉K → a∈H) ∧
      (∀ a∈H,r≤(G.N a\K).card) ∧ K.card≤S.card+S.card*(r-1) := by
  obtain ⟨L,U,hlow,hsize,hU⟩ := peel (A:={v : V // v∈S}) (fun a=>G.N a.val\S) r hr
  let H := S\(L.image Subtype.val)
  let K := S∪U
  have hS : S⊆K := Finset.subset_union_left
  have hH : H⊆S := Finset.sdiff_subset
  refine ⟨H,K,hS,hH,?_,?_,?_⟩
  · intro a b hab ha hb
    have haS := (hcover a b hab).resolve_right (fun h=>hb (hS h))
    refine Finset.mem_sdiff.mpr ⟨haS,?_⟩
    intro haL
    obtain ⟨v,hv,hva⟩ := Finset.mem_image.mp haL
    have hbu : b∈G.N v.val\S := Finset.mem_sdiff.mpr ⟨hva.symm ▸ hab,fun h=>hb (hS h)⟩
    exact hb (Finset.mem_union_right _ (hlow v hv hbu))
  · intro a ha
    have haS := (Finset.mem_sdiff.mp ha).1
    have hav : (⟨a,haS⟩ : {v : V // v∈S})∉L := fun h=>(Finset.mem_sdiff.mp ha).2
      (Finset.mem_image.mpr ⟨_,h,rfl⟩)
    have he : G.N a\K=(G.N a\S)\U := by ext b; simp [K]; tauto
    rw [he]
    exact hsize _ hav
  · have hL : L.card≤S.card := by
      have hh := Finset.card_le_univ L
      simpa using hh
    have hh := Finset.card_union_le S U
    exact hh.trans (Nat.add_le_add_left (hU.trans (Nat.mul_le_mul_right _ hL)) _)

/-- Direct quadratic-size reduced graph (core plus literal private pendants)
for every finite graph with supplied vertex cover and at least two
permitted rational weights. -/
theorem quadratic_kernel (G : Graph V) (S : Finset V) (hcover : Cover G S)
    (W : Finset ℚ) (α β : ℚ) (hα : α∈W) (hβ : β∈W) (hab : α<β)
    (hW : ∀ x∈W,α≤x ∧ x≤β) :
    ∃ H K : Finset V, ∃ hS : S⊆K, ∃ hH : H⊆S,
      let C := origCore G S H K hS hH hcover
      let r := R S.card α β
      (K.card+Fintype.card (PendantVertex C r)≤6*S.card^2+2*S.card) ∧
      (0≤α ∨ β≤0 → K.card+Fintype.card (PendantVertex C r)≤4*S.card^2+2*S.card) ∧
      ((∃ w,origProper G W w) ↔ ∃ w z,proper C (pendants C r) W w z) := by
  let r := R S.card α β
  have hr : 0<r := by unfold r R; split <;> omega
  obtain ⟨H,K,hS,hH,hhigh,hsize,hK⟩ := original_peel G S hcover r hr
  let C := origCore G S H K hS hH hcover
  let AT := origAttach G S H K hS hH hcover hhigh
  have hCS : C.S.card=S.card := (origCore_card G S H K hS hH hcover).1
  have hCH : C.H.card=H.card := (origCore_card G S H K hS hH hcover).2
  have hCard : Fintype.card (PendantVertex C r)=H.card*r := by rw [pendant_vertex_card,hCH]
  have hSize : ∀ a∈C.H,R C.S.card α β≤(AT.N a).card := by
    intro a ha
    have hv : a.val∈H := (within_mem K H a).mp ha
    rw [hCS]
    change r≤((origAttach G S H K hS hH hcover hhigh).N a).card
    rw [origAttach_degree]
    exact hsize a.val hv
  have hHcard : H.card≤S.card := Finset.card_le_card hH
  have hSCard : S.card≤K.card := Finset.card_le_card hS
  have hU : K.card-S.card≤S.card*(r-1) := by omega
  have hbound := quadratic_bound S.card S.card (K.card-S.card) H.card α β le_rfl hHcard hU
  refine ⟨H,K,hS,hH,?_,?_,?_⟩
  · change K.card+Fintype.card (PendantVertex C r)≤_
    rw [hCard]
    have hh := hbound.1
    change S.card+(K.card-S.card)+H.card*r≤_ at hh
    omega
  · intro hs
    change K.card+Fintype.card (PendantVertex C r)≤_
    rw [hCard]
    have hh := hbound.2 hs
    change S.card+(K.card-S.card)+H.card*r≤_ at hh
    omega
  · change (∃ w,origProper G W w) ↔ ∃ w z,proper C (pendants C r) W w z
    rw [decomposition_equivalence G S H K hS hH hcover hhigh W]
    have he := reduced_equivalence C AT W α β hα hβ hab hW hSize
    rwa [hCS] at he

end Original

section Assemble
variable {A B : Type*} [DecidableEq A] [DecidableEq B]

def assembledGraph (C : Core A) (G : Attachment C B) : Graph (A⊕B) where
  N
    | Sum.inl a => (C.N a).image Sum.inl ∪ (G.N a).image Sum.inr
    | Sum.inr b => (G.back b).image Sum.inl
  symm := by
    rintro (a|a) (b|b) <;> simp [C.symm,G.symm]
  loopless := by
    rintro (a|a) <;> simp [C.loopless]

def assembledWeight (w : A→A→ℚ) (z : A→B→ℚ) : A⊕B→A⊕B→ℚ
  | Sum.inl a, Sum.inl b => w a b
  | Sum.inl a, Sum.inr b => z a b
  | Sum.inr b, Sum.inl a => z a b
  | Sum.inr _, Sum.inr _ => 0

theorem assembled_cover (C : Core A) (G : Attachment C B) :
    Cover (assembledGraph C G) (C.S.image Sum.inl) := by
  rintro (a|a) (b|b) h
  · have hh : b∈C.N a := by simpa [assembledGraph] using h
    rcases C.cover a b hh with h|h <;> simp [h]
  · have hh : b∈G.N a := by simpa [assembledGraph] using h
    exact Or.inl (by simpa using C.high_sub (G.high a b hh))
  · have hh : b∈G.back a := by simpa [assembledGraph] using h
    exact Or.inr (by simpa using C.high_sub (G.high b a ((G.symm b a).mpr hh)))
  · simp [assembledGraph] at h

theorem assembled_cover_card (C : Core A) :
    ((C.S.image Sum.inl : Finset (A⊕B))).card=C.S.card :=
  Finset.card_image_of_injective _ Sum.inl_injective

theorem assembled_sum_core (C : Core A) (G : Attachment C B) (w : A→A→ℚ) (z : A→B→ℚ)
    (a : A) : origSum (assembledGraph C G) (assembledWeight w z) (Sum.inl a)=total C G w z a := by
  unfold origSum
  change (∑ b∈(C.N a).image Sum.inl ∪ (G.N a).image Sum.inr, assembledWeight w z (Sum.inl a) b)=_
  rw [Finset.sum_union]
  · rw [Finset.sum_image,Finset.sum_image]
    · rfl
    · exact fun _ _ _ _ h=>Sum.inr_injective h
    · exact fun _ _ _ _ h=>Sum.inl_injective h
  · apply Finset.disjoint_left.mpr
    intro v h1 h2
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp h1
    simp at h2

theorem assembled_sum_external (C : Core A) (G : Attachment C B) (w : A→A→ℚ) (z : A→B→ℚ)
    (b : B) : origSum (assembledGraph C G) (assembledWeight w z) (Sum.inr b)=extTotal G z b := by
  unfold origSum
  change (∑ a∈(G.back b).image Sum.inl, assembledWeight w z (Sum.inr b) a)=_
  rw [Finset.sum_image]
  · rfl
  · exact fun _ _ _ _ h=>Sum.inl_injective h

theorem assembled_forward (C : Core A) (G : Attachment C B) (W : Finset ℚ)
    (w : A→A→ℚ) (z : A→B→ℚ) (hp : proper C G W w z) :
    origProper (assembledGraph C G) W (assembledWeight w z) := by
  rintro (a|a) (b|b) h
  · have hh : b∈C.N a := by simpa [assembledGraph] using h
    refine ⟨(hp.1 a b hh).1,(hp.1 a b hh).2,?_⟩
    rw [assembled_sum_core,assembled_sum_core]
    exact hp.2.2 a b hh
  · have hh : b∈G.N a := by simpa [assembledGraph] using h
    refine ⟨(hp.2.1 a b hh).1,rfl,?_⟩
    rw [assembled_sum_core,assembled_sum_external]
    exact (hp.2.1 a b hh).2
  · have hh : b∈G.back a := by simpa [assembledGraph] using h
    have hh' := (G.symm b a).mpr hh
    refine ⟨(hp.2.1 b a hh').1,rfl,?_⟩
    rw [assembled_sum_external,assembled_sum_core]
    exact Ne.symm ((hp.2.1 b a hh').2)
  · simp [assembledGraph] at h

theorem assembled_backward (C : Core A) (G : Attachment C B) (W : Finset ℚ)
    (ww : A⊕B→A⊕B→ℚ) (hp : origProper (assembledGraph C G) W ww) :
    ∃ w z,proper C G W w z := by
  let w := fun a b : A=>ww (Sum.inl a) (Sum.inl b)
  let z := fun (a : A) (b : B)=>ww (Sum.inl a) (Sum.inr b)
  have he : ∀ a b,b∈(assembledGraph C G).N a → ww a b=assembledWeight w z a b := by
    rintro (a|a) (b|b) h
    · rfl
    · rfl
    · exact (hp _ _ h).2.1
    · simp [assembledGraph] at h
  have hs : ∀ a,origSum (assembledGraph C G) ww a=origSum (assembledGraph C G) (assembledWeight w z) a := by
    intro a
    unfold origSum
    exact Finset.sum_congr rfl (he a)
  refine ⟨w,z,?_,?_,?_⟩
  · intro a b h
    have hh : Sum.inl b∈(assembledGraph C G).N (Sum.inl a) := by simpa [assembledGraph] using h
    exact ⟨(hp _ _ hh).1,(hp _ _ hh).2.1⟩
  · intro a b h
    have hh : Sum.inr b∈(assembledGraph C G).N (Sum.inl a) := by simpa [assembledGraph] using h
    refine ⟨(hp _ _ hh).1,?_⟩
    have hne := (hp _ _ hh).2.2
    rw [hs,hs,assembled_sum_core,assembled_sum_external] at hne
    exact hne
  · intro a b h
    have hh : Sum.inl b∈(assembledGraph C G).N (Sum.inl a) := by simpa [assembledGraph] using h
    have hne := (hp _ _ hh).2.2
    rw [hs,hs,assembled_sum_core,assembled_sum_core] at hne
    exact hne

theorem assembled_equivalence (C : Core A) (G : Attachment C B) (W : Finset ℚ) :
    (∃ w z,proper C G W w z) ↔ ∃ ww,origProper (assembledGraph C G) W ww := by
  constructor
  · rintro ⟨w,z,hp⟩
    exact ⟨_,assembled_forward C G W w z hp⟩
  · rintro ⟨ww,hp⟩
    exact assembled_backward C G W ww hp

end Assemble

/-- End-to-end finite explicit replacement of an arbitrary simple graph
with a supplied vertex cover. The output is an actual loopless symmetric
finite graph with private pendant vertices and the same rational alphabet. -/
theorem quadratic_kernel_graph [Fintype V] (G : Graph V) (S : Finset V) (hcover : Cover G S)
    (W : Finset ℚ) (α β : ℚ) (hα : α∈W) (hβ : β∈W) (hab : α<β)
    (hW : ∀ x∈W,α≤x ∧ x≤β) :
    ∃ H K : Finset V, ∃ hS : S⊆K, ∃ hH : H⊆S,
      let C := origCore G S H K hS hH hcover
      let r := R S.card α β
      let T := {v : V // v∈K} ⊕ PendantVertex C r
      let G' := assembledGraph C (pendants C r)
      let S' : Finset T := C.S.image Sum.inl
      Cover G' S' ∧ S'.card=S.card ∧
      Fintype.card T≤6*S.card^2+2*S.card ∧
      (0≤α ∨ β≤0 → Fintype.card T≤4*S.card^2+2*S.card) ∧
      ((∃ w,origProper G W w) ↔ ∃ w,origProper G' W w) := by
  obtain ⟨H,K,hS,hH,hbound,hbound',heq⟩ := quadratic_kernel G S hcover W α β hα hβ hab hW
  let C := origCore G S H K hS hH hcover
  let r := R S.card α β
  let T := {v : V // v∈K} ⊕ PendantVertex C r
  let G' := assembledGraph C (pendants C r)
  let S' : Finset T := C.S.image Sum.inl
  have hcard : Fintype.card T=K.card+Fintype.card (PendantVertex C r) := by
    dsimp [T]
    rw [Fintype.card_sum,Fintype.card_coe]
  have hsCard : S'.card=S.card := by
    rw [assembled_cover_card]
    exact (origCore_card G S H K hS hH hcover).1
  refine ⟨H,K,hS,hH,assembled_cover C _,hsCard,?_,?_,?_⟩
  · rw [hcard]
    exact hbound
  · intro h
    rw [hcard]
    exact hbound' h
  · exact heq.trans (assembled_equivalence C (pendants C r) W)

theorem alphabet_extrema (W : Finset ℚ) (h : 1<W.card) :
    ∃ α∈W, ∃ β∈W, α<β ∧ ∀ x∈W,α≤x ∧ x≤β := by
  have hne : W.Nonempty := Finset.card_pos.mp (by omega)
  exact ⟨W.min' hne,Finset.min'_mem _ _,W.max' hne,Finset.max'_mem _ _,
    Finset.min'_lt_max'_of_card _ h,fun x hx=>⟨Finset.min'_le _ _ hx,Finset.le_max' _ _ hx⟩⟩

theorem singleton_sum (G : Graph V) (a : ℚ) (w : V→V→ℚ)
    (h : ∀ v u,u∈G.N v → w v u∈({a}:Finset ℚ)) (v : V) :
    origSum G w v=(G.N v).card*a := by
  unfold origSum
  have he : ∑ u∈G.N v,w v u=∑ u∈G.N v,a := by
    apply Finset.sum_congr rfl
    intro u hu
    simpa using h v u hu
  rw [he,Finset.sum_const,nsmul_eq_mul]

theorem singleton_iff (G : Graph V) (a : ℚ) :
    (∃ w,origProper G ({a}:Finset ℚ) w) ↔
      ∀ v u,u∈G.N v → (G.N v).card*a≠(G.N u).card*a := by
  constructor
  · rintro ⟨w,hw⟩ v u hu
    have h : ∀ v u,u∈G.N v → w v u∈({a}:Finset ℚ) := fun v u hu=>(hw v u hu).1
    have hh := (hw v u hu).2.2
    rwa [singleton_sum G a w h v,singleton_sum G a w h u] at hh
  · intro h
    refine ⟨fun _ _=>a,?_⟩
    intro v u hu
    exact ⟨by simp,rfl,by simpa [origSum,nsmul_eq_mul] using h v u hu⟩

theorem singleton_zero_iff (G : Graph V) :
    (∃ w,origProper G ({0}:Finset ℚ) w) ↔ ∀ v,G.N v=∅ := by
  rw [singleton_iff]
  constructor
  · intro h v
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro u hu
    simpa using h v u hu
  · intro h v u hu
    simp [h v] at hu

theorem singleton_nonzero_iff (G : Graph V) (a : ℚ) (ha : a≠0) :
    (∃ w,origProper G ({a}:Finset ℚ) w) ↔ ∀ v u,u∈G.N v → (G.N v).card≠(G.N u).card := by
  rw [singleton_iff]
  simp [ha]

end AuteKernel

#print axioms AuteKernel.R_ge
#print axioms AuteKernel.candidate_inj
#print axioms AuteKernel.family_exists
#print axioms AuteKernel.incident_range
#print axioms AuteKernel.core_sign
#print axioms AuteKernel.realize_candidate
#print axioms AuteKernel.attainable_family
#print axioms AuteKernel.greedy_totals
#print axioms AuteKernel.low_empty
#print axioms AuteKernel.restriction_feasible
#print axioms AuteKernel.back_sub_cover
#print axioms AuteKernel.independent_core_neighbors
#print axioms AuteKernel.extension_proper
#print axioms AuteKernel.proper_iff_core
#print axioms AuteKernel.pendantN_mem
#print axioms AuteKernel.pendant_count
#print axioms AuteKernel.reduced_equivalence
#print axioms AuteKernel.pendant_vertex_card
#print axioms AuteKernel.peel
#print axioms AuteKernel.peel_vertex_bound
#print axioms AuteKernel.quadratic_bound
#print axioms AuteKernel.within_mem
#print axioms AuteKernel.within_image
#print axioms AuteKernel.within_card
#print axioms AuteKernel.within_sum
#print axioms AuteKernel.sum_split
#print axioms AuteKernel.origCore_card
#print axioms AuteKernel.origAttach_degree
#print axioms AuteKernel.restrict_total
#print axioms AuteKernel.restrict_ext_total
#print axioms AuteKernel.original_to_decomp
#print axioms AuteKernel.merge_core
#print axioms AuteKernel.merge_cross
#print axioms AuteKernel.decomp_to_original
#print axioms AuteKernel.decomposition_equivalence
#print axioms AuteKernel.original_peel
#print axioms AuteKernel.quadratic_kernel
#print axioms AuteKernel.assembled_cover
#print axioms AuteKernel.assembled_cover_card
#print axioms AuteKernel.assembled_sum_core
#print axioms AuteKernel.assembled_sum_external
#print axioms AuteKernel.assembled_forward
#print axioms AuteKernel.assembled_backward
#print axioms AuteKernel.assembled_equivalence
#print axioms AuteKernel.quadratic_kernel_graph
#print axioms AuteKernel.alphabet_extrema
#print axioms AuteKernel.singleton_sum
#print axioms AuteKernel.singleton_iff
#print axioms AuteKernel.singleton_zero_iff
#print axioms AuteKernel.singleton_nonzero_iff
