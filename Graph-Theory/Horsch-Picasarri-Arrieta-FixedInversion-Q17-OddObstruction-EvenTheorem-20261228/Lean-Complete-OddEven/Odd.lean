import Tournament

namespace FixedInversion
open Finset
open scoped BigOperators

def dist {n : ℕ} (i j : Fin n) : ℕ := if i.val ≤ j.val then j.val-i.val else n+j.val-i.val

theorem dist_self {n : ℕ} (i : Fin n) : dist i i=0 := by simp [dist]

theorem dist_pair {n : ℕ} (i j : Fin n) (h : i ≠ j) :
    0 < dist i j ∧ 0 < dist j i ∧ dist i j+dist j i=n := by
  have hne : i.val ≠ j.val := fun he => h (Fin.ext he)
  have hi := i.isLt
  have hj := j.isLt
  unfold dist
  split_ifs <;> omega

def cyclicArc (k : ℕ) (i j : Fin (2*k+1)) : Bool :=
  decide (0 < dist i j ∧ dist i j ≤ k)

def cyclic (k : ℕ) : Tour (Fin (2*k+1)) where
  arc := cyclicArc k
  loopless := by intro i; simp [cyclicArc,dist_self]
  opposite := by
    intro i j h
    have hh := dist_pair i j h
    simp only [cyclicArc]
    by_cases hi : 0 < dist i j ∧ dist i j ≤ k <;>
      by_cases hj : 0 < dist j i ∧ dist j i ≤ k <;> simp_all <;> omega

def shift {n : ℕ} (i : Fin n) (d : ℕ) (hd : d < n) : Fin n :=
  ⟨if i.val+d < n then i.val+d else i.val+d-n,by have := i.isLt; split <;> omega⟩

theorem dist_shift {n : ℕ} (i : Fin n) (d : ℕ) (hd : d < n) : dist i (shift i d hd)=d := by
  have := i.isLt
  unfold dist shift
  split_ifs <;> dsimp <;> split_ifs <;> omega

theorem dist_inj {n : ℕ} (i : Fin n) : Function.Injective (dist i) := by
  intro j l h
  apply Fin.ext
  have := i.isLt; have := j.isLt; have := l.isLt
  unfold dist at h
  split_ifs at h <;> omega

theorem cyclic_out (k : ℕ) (i : Fin (2*k+1)) : (cyclic k).out i = k := by
  classical
  let e : Fin k → Fin (2*k+1) := fun s => shift i (s.val+1) (by have := s.isLt; omega)
  have hdist (s : Fin k) : dist i (e s)=s.val+1 := dist_shift _ _ _
  have he : Function.Injective e := by
    intro s s' h
    have hh := congrArg (dist i) h
    rw [hdist,hdist] at hh
    apply Fin.ext
    omega
  have hf : univ.image e = univ.filter (fun j => 0 < dist i j ∧ dist i j ≤ k) := by
    ext j
    constructor
    · intro h
      obtain ⟨s,_,rfl⟩ := mem_image.mp h
      have := s.isLt
      simp [hdist]
    · intro h
      simp only [mem_filter,mem_univ,true_and] at h
      let s : Fin k := ⟨dist i j-1,by omega⟩
      refine mem_image.mpr ⟨s,mem_univ _,?_⟩
      apply dist_inj i
      rw [hdist]
      dsimp [s]
      omega
  unfold Tour.out
  have hs : ∑ y, bit ((cyclic k).arc i y) = (univ.filter (fun j => 0 < dist i j ∧ dist i j ≤ k)).card := by
    rw [card_eq_sum_ones,sum_filter]
    apply sum_congr rfl
    intro j _
    simp [cyclic,cyclicArc,bit]
  rw [hs,←hf,card_image_of_injective _ he,card_univ,Fintype.card_fin]

def sourceTournament (k : ℕ) : Tour (Option (Fin (2*k+1))) where
  arc x y := match x,y with
    | none, none => false
    | none, some _ => true
    | some _, none => false
    | some i, some j => (cyclic k).arc i j
  loopless := by
    intro x
    cases x
    · rfl
    · exact (cyclic k).loopless _
  opposite := by
    intro x y h
    cases x <;> cases y
    · contradiction
    · rfl
    · rfl
    · apply (cyclic k).opposite
      intro he; exact h (congrArg some he)

theorem source_out_old (k : ℕ) (i : Fin (2*k+1)) :
    (sourceTournament k).out (some i) = k := by
  unfold Tour.out
  rw [Fintype.sum_option]
  change 0+(cyclic k).out i = k
  simp [cyclic_out]

theorem source_out_new (k : ℕ) : (sourceTournament k).out none = 2*k+1 := by
  unfold Tour.out
  rw [Fintype.sum_option]
  simp [sourceTournament,bit]

theorem no_cut_2k (k : ℕ) (S : Finset (Option (Fin (2*k+1)))) (hS : S.Nonempty) (hSc : Sᶜ.Nonempty) :
    2*k+1 ≤ underlyingCut S := by
  have h := cut_min S hS hSc
  simp at h
  omega

theorem no_parity_target (k : ℕ) (hk : 1≤k) (T : Tour (Option (Fin (2*k+1))))
    (hp : ∀ i : Fin (2*k+1), T.out (some i)%2=k%2) : ¬ T.strong k := by
  intro hs
  have hn : 2 ≤ Fintype.card (Option (Fin (2*k+1))) := by simp
  have hd := strong_degrees T k hn hs
  have hupper (x : Option (Fin (2*k+1))) : T.out x ≤ k+1 := by
    have hh := degree_sum T x
    have := (hd x).2
    simp at hh
    omega
  have hold (i : Fin (2*k+1)) : T.out (some i)=k := by
    have := (hd (some i)).1
    have := hupper (some i)
    have := hp i
    omega
  have ht := total_degree T
  rw [Fintype.sum_option] at ht
  simp_rw [hold] at ht
  simp at ht
  have hh := hupper none
  nlinarith

theorem odd_obstruction (k p : ℕ) (hk : 2≤k) (hp : p%2=1) (_hp3 : 3≤p) (hpk : p≤2*k) :
    ∃ T : Tour (Option (Fin (2*k+1))),
      p+2 ≤ Fintype.card (Option (Fin (2*k+1))) ∧
      (∀ S : Finset (Option (Fin (2*k+1))), S.Nonempty → Sᶜ.Nonempty → 2*k+1 ≤ underlyingCut S) ∧
      ∀ L : List (Finset (Option (Fin (2*k+1)))), (∀ S ∈ L, S.card=p) → ¬ (T.execute L).strong k := by
  refine ⟨sourceTournament k,?_,no_cut_2k k,?_⟩
  · simp; omega
  · intro L hL
    apply no_parity_target k (by omega)
    intro i
    rw [odd_execute_parity _ L (fun S hS => by rw [hL S hS]; exact hp),source_out_old]

#print axioms dist
#print axioms dist_self
#print axioms dist_pair
#print axioms cyclicArc
#print axioms cyclic
#print axioms shift
#print axioms dist_shift
#print axioms dist_inj
#print axioms cyclic_out
#print axioms sourceTournament
#print axioms source_out_old
#print axioms source_out_new
#print axioms no_cut_2k
#print axioms no_parity_target
#print axioms odd_obstruction

end FixedInversion
