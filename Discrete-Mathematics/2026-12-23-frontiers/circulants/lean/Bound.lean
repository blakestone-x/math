import Fibers

namespace Lewis
open Finset
set_option maxHeartbeats 900000

theorem build (x : ℕ) (hx : 10^25 ≤ x) (p : J → ℕ)
    (hp : ∀ j, Nat.Prime (p j) ∧ 10^20*x < p j ∧ p j ≤ (10^20+1)*x) :
    ∃ S : Finset (Plane p), S.card ≤ 18 * ((10^20 + 10^12) * x)^19 ∧
      (∀ a ∈ S, -a ∈ S) ∧ ∀ z : Plane p, ∃ a ∈ S, ∃ b ∈ S, a+b=z := by
  let M := (10^20 + 10^12) * x
  let H := (50000000050000000000 : ℤ)*x
  have hh : (10^20+10^11)*(x : ℤ) ≤ 2*H := by unfold H; omega
  have hr (j : J) : 10 ≤ base p j := by have := (hp j).2.1; unfold base; omega
  have pos (j : J) : 0 < p j := (hp j).1.pos
  have hH (j : J) : base p j + 8 ≤ 2*H := by have := (hp j).2.2; unfold base; omega
  have axes (j : J) : ∃ T : Finset (ℤ × ZMod (p j)), T.card ≤ M ∧
      (∀ z : ZMod (p j), ∃ a : ℤ, (0 ≤ a ∧ a < base p j) ∧ (a,z) ∈ T) ∧
      (∀ u : ℤ, ∀ z : ZMod (p j), ∃ a ∈ T, ∃ b ∈ T,
        (a.1-b.1-u) % base p j = 0 ∧ a.2-b.2 = z) := by
    let : Fact (Nat.Prime (p j)) := ⟨(hp j).1⟩
    have hlo := (hp j).2.1
    have hhi := (hp j).2.2
    have hsq : p j ≤ x^2 := hhi.trans (by rw [sq]; exact Nat.mul_le_mul_right _ (by omega))
    obtain ⟨f,T,hT,h0,hm,hs,hd⟩ := special (p j) x (by omega) hsq
    refine ⟨T, by unfold M; omega, ?_,hd⟩
    intro z
    by_cases hz : z = 0
    · subst z; exact ⟨0,⟨le_rfl,by have := hr j; omega⟩,h0⟩
    obtain ⟨a,ha,ha',rfl⟩ := hs z hz
    exact ⟨a,⟨ha,ha'⟩,hm a ha ha'⟩
  choose T hT using axes
  refine assemble (project p) (specialSet p T) (ordinarySet p H) (M^19) ?_ ?_
    (inverseClosed p H) ?_ ?_ ?_ ?_
  · apply card_image_le.trans
    rw [Fintype.card_piFinset]
    simpa only [card_univ,Fintype.card_fin,J] using
      prod_le_pow_card univ (fun j => (T j).card) M (fun j _ => (hT j).1)
  · intro i
    apply card_image_le.trans
    rw [Fintype.card_piFinset]
    have hb : ∀ j ∈ univ, (box H i j).card ≤ M := by
      intro j _
      unfold box shift H M
      rw [Int.card_Icc]
      split <;> omega
    simpa only [card_univ,Fintype.card_fin,J] using
      prod_le_pow_card univ (fun j => (box H i j).card) M hb
  · intro z hz
    obtain ⟨m,hm⟩ := read p z 0 (by simpa using hz)
    obtain ⟨a,b,ha,hb,h,h'⟩ := same p T (fun j => (hT j).2.2) m z.2
    refine ⟨_,inB p T a ha,_,inB p T b hb,Prod.ext ?_ (funext h')⟩
    simp only [specialPoint,Prod.fst_sub,hm,← Int.cast_sub]
    refine Eq.trans ?_ (write p pos 0 _ _ h)
    congr 1
    ring
  · intro i z hz
    obtain ⟨m,hm⟩ := read p z (1+label i) (by simpa using hz)
    obtain ⟨a,b,ha,hb,h,h'⟩ := mixed p H hr hH T (fun j => (hT j).2.1)
      (node i) (nodeBreak i) m z.2
    refine ⟨_,inB p T a ha,_,inY p H i b hb,Prod.ext ?_ (funext h')⟩
    simp only [specialPoint,point,Prod.fst_add,hm,← Int.cast_add]
    refine Eq.trans ?_ (write p pos (1+label i) _ _ h)
    congr 1
    ring
  · intro i k hik z hz
    obtain ⟨m,hm⟩ := read p z (label i+label k) (by simpa using hz)
    obtain ⟨a,b,ha,hb,h,h'⟩ := ordinary x hx p hp H hh i k hik m z.2
    refine ⟨_,inY p H i a ha,_,inY p H k b hb,Prod.ext ?_ h'⟩
    simp only [point,Prod.fst_add,hm,← Int.cast_add]
    refine Eq.trans ?_ (write p pos (label i+label k) _ _ h)
    congr 1
    ring
  · intro i
    exact ⟨center p i,centerProject p i,reflection p H i⟩

#print axioms build
end Lewis
