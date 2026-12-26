import PrisonerSwitch
open Finset BigOperators
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace Prisoner
def success1 (N a : ℕ) : Finset (ℕ×ℕ) := (placements N).filter (fun p => (path1 N p.1 p.2).length≤a)
def success2 (N a : ℕ) : Finset (ℕ×ℕ) := (placements N).filter (fun p => (path2 N p.1 p.2).length≤a)
def firstOne (N a : ℕ) : Finset (ℕ×ℕ) := (range a ×ˢ range N).filter (fun p => p.1 < p.2)
def badOne (N a : ℕ) : Finset (ℕ×ℕ) := (range a ×ˢ range N).filter (fun p => p.2 ≤ p.1)
lemma success1_partition (N a : ℕ) (ha : a≤N) :
    success1 N a=firstOne N a ∪ switched N a := by
  ext p
  rcases p with ⟨x,y⟩
  simp only [success1,placements,firstOne,switched,Finset.mem_filter,Finset.mem_product,Finset.mem_range,Finset.mem_union,Prod.fst,Prod.snd]
  by_cases h : x<y
  · simp only [path1,if_pos h,length_up]
    omega
  · simp only [path1,if_neg h,List.length_append,length_up,length_down]
    omega
lemma firstOne_disjoint_switched (N a : ℕ) : Disjoint (firstOne N a) (switched N a) := by
  apply Finset.disjoint_left.mpr
  intro p hp hq
  have h := (Finset.mem_filter.mp hp).2
  have h' := (Finset.mem_filter.mp hq).2.1
  omega
lemma card_badOne (N a : ℕ) (ha : a≤N) : (badOne N a).card=(a+1).choose 2 := by
  rw [← card_weakTri]
  refine Finset.card_bij' (fun p _ => (p.2,p.1)) (fun p _ => (p.2,p.1)) ?_ ?_ ?_ ?_
  · intro p hp
    rcases p with ⟨x,y⟩
    simp only [badOne,weakTri,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hp ⊢
    omega
  · intro p hp
    rcases p with ⟨x,y⟩
    simp only [badOne,weakTri,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hp ⊢
    omega
  · intro p hp; rfl
  · intro p hp; rfl
lemma firstOne_bad_partition (N a : ℕ) :
    firstOne N a ∪ badOne N a = range a ×ˢ range N := by
  ext p
  simp only [firstOne,badOne,Finset.mem_union,Finset.mem_filter]
  by_cases h : p.1 < p.2 <;> simp_all [Nat.le_of_not_gt]
lemma firstOne_bad_disjoint (N a : ℕ) : Disjoint (firstOne N a) (badOne N a) := by
  apply Finset.disjoint_left.mpr
  intro p hp hq
  have h := (Finset.mem_filter.mp hp).2
  have h' := (Finset.mem_filter.mp hq).2
  omega
lemma card_firstOne_add_bad (N a : ℕ) (ha : a≤N) : (firstOne N a).card+(a+1).choose 2=a*N := by
  rw [← card_badOne N a ha,← Finset.card_union_of_disjoint (firstOne_bad_disjoint N a),firstOne_bad_partition]
  simp [Finset.card_product]
theorem success1_card (N a : ℕ) (hN : 0 < N) (ha : a≤N) : (success1 N a).card=a*(N-1) := by
  rw [success1_partition N a ha,Finset.card_union_of_disjoint (firstOne_disjoint_switched N a),card_switched N a ha]
  have h := card_firstOne_add_bad N a ha
  rw [Nat.choose_succ_succ'] at h
  simp at h
  have ha' : a*(N-1)+a=a*N := by cases N <;> simp_all [Nat.mul_succ]
  omega
def mirror (N : ℕ) (p : ℕ×ℕ) : ℕ×ℕ := (N-1-p.2,N-1-p.1)
lemma mirror_twice (N x y : ℕ) (hx : x<N) (hy : y<N) : mirror N (mirror N (x,y))=(x,y) := by
  unfold mirror
  apply Prod.ext <;> simp <;> omega
lemma mirror_length (N x y : ℕ) (hx : x<N) (hy : y<N) (hxy : x≠y) :
    (path1 N (mirror N (x,y)).1 (mirror N (x,y)).2).length=(path2 N x y).length := by
  unfold mirror
  by_cases h : x<y
  · have hm : N-1-y < N-1-x := by omega
    simp only [path1,path2,Prod.fst,Prod.snd,if_pos h,if_pos hm,length_up,length_down]
    omega
  · have hm : ¬N-1-y < N-1-x := by omega
    simp only [path1,path2,Prod.fst,Prod.snd,if_neg h,if_neg hm,List.length_append,length_up,length_down]
    omega
lemma mirror_success (N a : ℕ) (p : ℕ×ℕ) (hp : p∈placements N) :
    mirror N p∈success1 N a ↔ p∈success2 N a := by
  rcases p with ⟨x,y⟩
  simp only [placements,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hp
  obtain ⟨⟨hx,hy⟩,hxy⟩ := hp
  simp only [success1,success2,Finset.mem_filter]
  rw [mirror_length N x y hx hy hxy]
  have hm : mirror N (x,y)∈placements N := by
    simp only [mirror,placements,Finset.mem_filter,Finset.mem_product,Finset.mem_range]
    omega
  have hp' : (x,y)∈placements N := by
    simp only [placements,Finset.mem_filter,Finset.mem_product,Finset.mem_range]
    exact ⟨⟨hx,hy⟩,hxy⟩
  simp [hm,hp']
theorem success2_card (N a : ℕ) (hN : 0<N) (ha : a≤N) : (success2 N a).card=a*(N-1) := by
  rw [← success1_card N a hN ha]
  refine Finset.card_bij' (fun p _ => mirror N p) (fun p _ => mirror N p) ?_ ?_ ?_ ?_
  · intro p hp
    have hp' := (Finset.mem_filter.mp hp).1
    exact (mirror_success N a p hp').2 hp
  · intro p hp
    have hp' := (Finset.mem_filter.mp hp).1
    rcases p with ⟨x,y⟩
    have hm : mirror N (x,y)∈placements N := by
      simp only [mirror,placements,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hp' ⊢
      omega
    have h := (mirror_success N a (mirror N (x,y)) hm)
    have hxy := hp'
    simp only [placements,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hxy
    rw [mirror_twice N x y hxy.1.1 hxy.1.2] at h
    exact h.mp hp
  · intro p hp
    rcases p with ⟨x,y⟩
    have hp' := (Finset.mem_filter.mp hp).1
    simp only [placements,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hp'
    exact mirror_twice N x y hp'.1.1 hp'.1.2
  · intro p hp
    rcases p with ⟨x,y⟩
    have hp' := (Finset.mem_filter.mp hp).1
    simp only [placements,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hp'
    exact mirror_twice N x y hp'.1.1 hp'.1.2
lemma success_inter (N a : ℕ) : success1 N a ∩ success2 N a = both N a := by
  ext p; simp [success1,success2,both,and_assoc,and_left_comm]
lemma both_subset_success1 (N a : ℕ) : both N a ⊆ success1 N a := by
  intro p h
  rw [← success_inter] at h
  exact (Finset.mem_inter.mp h).1
lemma one_count (N a : ℕ) :
    ((placements N).filter (fun p => winCount N a p=1)).card+
        2*(both N a).card=(success1 N a).card+(success2 N a).card := by
  have hset : ((placements N).filter (fun p => winCount N a p=1)) =
      (success1 N a \ success2 N a) ∪ (success2 N a \ success1 N a) := by
    ext p
    simp only [winCount,success1,success2,Finset.mem_filter,Finset.mem_union,Finset.mem_sdiff]
    split_ifs <;> simp_all
  have hd : Disjoint (success1 N a \ success2 N a) (success2 N a \ success1 N a) := by
    apply Finset.disjoint_left.mpr
    intro p hp hq
    exact (Finset.mem_sdiff.mp hp).2 (Finset.mem_sdiff.mp hq).1
  rw [hset,Finset.card_union_of_disjoint hd,Finset.card_sdiff,Finset.card_sdiff,
      success_inter,Finset.inter_comm (success2 N a) (success1 N a),success_inter]
  have h1 := Finset.card_le_card (both_subset_success1 N a)
  have h2 : (both N a).card≤(success2 N a).card := by
    apply Finset.card_le_card
    intro p hp
    rw [← success_inter] at hp
    exact (Finset.mem_inter.mp hp).2
  omega
lemma zero_count (N a : ℕ) :
    ((placements N).filter (fun p => winCount N a p=0)).card+
        (success1 N a).card+(success2 N a).card =
      (placements N).card+(both N a).card := by
  have hset : ((placements N).filter (fun p => winCount N a p=0)) =
      placements N \ (success1 N a ∪ success2 N a) := by
    ext p
    simp only [winCount,success1,success2,Finset.mem_filter,Finset.mem_union,Finset.mem_sdiff]
    split_ifs <;> simp_all
  have hsubset : success1 N a ∪ success2 N a ⊆ placements N := by
    intro p hp
    rcases Finset.mem_union.mp hp with hp | hp <;> exact (Finset.mem_filter.mp hp).1
  have hcard := Finset.card_union_add_card_inter (success1 N a) (success2 N a)
  rw [success_inter] at hcard
  have hle := Finset.card_le_card hsubset
  rw [hset,Finset.card_sdiff_of_subset hsubset]
  omega
theorem actualMass_one (N a : ℕ) (hN : 2≤N) (ha : a≤N) :
    actualMass N a 1=2*(a:ℝ)/(N:ℝ)-2*probBoth N a := by
  have h := one_count N a
  rw [success1_card N a (by omega) ha, success2_card N a (by omega) ha] at h
  have hR : (((placements N).filter (fun p => winCount N a p=1)).card:ℝ)+
      2*((both N a).card:ℝ)=2*((a:ℝ)*((N:ℝ)-1)) := by
    have hh := congrArg (fun z : ℕ => (z:ℝ)) h
    push_cast [Nat.cast_sub (by omega : 1 ≤ N)] at hh
    linarith
  unfold actualMass probBoth
  rw [card_placements]
  push_cast [Nat.cast_sub (by omega : 1≤N)]
  have hN' : (2:ℝ)≤N := by exact_mod_cast hN
  field_simp [show (N:ℝ)≠0 by linarith,show (N:ℝ)-1≠0 by linarith]
  nlinarith
theorem actualMass_zero (N a : ℕ) (hN : 2≤N) (ha : a≤N) :
    actualMass N a 0=1-2*(a:ℝ)/(N:ℝ)+probBoth N a := by
  have h := zero_count N a
  rw [success1_card N a (by omega) ha,success2_card N a (by omega) ha,card_placements] at h
  have hR : (((placements N).filter (fun p => winCount N a p=0)).card:ℝ)+
      (a:ℝ)*((N:ℝ)-1)+(a:ℝ)*((N:ℝ)-1) =
      (N:ℝ)*((N:ℝ)-1)+((both N a).card:ℝ) := by
    have hh := congrArg (fun z : ℕ => (z:ℝ)) h
    push_cast [Nat.cast_sub (by omega : 1 ≤ N)] at hh
    linarith
  unfold actualMass probBoth
  rw [card_placements]
  push_cast [Nat.cast_sub (by omega : 1≤N)]
  have hN' : (2:ℝ)≤N := by exact_mod_cast hN
  field_simp [show (N:ℝ)≠0 by linarith,show (N:ℝ)-1≠0 by linarith]
  nlinarith
#print axioms success1_card
#print axioms success2_card
#print axioms actualMass_one
#print axioms actualMass_zero
end Prisoner
