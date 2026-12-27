import SierpinskiIsolation
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.Finite

open Finset
open SierpinskiIsolation
open scoped BigOperators
namespace SierpinskiHosts
set_option linter.unusedSectionVars false

variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]

abbrev V (I J : Type*) := Sum (I×Fin 6) J
abbrev W (I J : Type*) := V I J × V I J

def copy (i : I) (x : Fin 6) : V I J := Sum.inl (i,x)

def host (z : J) : V I J := Sum.inr z

def belongs (i : I) : V I J→Prop
  | Sum.inl p => p.1=i
  | Sum.inr _ => False

instance (i : I) (a : V I J) : Decidable (belongs i a) := by
  cases a <;> unfold belongs <;> infer_instance

def base (A : J→J→Prop) (h : I→J) : V I J→V I J→Prop
  | Sum.inl (i,u),Sum.inl (j,v) => i=j ∧ baseAdj u v
  | Sum.inl (i,u),Sum.inr z => u=0 ∧ h i=z
  | Sum.inr z,Sum.inl (i,u) => u=0 ∧ h i=z
  | Sum.inr z,Sum.inr w => A z w

def sAdj (A : J→J→Prop) (h : I→J) (u v : W I J) : Prop :=
  (u.1=v.1 ∧ base A h u.2 v.2) ∨
  (u.1=v.2 ∧ u.2=v.1 ∧ base A h u.1 u.2)

def extremeG : Finset (W I J) := univ.filter (fun u=>u.1=u.2)

def globalFree (L : Bool) : Finset (W I J) := if L then extremeG else ∅

def diag (i : I) (u : Fin 36) : W I J := (copy i (row u),copy i (col u))

def rowIn (i : I) (a : V I J) (u : Fin 6) : W I J := (a,copy i u)

theorem diag_inj (i : I) : Function.Injective (diag (J:=J) i) := by
  intro u v he
  have he1 : row u=row v := by simpa [diag,copy] using congrArg Prod.fst he
  have he2 : col u=col v := by simpa [diag,copy] using congrArg Prod.snd he
  rw [←row_col_encode u,←row_col_encode v,he1,he2]

theorem rowIn_inj (i : I) (a : V I J) : Function.Injective (rowIn i a) := by
  intro u v he
  simpa [rowIn,copy] using congrArg Prod.snd he

def diagEmb (i : I) : Fin 36 ↪ W I J := ⟨diag i,diag_inj i⟩

def rowEmb (i : I) (a : V I J) : Fin 6 ↪ W I J := ⟨rowIn i a,rowIn_inj i a⟩

theorem diag_actual_adj (A : J→J→Prop) (h : I→J) (i : I) (u v : Fin 36) :
    sAdj A h (diag i u) (diag i v) ↔ adj u v := by
  simp [sAdj,diag,copy,base,adj]

theorem row_actual_adj (A : J→J→Prop) (h : I→J) (i : I) (a : V I J)
    (ha : ¬belongs i a) (u v : Fin 6) :
    sAdj A h (rowIn i a u) (rowIn i a v) ↔ baseAdj u v := by
  unfold sAdj rowIn
  simp only [true_and]
  constructor
  · rintro (he|⟨he,_,_⟩)
    · simpa [copy,base] using he
    · exfalso; exact ha (by rw [he]; simp [copy,belongs])
  · intro he
    exact Or.inl (by simpa [copy,base] using he)

theorem outside_diag_only_column0 (A : J→J→Prop) (h : I→J) (i : I)
    (u : Fin 36) (hu : col u≠0) (v : W I J)
    (hc : closed (sAdj A h) (diag i u) v) :
    ∃ x : Fin 36, v=diag i x ∧ closed adj u x := by
  rcases hc with he|he
  · exact ⟨u,he.symm,Or.inl rfl⟩
  rcases he with ⟨he1,he2⟩|⟨he1,he2,he3⟩
  · obtain ⟨v1,v2⟩ := v
    change copy i (row u)=v1 at he1
    subst v1
    cases v2 with
    | inl p =>
      rcases p with ⟨j,x⟩
      change i=j ∧ baseAdj (col u) x at he2
      obtain ⟨hij,hx⟩ := he2
      subst j
      refine ⟨encode (row u) x,?_,?_⟩
      · simp [diag,encode_row,encode_col,copy]
      · exact Or.inr ((diag_actual_adj A h i _ _).1 (Or.inl (by simp [diag,encode_row,encode_col,copy,base,hx])))
    | inr z =>
      exact False.elim (hu he2.1)
  · obtain ⟨v1,v2⟩ := v
    change copy i (row u)=v2 at he1
    change copy i (col u)=v1 at he2
    subst v1
    subst v2
    refine ⟨encode (col u) (row u),?_,?_⟩
    · simp [diag,encode_row,encode_col,copy]
    · exact Or.inr ((diag_actual_adj A h i _ _).1
        (Or.inr ⟨by simp [diag,encode_col],by simp [diag,encode_row],he3⟩))

theorem outside_row_only_root (A : J→J→Prop) (h : I→J) (i : I)
    (a : V I J) (ha : ¬belongs i a) (u : Fin 6) (hu : u≠0) (v : W I J)
    (hc : closed (sAdj A h) (rowIn i a u) v) :
    ∃ x : Fin 6,v=rowIn i a x ∧ closed baseAdj u x := by
  rcases hc with he|he
  · exact ⟨u,he.symm,Or.inl rfl⟩
  rcases he with ⟨he1,he2⟩|⟨he1,he2,he3⟩
  · obtain ⟨v1,v2⟩ := v
    change a=v1 at he1
    subst v1
    cases v2 with
    | inl p =>
      rcases p with ⟨j,x⟩
      change i=j ∧ baseAdj u x at he2
      obtain ⟨hij,hx⟩ := he2
      subst j
      exact ⟨x,rfl,Or.inr hx⟩
    | inr z => exact False.elim (hu he2.1)
  · cases a with
    | inl p =>
      exact False.elim (ha he3.1)
    | inr z =>
      exact False.elim (hu he3.1)

def localDiag (D : Finset (W I J)) (i : I) : Finset (Fin 36) :=
  univ.filter (fun u=>diag i u∈D)

def localRow (D : Finset (W I J)) (i : I) (a : V I J) : Finset (Fin 6) :=
  univ.filter (fun u=>rowIn i a u∈D)

theorem free_diag (L : Bool) (i : I) (u : Fin 36)
    (hu : diag (J:=J) i u∈globalFree L) :
    L=true ∧ u∈extreme := by
  cases L
  · simp [globalFree] at hu
  · simpa [globalFree,extremeG,diag,copy,extreme] using hu

theorem free_row_false (L : Bool) (i : I) (a : V I J) (ha : ¬belongs i a)
    (u : Fin 6) (hu : rowIn i a u∈globalFree L) : False := by
  cases L
  · simp [globalFree] at hu
  · have h := (by simpa [globalFree,extremeG,rowIn] using hu : a=copy i u)
    exact ha (by rw [h]; simp [copy,belongs])

def localFree (L : Bool) : Finset (Fin 36) := if L then robustLFree else columnZero

theorem local_diag_isolates (A : J→J→Prop) (h : I→J) (D : Finset (W I J)) (L : Bool)
    (hf : isolated (sAdj A h) (globalFree L) D) (i : I) :
    isolated adj (localFree L) (localDiag D i) := by
  intro u v he
  have hdom (x : Fin 36) (hx : diag (J:=J) i x∈globalFree L ∨
      ∃ d∈D,closed (sAdj A h) (diag i x) d) :
      x∈localFree L ∨ ∃ d∈localDiag D i,closed adj x d := by
    by_cases hc : col x=0
    · exact Or.inl (by cases L <;> simp [localFree,robustLFree,columnZero,hc])
    · rcases hx with hfree|⟨d,hd,hclosed⟩
      · obtain ⟨hh,hext⟩ := free_diag L i x hfree
        subst L
        exact Or.inl (by simp [localFree,robustLFree,hext])
      · obtain ⟨w,hw,hwc⟩ := outside_diag_only_column0 A h i x hc d hclosed
        exact Or.inr ⟨w,by simpa [localDiag,←hw] using hd,hwc⟩
  rcases hf (diag i u) (diag i v) ((diag_actual_adj A h i u v).2 he) with hd|hd
  · exact Or.inl (hdom u hd)
  · exact Or.inr (hdom v hd)

theorem local_row_isolates (A : J→J→Prop) (h : I→J) (D : Finset (W I J)) (L : Bool)
    (hf : isolated (sAdj A h) (globalFree L) D) (i : I) (a : V I J)
    (ha : ¬belongs i a) :
    isolated baseAdj {0} (localRow D i a) := by
  intro u v he
  have hdom (x : Fin 6) (hx : rowIn i a x∈globalFree L ∨
      ∃ d∈D,closed (sAdj A h) (rowIn i a x) d) :
      x∈({0}:Finset (Fin 6)) ∨ ∃ d∈localRow D i a,closed baseAdj x d := by
    by_cases hc : x=0
    · exact Or.inl (by simp [hc])
    · rcases hx with hfree|⟨d,hd,hclosed⟩
      · exact False.elim (free_row_false L i a ha x hfree)
      · obtain ⟨w,hw,hwc⟩ := outside_row_only_root A h i a ha x hc d hclosed
        exact Or.inr ⟨w,by simpa [localRow,←hw] using hd,hwc⟩
  rcases hf (rowIn i a u) (rowIn i a v) ((row_actual_adj A h i a ha u v).2 he) with hd|hd
  · exact Or.inl (hdom u hd)
  · exact Or.inr (hdom v hd)

theorem local_diag_bound (A : J→J→Prop) (h : I→J) (D : Finset (W I J)) (L : Bool)
    (hf : isolated (sAdj A h) (globalFree L) D) (i : I) :
    (if L then 9 else 10)≤(localDiag D i).card := by
  cases L
  · exact robust_R_lower _ (local_diag_isolates A h D false hf i)
  · exact robust_L_lower _ (local_diag_isolates A h D true hf i)

theorem local_row_bound (A : J→J→Prop) (h : I→J) (D : Finset (W I J)) (L : Bool)
    (hf : isolated (sAdj A h) (globalFree L) D) (i : I) (a : V I J)
    (ha : ¬belongs i a) : 2≤(localRow D i a).card :=
  row_robust_lower _ (local_row_isolates A h D L hf i a ha)

-- Actual disjoint block construction for arbitrary local selections.
abbrev Block (I J : Type*) := Sum I (I×V I J)

def piece (T : I→Finset (Fin 36)) (U : I→V I J→Finset (Fin 6)) :
    Block I J→Finset (W I J)
  | Sum.inl i => (T i).map (diagEmb i)
  | Sum.inr (i,a) => if belongs i a then ∅ else (U i a).map (rowEmb i a)

def selection (T : I→Finset (Fin 36)) (U : I→V I J→Finset (Fin 6)) :
    Finset (W I J) := univ.biUnion (piece T U)

theorem diag_piece_mem (T : I→Finset (Fin 36)) (U : I→V I J→Finset (Fin 6))
    (i : I) (p : W I J) (hp : p∈piece T U (Sum.inl i)) :
    belongs i p.1 ∧ belongs i p.2 := by
  change p∈(T i).map (diagEmb i) at hp
  obtain ⟨u,_,rfl⟩ := mem_map.mp hp
  exact ⟨rfl,rfl⟩

theorem row_piece_mem (T : I→Finset (Fin 36)) (U : I→V I J→Finset (Fin 6))
    (i : I) (a : V I J) (p : W I J) (hp : p∈piece T U (Sum.inr (i,a))) :
    ¬belongs i a ∧ p.1=a ∧ belongs i p.2 := by
  change p∈(if belongs i a then ∅ else (U i a).map (rowEmb i a)) at hp
  split at hp
  · simp at hp
  · rename_i ha
    obtain ⟨u,_,rfl⟩ := mem_map.mp hp
    exact ⟨ha,rfl,rfl⟩

theorem belongs_unique (i j : I) (a : V I J) (hi : belongs i a) (hj : belongs j a) :
    i=j := by
  cases a with
  | inl p => exact hi.symm.trans hj
  | inr z => exact False.elim hi

theorem pieces_disjoint (T : I→Finset (Fin 36)) (U : I→V I J→Finset (Fin 6)) :
    (Set.univ : Set (Block I J)).PairwiseDisjoint (piece T U) := by
  intro b _ c _ hbc
  apply Finset.disjoint_left.mpr
  intro p hb hc
  apply hbc
  cases b with
  | inl i =>
    obtain ⟨hb1,hb2⟩ := diag_piece_mem T U i p hb
    cases c with
    | inl j =>
      have h := belongs_unique i j p.2 hb2 (diag_piece_mem T U j p hc).2
      exact congrArg Sum.inl h
    | inr ja =>
      obtain ⟨j,a⟩ := ja
      obtain ⟨hna,hea,hcj⟩ := row_piece_mem T U j a p hc
      have h := belongs_unique i j p.2 hb2 hcj
      subst j
      exact False.elim (hna (hea ▸ hb1))
  | inr ia =>
    obtain ⟨i,a⟩ := ia
    obtain ⟨hna,hea,hbi⟩ := row_piece_mem T U i a p hb
    cases c with
    | inl j =>
      obtain ⟨hc1,hc2⟩ := diag_piece_mem T U j p hc
      have h := belongs_unique i j p.2 hbi hc2
      subst j
      exact False.elim (hna (hea ▸ hc1))
    | inr jb =>
      obtain ⟨j,b⟩ := jb
      obtain ⟨_,heb,hcj⟩ := row_piece_mem T U j b p hc
      have h := belongs_unique i j p.2 hbi hcj
      subst j
      have h' : a=b := hea.symm.trans heb
      exact congrArg (fun x=>Sum.inr (i,x)) h'

theorem selection_card (T : I→Finset (Fin 36)) (U : I→V I J→Finset (Fin 6)) :
    (selection T U).card=(∑ i,(T i).card)+
      ∑ i, ∑ a : V I J, if belongs i a then 0 else (U i a).card := by
  unfold selection
  rw [Finset.card_biUnion (by simpa using pieces_disjoint T U)]
  rw [Fintype.sum_sum_type,Fintype.sum_prod_type]
  congr 1
  · simp [piece]
  · apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    intro a _
    simp only [piece]
    split <;> simp

theorem copy_card (i : I) :
    (univ.filter (belongs (J:=J) i)).card=6 := by
  have hinj : Function.Injective (copy (J:=J) i) := by
    intro u v h
    simpa [copy] using h
  have he : univ.filter (belongs (J:=J) i)= univ.image (copy i) := by
    ext a
    cases a with
    | inl p =>
      rcases p with ⟨j,v⟩
      simp [belongs,copy,eq_comm]
    | inr z => simp [belongs,copy]
  rw [he,card_image_of_injective _ hinj]
  simp

theorem row_count (i : I) :
    (∑ a : V I J, if belongs i a then (0:ℕ) else 2)=2*(Fintype.card (V I J)-6) := by
  have he : (univ.filter (fun a : V I J=>¬belongs i a)).card =
      Fintype.card (V I J)-6 := by
    have h := card_filter_add_card_filter_not (s:=univ) (belongs (J:=J) i)
    rw [copy_card] at h
    simp only [card_univ] at h
    omega
  rw [←he]
  calc
    (∑ a : V I J, if belongs i a then (0:ℕ) else 2) =
      ∑ a : V I J, if ¬belongs i a then (2:ℕ) else 0 := by
        apply sum_congr rfl; intro a _; by_cases ha : belongs i a <;> simp [ha]
    _ = 2*(univ.filter (fun a : V I J=>¬belongs i a)).card := by
      rw [←sum_filter]
      simp [Nat.mul_comm]

theorem selection_subset (D : Finset (W I J)) :
    selection (localDiag D) (localRow D)⊆D := by
  intro p hp
  obtain ⟨b,_,hb⟩ := mem_biUnion.mp hp
  cases b with
  | inl i =>
    obtain ⟨u,hu,rfl⟩ := mem_map.mp hb
    exact (mem_filter.mp hu).2
  | inr ia =>
    rcases ia with ⟨i,a⟩
    change p∈(if belongs i a then ∅ else (localRow D i a).map (rowEmb i a)) at hb
    split at hb
    · simp at hb
    · obtain ⟨u,hu,rfl⟩ := mem_map.mp hb
      exact (mem_filter.mp hu).2

def total (I J : Type*) [Fintype I] [Fintype J] (L : Bool) : ℕ :=
  Fintype.card I * ((if L then 9 else 10)+2*(Fintype.card (V I J)-6))

theorem global_lower (A : J→J→Prop) (h : I→J) (D : Finset (W I J)) (L : Bool)
    (hf : isolated (sAdj A h) (globalFree L) D) :
    total I J L≤D.card := by
  apply le_trans (b:= (selection (localDiag D) (localRow D)).card) _
    (card_le_card (selection_subset D))
  rw [selection_card]
  have h1 : Fintype.card I * (if L then 9 else 10)≤∑ i,(localDiag D i).card := by
    simpa using (sum_le_sum (s:=univ) (f:=fun _ : I=>if L then 9 else 10)
      (g:=fun i=>(localDiag D i).card) (fun i _=>local_diag_bound A h D L hf i))
  have h2 : Fintype.card I*(2*(Fintype.card (V I J)-6))≤
      ∑ i,∑ a : V I J,if belongs i a then 0 else (localRow D i a).card := by
    simpa using (sum_le_sum (s:=univ) (f:=fun _ : I=>2*(Fintype.card (V I J)-6))
      (g:=fun i=>∑ a : V I J,if belongs i a then 0 else (localRow D i a).card) (fun i _=>by
        rw [←row_count i]
        apply sum_le_sum
        intro a _
        split
        · simp
        · rename_i ha
          exact local_row_bound A h D L hf i a ha))
  unfold total
  rw [Nat.mul_add]
  exact Nat.add_le_add h1 h2

def chosenDiag (L : Bool) (_ : I) : Finset (Fin 36) := if L then witnessL else witnessR

def chosenRow (_ : I) (_ : V I J) : Finset (Fin 6) := {0,4}

def chosen (L : Bool) : Finset (W I J) :=
  selection (chosenDiag L) chosenRow

theorem chosen_card (L : Bool) : (chosen (I:=I) (J:=J) L).card=total I J L := by
  unfold chosen
  rw [selection_card]
  have h1 : (∑ i : I,(chosenDiag L i).card) =
      Fintype.card I*(if L then 9 else 10) := by
    cases L <;> simp [chosenDiag,witness_L_ok.1,witness_R_ok.1]
  have h2 : (∑ i : I, ∑ a : V I J,if belongs i a then 0 else (chosenRow i a).card) =
      Fintype.card I*(2*(Fintype.card (V I J)-6)) := by
    have h : ∀ i (a : V I J), (chosenRow i a).card=2 := by
      intro i a
      change ({0,4}:Finset (Fin 6)).card=2
      decide
    calc
      (∑ i : I, ∑ a : V I J,if belongs i a then 0 else (chosenRow i a).card) =
          ∑ _ : I, 2*(Fintype.card (V I J)-6) := by
        apply sum_congr rfl
        intro i _
        simp only [h]
        exact row_count i
      _ = _ := by rw [sum_const,card_univ]; exact Nat.nsmul_eq_mul _ _
  rw [h1,h2]
  simp [total,Nat.mul_add]

theorem diag_chosen_mem (L : Bool) (i : I) (u : Fin 36)
    (hu : u∈chosenDiag L i) : diag (J:=J) i u∈chosen L := by
  unfold chosen selection
  exact mem_biUnion.mpr ⟨Sum.inl i,mem_univ _,mem_map.mpr ⟨u,hu,rfl⟩⟩

theorem row_chosen_mem (L : Bool) (i : I) (a : V I J) (ha : ¬belongs i a)
    (u : Fin 6) (hu : u∈chosenRow i a) : rowIn i a u∈chosen L := by
  unfold chosen selection
  apply mem_biUnion.mpr
  refine ⟨Sum.inr (i,a),mem_univ _,?_⟩
  simp only [piece,if_neg ha]
  exact mem_map.mpr ⟨u,hu,rfl⟩

def dominated (A : J→J→Prop) (h : I→J) (L : Bool) (p : W I J) : Prop :=
  ∃ d∈chosen L,closed (sAdj A h) p d

theorem host_dominated (A : J→J→Prop) (h : I→J) (L : Bool)
    (hh : ∀ z,∃ i j : I,i≠j ∧ h i=z ∧ h j=z)
    (a : V I J) (z : J) :
    dominated A h L (a,host z) := by
  obtain ⟨i,j,hij,hi,hj⟩ := hh z
  have hchoice : ∃ k : I,h k=z ∧ ¬belongs k a := by
    by_cases ha : belongs i a
    · refine ⟨j,hj,?_⟩
      intro hb
      exact hij (belongs_unique i j a ha hb)
    · exact ⟨i,hi,ha⟩
  obtain ⟨k,hk,hka⟩ := hchoice
  refine ⟨rowIn k a 0,row_chosen_mem L k a hka 0 (by simp [chosenRow]),?_⟩
  exact Or.inr (Or.inl ⟨rfl,by simp [rowIn,host,copy,base,hk]⟩)

theorem row_dominated (A : J→J→Prop) (h : I→J) (L : Bool)
    (i : I) (a : V I J) (ha : ¬belongs i a) (u : Fin 6) :
    dominated A h L (rowIn i a u) := by
  obtain ⟨v,hv,hcv⟩ := row_witness u
  refine ⟨rowIn i a v,row_chosen_mem L i a ha v hv,?_⟩
  rcases hcv with he|he
  · exact Or.inl (he ▸ rfl)
  · exact Or.inr ((row_actual_adj A h i a ha u v).2 he)

theorem diag_dominate_lift (A : J→J→Prop) (h : I→J) (L : Bool)
    (i : I) (u : Fin 36) (hu : ∃ d∈chosenDiag L i,closed adj u d) :
    dominated A h L (diag i u) := by
  obtain ⟨v,hv,hcv⟩ := hu
  refine ⟨diag i v,diag_chosen_mem L i v hv,?_⟩
  rcases hcv with he|he
  · exact Or.inl (he ▸ rfl)
  · exact Or.inr ((diag_actual_adj A h i u v).2 he)

theorem every_vertex_dom_or_diag (A : J→J→Prop) (h : I→J) (L : Bool)
    (hh : ∀ z,∃ i j : I,i≠j ∧ h i=z ∧ h j=z) (p : W I J) :
    dominated A h L p ∨ ∃ i u, p=diag i u := by
  obtain ⟨a,b⟩ := p
  cases b with
  | inr z => exact Or.inl (host_dominated A h L hh a z)
  | inl p =>
    rcases p with ⟨i,u⟩
    by_cases ha : belongs i a
    · cases a with
      | inl r =>
        rcases r with ⟨j,v⟩
        change j=i at ha
        subst j
        exact Or.inr ⟨i,encode v u,by simp [diag,copy,encode_row,encode_col]⟩
      | inr z => exact False.elim ha
    · exact Or.inl (row_dominated A h L i a ha u)

theorem diag_edge_same (A : J→J→Prop) (h : I→J) (i j : I) (u v : Fin 36)
    (he : sAdj A h (diag i u) (diag j v)) : i=j := by
  rcases he with ⟨he,_⟩|⟨he,_,_⟩
  · exact (show i=j ∧ row u=row v from by simpa [diag,copy] using he).1
  · exact (show i=j ∧ row u=col v from by simpa [diag,copy] using he).1

theorem chosen_isolates (A : J→J→Prop) (h : I→J) (L : Bool)
    (hh : ∀ z,∃ i j : I,i≠j ∧ h i=z ∧ h j=z) :
    isolated (sAdj A h) (globalFree L) (chosen L) := by
  intro p q he
  rcases every_vertex_dom_or_diag A h L hh p with hp|⟨i,u,rfl⟩
  · exact Or.inl (Or.inr hp)
  rcases every_vertex_dom_or_diag A h L hh q with hq|⟨j,v,rfl⟩
  · exact Or.inr (Or.inr hq)
  have hij := diag_edge_same A h i j u v he
  subst j
  have hlocal := (diag_actual_adj A h i u v).1 he
  have hd (x : Fin 36) (hx : (if L then x∈extreme else False) ∨
      ∃d∈chosenDiag L i,closed adj x d) :
      diag (J:=J) i x∈globalFree L ∨ dominated A h L (diag i x) := by
    rcases hx with hf|hd'
    · left
      cases L
      · simp at hf
      · simpa [globalFree,extremeG,diag,extreme,copy] using hf
    · exact Or.inr (diag_dominate_lift A h L i x hd')
  have hw : ((if L then u∈extreme else False) ∨
          ∃d∈chosenDiag L i,closed adj u d) ∨
        ((if L then v∈extreme else False) ∨ ∃d∈chosenDiag L i,closed adj v d) := by
    cases L
    · simpa [chosenDiag] using witness_R_ok.2.1 u v hlocal
    · simpa [chosenDiag] using witness_L_ok.2 u v hlocal
  exact hw.elim (fun hu=>Or.inl (hd u hu)) (fun hv=>Or.inr (hd v hv))

def globalXi (A : J→J→Prop) (h : I→J) (D : Finset (W I J)) : Prop :=
  isolated (sAdj A h) ∅ D ∧
    ∀ a b,base A h a b→
      (∃ d∈D,closed (sAdj A h) (a,a) d) ∨ (∃ d∈D,closed (sAdj A h) (b,b) d)

theorem chosen_xi (A : J→J→Prop) (h : I→J)
    (hh : ∀ z,∃ i j : I,i≠j ∧ h i=z ∧ h j=z) :
    globalXi A h (chosen false) := by
  refine ⟨chosen_isolates A h false hh,?_⟩
  intro a b he
  cases a with
  | inr z => exact Or.inl (host_dominated A h false hh (host z) z)
  | inl p =>
    rcases p with ⟨i,u⟩
    cases b with
    | inr z => exact Or.inr (host_dominated A h false hh (host z) z)
    | inl q =>
      rcases q with ⟨j,v⟩
      change i=j ∧ baseAdj u v at he
      obtain ⟨hij,hab⟩ := he
      subst j
      have hw := witness_R_ok.2.2 u v hab
      have hu : (copy (J:=J) i u,copy i u)=diag i (encode u u) := by
        simp [diag,encode_row,encode_col]
      have hv : (copy (J:=J) i v,copy i v)=diag i (encode v v) := by
        simp [diag,encode_row,encode_col]
      change (∃d∈chosen false,closed (sAdj A h) (copy i u,copy i u) d) ∨
        (∃d∈chosen false,closed (sAdj A h) (copy i v,copy i v) d)
      rw [hu,hv]
      exact hw.elim (fun hu'=>Or.inl (diag_dominate_lift A h false i _ hu'))
        (fun hv'=>Or.inr (diag_dominate_lift A h false i _ hv'))

theorem exact_global_L (A : J→J→Prop) (h : I→J)
    (hh : ∀ z,∃ i j : I,i≠j ∧ h i=z ∧ h j=z) :
    (∀ D,isolated (sAdj A h) extremeG D→total I J true≤D.card) ∧
      ∃ D,D.card=total I J true ∧ isolated (sAdj A h) extremeG D :=
  ⟨fun D hd=>global_lower A h D true hd,⟨chosen true,chosen_card true,chosen_isolates A h true hh⟩⟩

theorem exact_global_R (A : J→J→Prop) (h : I→J)
    (hh : ∀ z,∃ i j : I,i≠j ∧ h i=z ∧ h j=z) :
    (∀ D,globalXi A h D→total I J false≤D.card) ∧
      ∃ D,D.card=total I J false ∧ globalXi A h D :=
  ⟨fun D hd=>global_lower A h D false hd.1,⟨chosen false,chosen_card false,chosen_xi A h hh⟩⟩

theorem exact_gap : total I J false=total I J true+Fintype.card I := by
  unfold total
  simp only [Bool.false_eq_true,if_false,if_true]
  rw [show 10+2*(Fintype.card (V I J)-6)=
      (9+2*(Fintype.card (V I J)-6))+1 by omega,Nat.mul_add,Nat.mul_one]

-- The source construction is an actual simple graph when the auxiliary
-- host relation is a simple graph.
theorem base_symmetric (A : J→J→Prop) (h : I→J) (hA : Symmetric A) :
    Symmetric (base A h) := by
  intro a b he
  cases a <;> cases b
  · obtain ⟨hi,hv⟩ := he
    exact ⟨hi.symm,SierpinskiIsolation.base_sym hv⟩
  · exact he
  · exact he
  · exact hA he

theorem base_loopless (A : J→J→Prop) (h : I→J) (hA : ∀ z,¬A z z) :
    ∀ a,¬base A h a a := by
  intro a he
  cases a with
  | inl p => exact SierpinskiIsolation.base_irrefl _ he.2
  | inr z => exact hA z he

theorem sadj_symmetric (A : J→J→Prop) (h : I→J) (hA : Symmetric A) :
    Symmetric (sAdj A h) := by
  intro a b he
  rcases he with ⟨hh,he⟩|⟨hh,hh',he⟩
  · exact Or.inl ⟨hh.symm,base_symmetric A h hA he⟩
  · exact Or.inr ⟨hh'.symm,hh.symm,by rw [←hh',←hh]; exact base_symmetric A h hA he⟩

theorem sadj_loopless (A : J→J→Prop) (h : I→J) (hA : ∀ z,¬A z z) :
    ∀ a,¬sAdj A h a a := by
  intro a he
  rcases he with ⟨_,he⟩|⟨hh,_,he⟩
  · exact base_loopless A h hA _ he
  · exact base_loopless A h hA _ (hh ▸ he)

def baseGraph (G : SimpleGraph J) (h : I→J) : SimpleGraph (V I J) :=
  ⟨base G.Adj h,base_symmetric G.Adj h G.symm,⟨base_loopless G.Adj h (fun z=>G.loopless.irrefl z)⟩⟩

def sierpinskiGraph (G : SimpleGraph J) (h : I→J) : SimpleGraph (W I J) :=
  ⟨sAdj G.Adj h,sadj_symmetric G.Adj h G.symm,⟨sadj_loopless G.Adj h (fun z=>G.loopless.irrefl z)⟩⟩

theorem actual_graph_exact_both (G : SimpleGraph J) (h : I→J)
    (hh : ∀ z,∃ i j : I,i≠j ∧ h i=z ∧ h j=z) :
    ((∀ D,isolated (sierpinskiGraph G h).Adj extremeG D→total I J true≤D.card) ∧
      ∃ D,D.card=total I J true ∧ isolated (sierpinskiGraph G h).Adj extremeG D) ∧
    ((∀ D,globalXi G.Adj h D→total I J false≤D.card) ∧
      ∃ D,D.card=total I J false ∧ globalXi G.Adj h D) :=
  ⟨exact_global_L G.Adj h hh,exact_global_R G.Adj h hh⟩

theorem total_closed_form (hn : 6≤Fintype.card (V I J)) (L : Bool) :
    total I J L=(2*Fintype.card (V I J)-(if L then 3 else 2))*Fintype.card I := by
  unfold total
  rw [Nat.mul_comm]
  congr 1
  cases L
  · change 10+2*(Fintype.card (V I J)-6)=2*Fintype.card (V I J)-2; omega
  · change 9+2*(Fintype.card (V I J)-6)=2*Fintype.card (V I J)-3; omega

theorem copy_pair_attach (z : J) : ∃ i j : J×Fin 2,i≠j ∧ i.1=z ∧ j.1=z := by
  exact ⟨(z,0),(z,1),by simp,rfl,rfl⟩

theorem pair_family_card (r : ℕ) :
    Fintype.card (V (Fin r×Fin 2) (Fin r))=13*r := by
  simp [V]
  omega

theorem pair_family_total (r : ℕ) :
    total (Fin r×Fin 2) (Fin r) true=52*r*r-6*r ∧
    total (Fin r×Fin 2) (Fin r) false=52*r*r-4*r := by
  cases r with
  | zero => simp [total,V]
  | succ r =>
    have hn : 6≤Fintype.card (V (Fin (r+1)×Fin 2) (Fin (r+1))) := by
      rw [pair_family_card]; omega
    rw [total_closed_form hn,total_closed_form hn,pair_family_card]
    simp only [if_true,Bool.false_eq_true,if_false,Fintype.card_prod,Fintype.card_fin]
    constructor <;> rw [Nat.sub_mul] <;> congr 1 <;> ring

-- Graph connectedness is genuinely proved, not assumed from block language.
theorem local_reachable_root (u : Fin 6) : H.Reachable u 0 := by
  have h20 : H.Adj 2 0 := by change baseAdj 2 0; decide
  have h30 : H.Adj 3 0 := by change baseAdj 3 0; decide
  have h50 : H.Adj 5 0 := by change baseAdj 5 0; decide
  have h42 : H.Adj 4 2 := by change baseAdj 4 2; decide
  have h14 : H.Adj 1 4 := by change baseAdj 1 4; decide
  fin_cases u
  · exact SimpleGraph.Reachable.rfl
  · exact h14.reachable.trans (h42.reachable.trans h20.reachable)
  · exact h20.reachable
  · exact h30.reachable
  · exact h42.reachable.trans h20.reachable
  · exact h50.reachable

def copyHom (G : SimpleGraph J) (h : I→J) (i : I) :
    H →g baseGraph G h where
  toFun := copy i
  map_rel' := fun he=>⟨rfl,he⟩

def hostHom (G : SimpleGraph J) (h : I→J) : G →g baseGraph G h where
  toFun := host
  map_rel' := fun he=>he

theorem copy_reaches_host (G : SimpleGraph J) (h : I→J) (i : I) (u : Fin 6) :
    (baseGraph G h).Reachable (copy i u) (host (h i)) := by
  have hr := (local_reachable_root u).map (copyHom G h i)
  have he : (baseGraph G h).Adj (copy i 0) (host (h i)) := ⟨rfl,rfl⟩
  exact hr.trans he.reachable

theorem base_connected (G : SimpleGraph J) (h : I→J) (hc : G.Connected) :
    (baseGraph G h).Connected := by
  obtain ⟨z⟩ := hc.nonempty
  rw [SimpleGraph.connected_iff_exists_forall_reachable]
  refine ⟨host z,?_⟩
  intro p
  cases p with
  | inl q =>
    rcases q with ⟨i,u⟩
    exact ((hc z (h i)).map (hostHom G h)).trans (copy_reaches_host G h i u).symm
  | inr w => exact (hc z w).map (hostHom G h)

theorem local_neighbor_bound : ∀ u : Fin 6,(univ.filter (baseAdj u)).card≤3 := by decide

instance (A : J→J→Prop) [DecidableRel A] (h : I→J) (u v : V I J) :
    Decidable (base A h u v) := by
  cases u <;> cases v <;> unfold base <;> infer_instance

theorem copy_degree_bound (A : J→J→Prop) [DecidableRel A] (h : I→J) (i : I) (u : Fin 6) :
    (univ.filter (base A h (copy i u))).card≤4 := by
  let B : Finset (V I J) := (univ.filter (baseAdj u)).image (copy i)
  have hB : B.card≤3 := (card_image_le).trans (local_neighbor_bound u)
  have hs : univ.filter (base A h (copy i u))⊆insert (host (h i)) B := by
    intro x hx
    have hx' := (mem_filter.mp hx).2
    cases x with
    | inl p =>
      rcases p with ⟨j,v⟩
      obtain ⟨hij,hv⟩ := hx'
      subst j
      exact mem_insert_of_mem (mem_image.mpr ⟨v,mem_filter.mpr ⟨mem_univ _,hv⟩,rfl⟩)
    | inr z =>
      obtain ⟨_,hz⟩ := hx'
      rw [←hz]
      exact mem_insert_self _ _
  exact (card_le_card hs).trans ((card_insert_le _ _).trans (by omega))

theorem host_pair_degree_bound (A : J→J→Prop) [DecidableRel A] (z : J)
    (hA : (univ.filter (A z)).card≤2) :
    (univ.filter (base A (fun i : J×Fin 2=>i.1) (host z))).card≤4 := by
  let B : Finset (V (J×Fin 2) J) := (univ.filter (A z)).image host
  have hB : B.card≤2 := card_image_le.trans hA
  let x : V (J×Fin 2) J := copy (z,0) 0
  let y : V (J×Fin 2) J := copy (z,1) 0
  have hs : univ.filter (base A (fun i : J×Fin 2=>i.1) (host z))⊆insert x (insert y B) := by
    intro v hv
    have hv' := (mem_filter.mp hv).2
    cases v with
    | inl p =>
      rcases p with ⟨⟨w,k⟩,u⟩
      obtain ⟨hu,hw⟩ := hv'
      subst u
      change w=z at hw
      subst w
      fin_cases k
      · exact mem_insert_self _ _
      · exact mem_insert_of_mem (mem_insert_self _ _)
    | inr w =>
      exact mem_insert_of_mem (mem_insert_of_mem (mem_image.mpr ⟨w,mem_filter.mpr ⟨mem_univ _,hv'⟩,rfl⟩))
  have hcard : (insert x (insert y B)).card≤4 := by
    have h1 := card_insert_le y B
    have h2 := card_insert_le x (insert y B)
    omega
  exact (card_le_card hs).trans hcard

instance (r : ℕ) (u v : Fin r) : Decidable ((SimpleGraph.pathGraph r).Adj u v) :=
  decidable_of_iff (u.val+1=v.val ∨ v.val+1=u.val) SimpleGraph.pathGraph_adj.symm

theorem path_neighbor_bound (r : ℕ) (z : Fin r) :
    (univ.filter (fun w : Fin r=> (SimpleGraph.pathGraph r).Adj z w)).card≤2 := by
  classical
  let f : Fin r→Fin 2 := fun w=>if w.val<z.val then 0 else 1
  have hinj : Set.InjOn f (↑(univ.filter (fun w : Fin r=>(SimpleGraph.pathGraph r).Adj z w)) : Set (Fin r)) := by
    intro a ha b hb he
    have h1 := (mem_filter.mp (show a∈univ.filter _ from ha)).2
    have h2 := (mem_filter.mp (show b∈univ.filter _ from hb)).2
    rw [SimpleGraph.pathGraph_adj] at h1 h2
    unfold f at he
    split at he <;> split at he
    · apply Fin.ext; omega
    · contradiction
    · contradiction
    · apply Fin.ext; omega
  have hc := card_le_card_of_injOn f (fun _ _=>mem_univ _) hinj
  simpa using hc

theorem path_pair_degree_bound (r : ℕ) (v : V (Fin r×Fin 2) (Fin r)) :
    (univ.filter (base (SimpleGraph.pathGraph r).Adj (fun i : Fin r×Fin 2=>i.1) v)).card≤4 := by
  cases v with
  | inl p => exact copy_degree_bound _ _ p.1 p.2
  | inr z => exact host_pair_degree_bound _ z (path_neighbor_bound r z)

theorem pair_path_connected (r : ℕ) :
    (baseGraph (SimpleGraph.pathGraph (r+1)) (fun i : Fin (r+1)×Fin 2=>i.1)).Connected :=
  base_connected _ _ (SimpleGraph.pathGraph_connected r)

-- The source's size-at-most-domination restriction is automatic for the
-- exhibited minimum. We avoid introducing a second unrelated graph invariant.
def dominates (A : J→J→Prop) (h : I→J) (D : Finset (W I J)) : Prop :=
  ∀ p,∃ d∈D,closed (sAdj A h) p d

theorem dominating_implies_xi (A : J→J→Prop) (h : I→J) (D : Finset (W I J))
    (hd : dominates A h D) : globalXi A h D := by
  exact ⟨fun p _ _=>Or.inl (Or.inr (hd p)),fun a _ _=>Or.inl (hd (a,a))⟩

theorem xi_minimum_at_most_domination (A : J→J→Prop) (h : I→J) (D : Finset (W I J))
    (hd : dominates A h D) : (chosen (I:=I) (J:=J) false).card≤D.card := by
  rw [chosen_card]
  exact global_lower A h D false (dominating_implies_xi A h D hd).1

-- The whole connected degree-four path-host family, exact for every size.
theorem full_pair_path_family (r : ℕ) :
    let k := r+1
    let G := SimpleGraph.pathGraph k
    let h : Fin k×Fin 2→Fin k := Prod.fst
    (baseGraph G h).Connected ∧
    (∀ v : V (Fin k×Fin 2) (Fin k),(univ.filter (base G.Adj h v)).card≤4) ∧
    ((∀ D,isolated (sierpinskiGraph G h).Adj extremeG D→52*k*k-6*k≤D.card) ∧
      ∃ D,D.card=52*k*k-6*k ∧ isolated (sierpinskiGraph G h).Adj extremeG D) ∧
    ((∀ D,globalXi G.Adj h D→52*k*k-4*k≤D.card) ∧
      ∃ D,D.card=52*k*k-4*k ∧ globalXi G.Adj h D) := by
  dsimp only
  refine ⟨pair_path_connected r,path_pair_degree_bound (r+1),?_⟩
  obtain ⟨hL,hR⟩ := actual_graph_exact_both (SimpleGraph.pathGraph (r+1))
      (fun i : Fin (r+1)×Fin 2=>i.1) copy_pair_attach
  have hp := pair_family_total (r+1)
  rw [hp.1] at hL
  rw [hp.2] at hR
  exact ⟨hL,hR⟩

theorem unbounded_path_family_gap (C : ℕ) :
    ∃ r : ℕ,0<r ∧
      total (Fin r×Fin 2) (Fin r) true+C≤total (Fin r×Fin 2) (Fin r) false := by
  refine ⟨C+1,by omega,?_⟩
  rw [exact_gap]
  simp only [Fintype.card_prod,Fintype.card_fin]
  omega

#print axioms diag_inj
#print axioms rowIn_inj
#print axioms diag_actual_adj
#print axioms row_actual_adj
#print axioms outside_diag_only_column0
#print axioms outside_row_only_root
#print axioms free_diag
#print axioms free_row_false
#print axioms local_diag_isolates
#print axioms local_row_isolates
#print axioms local_diag_bound
#print axioms local_row_bound
#print axioms diag_piece_mem
#print axioms row_piece_mem
#print axioms belongs_unique
#print axioms pieces_disjoint
#print axioms selection_card
#print axioms copy_card
#print axioms row_count
#print axioms selection_subset
#print axioms global_lower
#print axioms chosen_card
#print axioms diag_chosen_mem
#print axioms row_chosen_mem
#print axioms host_dominated
#print axioms row_dominated
#print axioms diag_dominate_lift
#print axioms every_vertex_dom_or_diag
#print axioms diag_edge_same
#print axioms chosen_isolates
#print axioms chosen_xi
#print axioms exact_global_L
#print axioms exact_global_R
#print axioms exact_gap
#print axioms base_symmetric
#print axioms base_loopless
#print axioms sadj_symmetric
#print axioms sadj_loopless
#print axioms actual_graph_exact_both
#print axioms total_closed_form
#print axioms copy_pair_attach
#print axioms pair_family_card
#print axioms pair_family_total
#print axioms local_reachable_root
#print axioms copy_reaches_host
#print axioms base_connected
#print axioms local_neighbor_bound
#print axioms copy_degree_bound
#print axioms host_pair_degree_bound
#print axioms path_neighbor_bound
#print axioms path_pair_degree_bound
#print axioms pair_path_connected
#print axioms dominating_implies_xi
#print axioms xi_minimum_at_most_domination
#print axioms full_pair_path_family
#print axioms unbounded_path_family_gap

end SierpinskiHosts
