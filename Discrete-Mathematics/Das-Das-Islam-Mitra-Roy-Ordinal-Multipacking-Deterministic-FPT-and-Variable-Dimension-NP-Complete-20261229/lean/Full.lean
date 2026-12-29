import Mathlib.Tactic
namespace OrdinalPackingFormal
open Finset
variable {V : Type*} [DecidableEq V]

abbrev Constraint (V : Type*) := Finset V × ℕ
def excess (S : Finset V) (c : Constraint V) : ℕ := (S ∩ c.1).card - c.2
def feasible (S : Finset V) (c : Constraint V) : Prop := (S ∩ c.1).card ≤ c.2

theorem excess_mono {A B : Finset V} (h : A ⊆ B) (c : Constraint V) :
    excess A c ≤ excess B c := by
  exact Nat.sub_le_sub_right (card_le_card (by
    intro x hx
    simp only [mem_inter] at hx ⊢
    exact ⟨h hx.1, hx.2⟩)) _

theorem repair_one (S : Finset V) (c : Constraint V) :
    ∃ T ⊆ S, feasible T c ∧ T.card + excess S c = S.card := by
  obtain ⟨D,hD,hcard⟩ := exists_subset_card_eq
    (Nat.sub_le (S ∩ c.1).card c.2)
  refine ⟨S \ D, sdiff_subset, ?_, ?_⟩
  · unfold feasible
    have heq : (S \ D) ∩ c.1 = (S ∩ c.1) \ D := by
      ext x
      simp only [mem_inter,mem_sdiff]
      tauto
    rw [heq, card_sdiff_of_subset hD, hcard]
    omega
  · have hDS : D ⊆ S := hD.trans inter_subset_left
    unfold excess
    rw [← hcard]
    exact card_sdiff_add_card_eq_card hDS

theorem sum_excess_mono {A B : Finset V} (h : A ⊆ B) (cs : List (Constraint V)) :
    (cs.map (excess A)).sum ≤ (cs.map (excess B)).sum := by
  induction cs with
  | nil => simp
  | cons d ds hd =>
    simp only [List.map_cons,List.sum_cons]
    exact Nat.add_le_add (excess_mono h d) hd

theorem repair_all (cs : List (Constraint V)) (S : Finset V) :
    ∃ T ⊆ S, (∀ c ∈ cs, feasible T c) ∧
      S.card ≤ T.card + (cs.map (excess S)).sum := by
  induction cs generalizing S with
  | nil => exact ⟨S,Subset.refl _,by simp,by simp⟩
  | cons c cs ih =>
    obtain ⟨A,hAS,hAc,hcard⟩ := repair_one S c
    obtain ⟨T,hTA,hTcs,hTc⟩ := ih A
    have hsum := sum_excess_mono hAS cs
    refine ⟨T,hTA.trans hAS,?_,?_⟩
    · intro d hd
      rcases List.mem_cons.mp hd with rfl | hd
      · exact (card_le_card (by
          intro x hx
          simp only [mem_inter] at hx ⊢
          exact ⟨hTA hx.1,hx.2⟩)).trans hAc
      · exact hTcs _ hd
    · simp only [List.map_cons,List.sum_cons]
      omega

def pot (d : ℤ) : ℚ :=
  if d < 0 then (121/1000 : ℚ) / 11 ^ (-d).toNat
  else if d % 2 = 0 then
    (3/10 : ℚ)*d^2 + (33/50 : ℚ)*d + 121/1000
  else (3/10 : ℚ)*d^2 + (33/50 : ℚ)*d + 371/1000

def cost (d : ℤ) : ℚ := ((max 0 ((d+1)/2) : ℤ) : ℚ)

theorem pot_nonneg (d : ℤ) : 0 ≤ pot d := by
  unfold pot
  split
  · positivity
  · rename_i h
    have hd : 0 ≤ (d:ℚ) := by exact_mod_cast (le_of_not_gt h)
    split <;> positivity
theorem bellman (d : ℤ) :
    pot d = cost d + (1/12 : ℚ)*pot (d+1) + (11/12 : ℚ)*pot (d-1) := by
  by_cases hd : d ≤ -2
  · have h0 : d < 0 := by omega
    have h1 : d+1 < 0 := by omega
    have h2 : d-1 < 0 := by omega
    have ha : (-d).toNat = (-(d+1)).toNat + 1 := by omega
    have hb : (-(d-1)).toNat = (-(d+1)).toNat + 2 := by omega
    have hz : max 0 ((d+1)/2) = 0 := by omega
    simp only [pot,if_pos h0,if_pos h1,if_pos h2,cost,hz,Int.cast_zero,zero_add,ha,hb,pow_add]
    have hn : (11:ℚ)^(-(d+1)).toNat ≠ 0 := by positivity
    field_simp
    ring
  · by_cases he : d = -1
    · subst d
      norm_num [pot,cost,Int.toNat]
    · by_cases hz : d = 0
      · subst d
        norm_num [pot,cost]
      · have h0 : ¬ d < 0 := by omega
        have h1 : ¬ d+1 < 0 := by omega
        have h2 : ¬ d-1 < 0 := by omega
        have hc : 0 ≤ (d+1)/2 := by omega
        by_cases hpar : d%2=0
        · have hpar1 : (d+1)%2 ≠ 0 := by omega
          have hpar2 : (d-1)%2 ≠ 0 := by omega
          have heq : 2*((d+1)/2)=d := by omega
          have hcast : (2:ℚ)*(((d+1)/2:ℤ):ℚ) = d := by exact_mod_cast heq
          simp only [pot,if_neg h0,if_neg h1,if_neg h2,if_pos hpar,if_neg hpar1,if_neg hpar2,cost,max_eq_right hc,Int.cast_add,Int.cast_sub,Int.cast_one]
          linarith
        · have hpar1 : (d+1)%2 = 0 := by omega
          have hpar2 : (d-1)%2 = 0 := by omega
          have heq : 2*((d+1)/2)=d+1 := by omega
          have hcast : (2:ℚ)*(((d+1)/2:ℤ):ℚ) = (d:ℚ)+1 := by exact_mod_cast heq
          simp only [pot,if_neg h0,if_neg h1,if_neg h2,if_neg hpar,if_pos hpar1,if_pos hpar2,cost,max_eq_right hc,Int.cast_add,Int.cast_sub,Int.cast_one]
          linarith

def walkCost : ℕ → ℤ → ℚ
  | 0, _ => 0
  | n+1, d => cost d + (1/12 : ℚ)*walkCost n (d+1) + (11/12 : ℚ)*walkCost n (d-1)

theorem walk_cost_bound (n : ℕ) (d : ℤ) : walkCost n d ≤ pot d := by
  induction n generalizing d with
  | zero => exact pot_nonneg d
  | succ n ih =>
    rw [walkCost,bellman d]
    linarith [ih (d+1),ih (d-1)]

def layerCost : ℕ → ℤ → ℚ
  | 0,d => cost d
  | n+1,d => (1/12 : ℚ)*layerCost n (d+1) + (11/12 : ℚ)*layerCost n (d-1)

theorem walkCost_sum (n : ℕ) (d : ℤ) :
    walkCost n d = ∑ k ∈ Finset.range n, layerCost k d := by
  induction n generalizing d with
  | zero => simp [walkCost]
  | succ n ih =>
    rw [walkCost,ih,ih,Finset.mul_sum,Finset.mul_sum,add_assoc,← Finset.sum_add_distrib]
    rw [Finset.sum_range_succ']
    rw [add_comm (cost d)]
    rfl

theorem exact_excess_bound (n : ℕ) :
    (∑ k ∈ Finset.range n, layerCost (k+2) 0) ≤ 113/3000 := by
  have h := walk_cost_bound (n+2) 0
  rw [walkCost_sum,Finset.sum_range_succ',Finset.sum_range_succ'] at h
  have h0 : layerCost 0 0 = 0 := by norm_num [layerCost,cost]
  have h1 : layerCost 1 0 = 1/12 := by norm_num [layerCost,cost]
  have hp : pot 0 = 121/1000 := by norm_num [pot]
  rw [h0,h1,hp,add_zero] at h
  have heq : (∑ k ∈ Finset.range n, layerCost (k+2) 0) =
      ∑ k ∈ Finset.range n, layerCost (k+1+1) 0 := by
    congr 1
  rw [heq]
  linarith

def avg (f : Finset V → ℚ) : List V → Finset V → ℚ
  | [], S => f S
  | v::vs,S => (1/12 : ℚ)*avg f vs (insert v S) + (11/12 : ℚ)*avg f vs S

theorem avg_add (f g : Finset V → ℚ) (l : List V) (S : Finset V) :
    avg (fun T => f T + g T) l S = avg f l S + avg g l S := by
  induction l generalizing S with
  | nil => rfl
  | cons v l ih => simp only [avg,ih]; ring

theorem avg_sub (f g : Finset V → ℚ) (l : List V) (S : Finset V) :
    avg (fun T => f T - g T) l S = avg f l S - avg g l S := by
  induction l generalizing S with
  | nil => rfl
  | cons v l ih => simp only [avg,ih]; ring

theorem avg_zero (l : List V) (S : Finset V) :
    avg (fun _ => 0) l S = 0 := by
  induction l generalizing S with
  | nil => rfl
  | cons v l ih => simp [avg,ih]

theorem avg_list_sum (fs : List (Finset V → ℚ)) (l : List V) (S : Finset V) :
    avg (fun T => (fs.map (fun f => f T)).sum) l S = (fs.map (fun f => avg f l S)).sum := by
  induction fs with
  | nil => exact avg_zero l S
  | cons f fs ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [avg_add,ih]

theorem avg_choice (f : Finset V → ℚ) (l : List V) (S : Finset V) :
    ∃ T : Finset V, avg f l S ≤ f T := by
  induction l generalizing S with
  | nil => exact ⟨S,le_rfl⟩
  | cons v l ih =>
    by_cases h : avg f l S ≤ avg f l (insert v S)
    · obtain ⟨T,hT⟩ := ih (insert v S)
      exact ⟨T,by simp only [avg]; linarith⟩
    · obtain ⟨T,hT⟩ := ih S
      exact ⟨T,by simp only [avg]; linarith [le_of_not_ge h]⟩

def freeFrom (l : List V) (S : Finset V) : Prop := ∀ x ∈ l, x ∉ S

theorem free_tail_insert {v : V} {l : List V} {S : Finset V}
    (h : (v::l).Nodup) (hf : freeFrom (v::l) S) :
    freeFrom l (insert v S) := by
  intro x hx
  have hvx : x ≠ v := by
    intro he
    subst x
    exact (List.nodup_cons.mp h).1 hx
  simp only [mem_insert,not_or]
  exact ⟨hvx,hf x (List.mem_cons_of_mem _ hx)⟩

theorem avg_card (l : List V) (S : Finset V) (h : l.Nodup) (hf : freeFrom l S) :
    avg (fun T => T.card) l S = (S.card : ℚ) + l.length / 12 := by
  induction l generalizing S with
  | nil => simp [avg]
  | cons v l ih =>
    have hn := (List.nodup_cons.mp h).2
    have hfv := hf v (by simp)
    have hi := free_tail_insert h hf
    have ht : freeFrom l S := fun x hx => hf x (List.mem_cons_of_mem _ hx)
    simp only [avg,ih _ hn hi,ih _ hn ht,card_insert_of_notMem hfv,List.length_cons,Nat.cast_add,Nat.cast_one]
    ring

theorem avg_layer (P : Finset V) (l : List V) (S : Finset V)
    (h : l.Nodup) (hf : freeFrom l S) :
    avg (fun T => cost (2*((T ∩ P).card : ℤ) - P.card)) l S =
      layerCost (l.filter (· ∈ P)).length
        (2*((S ∩ P).card : ℤ) - P.card + (l.filter (· ∈ P)).length) := by
  induction l generalizing S with
  | nil => simp [avg,layerCost]
  | cons v l ih =>
    have hn := (List.nodup_cons.mp h).2
    have hfv := hf v (by simp)
    have hi := free_tail_insert h hf
    have ht : freeFrom l S := fun x hx => hf x (List.mem_cons_of_mem _ hx)
    by_cases hvP : v ∈ P
    · have he : insert v S ∩ P = insert v (S ∩ P) := by
        ext x
        simp only [mem_insert,mem_inter]
        constructor
        · rintro ⟨h|h,hp⟩
          · exact Or.inl h
          · exact Or.inr ⟨h,hp⟩
        · intro h
          rcases h with rfl | ⟨hs,hp⟩
          · exact ⟨Or.inl rfl,hvP⟩
          · exact ⟨Or.inr hs,hp⟩
      have hnP : v ∉ S ∩ P := by simp [hfv]
      simp only [avg,ih _ hn hi,ih _ hn ht,he,card_insert_of_notMem hnP,
        List.filter_cons,decide_eq_true_eq.mpr hvP,if_true,List.length_cons,Nat.cast_add,Nat.cast_one,layerCost]
      congr 2 <;> congr 1 <;> omega
    · have he : insert v S ∩ P = S ∩ P := by
        ext x
        simp only [mem_insert,mem_inter]
        constructor
        · rintro ⟨h|h,hp⟩
          · subst x; contradiction
          · exact ⟨h,hp⟩
        · intro ⟨hs,hp⟩; exact ⟨Or.inr hs,hp⟩
      simp only [avg,ih _ hn hi,ih _ hn ht,he,List.filter_cons,decide_eq_false_iff_not.mpr hvP,Bool.false_eq_true,if_false]
      ring

theorem cost_excess (S P : Finset V) :
    cost (2*((S ∩ P).card : ℤ) - P.card) = (excess S (P,P.card/2) : ℚ) := by
  unfold cost excess
  congr 1
  change max 0 ((2*(↑((S∩P).card):ℤ)-↑P.card+1)/2) = ↑((S∩P).card-P.card/2)
  omega

theorem avg_excess_univ [Fintype V] (P : Finset V) :
    avg (fun T => (excess T (P,P.card/2) : ℚ)) (Finset.univ : Finset V).toList ∅ =
      layerCost P.card 0 := by
  have heq : (fun T => (excess T (P,P.card/2) : ℚ)) =
      (fun T => cost (2*((T ∩ P).card : ℤ) - P.card)) := funext (fun T => (cost_excess T P).symm)
  rw [heq,avg_layer P _ _ (Finset.nodup_toList _) (by simp [freeFrom])]
  have hc : ((Finset.univ : Finset V).toList.filter (· ∈ P)).length = P.card := by
    rw [← List.toFinset_card_of_nodup ((Finset.nodup_toList _).filter _),List.toFinset_filter,Finset.toList_toFinset]
    simp
  rw [hc]
  simp

theorem avg_fin_sum {I : Type*} [DecidableEq I] (is : Finset I)
    (f : I → Finset V → ℚ) (l : List V) (S : Finset V) :
    avg (fun T => ∑ i ∈ is, f i T) l S = ∑ i ∈ is, avg (f i) l S := by
  induction is using Finset.induction_on with
  | empty => simp only [Finset.sum_empty,avg_zero]
  | insert i is hi ih =>
    simp only [Finset.sum_insert hi]
    rw [avg_add,ih]

theorem finite_ordinal_packing [Fintype V]
    (P : V → Fin (Fintype.card V-1) → Finset V)
    (hsize : ∀ v k, (P v k).card = k.val+2) :
    ∃ T : Finset V, (∀ v k, (T ∩ P v k).card ≤ (k.val+2)/2) ∧
      (137/3000 : ℚ)*Fintype.card V ≤ T.card := by
  classical
  let I := V × Fin (Fintype.card V-1)
  let c : I → Constraint V := fun i => (P i.1 i.2,(P i.1 i.2).card/2)
  let score : Finset V → ℚ := fun S => S.card - ∑ i : I, (excess S (c i) : ℚ)
  let l := (Finset.univ : Finset V).toList
  have hc : avg (fun S : Finset V => (S.card : ℚ)) l ∅ = (Fintype.card V : ℚ)/12 := by
    rw [avg_card _ _ (Finset.nodup_toList _) (by simp [freeFrom])]
    simp
  have he : avg (fun S : Finset V => ∑ i : I, (excess S (c i) : ℚ)) l ∅ ≤
      Fintype.card V * (113/3000 : ℚ) := by
    rw [avg_fin_sum]
    have heq : (∑ i : I, avg (fun S => (excess S (c i) : ℚ)) l ∅) =
        ∑ v : V, ∑ k : Fin (Fintype.card V-1), layerCost (k.val+2) 0 := by
      simp only [I,← Finset.univ_product_univ,Finset.sum_product]
      apply Finset.sum_congr rfl
      intro v hv
      apply Finset.sum_congr rfl
      intro k hk
      rw [← hsize v k]
      exact avg_excess_univ (P v k)
    rw [heq]
    have hrow : ∀ v : V, (∑ k : Fin (Fintype.card V-1), layerCost (k.val+2) 0)
        ≤ 113/3000 := fun _ => by
      rw [Fin.sum_univ_eq_sum_range (fun k => layerCost (k+2) 0)]
      exact exact_excess_bound _
    calc
      _ ≤ ∑ _v : V, (113/3000 : ℚ) := Finset.sum_le_sum (fun v _ => hrow v)
      _ = _ := by simp [nsmul_eq_mul]
  obtain ⟨S,hS⟩ := avg_choice score l ∅
  have hs : (137/3000 : ℚ)*Fintype.card V ≤ score S := by
    have ha : avg score l ∅ =
        avg (fun S : Finset V => (S.card : ℚ)) l ∅ -
        avg (fun S : Finset V => ∑ i : I, (excess S (c i) : ℚ)) l ∅ := avg_sub _ _ _ _
    rw [ha,hc] at hS
    linarith
  let cs := (Finset.univ : Finset I).toList.map c
  obtain ⟨T,_hTS,hT,hTc⟩ := repair_all cs S
  refine ⟨T,?_,?_⟩
  · intro v k
    have hm : c (v,k) ∈ cs := List.mem_map.mpr ⟨(v,k),by simp,rfl⟩
    have h := hT _ hm
    simpa only [feasible,c,hsize] using h
  · have heq : (cs.map (excess S)).sum = ∑ i : I, excess S (c i) := by
      simp only [cs,List.map_map]
      rw [← List.sum_toFinset _ (Finset.nodup_toList _),Finset.toList_toFinset]
      rfl
    rw [heq] at hTc
    have hcast : (S.card : ℚ) ≤ (T.card : ℚ) + ∑ i : I, (excess S (c i) : ℚ) := by exact_mod_cast hTc
    dsimp [score] at hs
    linarith

def chooseBits (f : Finset V → ℚ) : List V → Finset V → Finset V
  | [], S => S
  | v::vs,S =>
    if avg f vs S ≤ avg f vs (insert v S)
    then chooseBits f vs (insert v S)
    else chooseBits f vs S

theorem chooseBits_sound (f : Finset V → ℚ) (l : List V) (S : Finset V) :
    avg f l S ≤ f (chooseBits f l S) := by
  induction l generalizing S with
  | nil => exact le_rfl
  | cons v l ih =>
    by_cases h : avg f l S ≤ avg f l (insert v S)
    · rw [chooseBits,if_pos h,avg]
      linarith [ih (insert v S)]
    · rw [chooseBits,if_neg h,avg]
      linarith [ih S,le_of_not_ge h]

theorem ordinal_one_twentysecond [Fintype V]
    (P : V → Fin (Fintype.card V-1) → Finset V)
    (hsize : ∀ v k, (P v k).card = k.val+2) :
    ∃ T : Finset V, (∀ v k, (T ∩ P v k).card ≤ (k.val+2)/2) ∧
      (Fintype.card V : ℚ)/22 ≤ T.card := by
  obtain ⟨T,hT,hc⟩ := finite_ordinal_packing P hsize
  refine ⟨T,hT,?_⟩
  have hn : 0 ≤ (Fintype.card V : ℚ) := by positivity
  linarith

end OrdinalPackingFormal

#print axioms OrdinalPackingFormal.excess_mono
#print axioms OrdinalPackingFormal.repair_one
#print axioms OrdinalPackingFormal.sum_excess_mono
#print axioms OrdinalPackingFormal.repair_all
#print axioms OrdinalPackingFormal.pot_nonneg
#print axioms OrdinalPackingFormal.bellman
#print axioms OrdinalPackingFormal.walk_cost_bound
#print axioms OrdinalPackingFormal.walkCost_sum
#print axioms OrdinalPackingFormal.exact_excess_bound
#print axioms OrdinalPackingFormal.avg_add
#print axioms OrdinalPackingFormal.avg_sub
#print axioms OrdinalPackingFormal.avg_zero
#print axioms OrdinalPackingFormal.avg_list_sum
#print axioms OrdinalPackingFormal.avg_choice
#print axioms OrdinalPackingFormal.free_tail_insert
#print axioms OrdinalPackingFormal.avg_card
#print axioms OrdinalPackingFormal.avg_layer
#print axioms OrdinalPackingFormal.cost_excess
#print axioms OrdinalPackingFormal.avg_excess_univ
#print axioms OrdinalPackingFormal.avg_fin_sum
#print axioms OrdinalPackingFormal.finite_ordinal_packing
#print axioms OrdinalPackingFormal.chooseBits_sound
#print axioms OrdinalPackingFormal.ordinal_one_twentysecond
