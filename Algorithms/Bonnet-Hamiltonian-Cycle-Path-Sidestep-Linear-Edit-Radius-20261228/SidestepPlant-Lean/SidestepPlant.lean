import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.VertexCover
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

set_option linter.unusedSectionVars false

namespace SidestepPlant
open Finset SimpleGraph
noncomputable section
variable {V I J : Type*} [Fintype V] [DecidableEq V] [Fintype I] [DecidableEq I]

def repSet (r : I→V) : Finset V := univ.image r
def block (p : V→I) (i : I) : Finset V := univ.filter (fun x=>p x=i)

@[simp] theorem mem_block (p : V→I) (i : I) (x : V) :
    x∈block p i ↔ p x=i := by simp [block]

theorem rep_injective {p : V→I} {r : I→V} (hr : Function.RightInverse r p) :
    Function.Injective r := by
  intro i j h
  have := congrArg p h
  simpa [hr i,hr j] using this

@[simp] theorem rep_card {p : V→I} {r : I→V} (hr : Function.RightInverse r p) :
    (repSet r).card=Fintype.card I := by
  rw [repSet,card_image_of_injective _ (rep_injective hr),card_univ]

theorem rep_mem (r : I→V) (i : I) : r i∈repSet r := by
  simp [repSet]

theorem rep_same_block {p : V→I} {r : I→V} (hr : Function.RightInverse r p)
    {x y : V} (hx : x∈repSet r) (hy : y∈repSet r) (h : p x=p y) : x=y := by
  obtain ⟨i,_,rfl⟩ := mem_image.mp hx
  obtain ⟨j,_,rfl⟩ := mem_image.mp hy
  rw [hr i,hr j] at h
  rw [h]

def plant (G : SimpleGraph V) (p : V→I) (r : I→V) : SimpleGraph V where
  Adj x y := x≠y ∧ (p x=p y ∨ (¬(x∈repSet r ∧ y∈repSet r) ∧ G.Adj x y))
  symm := by
    intro x y h
    rcases h with ⟨hne,h|⟨hr,hG⟩⟩
    · exact ⟨hne.symm,Or.inl h.symm⟩
    · exact ⟨hne.symm,Or.inr ⟨fun hh=>hr ⟨hh.2,hh.1⟩,hG.symm⟩⟩
  loopless := ⟨fun _ h=>h.1 rfl⟩

theorem plant_blocks_cliques (G : SimpleGraph V) (p : V→I) (r : I→V) (i : I) :
    (plant G p r).IsClique (block p i : Set V) := by
  intro x hx y hy hxy
  exact ⟨hxy,Or.inl ((mem_block p i x).mp hx |>.trans ((mem_block p i y).mp hy).symm)⟩

theorem plant_reps_independent {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) :
    (plant G p r).IsIndepSet (repSet r : Set V) := by
  rw [isIndepSet_iff]
  intro x hx y hy hxy hadj
  rcases hadj with ⟨_,h|⟨hn,_⟩⟩
  · exact hxy (rep_same_block hr hx hy h)
  · exact hn ⟨hx,hy⟩

theorem independent_card_le (G : SimpleGraph V) (p : V→I) (r : I→V)
    (s : Finset V) (hs : (plant G p r).IsIndepSet (s : Set V)) :
    s.card≤Fintype.card I := by
  rw [isIndepSet_iff] at hs
  have hi : Function.Injective (fun x:s=>p x.1) := by
    intro x y h
    apply Subtype.ext
    by_contra hn
    exact hs x.2 y.2 hn ⟨hn,Or.inl h⟩
  simpa using Fintype.card_le_of_injective _ hi

theorem reps_maximum_independent {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) :
    (plant G p r).IsMaximumIndepSet (repSet r) := by
  refine ⟨plant_reps_independent hr,?_⟩
  intro s hs
  rw [rep_card hr]
  exact independent_card_le G p r s hs

theorem exact_indepNum {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) :
    (plant G p r).indepNum=Fintype.card I := by
  apply le_antisymm
  · obtain ⟨s,hs,he⟩ := (plant G p r).exists_isNIndepSet_indepNum
    rw [←he]
    exact independent_card_le G p r s hs
  · rw [←rep_card hr]
    exact (plant_reps_independent (G:=G) hr).card_le_indepNum

def CliquePartition (G : SimpleGraph V) (f : V→J) : Prop :=
  ∀ x y, x≠y → f x=f y → G.Adj x y

def ProperColor (G : SimpleGraph V) (f : V→J) : Prop :=
  ∀ x y, G.Adj x y → f x≠f y

theorem plant_partition (G : SimpleGraph V) (p : V→I) (r : I→V) :
    CliquePartition (plant G p r) p := by
  intro x y hxy hp
  exact ⟨hxy,Or.inl hp⟩

theorem partition_count_lower [Fintype J] {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) (f : V→J) (hf : CliquePartition (plant G p r) f) :
    Fintype.card I≤Fintype.card J := by
  apply Fintype.card_le_of_injective (fun i=>f (r i))
  intro i j h
  by_contra hn
  have hne : r i≠r j := fun hh=>hn (rep_injective hr hh)
  have hadj := hf _ _ hne h
  have hs := plant_reps_independent (G:=G) hr
  rw [isIndepSet_iff] at hs
  exact hs (rep_mem r i) (rep_mem r j) hne hadj

theorem reps_complement_cover {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) :
    (plant G p r).IsVertexCover ((repSet r)ᶜ : Finset V) := by
  rw [coe_compl]
  exact isVertexCover_compl.mpr (plant_reps_independent hr)

theorem reps_complement_min_cover {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) (s : Finset V) (hs : (plant G p r).IsVertexCover s) :
    ((repSet r)ᶜ : Finset V).card≤s.card := by
  have hi : (plant G p r).IsIndepSet (sᶜ : Finset V) := by
    rw [coe_compl]
    exact isIndepSet_compl_iff_isVertexCover.mpr hs
  have h := independent_card_le G p r sᶜ hi
  rw [card_compl,rep_card hr]
  rw [card_compl] at h
  omega

def plantColor (G : SimpleGraph V) (p : V→I) (r : I→V) : SimpleGraph V :=
    (plant Gᶜ p r)ᶜ

theorem reps_maximum_clique {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) :
    (plantColor G p r).IsMaximumClique (repSet r) := by
  unfold plantColor
  rw [isMaximumClique_compl]
  exact reps_maximum_independent hr

theorem exact_cliqueNum {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) :
    (plantColor G p r).cliqueNum=Fintype.card I := by
  unfold plantColor
  rw [cliqueNum_compl]
  exact exact_indepNum hr

theorem plant_coloring (G : SimpleGraph V) (p : V→I) (r : I→V) :
    ProperColor (plantColor G p r) p := by
  intro x y hxy heq
  exact hxy.2 (plant_partition Gᶜ p r _ _ hxy.1 heq)

theorem coloring_count_lower [Fintype J] {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) (f : V→J) (hf : ProperColor (plantColor G p r) f) :
    Fintype.card I≤Fintype.card J := by
  apply partition_count_lower (G:=Gᶜ) hr f
  intro x y hn he
  by_contra h
  exact hf x y ⟨hn,h⟩ he

def edits (G H : SimpleGraph V) : SimpleGraph V := (G \ H) ⊔ (H \ G)

theorem edits_adj (G H : SimpleGraph V) (x y : V) :
    (edits G H).Adj x y ↔ (G.Adj x y ∧ ¬H.Adj x y) ∨ (H.Adj x y ∧ ¬G.Adj x y) := Iff.rfl

theorem edit_necessary (G : SimpleGraph V) (p : V→I) (r : I→V) {x y : V}
    (h : (edits G (plant G p r)).Adj x y) :
    x≠y ∧ (p x=p y ∨ (x∈repSet r ∧ y∈repSet r)) := by
  rw [edits_adj] at h
  rcases h with ⟨hg,hn⟩|⟨hp,hn⟩
  · refine ⟨hg.ne,?_⟩
    by_cases hp : p x=p y
    · exact Or.inl hp
    · right
      by_contra hh
      exact hn ⟨hg.ne,Or.inr ⟨hh,hg⟩⟩
  · refine ⟨hp.1,?_⟩
    rcases hp.2 with hh|⟨_,hh⟩
    · exact Or.inl hh
    · exact False.elim (hn hh)

local instance (G : SimpleGraph V) : DecidableRel G.Adj := Classical.decRel _

def editDegree (G H : SimpleGraph V) (x : V) : ℕ := (edits G H).degree x
def editCount (G H : SimpleGraph V) : ℕ := (edits G H).edgeFinset.card

theorem edit_degree_le (G : SimpleGraph V) (p : V→I) (r : I→V) (x : V) :
    editDegree G (plant G p r) x ≤ (block p (p x)).card-1+
      if x∈repSet r then (repSet r).card-1 else 0 := by
  let A := (block p (p x)).erase x
  let B := if x∈repSet r then (repSet r).erase x else ∅
  have hsub : (edits G (plant G p r)).neighborFinset x ⊆ A∪B := by
    intro y hy
    have h := edit_necessary G p r ((mem_neighborFinset _ _ _).mp hy)
    rw [mem_union]
    rcases h with ⟨hne,hp|⟨hx,hy⟩⟩
    · left
      exact mem_erase.mpr ⟨hne.symm,(mem_block p (p x) y).2 hp.symm⟩
    · right
      dsimp [B]
      rw [if_pos hx]
      exact mem_erase.mpr ⟨hne.symm,hy⟩
  change (edits G (plant G p r)).degree x ≤ _
  rw [←card_neighborFinset_eq_degree]
  refine (card_le_card hsub).trans ((card_union_le _ _).trans (le_of_eq ?_))
  have hA : A.card=(block p (p x)).card-1 := by
    exact card_erase_of_mem ((mem_block p (p x) x).2 rfl)
  have hB : B.card=if x∈repSet r then (repSet r).card-1 else 0 := by
    by_cases hx : x ∈ repSet r <;> simp [B,hx,card_erase_of_mem]
  rw [hA,hB]

theorem bounded_degree_edit {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) (a : ℕ) (ha : ∀ i,(block p i).card≤a)
    (x : V) : editDegree G (plant G p r) x≤a+Fintype.card I-2 := by
  have h := edit_degree_le G p r x
  rw [rep_card hr] at h
  have ha' := ha (p x)
  have hx : 0<(block p (p x)).card := card_pos.mpr ⟨x,(mem_block p (p x) x).2 rfl⟩
  have hI : 0<Fintype.card I := Fintype.card_pos_iff.mpr ⟨p x⟩
  split at h <;> omega

theorem edits_complement (G H : SimpleGraph V) : edits Gᶜ Hᶜ=edits G H := by
  ext x y
  rw [edits_adj,edits_adj]
  by_cases h : x=y
  · subst y; simp
  · simp only [compl_adj]
    tauto

theorem color_edit_degree {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) (a : ℕ) (ha : ∀ i,(block p i).card≤a)
    (x : V) : editDegree G (plantColor G p r) x≤a+Fintype.card I-2 := by
  have h := bounded_degree_edit (G:=Gᶜ) hr a ha x
  unfold editDegree at h ⊢
  unfold plantColor
  have he := edits_complement Gᶜ (plant Gᶜ p r)
  rw [compl_compl] at he
  rw [he]
  exact h

theorem total_edit_degree_sum (G H : SimpleGraph V) :
    2*editCount G H=∑ x,editDegree G H x := by
  unfold editCount editDegree
  exact ((edits G H).sum_degrees_eq_twice_card_edges).symm

theorem block_card_sum (p : V→I) :
    ∑ i,(block p i).card=Fintype.card V := by
  classical
  simp only [block]
  simpa using (Finset.sum_fiberwise_of_maps_to (s:=univ) (t:=univ) (g:=p)
    (fun x _=>mem_univ (p x)) (fun _=>1:V→ℕ))

theorem total_edit_bound {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) :
    2*editCount G (plant G p r)≤
      (∑ i,(block p i).card*((block p i).card-1))+
        Fintype.card I*(Fintype.card I-1) := by
  classical
  rw [total_edit_degree_sum]
  calc
    _ ≤ ∑ x,((block p (p x)).card-1+
        if x∈repSet r then (repSet r).card-1 else 0) :=
      Finset.sum_le_sum (fun x _=>edit_degree_le G p r x)
    _ = _ := by
      rw [Finset.sum_add_distrib]
      congr 1
      · rw [←Finset.sum_fiberwise_of_maps_to (s:=univ) (t:=univ) (g:=p)
          (fun x _=>mem_univ (p x))]
        apply Finset.sum_congr rfl
        intro i hi
        change (∑ x ∈ block p i,((block p (p x)).card-1))=_
        calc
          _ = ∑ x ∈ block p i,((block p i).card-1) := by
            apply Finset.sum_congr rfl
            intro x hx
            rw [(mem_block p i x).mp hx]
          _ = _ := by simp
      · rw [←Finset.sum_filter]
        simp [rep_card hr]

theorem twice_choose_two (k : ℕ) : 2*k.choose 2=k*(k-1) := by
  cases k with
  | zero => simp
  | succ n =>
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.choose_succ_succ, Nat.choose_one_right]
      rw [Nat.succ_sub_one] at *
      nlinarith

theorem total_edit_choose {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) :
    editCount G (plant G p r) ≤
      (∑ i,((block p i).card).choose 2)+(Fintype.card I).choose 2 := by
  have h := total_edit_bound (G:=G) hr
  simp_rw [←twice_choose_two] at h
  rw [←Finset.mul_sum,←Nat.mul_add] at h
  omega

theorem color_edit_choose {G : SimpleGraph V} {p : V→I} {r : I→V}
    (hr : Function.RightInverse r p) :
    editCount G (plantColor G p r) ≤
      (∑ i,((block p i).card).choose 2)+(Fintype.card I).choose 2 := by
  unfold editCount plantColor
  have h := total_edit_choose (G:=Gᶜ) hr
  unfold editCount at h
  have he := edits_complement Gᶜ (plant Gᶜ p r)
  rw [compl_compl] at he
  rw [he]
  exact h

-- A concrete cyclically balanced partition of the n labeled vertices.
def cyclicBlock {n m : ℕ} (hm : 0<m) (v : Fin n) : Fin m :=
  ⟨v.val % m,Nat.mod_lt _ hm⟩

def cyclicRep {n m : ℕ} (hmn : m≤n) (i : Fin m) : Fin n :=
  ⟨i.val,i.isLt.trans_le hmn⟩

theorem cyclic_section {n m : ℕ} (hm : 0<m) (hmn : m≤n) :
    Function.RightInverse (cyclicRep hmn) (cyclicBlock hm) := by
  intro i
  apply Fin.ext
  exact Nat.mod_eq_of_lt i.isLt

theorem cyclic_card_bound {n m : ℕ} (hm : 0<m) (hn : 0<n) (i : Fin m) :
    (block (cyclicBlock (n:=n) hm) i).card ≤ (n-1)/m+1 := by
  let b := block (cyclicBlock (n:=n) hm) i
  let q : b→Fin ((n-1)/m+1) := fun x =>
    ⟨x.val.val/m, Nat.lt_succ_of_le (Nat.div_le_div_right (by omega))⟩
  have hi : Function.Injective q := by
    intro x y h
    apply Subtype.ext
    apply Fin.ext
    have hq : x.val.val/m=y.val.val/m := congrArg Fin.val h
    have hx : x.val.val%m=i.val := congrArg Fin.val ((mem_block _ i x.val).mp x.property)
    have hy : y.val.val%m=i.val := congrArg Fin.val ((mem_block _ i y.val).mp y.property)
    calc
      x.val.val = x.val.val%m+m*(x.val.val/m) := (Nat.mod_add_div _ _).symm
      _ = y.val.val%m+m*(y.val.val/m) := by rw [hx,hy,hq]
      _ = y.val.val := Nat.mod_add_div _ _
  have hh := Fintype.card_le_of_injective q hi
  rw [Fintype.card_coe,Fintype.card_fin] at hh
  exact hh

theorem cyclic_degree_upper {n m : ℕ} (hm : 0<m) (hmn : m≤n) (hn : 0<n)
    (G : SimpleGraph (Fin n)) (v : Fin n) :
    editDegree G (plant G (cyclicBlock hm) (cyclicRep hmn)) v≤(n-1)/m+m-1 := by
  have h := bounded_degree_edit (G:=G) (cyclic_section hm hmn) ((n-1)/m+1)
    (cyclic_card_bound hm hn) v
  simp at h
  omega

theorem cyclic_card_exact {n m : ℕ} (hm : 0<m) (i : Fin m) :
    (block (cyclicBlock (n:=n) hm) i).card =
      n/m+(if i.val<n%m then 1 else 0) := by
  let b := block (cyclicBlock (n:=n) hm) i
  let k := n/m+(if i.val<n%m then 1 else 0)
  have hn : n%m+m*(n/m)=n := Nat.mod_add_div _ _
  have hrem : n%m<m := Nat.mod_lt _ hm
  have hab (j : ℕ) : i.val+m*j<n ↔ j<k := by
    dsimp [k]
    split
    · rename_i hi
      constructor
      · intro hj
        by_contra! hh
        have hm' := Nat.mul_le_mul_left m hh
        nlinarith
      · intro hj
        have hm' := Nat.mul_le_mul_left m (show j≤n/m by omega)
        omega
    · rename_i hi
      constructor
      · intro hj
        by_contra! hh
        have hh' : n/m≤j := by omega
        have hm' := Nat.mul_le_mul_left m hh'
        omega
      · intro hj
        have hm' := Nat.mul_le_mul_left m (show j+1≤n/m by omega)
        rw [Nat.mul_add, Nat.mul_one] at hm'
        omega
  let f : b→Fin k := fun x =>
    ⟨x.val.val/m,(hab _).1 (by
      have hx : x.val.val%m=i.val := congrArg Fin.val ((mem_block _ i x.val).mp x.property)
      have hh := Nat.mod_add_div x.val.val m
      omega)⟩
  let g : Fin k→b := fun j =>
    ⟨⟨i.val+m*j.val,(hab _).2 j.isLt⟩,(mem_block _ i _).2 (by
      apply Fin.ext
      change (i.val+m*j.val)%m=i.val
      rw [Nat.add_mod, Nat.mul_mod_right, Nat.add_zero,Nat.mod_mod,Nat.mod_eq_of_lt i.isLt])⟩
  have hf : Function.LeftInverse g f := by
    intro x
    apply Subtype.ext
    apply Fin.ext
    change i.val+m*(x.val.val/m)=x.val.val
    have hx : x.val.val%m=i.val := congrArg Fin.val ((mem_block _ i x.val).mp x.property)
    rw [←hx,Nat.mod_add_div]
  have hg : Function.RightInverse g f := by
    intro j
    apply Fin.ext
    change (i.val+m*j.val)/m=j.val
    rw [Nat.add_mul_div_left _ _ hm, Nat.div_eq_of_lt i.isLt,zero_add]
  have hcard := Fintype.card_congr (Equiv.mk f g hf hg)
  rw [Fintype.card_coe,Fintype.card_fin] at hcard
  exact hcard

theorem cyclic_square_budget {n m : ℕ} (hm : 0<m) (hmn : m≤n) (hn : n≤m*m)
    (G : SimpleGraph (Fin n)) (v : Fin n) :
    editDegree G (plant G (cyclicBlock hm) (cyclicRep hmn)) v≤2*m-2 := by
  have h := cyclic_degree_upper hm hmn (hm.trans_le hmn) G v
  have hdiv : (n-1)/m<m := (Nat.div_lt_iff_lt_mul hm).2 (by omega)
  omega

theorem cyclic_square_sum {n m : ℕ} (hm : 0<m) :
    (∑ i : Fin m, ((block (cyclicBlock (n:=n) hm) i).card : ℝ)^2) =
      (n:ℝ)^2/m+((n%m:ℕ):ℝ)*(1-((n%m:ℕ):ℝ)/m) := by
  let q : ℝ := (n/m:ℕ)
  let s : ℝ := (n%m:ℕ)
  let b : Fin m→ℝ := fun i => ((block (cyclicBlock (n:=n) hm) i).card:ℝ)
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have hn : s+(m:ℝ)*q=(n:ℝ) := by
    dsimp [s,q]
    exact_mod_cast Nat.mod_add_div n m
  have hsum : ∑ i,b i=(n:ℝ) := by
    dsimp [b]
    have h := block_card_sum (cyclicBlock (n:=n) hm)
    rw [Fintype.card_fin] at h
    exact_mod_cast h
  have hpoly (i : Fin m) : (b i)^2=(2*q+1)*b i-q*(q+1) := by
    dsimp [b]
    rw [cyclic_card_exact hm]
    dsimp [q]
    split <;> push_cast <;> ring
  change (∑ i,b i^2)=(n:ℝ)^2/m+s*(1-s/m)
  simp_rw [hpoly]
  rw [Finset.sum_sub_distrib,←Finset.mul_sum,hsum]
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  field_simp [hm'.ne']
  rw [←hn]
  ring

theorem cyclic_square_sum_upper {n m : ℕ} (hm : 0<m) :
    (∑ i : Fin m, ((block (cyclicBlock (n:=n) hm) i).card : ℝ)^2) ≤
      (n:ℝ)^2/m+(m:ℝ)/4 := by
  rw [cyclic_square_sum hm]
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have h : ((n%m:ℕ):ℝ)*(1-((n%m:ℕ):ℝ)/m)≤(m:ℝ)/4 := by
    rw [show ((n%m:ℕ):ℝ)*(1-((n%m:ℕ):ℝ)/m) = ((m:ℝ)*((n%m:ℕ):ℝ)-((n%m:ℕ):ℝ)^2)/m by field_simp]
    apply (div_le_iff₀ hm').2
    nlinarith [sq_nonneg (((n%m:ℕ):ℝ)-(m:ℝ)/2)]
  linarith

theorem cyclic_choose_budget {n m : ℕ} (hm : 0<m) (hmn : m≤n)
    (G : SimpleGraph (Fin n)) :
    (editCount G (plant G (cyclicBlock hm) (cyclicRep hmn)):ℝ) ≤
      (n:ℝ)^2/(2*m)-(n:ℝ)/2+(m:ℝ)/8+(m:ℝ)*((m:ℝ)-1)/2 := by
  have h := total_edit_choose (G:=G) (cyclic_section hm hmn)
  rw [Fintype.card_fin] at h
  have h' : (editCount G (plant G (cyclicBlock hm) (cyclicRep hmn)):ℝ) ≤
      (∑ i:Fin m,(((block (cyclicBlock (n:=n) hm) i).card).choose 2:ℕ):ℝ)+
        (m.choose 2:ℕ) := by exact_mod_cast h
  have hsum : (∑ i:Fin m,((block (cyclicBlock (n:=n) hm) i).card:ℝ))=(n:ℝ) := by
    have hh := block_card_sum (cyclicBlock (n:=n) hm)
    rw [Fintype.card_fin] at hh
    exact_mod_cast hh
  have hsum2 := cyclic_square_sum_upper (n:=n) hm
  simp_rw [Nat.cast_choose_two] at h'
  have he (i:Fin m) :
      ((block (cyclicBlock (n:=n) hm) i).card:ℝ)*
        (((block (cyclicBlock (n:=n) hm) i).card:ℝ)-1)/2 =
      (((block (cyclicBlock (n:=n) hm) i).card:ℝ)^2-
         ((block (cyclicBlock (n:=n) hm) i).card:ℝ))/2 := by ring
  simp_rw [he] at h'
  rw [←Finset.sum_div,Finset.sum_sub_distrib,hsum] at h'
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have hh : (n:ℝ)^2/(2*m)=((n:ℝ)^2/m)/2 := by field_simp
  rw [hh]
  linarith

-- The unit coefficient is obtained constructively with a slightly simpler
-- rounding than the optimal asymptotic constant: 3R/4 ≤ m ≤ 4R/5.
theorem total_unit_radius {n : ℕ} {R : ℝ}
    (hR : 20≤R) (hRn : R≤n) (hcube : (n:ℝ)^2=R^3)
    (G : SimpleGraph (Fin n)) :
    ∃ (m : ℕ) (hm : 0<m) (hmn : m≤n),
      (editCount G (plant G (cyclicBlock hm) (cyclicRep hmn)):ℝ) ≤ (74:ℝ)/75*R^2 := by
  let m:=⌊(4:ℝ)/5*R⌋₊
  have hx : 0≤(4:ℝ)/5*R := by linarith
  have hfloor : (m:ℝ)≤(4:ℝ)/5*R := Nat.floor_le hx
  have hfloor' : (4:ℝ)/5*R<(m:ℝ)+1 := Nat.lt_floor_add_one _
  have hmlo : (3:ℝ)/4*R≤m := by linarith
  have hmpos : (0:ℝ)<m := by linarith
  have hm : 0<m := by exact_mod_cast hmpos
  have hmn : m≤n := by exact_mod_cast (show (m:ℝ)≤n by linarith)
  refine ⟨m,hm,hmn,?_⟩
  have hb := cyclic_choose_budget hm hmn G
  have h1 : (n:ℝ)^2/(2*m)≤(2:ℝ)/3*R^2 := by
    apply (div_le_iff₀ (show 0<2*(m:ℝ) by positivity)).2
    rw [hcube]
    have h := mul_le_mul_of_nonneg_left hmlo (show 0≤(4:ℝ)/3*R^2 by positivity)
    nlinarith
  have h2 : (m:ℝ)^2≤((4:ℝ)/5*R)^2 := by
    gcongr
  have hmle : (m:ℝ)≤n := by exact_mod_cast hmn
  nlinarith

theorem actual_total_power_radius {n : ℕ} (hn : 100≤n) (G : SimpleGraph (Fin n)) :
    ∃ (m : ℕ) (hm : 0<m) (hmn : m≤n),
      (editCount G (plant G (cyclicBlock hm) (cyclicRep hmn)):ℝ) ≤ (n:ℝ)^((4:ℝ)/3) := by
  let R := (n:ℝ)^((2:ℝ)/3)
  have hn' : (100:ℝ)≤n := by exact_mod_cast hn
  have hn0 : 0≤(n:ℝ) := by positivity
  have hR0 : 0≤R := Real.rpow_nonneg hn0 _
  have hcube : (n:ℝ)^2=R^3 := by
    dsimp [R]
    rw [←Real.rpow_mul_natCast hn0]
    norm_num
  have hR : 20≤R := by
    by_contra! h
    have hp : R^3<(20:ℝ)^3 := pow_lt_pow_left₀ h hR0 (by norm_num)
    rw [←hcube] at hp
    nlinarith
  have hRn : R≤n := by
    dsimp [R]
    simpa using Real.rpow_le_rpow_of_exponent_le (show 1≤(n:ℝ) by linarith)
      (show (2:ℝ)/3≤1 by norm_num)
  obtain ⟨m,hm,hmn,h⟩ := total_unit_radius hR hRn hcube G
  refine ⟨m,hm,hmn,h.trans ?_⟩
  have hpow : R^2=(n:ℝ)^((4:ℝ)/3) := by
    dsimp [R]
    rw [←Real.rpow_mul_natCast hn0]
    norm_num
  rw [←hpow]
  nlinarith [sq_nonneg R]

theorem actual_total_power_both {n : ℕ} (hn : 100≤n) (G : SimpleGraph (Fin n)) :
    ∃ (m : ℕ) (hm : 0<m) (hmn : m≤n),
      (editCount G (plant G (cyclicBlock hm) (cyclicRep hmn)):ℝ) ≤ (n:ℝ)^((4:ℝ)/3) ∧
      (editCount G (plantColor G (cyclicBlock hm) (cyclicRep hmn)):ℝ) ≤ (n:ℝ)^((4:ℝ)/3) := by
  -- The deterministic budget theorem uses only n and m, not the input graph.
  let R := (n:ℝ)^((2:ℝ)/3)
  have hn' : (100:ℝ)≤n := by exact_mod_cast hn
  have hn0 : 0≤(n:ℝ) := by positivity
  have hR0 : 0≤R := Real.rpow_nonneg hn0 _
  have hcube : (n:ℝ)^2=R^3 := by dsimp [R]; rw [←Real.rpow_mul_natCast hn0]; norm_num
  have hR : 20≤R := by
    by_contra! h
    have hp : R^3<(20:ℝ)^3 := pow_lt_pow_left₀ h hR0 (by norm_num)
    rw [←hcube] at hp
    nlinarith
  let m:=⌊(4:ℝ)/5*R⌋₊
  have hfloor : (m:ℝ)≤(4:ℝ)/5*R := Nat.floor_le (by linarith)
  have hfloor' : (4:ℝ)/5*R<(m:ℝ)+1 := Nat.lt_floor_add_one _
  have hmlo : (3:ℝ)/4*R≤m := by linarith
  have hmpos : (0:ℝ)<m := by linarith
  have hm : 0<m := by exact_mod_cast hmpos
  have hRn : R≤n := by
    dsimp [R]
    simpa using Real.rpow_le_rpow_of_exponent_le (show 1≤(n:ℝ) by linarith)
      (show (2:ℝ)/3≤1 by norm_num)
  have hmle : (m:ℝ)≤n := by linarith
  have hmn : m≤n := by exact_mod_cast hmle
  have hpow : R^2=(n:ℝ)^((4:ℝ)/3) := by
    dsimp [R]; rw [←Real.rpow_mul_natCast hn0]; norm_num
  have hbound (H : SimpleGraph (Fin n)) :
      (editCount H (plant H (cyclicBlock hm) (cyclicRep hmn)):ℝ)≤(n:ℝ)^((4:ℝ)/3) := by
    have hb := cyclic_choose_budget hm hmn H
    have h1 : (n:ℝ)^2/(2*m)≤(2:ℝ)/3*R^2 := by
      apply (div_le_iff₀ (show 0<2*(m:ℝ) by positivity)).2
      rw [hcube]
      have h := mul_le_mul_of_nonneg_left hmlo (show 0≤(4:ℝ)/3*R^2 by positivity)
      nlinarith
    have h2 : (m:ℝ)^2≤((4:ℝ)/5*R)^2 := by gcongr
    rw [←hpow]
    nlinarith [sq_nonneg R]
  refine ⟨m,hm,hmn,hbound G,?_⟩
  have he := edits_complement Gᶜ (plant Gᶜ (cyclicBlock hm) (cyclicRep hmn))
  rw [compl_compl] at he
  unfold editCount plantColor
  rw [he]
  exact hbound Gᶜ

theorem actual_sqrt_both {n : ℕ} (hn : 0<n) (G : SimpleGraph (Fin n)) :
    ∃ (m : ℕ) (hm : 0<m) (hmn : m≤n),
      m=Nat.sqrt (n-1)+1 ∧
      (∀ v,editDegree G (plant G (cyclicBlock hm) (cyclicRep hmn)) v≤2*m-2) ∧
      (∀ v,editDegree G (plantColor G (cyclicBlock hm) (cyclicRep hmn)) v≤2*m-2) := by
  let m:=Nat.sqrt (n-1)+1
  have hm : 0<m := by dsimp [m]; omega
  have hmn : m≤n := by dsimp [m]; have h:=Nat.sqrt_le_self (n-1); omega
  have hsq : n≤m*m := by
    dsimp [m]
    have h:=Nat.lt_succ_sqrt (n-1)
    simp only [Nat.succ_eq_add_one] at h
    omega
  refine ⟨m,hm,hmn,rfl,fun v=>cyclic_square_budget hm hmn hsq G v,?_⟩
  intro v
  have h := cyclic_square_budget hm hmn hsq Gᶜ v
  unfold editDegree plantColor
  have he := edits_complement Gᶜ (plant Gᶜ (cyclicBlock hm) (cyclicRep hmn))
  rw [compl_compl] at he
  rw [he]
  exact h

#print axioms mem_block
#print axioms rep_injective
#print axioms rep_card
#print axioms rep_mem
#print axioms rep_same_block
#print axioms plant_blocks_cliques
#print axioms plant_reps_independent
#print axioms independent_card_le
#print axioms reps_maximum_independent
#print axioms exact_indepNum
#print axioms plant_partition
#print axioms partition_count_lower
#print axioms reps_complement_cover
#print axioms reps_complement_min_cover
#print axioms reps_maximum_clique
#print axioms exact_cliqueNum
#print axioms plant_coloring
#print axioms coloring_count_lower
#print axioms edits_adj
#print axioms edit_necessary
#print axioms edit_degree_le
#print axioms bounded_degree_edit
#print axioms edits_complement
#print axioms color_edit_degree
#print axioms total_edit_degree_sum
#print axioms block_card_sum
#print axioms total_edit_bound
#print axioms twice_choose_two
#print axioms total_edit_choose
#print axioms color_edit_choose
#print axioms cyclic_section
#print axioms cyclic_card_bound
#print axioms cyclic_degree_upper
#print axioms cyclic_card_exact
#print axioms cyclic_square_budget
#print axioms cyclic_square_sum
#print axioms cyclic_square_sum_upper
#print axioms cyclic_choose_budget
#print axioms total_unit_radius
#print axioms actual_total_power_radius
#print axioms actual_total_power_both
#print axioms actual_sqrt_both

end
end SidestepPlant

