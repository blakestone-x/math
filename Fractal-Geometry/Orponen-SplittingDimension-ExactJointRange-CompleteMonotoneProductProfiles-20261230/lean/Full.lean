import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

open scoped BigOperators
namespace SplittingFiniteTree

inductive Tree : List ℕ → Type
  | leaf : Bool → Tree []
  | node {b : ℕ} {bs : List ℕ} : (Fin b → Tree bs) → Tree (b::bs)

def occupied : {bs : List ℕ} → Tree bs → Bool
  | [], .leaf x => x
  | _::_, .node children => decide (∃ i, occupied (children i) = true)

def chosen {b : ℕ} {bs : List ℕ} (children : Fin b → Tree bs) : Finset (Fin b) :=
  Finset.univ.filter fun i => occupied (children i)

def active : List ℕ → ℕ
  | [] => 0
  | b::bs => (if 1<b then 1 else 0)+active bs

def splits : {bs : List ℕ} → Tree bs → ℕ
  | [], .leaf _ => 0
  | _::_, .node children =>
      (if 1<(chosen children).card then 1 else 0) +
      Finset.univ.sup (fun i => splits (children i))

noncomputable def mass : {bs : List ℕ} → Tree bs → ℝ
  | [], .leaf x => if x then 1 else 0
  | b::_, .node children => (∑ i, mass (children i))/b

theorem occupied_node {b : ℕ} {bs : List ℕ} (children : Fin b → Tree bs) :
    occupied (.node children)=true ↔ (chosen children).Nonempty := by
  simp [occupied,chosen,Finset.nonempty_iff_ne_empty]

theorem mass_nonneg {bs : List ℕ} (t : Tree bs) : 0 ≤ mass t := by
  induction t with
  | leaf x => cases x <;> norm_num [mass]
  | node children ih =>
    rw [mass]
    exact div_nonneg (Finset.sum_nonneg (fun i _ => ih i)) (by positivity)

theorem empty_mass_zero {bs : List ℕ} (t : Tree bs) :
    occupied t=false → mass t=0 := by
  induction t with
  | leaf x => cases x <;> simp [occupied,mass]
  | node children ih =>
    intro h
    have hh : ∀ i, occupied (children i)=false := by
      intro i
      by_contra! hn
      have ht : occupied (Tree.node children)=true := (occupied_node _).mpr ⟨i,by simp [chosen,hn]⟩
      rw [h] at ht; contradiction
    rw [mass,Finset.sum_eq_zero (fun i _ => ih i (hh i)),zero_div]

theorem child_splits_le {b : ℕ} {bs : List ℕ} (children : Fin b → Tree bs) (i : Fin b) :
    splits (children i) ≤ Finset.univ.sup (fun j => splits (children j)) := by
  exact Finset.le_sup (s := Finset.univ) (f := fun j => splits (children j)) (Finset.mem_univ i)

theorem split_tree_bound {bs : List ℕ} (t : Tree bs) :
    mass t*(2:ℝ)^active bs ≤ (2:ℝ)^splits t := by
  induction t with
  | leaf x => cases x <;> norm_num [mass,active,splits]
  | @node b bs children ih =>
    let C := chosen children
    let p := Finset.univ.sup (fun i => splits (children i))
    have hchild (i : Fin b) : mass (children i)*(2:ℝ)^active bs ≤ (2:ℝ)^p :=
      (ih i).trans (pow_le_pow_right₀ (by norm_num) (child_splits_le children i))
    have he (i : Fin b) (hi : i∉C) : mass (children i)=0 := by
      apply empty_mass_zero
      simpa [C,chosen] using hi
    have hsum : (∑ i, mass (children i))*(2:ℝ)^active bs ≤ (C.card:ℝ)*(2:ℝ)^p := by
      rw [Finset.sum_mul]
      have hzero : ∑ i : Fin b, mass (children i)*(2:ℝ)^active bs =
          ∑ i ∈ C, mass (children i)*(2:ℝ)^active bs := by
        symm
        apply Finset.sum_subset (Finset.subset_univ _)
        intro i hi hn
        rw [he i hn,zero_mul]
      rw [hzero]
      simpa using Finset.sum_le_sum (s := C) (fun i _ => hchild i)
    have hC : C.card≤b := by
      have := Finset.card_le_card (Finset.subset_univ C)
      simpa using this
    by_cases hb : b=0
    · subst b
      simp [mass]
    · have hb' : 0 < (b:ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hb
      have hp0 : 0 ≤ (2:ℝ)^p := by positivity
      have hcb : (C.card:ℝ)≤b := by exact_mod_cast hC
      simp only [mass,active,splits]
      change ((∑ i, mass (children i))/(b:ℝ))*(2:ℝ)^((if 1<b then 1 else 0)+active bs) ≤
        (2:ℝ)^((if 1<C.card then 1 else 0)+p)
      rw [div_mul_eq_mul_div]
      apply (div_le_iff₀ hb').2
      by_cases hB : 1<b
      · rw [if_pos hB,pow_add]
        norm_num only [pow_one]
        by_cases hsplit : 1<C.card
        · rw [if_pos hsplit,pow_add]
          norm_num only [pow_one]
          calc
            _ = 2*((∑ i, mass (children i))*(2:ℝ)^active bs) := by ring
            _ ≤ 2*((C.card:ℝ)*(2:ℝ)^p) := mul_le_mul_of_nonneg_left hsum (by norm_num)
            _ ≤ _ := by nlinarith [mul_le_mul_of_nonneg_right hcb hp0]
        · rw [if_neg hsplit,zero_add]
          have hc1 : (C.card:ℝ)≤1 := by exact_mod_cast (show C.card≤1 by omega)
          have hb2 : (2:ℝ)≤b := by exact_mod_cast (show 2≤b by omega)
          calc
            _ = 2*((∑ i, mass (children i))*(2:ℝ)^active bs) := by ring
            _ ≤ 2*((C.card:ℝ)*(2:ℝ)^p) := mul_le_mul_of_nonneg_left hsum (by norm_num)
            _ ≤ _ := by nlinarith [mul_le_mul_of_nonneg_right hc1 hp0,mul_le_mul_of_nonneg_right hb2 hp0]
      · rw [if_neg hB,zero_add]
        have hc : ¬ 1<C.card := by omega
        rw [if_neg hc,zero_add]
        exact hsum.trans (by nlinarith [mul_le_mul_of_nonneg_right hcb hp0])

def Path : List ℕ → Type
  | [] => Unit
  | b::bs => Fin b × Path bs

instance pathFintype (bs : List ℕ) : Fintype (Path bs) := by
  induction bs with
  | nil => exact inferInstanceAs (Fintype Unit)
  | cons b bs ih => letI := ih; exact inferInstanceAs (Fintype (Fin b × Path bs))

def selected : {bs : List ℕ} → Tree bs → Path bs → Bool
  | [], .leaf x, _ => x
  | _::_, .node children, p => selected (children p.1) p.2

def fromPredicate : (bs : List ℕ) → (Path bs → Bool) → Tree bs
  | [], P => .leaf (P ())
  | _::bs, P => .node (fun i => fromPredicate bs (fun p => P (i,p)))

theorem selected_fromPredicate (bs : List ℕ) (P : Path bs → Bool) (p : Path bs) :
    selected (fromPredicate bs P) p=P p := by
  induction bs with
  | nil => cases p; rfl
  | cons b bs ih => exact ih _ p.2

theorem occupied_iff_path {bs : List ℕ} (t : Tree bs) :
    occupied t=true ↔ ∃ p : Path bs, selected t p=true := by
  induction t with
  | leaf x => simp [occupied,selected,Path]
  | @node b bs children ih =>
    constructor
    · intro h
      obtain ⟨i,hi⟩ := (occupied_node children).mp h
      have hi' : occupied (children i)=true := by simpa [chosen] using hi
      obtain ⟨p,hp⟩ := (ih i).mp hi'
      exact ⟨(i,p),hp⟩
    · rintro ⟨p,hp⟩
      have hi' := (ih p.1).mpr ⟨p.2,hp⟩
      exact (occupied_node children).mpr ⟨p.1,by simp [chosen,hi']⟩

def pathSplits : {bs : List ℕ} → Tree bs → Path bs → ℕ
  | [], .leaf _, _ => 0
  | _::_, .node children, p =>
      (if 1<(chosen children).card then 1 else 0) + pathSplits (children p.1) p.2

theorem pathSplits_le {bs : List ℕ} (t : Tree bs) (p : Path bs) :
    pathSplits t p≤splits t := by
  induction t with
  | leaf x => exact Nat.le_refl _
  | node children ih =>
    simp only [pathSplits,splits]
    exact Nat.add_le_add_left ((ih p.1 p.2).trans (child_splits_le children p.1)) _

theorem empty_splits_zero {bs : List ℕ} (t : Tree bs) :
    occupied t=false → splits t=0 := by
  induction t with
  | leaf x => simp [splits]
  | node children ih =>
    intro h
    have hc : chosen children=∅ := by
      by_contra hn
      have hh := (occupied_node children).mpr (Finset.nonempty_iff_ne_empty.mpr hn)
      rw [h] at hh; contradiction
    have hchild : ∀ i, occupied (children i)=false := by
      intro i
      by_contra! hn
      have he : i∈chosen children := by simp [chosen,hn]
      rw [hc] at he; exact Finset.notMem_empty i he
    simp only [splits,hc,Finset.card_empty,if_neg (by omega : ¬ 1<0),zero_add]
    exact Finset.sup_eq_zero.mpr (fun i _ => ih i (hchild i))

theorem exists_max_path {bs : List ℕ} (t : Tree bs) (ht : occupied t=true) :
    ∃ p : Path bs, selected t p=true ∧ pathSplits t p=splits t := by
  induction t with
  | leaf x => exact ⟨(),ht,rfl⟩
  | @node b bs children ih =>
    obtain ⟨i,hi⟩ := (occupied_node children).mp ht
    let m := Finset.univ.sup (fun j => splits (children j))
    have hchoose : ∃ j : Fin b, occupied (children j)=true ∧ splits (children j)=m := by
      by_cases hm : m=0
      · refine ⟨i,by simpa [chosen] using hi,?_⟩
        apply Nat.le_antisymm
        · exact child_splits_le children i
        · simp [hm]
      · obtain ⟨j,hj,hmax⟩ := Finset.exists_mem_eq_sup Finset.univ ⟨i,Finset.mem_univ i⟩ (fun j => splits (children j))
        refine ⟨j,?_,hmax.symm⟩
        by_contra! hn
        exact hm (hmax.trans (empty_splits_zero (children j) (by simpa using hn)))
    obtain ⟨j,hj,hmax⟩ := hchoose
    obtain ⟨p,hp,he⟩ := ih j hj
    exact ⟨(j,p),hp,by simp only [pathSplits,splits,he,hmax,m]⟩

theorem splits_le_active {bs : List ℕ} (t : Tree bs) : splits t≤active bs := by
  induction t with
  | leaf _ => rfl
  | @node b bs children ih =>
    have hC : (chosen children).card≤b := by
      simpa using Finset.card_le_card (Finset.subset_univ (chosen children))
    simp only [splits,active]
    apply Nat.add_le_add
    · split <;> split <;> omega
    · exact Finset.sup_le (fun i _ => ih i)

def countLeaves : {bs : List ℕ} → Tree bs → ℕ
  | [], .leaf x => if x then 1 else 0
  | _::_, .node children => ∑ i, countLeaves (children i)

theorem countLeaves_exact {bs : List ℕ} (t : Tree bs) :
    countLeaves t = ∑ p : Path bs, if selected t p then (1:ℕ) else 0 := by
  induction t with
  | leaf x => cases x <;> decide
  | @node b bs children ih =>
    change ∑ i, countLeaves (children i) = ∑ p : Fin b × Path bs, if selected (children p.1) p.2 then 1 else 0
    rw [Fintype.sum_prod_type]
    simp_rw [ih]

theorem path_card (bs : List ℕ) : Fintype.card (Path bs)=bs.prod := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    change Fintype.card (Fin b × Path bs)=b*bs.prod
    rw [Fintype.card_prod,Fintype.card_fin,ih]

theorem mass_exact {bs : List ℕ} (t : Tree bs) :
    mass t = (countLeaves t:ℝ)/(bs.prod:ℝ) := by
  induction t with
  | leaf x => cases x <;> norm_num [mass,countLeaves]
  | @node b bs children ih =>
    simp only [mass,countLeaves,List.prod_cons,Nat.cast_mul,Nat.cast_sum,ih]
    rw [← Finset.sum_div,div_div]
    rw [mul_comm]

theorem countLeaves_card {bs : List ℕ} (t : Tree bs) :
    countLeaves t=(Finset.univ.filter fun p : Path bs => selected t p).card := by
  rw [countLeaves_exact,Finset.card_filter]

noncomputable def treeOfSubset (bs : List ℕ) (S : Finset (Path bs)) : Tree bs := by
  classical
  exact fromPredicate bs (fun p => decide (p∈S))

theorem treeOfSubset_exact (bs : List ℕ) (S : Finset (Path bs)) (p : Path bs) :
    selected (treeOfSubset bs S) p=true ↔ p∈S := by
  classical
  simp [treeOfSubset,selected_fromPredicate]

theorem subset_uniform_mass (bs : List ℕ) (S : Finset (Path bs)) :
    mass (treeOfSubset bs S)=(S.card:ℝ)/(Fintype.card (Path bs):ℝ) := by
  rw [mass_exact,← path_card,countLeaves_card]
  congr 1
  have hh : (Finset.univ.filter fun p : Path bs => selected (treeOfSubset bs S) p)=S := by
    ext p
    simp [treeOfSubset_exact]
  rw [hh]

theorem subset_mass_bound (bs : List ℕ) (S : Finset (Path bs)) :
    ((S.card:ℝ)/(Fintype.card (Path bs):ℝ))*(2:ℝ)^active bs ≤
      (2:ℝ)^splits (treeOfSubset bs S) := by
  rw [← subset_uniform_mass]
  exact split_tree_bound (treeOfSubset bs S)

def pathAppendEquiv (bs cs : List ℕ) : Path (bs++cs) ≃ Path bs × Path cs := by
  induction bs with
  | nil =>
    refine ⟨fun p => ((),p), Prod.snd, ?_, ?_⟩
    · intro p; rfl
    · rintro ⟨p,q⟩; cases p; rfl
  | cons b bs ih =>
    refine ⟨fun p => ((p.1,(ih p.2).1),(ih p.2).2), fun p => (p.1.1,ih.symm (p.1.2,p.2)), ?_, ?_⟩
    · rintro ⟨i,p⟩; simp
    · rintro ⟨⟨i,p⟩,q⟩; simp

noncomputable def cylinder (bs cs : List ℕ) (S : Finset (Path bs)) :
    Finset (Path (bs++cs)) := by
  classical
  exact (S ×ˢ (Finset.univ : Finset (Path cs))).map (pathAppendEquiv bs cs).symm.toEmbedding

theorem cylinder_card (bs cs : List ℕ) (S : Finset (Path bs)) :
    (cylinder bs cs S).card=S.card*Fintype.card (Path cs) := by
  classical
  simp [cylinder,Finset.card_product]

theorem cylinder_ratio (bs cs : List ℕ) (S : Finset (Path bs))
    (hc : 0<Fintype.card (Path cs)) :
    ((cylinder bs cs S).card:ℝ)/(Fintype.card (Path (bs++cs)):ℝ)=
      (S.card:ℝ)/(Fintype.card (Path bs):ℝ) := by
  have he : Fintype.card (Path (bs++cs))=Fintype.card (Path bs)*Fintype.card (Path cs) := by
    rw [← Fintype.card_prod]
    exact Fintype.card_congr (pathAppendEquiv bs cs)
  rw [cylinder_card,he,Nat.cast_mul,Nat.cast_mul,mul_div_mul_right]
  exact_mod_cast (Nat.ne_of_gt hc)

theorem fractional_mass_bound {Ω I : Type*} [Fintype Ω] [Fintype I]
    (μ : Ω→ℝ) (a ρ : I→ℝ) (P : I→Ω→Bool) (C : ℝ)
    (hμ : ∀ p, 0≤μ p) (hprob : ∑ p, μ p=1)
    (ha : ∀ i, 0≤a i)
    (hcover : ∀ p, 1≤∑ i, if P i p then a i else 0)
    (hcost : ∀ i, (∑ p, if P i p then μ p else 0)≤C*ρ i) :
    1≤C*(∑ i, a i*ρ i) := by
  calc
    1 = ∑ p, μ p := hprob.symm
    _ ≤ ∑ p, μ p*(∑ i, if P i p then a i else 0) := Finset.sum_le_sum (fun p _ => by simpa using mul_le_mul_of_nonneg_left (hcover p) (hμ p))
    _ = ∑ i, a i*(∑ p, if P i p then μ p else 0) := by
      simp_rw [Finset.mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i hi
      apply Finset.sum_congr rfl
      intro p hp
      split <;> ring
    _ ≤ ∑ i, a i*(C*ρ i) := Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hcost i) (ha i))
    _ = _ := by rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i hi; ring

theorem subset_cost_bound (bs : List ℕ) (S : Finset (Path bs))
    (scale C : ℝ) (hscale : 0<scale) (hC : scale≤C*(2:ℝ)^active bs) :
    (S.card:ℝ)/(Fintype.card (Path bs):ℝ) ≤ C*((2:ℝ)^splits (treeOfSubset bs S)/scale) := by
  have hp := subset_mass_bound bs S
  have hm : 0≤(S.card:ℝ)/(Fintype.card (Path bs):ℝ) := by positivity
  have hc0 : 0≤C := by
    by_contra! hn
    have hbad := mul_neg_of_neg_of_pos hn (show 0<(2:ℝ)^active bs by positivity)
    linarith
  rw [← mul_div_assoc]
  apply (le_div_iff₀ hscale).2
  calc
    _ ≤ ((S.card:ℝ)/(Fintype.card (Path bs):ℝ))*(C*(2:ℝ)^active bs) :=
      mul_le_mul_of_nonneg_left hC hm
    _ = C*(((S.card:ℝ)/(Fintype.card (Path bs):ℝ))*(2:ℝ)^active bs) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hp hc0

theorem finite_uniform_fractional_cover {I : Type*} [Fintype I]
    (bs : List ℕ) [DecidableEq (Path bs)] (S : I→Finset (Path bs)) (a scale : I→ℝ) (C : ℝ)
    (hn : 0<Fintype.card (Path bs))
    (ha : ∀ i, 0≤a i) (hs : ∀ i, 0<scale i)
    (hC : ∀ i, scale i≤C*(2:ℝ)^active bs)
    (hcover : ∀ p : Path bs, 1≤∑ i, if p∈S i then a i else 0) :
    1≤C*∑ i, a i*((2:ℝ)^splits (treeOfSubset bs (S i))/scale i) := by
  classical
  let N : ℝ := Fintype.card (Path bs)
  have hN : 0<N := by dsimp [N]; exact_mod_cast hn
  let μ : Path bs→ℝ := fun _ => 1/N
  let P : I→Path bs→Bool := fun i p => decide (p∈S i)
  apply fractional_mass_bound μ a _ P C (fun _ => by dsimp [μ]; positivity) _ ha _ _
  · simp [μ,N,hN.ne']
  · intro p
    simpa [P] using hcover p
  · intro i
    have hh : ∑ p : Path bs, (if P i p then μ p else 0) = (S i).card/N := by
      simp [P,μ,div_eq_mul_inv]
    rw [hh]
    exact subset_cost_bound bs (S i) (scale i) C (hs i) (hC i)

noncomputable def cylinderAt (bs cs full : List ℕ) (h : bs++cs=full)
    (S : Finset (Path bs)) : Finset (Path full) := h ▸ cylinder bs cs S

theorem cylinderAt_ratio (bs cs full : List ℕ) (h : bs++cs=full)
    (S : Finset (Path bs)) (hc : 0<Fintype.card (Path cs)) :
    ((cylinderAt bs cs full h S).card:ℝ)/(Fintype.card (Path full):ℝ)=
      (S.card:ℝ)/(Fintype.card (Path bs):ℝ) := by
  subst full
  exact cylinder_ratio bs cs S hc

theorem finite_varying_depth_cover {I : Type*} [Fintype I]
    (full : List ℕ) [DecidableEq (Path full)]
    (bs cs : I→List ℕ) (h : ∀ i, bs i++cs i=full)
    (S : ∀ i, Finset (Path (bs i))) (a scale : I→ℝ) (C : ℝ)
    (hn : 0<Fintype.card (Path full)) (ht : ∀ i, 0<Fintype.card (Path (cs i)))
    (ha : ∀ i, 0≤a i) (hs : ∀ i, 0<scale i)
    (hC : ∀ i, scale i≤C*(2:ℝ)^active (bs i))
    (hcover : ∀ p : Path full, 1≤∑ i, if p∈cylinderAt (bs i) (cs i) full (h i) (S i) then a i else 0) :
    1≤C*∑ i, a i*((2:ℝ)^splits (treeOfSubset (bs i) (S i))/scale i) := by
  classical
  let N : ℝ := Fintype.card (Path full)
  have hN : 0<N := by dsimp [N]; exact_mod_cast hn
  let μ : Path full→ℝ := fun _ => 1/N
  let T (i : I) := cylinderAt (bs i) (cs i) full (h i) (S i)
  let P : I→Path full→Bool := fun i p => decide (p∈T i)
  apply fractional_mass_bound μ a _ P C (fun _ => by dsimp [μ]; positivity) _ ha _ _
  · simp [μ,N,hN.ne']
  · intro p
    simpa [P,T] using hcover p
  · intro i
    have hh : ∑ p : Path full, (if P i p then μ p else 0) = (T i).card/N := by
      simp [P,μ,div_eq_mul_inv]
    rw [hh]
    have he : (T i).card/N = (S i).card/(Fintype.card (Path (bs i)):ℝ) :=
      cylinderAt_ratio (bs i) (cs i) full (h i) (S i) (ht i)
    rw [he]
    exact subset_cost_bound (bs i) (S i) (scale i) C (hs i) (hC i)

theorem path_nonempty (bs : List ℕ) (h : ∀ b∈bs, 0<b) : Nonempty (Path bs) := by
  induction bs with
  | nil => exact ⟨()⟩
  | cons b bs ih =>
    obtain ⟨p⟩ := ih (fun j hj => h j (List.mem_cons_of_mem _ hj))
    exact ⟨(⟨0,h b (by simp)⟩,p)⟩

theorem full_tree_occupied (bs : List ℕ) (h : ∀ b∈bs, 0<b) :
    occupied (fromPredicate bs (fun _ => true))=true := by
  obtain ⟨p⟩ := path_nonempty bs h
  exact (occupied_iff_path _).mpr ⟨p,by rw [selected_fromPredicate]⟩

theorem full_tree_splits (bs : List ℕ) (h : ∀ b∈bs, 0<b) :
    splits (fromPredicate bs (fun _ => true))=active bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have hb : 0<b := h b (by simp)
    have ht : ∀ j∈bs, 0<j := fun j hj => h j (List.mem_cons_of_mem _ hj)
    have ho := full_tree_occupied bs ht
    have hc : chosen (fun _ : Fin b => fromPredicate bs (fun _ => true))=Finset.univ := by
      ext i
      simp [chosen,ho]
    have hp : Finset.univ.sup (fun _ : Fin b => splits (fromPredicate bs (fun _ => true))) =
        splits (fromPredicate bs (fun _ => true)) := by
      apply le_antisymm
      · exact Finset.sup_le (fun i _ => le_rfl)
      · exact Finset.le_sup (s := Finset.univ) (f := fun _ : Fin b => splits (fromPredicate bs (fun _ => true))) (Finset.mem_univ ⟨0,hb⟩)
    simp only [fromPredicate,splits,active,hc,Finset.card_univ,Fintype.card_fin]
    rw [hp,ih ht]

def digitBranches (d : ℕ) (counts : List ℕ) : List ℕ := counts.map (fun j => 2^(d*j))

theorem digitBranches_pos (d : ℕ) (counts : List ℕ) : ∀ b∈digitBranches d counts, 0<b := by
  intro b hb
  obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hb
  positivity

theorem digit_active (d : ℕ) (hd : 0<d) (counts : List ℕ) :
    active (digitBranches d counts) = (counts.filter fun j => 0<j).length := by
  induction counts with
  | nil => rfl
  | cons j js ih =>
    simp only [digitBranches,List.map_cons,active,List.filter_cons]
    change (if 1<2^(d*j) then 1 else 0)+active (digitBranches d js) = _
    rw [ih]
    by_cases hj : j=0
    · simp [hj]
    · have hp : 1 < 2^(d*j) := by
        exact one_lt_pow₀ (by norm_num) (Nat.ne_of_gt (Nat.mul_pos hd (Nat.pos_of_ne_zero hj)))
      have hpos : 0<j := Nat.pos_of_ne_zero hj
      simp [hp,hpos]
      omega

theorem digit_full_splits (d : ℕ) (hd : 0<d) (counts : List ℕ) :
    splits (fromPredicate (digitBranches d counts) (fun _ => true)) =
      (counts.filter fun j => 0<j).length := by
  rw [full_tree_splits _ (digitBranches_pos d counts),digit_active d hd]

end SplittingFiniteTree

#print axioms SplittingFiniteTree.occupied_node
#print axioms SplittingFiniteTree.mass_nonneg
#print axioms SplittingFiniteTree.empty_mass_zero
#print axioms SplittingFiniteTree.child_splits_le
#print axioms SplittingFiniteTree.split_tree_bound
#print axioms SplittingFiniteTree.selected_fromPredicate
#print axioms SplittingFiniteTree.occupied_iff_path
#print axioms SplittingFiniteTree.pathSplits_le
#print axioms SplittingFiniteTree.empty_splits_zero
#print axioms SplittingFiniteTree.exists_max_path
#print axioms SplittingFiniteTree.splits_le_active
#print axioms SplittingFiniteTree.countLeaves_exact
#print axioms SplittingFiniteTree.path_card
#print axioms SplittingFiniteTree.mass_exact
#print axioms SplittingFiniteTree.countLeaves_card
#print axioms SplittingFiniteTree.treeOfSubset_exact
#print axioms SplittingFiniteTree.subset_uniform_mass
#print axioms SplittingFiniteTree.subset_mass_bound
#print axioms SplittingFiniteTree.cylinder_card
#print axioms SplittingFiniteTree.cylinder_ratio
#print axioms SplittingFiniteTree.fractional_mass_bound
#print axioms SplittingFiniteTree.subset_cost_bound
#print axioms SplittingFiniteTree.finite_uniform_fractional_cover
#print axioms SplittingFiniteTree.cylinderAt_ratio
#print axioms SplittingFiniteTree.finite_varying_depth_cover
#print axioms SplittingFiniteTree.path_nonempty
#print axioms SplittingFiniteTree.full_tree_occupied
#print axioms SplittingFiniteTree.full_tree_splits
#print axioms SplittingFiniteTree.digitBranches_pos
#print axioms SplittingFiniteTree.digit_active
#print axioms SplittingFiniteTree.digit_full_splits
