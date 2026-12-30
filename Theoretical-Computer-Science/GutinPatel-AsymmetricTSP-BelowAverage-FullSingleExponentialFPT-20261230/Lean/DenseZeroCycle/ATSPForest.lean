import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Logic.Function.Iterate
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.SDiff
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum

namespace ATSPForest
open Finset
open scoped BigOperators
noncomputable section
variable {V : Type*} [Fintype V] [DecidableEq V]

def next {n : ℕ} (i : Fin n) : Fin n :=
  if h:i.val+1<n then ⟨i.val+1,h⟩ else ⟨0,by have :=i.isLt; omega⟩

theorem next_val {n : ℕ} (i : Fin n) : (next i).val=if i.val+1<n then i.val+1 else 0 := by
  unfold next
  split <;> rfl

theorem next_injective (n : ℕ) : Function.Injective (@next n) := by
  intro i j h
  have he := congrArg Fin.val h
  rw [next_val,next_val] at he
  apply Fin.ext
  have hi := i.isLt
  have hj := j.isLt
  split at he <;> split at he <;> omega

def nextEquiv (n : ℕ) : Fin n≃Fin n :=
  Equiv.ofBijective next ((Fintype.bijective_iff_injective_and_card _).mpr ⟨next_injective n,rfl⟩)

def tourSucc (e : Fin (Fintype.card V)≃V) : V≃V :=
  (e.symm.trans (nextEquiv _)).trans e

omit [DecidableEq V] in
theorem tourSucc_apply (e : Fin (Fintype.card V)≃V) (i : Fin (Fintype.card V)) :
    tourSucc e (e i)=e (next i) := by simp [tourSucc,nextEquiv]

theorem closed_next_walk {n : ℕ} (A : Set (Fin n)) (hc : ∀ i∈A,next i∈A)
    (i : Fin n) (hi : i∈A) (k : ℕ) (hk : i.val+k<n) :
    (⟨i.val+k,hk⟩:Fin n)∈A := by
  induction k with
  | zero => simpa using hi
  | succ k ih =>
    have hk' : i.val+k<n := by omega
    let j : Fin n := ⟨i.val+k,hk'⟩
    have hj : j∈A := ih hk'
    have he : next j=(⟨i.val+(k+1),hk⟩:Fin n) := by
      apply Fin.ext
      rw [next_val]
      change (if i.val+k+1<n then i.val+k+1 else 0)=i.val+(k+1)
      rw [if_pos (by omega)]
      omega
    exact he▸hc j hj

theorem closed_next_all {n : ℕ} (A : Set (Fin n)) (hne : A.Nonempty)
    (hc : ∀ i∈A,next i∈A) : A=Set.univ := by
  obtain ⟨i,hi⟩ := hne
  have hn : 0<n := by have :=i.isLt; omega
  let last : Fin n := ⟨n-1,by omega⟩
  have hlast : last∈A := by
    have he : (⟨i.val+(n-1-i.val),by have :=i.isLt; omega⟩:Fin n)=last := Fin.ext (by
      change i.val+(n-1-i.val)=n-1
      have :=i.isLt
      omega)
    exact he ▸ closed_next_walk A hc i hi (n-1-i.val) (by have :=i.isLt; omega)
  let z : Fin n := ⟨0,hn⟩
  have hzero : z∈A := by
    have he : next last=z := by
      apply Fin.ext
      rw [next_val]
      change (if n-1+1<n then n-1+1 else 0)=0
      rw [if_neg (by omega)]
    exact he ▸ hc last hlast
  ext j
  constructor
  · intro; exact Set.mem_univ _
  · intro _
    have he : (⟨z.val+j.val,by simp [z]⟩:Fin n)=j := Fin.ext (by simp [z])
    exact he ▸ closed_next_walk A hc z hzero j.val (by simp [z])

omit [DecidableEq V] in
theorem tour_closed_all (e : Fin (Fintype.card V)≃V) (A : Set V) (hne : A.Nonempty)
    (hc : ∀ v∈A,tourSucc e v∈A) : A=Set.univ := by
  let S := {i : Fin (Fintype.card V) | e i∈A}
  have hs : S.Nonempty := by
    obtain ⟨v,hv⟩ := hne
    exact ⟨e.symm v,by simpa [S] using hv⟩
  have hsc : ∀ i∈S,next i∈S := by
    intro i hi
    change e (next i)∈A
    rw [←tourSucc_apply e i]
    exact hc (e i) hi
  have hAll := closed_next_all S hs hsc
  ext v
  constructor
  · intro; exact Set.mem_univ _
  · intro _
    have hh : e.symm v∈S := by rw [hAll]; exact Set.mem_univ _
    simpa [S] using hh

def kept (σ : V≃V) (S : Finset V) : Finset V :=
  univ.filter (fun v=>v∈S ∨ σ v∈S)

def keptArcs (σ : V≃V) (S : Finset V) : Finset (V×V) :=
  (kept σ S).image (fun v=>(v,σ v))

theorem kept_card (σ : V≃V) (S : Finset V) : (kept σ S).card≤2*S.card := by
  have hsub : kept σ S⊆S∪S.image σ.symm := by
    intro v hv
    rcases (mem_filter.mp hv).2 with h|h
    · exact mem_union.mpr (Or.inl h)
    · exact mem_union.mpr (Or.inr (mem_image.mpr ⟨σ v,h,σ.symm_apply_apply v⟩))
  have hh := card_le_card hsub
  have h2 := card_union_le S (S.image σ.symm)
  rw [card_image_of_injective _ σ.symm.injective] at h2
  omega

theorem keptArcs_card (σ : V≃V) (S : Finset V) : (keptArcs σ S).card≤2*S.card := by
  unfold keptArcs
  rw [card_image_of_injective _ (fun _ _ h=>congrArg Prod.fst h)]
  exact kept_card σ S

theorem missing_arc_exists (σ : V≃V) (S : Finset V) (h : 2*S.card<Fintype.card V) :
    ∃ v,v∉S ∧ σ v∉S := by
  classical
  by_contra! hn
  let X := (univ : Finset V)\S
  have hsub : X.image σ⊆S := by
    intro y hy
    obtain ⟨v,hv,rfl⟩ := mem_image.mp hy
    exact hn v (mem_sdiff.mp hv).2
  have hh := card_le_card hsub
  rw [card_image_of_injective _ σ.injective] at hh
  have hX : X.card=Fintype.card V-S.card := by simp [X,card_sdiff_of_subset (subset_univ S)]
  omega

theorem no_retained_cycle (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (h : 2*S.card<Fintype.card V) :
    ¬∃ A : Set V,A.Nonempty ∧ (∀ v∈A,v∈kept (tourSucc e) S ∧ tourSucc e v∈A) := by
  rintro ⟨A,hA,hclosed⟩
  obtain ⟨v,hv,hv'⟩ := missing_arc_exists (tourSucc e) S h
  have hAll := tour_closed_all e A hA (fun v hv=>(hclosed v hv).2)
  have hmem := (hclosed v (by rw [hAll]; exact Set.mem_univ _)).1
  exact ((mem_filter.mp hmem).2).elim hv hv'

theorem saturated_special (σ : V≃V) (S : Finset V) (v : V) (hv : v∈S) :
    v∈kept σ S ∧ σ.symm v∈kept σ S := by
  exact ⟨mem_filter.mpr ⟨mem_univ _,Or.inl hv⟩,
    mem_filter.mpr ⟨mem_univ _,Or.inr (by simpa using hv)⟩⟩

theorem unsaturated_endpoint_outside (σ : V≃V) (S : Finset V) (v : V)
    (h : v∉kept σ S ∨ σ.symm v∉kept σ S) : v∉S := by
  intro hv
  exact h.elim (fun h=>h (saturated_special σ S v hv).1) (fun h=>h (saturated_special σ S v hv).2)

def usedOutside (σ : V≃V) (S : Finset V) : Finset V :=
  univ.filter (fun v=>v∉S ∧ (v∈kept σ S ∨ σ.symm v∈kept σ S))

theorem usedOutside_card (σ : V≃V) (S : Finset V) : (usedOutside σ S).card≤2*S.card := by
  have hsub : usedOutside σ S⊆S.image σ ∪ S.image σ.symm := by
    intro v hv
    obtain ⟨hn,hh⟩ := (mem_filter.mp hv).2
    rcases hh with hh|hh
    · have hp := ((mem_filter.mp hh).2).resolve_left hn
      exact mem_union.mpr (Or.inr (mem_image.mpr ⟨σ v,hp,σ.symm_apply_apply v⟩))
    · have hp : σ.symm v∈S := ((mem_filter.mp hh).2).resolve_right (by simpa using hn)
      exact mem_union.mpr (Or.inl (mem_image.mpr ⟨σ.symm v,hp,σ.apply_symm_apply v⟩))
  have hh := card_le_card hsub
  have hh' := card_union_le (S.image σ) (S.image σ.symm)
  rw [card_image_of_injective _ σ.injective,card_image_of_injective _ σ.symm.injective] at hh'
  omega

def cost (σ : V≃V) (w : V→V→ℤ) := ∑ v:V,w v (σ v)

def partialCost (σ : V≃V) (S : Finset V) (w : V→V→ℤ) := ∑ v∈kept σ S,w v (σ v)

theorem partialCost_le (σ : V≃V) (S : Finset V) (w : V→V→ℤ)
    (h : ∀ u v,u∉S→v∉S→0≤w u v) : partialCost σ S w≤cost σ w := by
  unfold partialCost cost
  apply sum_le_sum_of_subset_of_nonneg (subset_univ _)
  intro v hv hn
  have hh : ¬(v∈S ∨ σ v∈S) := fun he=>hn (mem_filter.mpr ⟨mem_univ _,he⟩)
  exact h v (σ v) (fun hv=>hh (Or.inl hv)) (fun hv=>hh (Or.inr hv))

theorem special_set_forest (e : Fin (Fintype.card V)≃V) (S : Finset V) (w : V→V→ℤ)
    (hsize : 2*S.card<Fintype.card V) (hnonneg : ∀ u v,u∉S→v∉S→0≤w u v) :
    (keptArcs (tourSucc e) S).card≤2*S.card ∧
    (usedOutside (tourSucc e) S).card≤2*S.card ∧
    (∀ v∈S,v∈kept (tourSucc e) S ∧ (tourSucc e).symm v∈kept (tourSucc e) S) ∧
    (¬∃ A : Set V,A.Nonempty ∧ (∀ v∈A,v∈kept (tourSucc e) S ∧ tourSucc e v∈A)) ∧
    partialCost (tourSucc e) S w≤cost (tourSucc e) w :=
  ⟨keptArcs_card _ _,usedOutside_card _ _,saturated_special _ _,no_retained_cycle e S hsize,
    partialCost_le _ _ _ hnonneg⟩


theorem mem_keptArcs {σ : V≃V} {S : Finset V} (u v : V) :
    (u,v)∈keptArcs σ S ↔ u∈kept σ S ∧ v=σ u := by
  unfold keptArcs
  constructor
  · intro h
    obtain ⟨x,hx,he⟩ := mem_image.mp h
    have hxu : x=u := congrArg Prod.fst he
    subst x
    exact ⟨hx,(congrArg Prod.snd he).symm⟩
  · rintro ⟨hu,rfl⟩
    exact mem_image.mpr ⟨u,hu,rfl⟩

theorem partial_out_unique (σ : V≃V) (S : Finset V) (u v w : V)
    (hv : (u,v)∈keptArcs σ S) (hw : (u,w)∈keptArcs σ S) : v=w :=
  ((mem_keptArcs u v).mp hv).2.trans ((mem_keptArcs u w).mp hw).2.symm

theorem partial_in_unique (σ : V≃V) (S : Finset V) (u v w : V)
    (hv : (v,u)∈keptArcs σ S) (hw : (w,u)∈keptArcs σ S) : v=w :=
  σ.injective (((mem_keptArcs v u).mp hv).2.symm.trans ((mem_keptArcs w u).mp hw).2)

theorem retained_arc_incident_special (σ : V≃V) (S : Finset V) (u v : V)
    (h : (u,v)∈keptArcs σ S) : u∈S ∨ v∈S := by
  obtain ⟨hu,rfl⟩ := (mem_keptArcs u v).mp h
  exact (mem_filter.mp hu).2

theorem retained_cost_eq (σ : V≃V) (S : Finset V) (w : V→V→ℤ) :
    partialCost σ S w=∑ p∈keptArcs σ S,w p.1 p.2 := by
  unfold partialCost keptArcs
  rw [sum_image (fun a _ b _ h=>congrArg Prod.fst h)]

section Blocks

open Function

def starts (σ : V≃V) (S : Finset V) : Finset V := univ.filter (fun v=>σ.symm v∉kept σ S)
def ends (σ : V≃V) (S : Finset V) : Finset V := univ\kept σ S

theorem starts_image (σ : V≃V) (S : Finset V) : starts σ S=(ends σ S).image σ := by
  ext v
  constructor
  · intro hv
    exact mem_image.mpr ⟨σ.symm v,mem_sdiff.mpr ⟨mem_univ _,(mem_filter.mp hv).2⟩,σ.apply_symm_apply v⟩
  · intro hv
    obtain ⟨u,hu,rfl⟩ := mem_image.mp hv
    exact mem_filter.mpr ⟨mem_univ _,by simpa using (mem_sdiff.mp hu).2⟩

theorem starts_count (σ : V≃V) (S : Finset V) : (starts σ S).card=Fintype.card V-(kept σ S).card := by
  rw [starts_image,card_image_of_injective _ σ.injective]
  simp [ends,card_sdiff_of_subset (subset_univ _)]

theorem exit_exists (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) (v : V) :
    ∃ k,((tourSucc e : V→V)^[k]) v∉kept (tourSucc e) S := by
  classical
  by_contra! h
  let σ : V→V := tourSucc e
  let A : Set V := {x | ∃ k : ℕ,(σ^[k]) v=x}
  have hA : A.Nonempty := ⟨v,0,rfl⟩
  apply no_retained_cycle e S hsize
  refine ⟨A,hA,?_⟩
  intro x hx
  obtain ⟨k,rfl⟩ := hx
  exact ⟨h k,k+1,Function.iterate_succ_apply' σ k v⟩

abbrev Block (e : Fin (Fintype.card V)≃V) (S : Finset V) := ↥(starts (tourSucc e) S)

def length (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) (b : Block e S) : ℕ := by
  classical
  exact Nat.find (exit_exists e S hsize b.val)

def head (e : Fin (Fintype.card V)≃V) (S : Finset V) (b : Block e S) : V := b.val

def tail (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) (b : Block e S) : V :=
  ((tourSucc e : V→V)^[length e S hsize b]) b.val

theorem before_exit (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) (b : Block e S) (k : ℕ) (hk : k<length e S hsize b) :
    ((tourSucc e : V→V)^[k]) b.val∈kept (tourSucc e) S := by
  classical
  by_contra hn
  have hh := Nat.find_min' (exit_exists e S hsize b.val) hn
  change k< Nat.find (exit_exists e S hsize b.val) at hk
  omega

theorem tail_is_end (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) (b : Block e S) :
    tail e S hsize b∉kept (tourSucc e) S := by
  classical
  exact Nat.find_spec (exit_exists e S hsize b.val)

theorem head_outside (e : Fin (Fintype.card V)≃V) (S : Finset V) (b : Block e S) :
    head e S b∉S := fun h=> (mem_filter.mp b.property).2 (saturated_special _ _ _ h).2

theorem tail_outside (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) (b : Block e S) :
    tail e S hsize b∉S := fun h=>tail_is_end e S hsize b (saturated_special _ _ _ h).1

theorem head_injective (e : Fin (Fintype.card V)≃V) (S : Finset V) :
    Function.Injective (head e S) := fun _ _ h=>Subtype.ext h

theorem tail_eq_of_length_le (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) (a b : Block e S)
    (hl : length e S hsize a≤length e S hsize b)
    (he : tail e S hsize a=tail e S hsize b) : a=b := by
  let σ := tourSucc e
  let m := length e S hsize a
  let n := length e S hsize b
  change m≤n at hl
  change ((σ : V→V)^[m]) a.val=((σ : V→V)^[n]) b.val at he
  have he' : a.val=((σ : V→V)^[n-m]) b.val := by
    rw [←Nat.add_sub_of_le hl,Function.iterate_add_apply] at he
    exact (σ.injective.iterate m) he
  by_cases heq : m=n
  · rw [heq,Nat.sub_self,Function.iterate_zero_apply] at he'
    exact Subtype.ext he'
  · have hk : n-m-1<n := by omega
    have hpred := before_exit e S hsize b (n-m-1) hk
    have hstep : σ (((σ : V→V)^[n-m-1]) b.val)=a.val := by
      rw [←Function.iterate_succ_apply' (σ : V→V) (n-m-1) b.val,show (n-m-1).succ=n-m by omega]
      exact he'.symm
    have hp : σ.symm a.val=((σ : V→V)^[n-m-1]) b.val := by rw [←hstep,σ.symm_apply_apply]
    have hn := (mem_filter.mp a.property).2
    change σ.symm a.val∉kept σ S at hn
    exact False.elim (hn (hp.symm ▸ hpred))

theorem tail_injective (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) : Function.Injective (tail e S hsize) := by
  intro a b he
  rcases le_total (length e S hsize a) (length e S hsize b) with hl|hl
  · exact tail_eq_of_length_le e S hsize a b hl he
  · exact (tail_eq_of_length_le e S hsize b a hl he.symm).symm

theorem cross_head_tail (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) (a b : Block e S) (hne : a≠b) :
    tail e S hsize a≠head e S b := by
  intro he
  let k := length e S hsize a
  let σ := tourSucc e
  change ((σ : V→V)^[k]) a.val=b.val at he
  by_cases hk : k=0
  · rw [hk,Function.iterate_zero_apply] at he
    exact hne (Subtype.ext he)
  · have hp : σ (((σ : V→V)^[k-1]) a.val)=b.val := by
      rw [←Function.iterate_succ_apply' (σ : V→V) (k-1) a.val,show (k-1).succ=k by omega]
      exact he
    have hpred : σ.symm b.val=((σ : V→V)^[k-1]) a.val := by rw [←hp,σ.symm_apply_apply]
    have hh := before_exit e S hsize a (k-1) (show k-1<k by omega)
    have hn := (mem_filter.mp b.property).2
    change σ.symm b.val∉kept σ S at hn
    exact hn (hpred.symm ▸ hh)

theorem exact_block_count (e : Fin (Fintype.card V)≃V) (S : Finset V) :
    Fintype.card (Block e S)=Fintype.card V-(keptArcs (tourSucc e) S).card := by
  rw [Fintype.card_coe,starts_count]
  unfold keptArcs
  rw [card_image_of_injective _ (fun _ _ h=>congrArg Prod.fst h)]

theorem inverse_closed_all (e : Fin (Fintype.card V)≃V) (A : Set V) (hne : A.Nonempty)
    (hc : ∀ v∈A,(tourSucc e).symm v∈A) : A=Set.univ := by
  classical
  let σ := tourSucc e
  let F : Finset V := univ.filter (fun v=>v∈A)
  have hsub : F.image σ.symm⊆F := by
    intro v hv
    obtain ⟨u,hu,rfl⟩ := mem_image.mp hv
    exact mem_filter.mpr ⟨mem_univ _,hc u (mem_filter.mp hu).2⟩
  have he : F.image σ.symm=F := eq_of_subset_of_card_le hsub (by rw [card_image_of_injective _ σ.symm.injective])
  apply tour_closed_all e A hne
  intro v hv
  have hh : v∈F.image σ.symm := by rw [he]; exact mem_filter.mpr ⟨mem_univ _,hv⟩
  obtain ⟨u,hu,huv⟩ := mem_image.mp hh
  have he' : σ v=u := by rw [←huv,σ.apply_symm_apply]
  exact he'.symm ▸ (mem_filter.mp hu).2

def pathPoint (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) (b : Block e S) (k : Fin (length e S hsize b+1)) : V :=
  ((tourSucc e : V→V)^[k.val]) b.val

theorem pathPoint_exists (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) (v : V) :
    ∃ b : Block e S,∃ k : Fin (length e S hsize b+1),pathPoint e S hsize b k=v := by
  classical
  let σ := tourSucc e
  let A : Set V := {x | ∃ b : Block e S,∃ k : Fin (length e S hsize b+1),pathPoint e S hsize b k=x}
  have hnext (x : V) (hx : x∈A) (hkeep : x∈kept σ S) : σ x∈A := by
    obtain ⟨b,k,rfl⟩ := hx
    have hk : k.val<length e S hsize b := by
      by_contra! hn
      have he : k.val=length e S hsize b := by have :=k.isLt; omega
      change ((σ : V→V)^[k.val]) b.val∈kept σ S at hkeep
      rw [he] at hkeep
      exact tail_is_end e S hsize b hkeep
    refine ⟨b,⟨k.val+1,by omega⟩,?_⟩
    unfold pathPoint
    exact Function.iterate_succ_apply' (σ : V→V) k.val b.val
  have hstart (x : V) (hx : x∈starts σ S) : x∈A := ⟨⟨x,hx⟩,⟨0,by omega⟩,rfl⟩
  by_contra hv
  have hne : (Aᶜ : Set V).Nonempty := ⟨v,hv⟩
  have hclosed : ∀ x∈(Aᶜ : Set V),σ.symm x∈(Aᶜ : Set V) := by
    intro x hx hp
    have hs : x∉starts σ S := fun h=>hx (hstart x h)
    have hkeep : σ.symm x∈kept σ S := by
      by_contra hn
      exact hs (mem_filter.mpr ⟨mem_univ _,hn⟩)
    have hh := hnext (σ.symm x) hp hkeep
    rw [σ.apply_symm_apply] at hh
    exact hx hh
  have hAll := inverse_closed_all e Aᶜ hne hclosed
  obtain ⟨x,hx,hx'⟩ := missing_arc_exists σ S hsize
  have hkeep : x∉kept σ S := by simp [kept,hx,hx']
  have hs : σ x∈starts σ S := mem_filter.mpr ⟨mem_univ _,by simpa using hkeep⟩
  have hbad : σ x∈(Aᶜ : Set V) := by rw [hAll]; exact Set.mem_univ _
  exact hbad (hstart _ hs)

theorem pathPoint_eq_of_le (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) (a b : Block e S)
    (i : Fin (length e S hsize a+1)) (j : Fin (length e S hsize b+1))
    (hl : i.val≤j.val) (he : pathPoint e S hsize a i=pathPoint e S hsize b j) :
    a=b ∧ i.val=j.val := by
  let σ := tourSucc e
  change ((σ : V→V)^[i.val]) a.val=((σ : V→V)^[j.val]) b.val at he
  have he' : a.val=((σ : V→V)^[j.val-i.val]) b.val := by
    rw [←Nat.add_sub_of_le hl,Function.iterate_add_apply] at he
    exact (σ.injective.iterate i.val) he
  by_cases heq : i.val=j.val
  · rw [heq,Nat.sub_self,Function.iterate_zero_apply] at he'
    exact ⟨Subtype.ext he',heq⟩
  · have hk : j.val-i.val-1<length e S hsize b := by have :=j.isLt; omega
    have hpred := before_exit e S hsize b (j.val-i.val-1) hk
    have hstep : σ (((σ : V→V)^[j.val-i.val-1]) b.val)=a.val := by
      rw [←Function.iterate_succ_apply' (σ : V→V) (j.val-i.val-1) b.val,
        show (j.val-i.val-1).succ=j.val-i.val by omega]
      exact he'.symm
    have hp : σ.symm a.val=((σ : V→V)^[j.val-i.val-1]) b.val := by rw [←hstep,σ.symm_apply_apply]
    have hn := (mem_filter.mp a.property).2
    change σ.symm a.val∉kept σ S at hn
    exact False.elim (hn (hp.symm ▸ hpred))

theorem pathPoint_injective (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) :
    Function.Injective (fun a : Σ b : Block e S,Fin (length e S hsize b+1)=>pathPoint e S hsize a.1 a.2) := by
  rintro ⟨a,i⟩ ⟨b,j⟩ he
  have h : a=b ∧ i.val=j.val := by
    rcases le_total i.val j.val with hl|hl
    · exact pathPoint_eq_of_le e S hsize a b i j hl he
    · obtain ⟨h1,h2⟩ := pathPoint_eq_of_le e S hsize b a j i hl he.symm
      exact ⟨h1.symm,h2.symm⟩
  obtain ⟨rfl,h⟩ := h
  have he' : i=j := Fin.ext h
  subst j
  rfl

def pathPartition (e : Fin (Fintype.card V)≃V) (S : Finset V)
    (hsize : 2*S.card<Fintype.card V) : (Σ b : Block e S,Fin (length e S hsize b+1))≃V :=
  Equiv.ofBijective (fun a=>pathPoint e S hsize a.1 a.2)
    ⟨pathPoint_injective e S hsize,fun v=>by obtain ⟨b,k,h⟩:=pathPoint_exists e S hsize v; exact ⟨⟨b,k⟩,h⟩⟩

section Join

variable (e : Fin (Fintype.card V)≃V) (S : Finset V) (hsize : 2*S.card<Fintype.card V)

abbrev PathIndex := Σ b : Block e S,Fin (length e S hsize b+1)

def joinNext (σB : Block e S≃Block e S) (a : PathIndex e S hsize) : PathIndex e S hsize :=
  if hk:a.2.val<length e S hsize a.1 then ⟨a.1,⟨a.2.val+1,by omega⟩⟩
  else ⟨σB a.1,⟨0,by omega⟩⟩

theorem joinNext_inj (σB : Block e S≃Block e S) : Function.Injective (joinNext e S hsize σB) := by
  rintro ⟨a,i⟩ ⟨b,j⟩ he
  unfold joinNext at he
  split at he <;> split at he
  · have hab := congrArg Sigma.fst he
    dsimp only at hab
    subst b
    have hval := congrArg (fun x : PathIndex e S hsize=>x.2.val) he
    dsimp only at hval
    have hij : i=j := Fin.ext (by omega)
    subst j; rfl
  · have hval := congrArg (fun x : PathIndex e S hsize=>x.2.val) he
    dsimp only at hval
    omega
  · have hval := congrArg (fun x : PathIndex e S hsize=>x.2.val) he
    dsimp only at hval
    omega
  · rename_i hi hj
    have hab := congrArg Sigma.fst he
    dsimp only at hab
    have he' := σB.injective hab
    subst b
    change ¬i.val<length e S hsize a at hi
    change ¬j.val<length e S hsize a at hj
    have hij : i=j := Fin.ext (by have :=i.isLt; have :=j.isLt; omega)
    subst j; rfl

theorem joinNext_surj (σB : Block e S≃Block e S) : Function.Surjective (joinNext e S hsize σB) := by
  rintro ⟨b,j⟩
  by_cases hj : 0<j.val
  · let i : Fin (length e S hsize b+1) := ⟨j.val-1,by have :=j.isLt; omega⟩
    refine ⟨⟨b,i⟩,?_⟩
    have hi : i.val<length e S hsize b := by dsimp [i]; have :=j.isLt; omega
    have he : (⟨i.val+1,by have :=i.isLt; omega⟩ : Fin (length e S hsize b+1))=j := Fin.ext (by dsimp [i]; omega)
    simp [joinNext,hi,he]
  · let a := σB.symm b
    let i : Fin (length e S hsize a+1) := ⟨length e S hsize a,by omega⟩
    refine ⟨⟨a,i⟩,?_⟩
    have hi : ¬i.val<length e S hsize a := by simp [i]
    have he : j=0 := Fin.ext (show j.val=0 by omega)
    subst j
    rw [joinNext,dif_neg hi]
    apply Sigma.ext (σB.apply_symm_apply b)
    exact (Fin.heq_ext_iff (congrArg (fun c=>length e S hsize c+1) (σB.apply_symm_apply b))).mpr rfl

def joinEquiv (σB : Block e S≃Block e S) : PathIndex e S hsize≃PathIndex e S hsize :=
  Equiv.ofBijective (joinNext e S hsize σB) ⟨joinNext_inj e S hsize σB,joinNext_surj e S hsize σB⟩

def joinedSucc (σB : Block e S≃Block e S) : V≃V :=
  ((pathPartition e S hsize).symm.trans (joinEquiv e S hsize σB)).trans (pathPartition e S hsize)

theorem joinedSucc_on_index (σB : Block e S≃Block e S) (a : PathIndex e S hsize) :
    joinedSucc e S hsize σB (pathPartition e S hsize a)=pathPartition e S hsize (joinNext e S hsize σB a) := by
  simp [joinedSucc,joinEquiv]

theorem joinedSucc_internal (σB : Block e S≃Block e S) (b : Block e S)
    (i : Fin (length e S hsize b+1)) (hi : i.val<length e S hsize b) :
    joinedSucc e S hsize σB (pathPoint e S hsize b i)=tourSucc e (pathPoint e S hsize b i) := by
  change joinedSucc e S hsize σB (pathPartition e S hsize ⟨b,i⟩)=_
  rw [joinedSucc_on_index]
  simp only [joinNext,hi,dif_pos]
  change ((tourSucc e : V→V)^[i.val+1]) b.val=tourSucc e (((tourSucc e : V→V)^[i.val]) b.val)
  exact Function.iterate_succ_apply' _ _ _

theorem joinedSucc_tail (σB : Block e S≃Block e S) (b : Block e S) :
    joinedSucc e S hsize σB (tail e S hsize b)=head e S (σB b) := by
  let i : Fin (length e S hsize b+1) := ⟨length e S hsize b,by omega⟩
  change joinedSucc e S hsize σB (pathPartition e S hsize ⟨b,i⟩)=_
  rw [joinedSucc_on_index]
  simp only [joinNext,i,lt_self_iff_false,dif_neg,not_false_eq_true]
  rfl

theorem joinedSucc_kept (σB : Block e S≃Block e S) (v : V) (hv : v∈kept (tourSucc e) S) :
    joinedSucc e S hsize σB v=tourSucc e v := by
  obtain ⟨b,i,rfl⟩ := pathPoint_exists e S hsize v
  have hi : i.val<length e S hsize b := by
    by_contra! hh
    have he : i.val=length e S hsize b := by have :=i.isLt; omega
    change ((tourSucc e : V→V)^[i.val]) b.val∈kept (tourSucc e) S at hv
    rw [he] at hv
    exact tail_is_end e S hsize b hv
  exact joinedSucc_internal e S hsize σB b i hi

theorem joinedSucc_omitted_zero (σB : Block e S≃Block e S) (w : V→V→ℤ)
    (hz : ∀ b,w (tail e S hsize b) (head e S (σB b))=0) (v : V)
    (hv : v∉kept (tourSucc e) S) : w v (joinedSucc e S hsize σB v)=0 := by
  obtain ⟨b,i,rfl⟩ := pathPoint_exists e S hsize v
  have hi : i.val=length e S hsize b := by
    by_contra! hh
    have hlt : i.val<length e S hsize b := by have :=i.isLt; omega
    exact hv (before_exit e S hsize b i.val hlt)
  have he : pathPoint e S hsize b i=tail e S hsize b := by unfold pathPoint tail; rw [hi]
  rw [he,joinedSucc_tail]
  exact hz b

theorem joined_cost_exact (σB : Block e S≃Block e S) (w : V→V→ℤ)
    (hz : ∀ b,w (tail e S hsize b) (head e S (σB b))=0) :
    cost (joinedSucc e S hsize σB) w=partialCost (tourSucc e) S w := by
  unfold cost partialCost
  calc
    _=∑ v∈kept (tourSucc e) S,w v (joinedSucc e S hsize σB v) := by
      symm
      exact sum_subset (subset_univ _) (fun v _ hn=>joinedSucc_omitted_zero e S hsize σB w hz v hn)
    _=_ := sum_congr rfl (fun v hv=>by rw [joinedSucc_kept e S hsize σB v hv])

theorem joined_forward (σB : Block e S≃Block e S) (A : Set V)
    (hc : ∀ v∈A,joinedSucc e S hsize σB v∈A)
    (b : Block e S) (i : Fin (length e S hsize b+1)) (hi : pathPoint e S hsize b i∈A)
    (k : ℕ) (hk : i.val+k≤length e S hsize b) :
    pathPoint e S hsize b ⟨i.val+k,by omega⟩∈A := by
  induction k with
  | zero => simpa using hi
  | succ k ih =>
    have hk' : i.val+k≤length e S hsize b := by omega
    let j : Fin (length e S hsize b+1) := ⟨i.val+k,by omega⟩
    have hj : pathPoint e S hsize b j∈A := ih hk'
    have hstep := hc _ hj
    rw [joinedSucc_internal e S hsize σB b j (show j.val<length e S hsize b by dsimp [j]; omega)] at hstep
    change tourSucc e (((tourSucc e : V→V)^[i.val+k]) b.val)∈A at hstep
    change ((tourSucc e : V→V)^[i.val+(k+1)]) b.val∈A
    rw [show i.val+(k+1)=(i.val+k).succ by omega,Function.iterate_succ_apply']
    exact hstep

theorem joined_reach_next_head (σB : Block e S≃Block e S) (A : Set V)
    (hc : ∀ v∈A,joinedSucc e S hsize σB v∈A)
    (b : Block e S) (i : Fin (length e S hsize b+1)) (hi : pathPoint e S hsize b i∈A) :
    head e S (σB b)∈A := by
  have hk : i.val+(length e S hsize b-i.val)≤length e S hsize b := by have :=i.isLt; omega
  have hh := joined_forward e S hsize σB A hc b i hi (length e S hsize b-i.val) hk
  have he : i.val+(length e S hsize b-i.val)=length e S hsize b := by have :=i.isLt; omega
  change ((tourSucc e : V→V)^[i.val+(length e S hsize b-i.val)]) b.val∈A at hh
  rw [he] at hh
  have hj := hc (tail e S hsize b) hh
  rwa [joinedSucc_tail] at hj

theorem joined_closed_all (order : Fin (Fintype.card (Block e S))≃Block e S) (A : Set V)
    (hne : A.Nonempty) (hc : ∀ v∈A,joinedSucc e S hsize (tourSucc order) v∈A) : A=Set.univ := by
  let σB := tourSucc order
  let Heads : Set (Block e S) := {b | head e S b∈A}
  have hHeads : Heads.Nonempty := by
    obtain ⟨v,hv⟩ := hne
    obtain ⟨b,i,rfl⟩ := pathPoint_exists e S hsize v
    exact ⟨σB b,joined_reach_next_head e S hsize σB A hc b i hv⟩
  have hcHeads : ∀ b∈Heads,σB b∈Heads := by
    intro b hb
    exact joined_reach_next_head e S hsize σB A hc b ⟨0,by omega⟩ hb
  have hfull := tour_closed_all order Heads hHeads hcHeads
  ext v
  constructor
  · intro; exact Set.mem_univ _
  · intro _
    obtain ⟨b,i,rfl⟩ := pathPoint_exists e S hsize v
    have hb : b∈Heads := by rw [hfull]; exact Set.mem_univ _
    have hpoint := joined_forward e S hsize σB A hc b ⟨0,by omega⟩ hb i.val (by change 0+i.val≤length e S hsize b; have :=i.isLt; omega)
    simpa using hpoint

theorem completion_from_block_order (order : Fin (Fintype.card (Block e S))≃Block e S)
    (w : V→V→ℤ) (hz : ∀ b,w (tail e S hsize b) (head e S (tourSucc order b))=0) :
    ∃ σ : V≃V,
      (∀ A : Set V,A.Nonempty→(∀ v∈A,σ v∈A)→A=Set.univ) ∧
      (∀ v∈kept (tourSucc e) S,σ v=tourSucc e v) ∧
      cost σ w=partialCost (tourSucc e) S w :=
  ⟨joinedSucc e S hsize (tourSucc order),joined_closed_all e S hsize order,
    joinedSucc_kept e S hsize (tourSucc order),joined_cost_exact e S hsize (tourSucc order) w hz⟩

end Join
end Blocks

section Roles
variable {A R : Type*} [Fintype A] [Fintype R]

def relabel (special : A→V) (assign : R→V) : A⊕R→V :=
  Sum.elim special assign

omit [Fintype V] [DecidableEq V] [Fintype A] [Fintype R] in
theorem relabel_injective (special : A→V) (assign : R→V)
    (hs : Function.Injective special) (ha : Function.Injective assign)
    (hd : ∀ a r,special a≠assign r) : Function.Injective (relabel special assign) := by
  intro x y h
  cases x with
  | inl a =>
    cases y with
    | inl b => exact congrArg Sum.inl (hs h)
    | inr r => exact False.elim (hd a r h)
  | inr r =>
    cases y with
    | inl a => exact False.elim (hd a r h.symm)
    | inr q => exact congrArg Sum.inr (ha h)

def patternCost (P : (A⊕R)→(A⊕R)→Bool) (special : A→V) (assign : R→V) (w : V→V→ℤ) :=
  ∑ x:A⊕R,∑ y:A⊕R,if P x y then w (relabel special assign x) (relabel special assign y) else 0

def fixedCost (P : (A⊕R)→(A⊕R)→Bool) (special : A→V) (w : V→V→ℤ) :=
  ∑ a:A,∑ b:A,if P (.inl a) (.inl b) then w (special a) (special b) else 0

def roleCost (P : (A⊕R)→(A⊕R)→Bool) (special : A→V) (w : V→V→ℤ) (r : R) (x : V) :=
  (∑ a:A,if P (.inr r) (.inl a) then w x (special a) else 0)+
  (∑ a:A,if P (.inl a) (.inr r) then w (special a) x else 0)

omit [Fintype V] [DecidableEq V] in
theorem role_cost_exact (P : (A⊕R)→(A⊕R)→Bool) (special : A→V) (assign : R→V) (w : V→V→ℤ)
    (h : ∀ r q,P (.inr r) (.inr q)=false) :
    patternCost P special assign w=fixedCost P special w+∑ r:R,roleCost P special w r (assign r) := by
  unfold patternCost fixedCost roleCost
  simp only [Fintype.sum_sum_type,relabel,Sum.elim_inl,Sum.elim_inr,sum_add_distrib,h,Bool.false_eq_true,
    if_false]
  have he : (∑ a:A,∑ r:R,if P (.inl a) (.inr r) then w (special a) (assign r) else 0)=
      ∑ r:R,∑ a:A,if P (.inl a) (.inr r) then w (special a) (assign r) else 0 := sum_comm
  rw [he]
  simp [add_assoc]

omit [Fintype V] [DecidableEq V] in
theorem minimum_role_assignment_iff (P : (A⊕R)→(A⊕R)→Bool) (special : A→V) (w : V→V→ℤ)
    (h : ∀ r q,P (.inr r) (.inr q)=false) (eligible : (R→V)→Prop) (a : R→V) :
    (∀ b,eligible b→patternCost P special a w≤patternCost P special b w) ↔
      ∀ b,eligible b→(∑ r:R,roleCost P special w r (a r))≤∑ r:R,roleCost P special w r (b r) := by
  simp_rw [role_cost_exact P special _ w h]
  simp

end Roles
end
end ATSPForest
#print axioms ATSPForest.next_val
#print axioms ATSPForest.next_injective
#print axioms ATSPForest.tourSucc_apply
#print axioms ATSPForest.closed_next_walk
#print axioms ATSPForest.closed_next_all
#print axioms ATSPForest.tour_closed_all
#print axioms ATSPForest.kept_card
#print axioms ATSPForest.keptArcs_card
#print axioms ATSPForest.missing_arc_exists
#print axioms ATSPForest.no_retained_cycle
#print axioms ATSPForest.saturated_special
#print axioms ATSPForest.unsaturated_endpoint_outside
#print axioms ATSPForest.usedOutside_card
#print axioms ATSPForest.partialCost_le
#print axioms ATSPForest.special_set_forest
#print axioms ATSPForest.mem_keptArcs
#print axioms ATSPForest.partial_out_unique
#print axioms ATSPForest.partial_in_unique
#print axioms ATSPForest.retained_arc_incident_special
#print axioms ATSPForest.retained_cost_eq
#print axioms ATSPForest.starts_image
#print axioms ATSPForest.starts_count
#print axioms ATSPForest.exit_exists
#print axioms ATSPForest.before_exit
#print axioms ATSPForest.tail_is_end
#print axioms ATSPForest.head_outside
#print axioms ATSPForest.tail_outside
#print axioms ATSPForest.head_injective
#print axioms ATSPForest.tail_eq_of_length_le
#print axioms ATSPForest.tail_injective
#print axioms ATSPForest.cross_head_tail
#print axioms ATSPForest.exact_block_count
#print axioms ATSPForest.inverse_closed_all
#print axioms ATSPForest.pathPoint_exists
#print axioms ATSPForest.pathPoint_eq_of_le
#print axioms ATSPForest.pathPoint_injective
#print axioms ATSPForest.joinNext_inj
#print axioms ATSPForest.joinNext_surj
#print axioms ATSPForest.joinedSucc_on_index
#print axioms ATSPForest.joinedSucc_internal
#print axioms ATSPForest.joinedSucc_tail
#print axioms ATSPForest.joinedSucc_kept
#print axioms ATSPForest.joinedSucc_omitted_zero
#print axioms ATSPForest.joined_cost_exact
#print axioms ATSPForest.joined_forward
#print axioms ATSPForest.joined_reach_next_head
#print axioms ATSPForest.joined_closed_all
#print axioms ATSPForest.completion_from_block_order
#print axioms ATSPForest.relabel_injective
#print axioms ATSPForest.role_cost_exact
#print axioms ATSPForest.minimum_role_assignment_iff
