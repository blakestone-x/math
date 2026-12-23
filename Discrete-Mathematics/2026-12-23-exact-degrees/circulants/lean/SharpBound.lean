import Fibers

/-! A variable-width version of the order-130 cover. All primes lie in
(L,L+x], so the digit correction and the repair of the axes together
need only an additive O(x) in the length of each box. -/

namespace Lewis
open Finset
set_option maxHeartbeats 900000

private theorem sharpNodeCoprime (i k : I) (h : i ≠ k) (j : J)
    (p : ℕ) (hp : Nat.Prime p) (hl : 2000000000 < p) :
    IsCoprime (node i j - node k j) (p : ℤ) := by
  rw [Int.isCoprime_iff_nat_coprime, Int.natAbs_natCast]
  apply Nat.coprime_comm.mpr
  apply hp.coprime_iff_not_dvd.mpr
  intro hd
  have he := Nat.le_of_dvd (Int.natAbs_pos.mpr (sub_ne_zero.mpr (nodes i k j h).1)) hd
  have hi := abs_le.mp (nodeBound i j)
  have hk := abs_le.mp (nodeBound k j)
  omega

private theorem sharpDigit (L x : ℕ) (hx : 10^25 ≤ x) (hL : x ≤ L) (p : J → ℕ)
    (hp : ∀ j, Nat.Prime (p j) ∧ L < p j ∧ p j ≤ L+x)
    (H : ℤ) (hh : (L : ℤ) + 10^11*(x : ℤ) ≤ 2*H)
    (i k : I) (h : i ≠ k) (j : J) (s : ℤ) (z : ZMod (p (nextJ j))) :
    ∃ a b e : ℤ, |a| ≤ H ∧ |b| ≤ H ∧ s = a + b + ((p j : ℤ)-1)*e ∧
      ((node i j*a + node k j*b : ℤ) : ZMod (p (nextJ j))) = z := by
  obtain ⟨hz,hl,hu⟩ := hp (nextJ j)
  obtain ⟨_,hl',hu'⟩ := hp j
  obtain ⟨hne,hd⟩ := nodes i k j h
  have hc := sharpNodeCoprime i k h j _ hz (by omega)
  have hs : ((p j : ℤ)-1) + 10000000000 * |(p (nextJ j) : ℤ)-((p j : ℤ)-1)| + 10 ≤ 2*H := by
    rw [abs_eq_max_neg]
    omega
  obtain ⟨z,rfl⟩ := ZMod.intCast_surjective z
  obtain ⟨a,b,ha,hb,h₁,h₂⟩ := pairDigit (p (nextJ j)) ((p j : ℤ)-1)
    (node i j) (node k j) H (by omega) (by omega)
    (nodeBound i j) (nodeBound k j) hne hd hc hs s z
  obtain ⟨u,hu⟩ := Int.dvd_iff_emod_eq_zero.mpr h₁
  refine ⟨a,b,-u,ha,hb,?_,?_⟩
  · linear_combination -hu
  · apply (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mpr
    rw [← neg_sub]
    exact dvd_neg.mpr (Int.dvd_iff_emod_eq_zero.mpr h₂)

private theorem sharpOrdinary (L x : ℕ) (hx : 10^25 ≤ x) (hL : x ≤ L) (p : J → ℕ)
    (hp : ∀ j, Nat.Prime (p j) ∧ L < p j ∧ p j ≤ L+x)
    (H : ℤ) (hh : (L : ℤ) + 10^11*(x : ℤ) ≤ 2*H)
    (i k : I) (h : i ≠ k) (m : ℤ) (z : V p) :
    ∃ a b : J → ℤ, (∀ j, |a j| ≤ H) ∧ (∀ j, |b j| ≤ H) ∧
      R (base p) ∣ m - (hor (base p) a + hor (base p) b) ∧
      high p i a + high p k b = z := by
  choose A B E hsol using fun j s => sharpDigit L x hx hL p hp H hh i k h j s (z (nextJ j))
  obtain ⟨e,he⟩ := closeCycle 0 (fun j u => E j (inc m j u)) (E 0 m) (by intro; rfl)
  let s := fun j => inc m j (e (prev j))
  let a := fun j => A j (s j)
  let b := fun j => B j (s j)
  refine ⟨a,b,fun j => (hsol j _).1,fun j => (hsol j _).2.1,?_,?_⟩
  · have ht := telescope (base p) (fun j => a j + b j) e m (by
      intro j
      rw [he j]
      exact (hsol j (s j)).2.2.1)
    simpa only [hor,mul_add,sum_add_distrib] using ht
  · funext j
    obtain ⟨l,rfl⟩ : ∃ l, j = nextJ l := ⟨prev j,(np j).symm⟩
    simp only [Pi.add_apply,high,pn]
    rw [← Int.cast_add]
    exact (hsol l (s l)).2.2.2

theorem sharpBuild (L x : ℕ) (hx : 10^25 ≤ x) (hL : x ≤ L) (hsq : L+x ≤ x^2)
    (p : J → ℕ)
    (hp : ∀ j, Nat.Prime (p j) ∧ L < p j ∧ p j ≤ L+x) :
    ∃ S : Finset (Plane p), S.card ≤ 18 * (L + 10^12*x)^19 ∧
      (∀ a ∈ S, -a ∈ S) ∧ ∀ z : Plane p, ∃ a ∈ S, ∃ b ∈ S, a+b=z := by
  let M := L + 10^12*x
  let H := (L : ℤ)/2 + 10^11*(x : ℤ)
  have hh : (L : ℤ) + 10^11*(x : ℤ) ≤ 2*H := by unfold H; omega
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
    have hj : p j ≤ x^2 := hhi.trans hsq
    obtain ⟨f,T,hT,h0,hm,hs,hd⟩ := special (p j) x (by omega) hj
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
    obtain ⟨a,b,ha,hb,h,h'⟩ := sharpOrdinary L x hx hL p hp H hh i k hik m z.2
    refine ⟨_,inY p H i a ha,_,inY p H k b hb,Prod.ext ?_ h'⟩
    simp only [point,Prod.fst_add,hm,← Int.cast_add]
    refine Eq.trans ?_ (write p pos (label i+label k) _ _ h)
    congr 1
    ring
  · intro i
    exact ⟨center p i,centerProject p i,reflection p H i⟩

#print axioms sharpBuild
end Lewis
