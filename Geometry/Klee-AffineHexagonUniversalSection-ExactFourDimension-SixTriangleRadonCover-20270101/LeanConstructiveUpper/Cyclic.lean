import Ear
noncomputable section
namespace KleeHexagon
structure CyclicHex (v:ℕ→V) : Prop where
  period:∀ i,v (i+6)=v i
  ccw:∀ i a b:ℕ,0<a → a<b → b<6 → 0<orient (v i) (v (i+a)) (v (i+b))
  origin:∀ i,0<cross (v i) (v (i+1))
def DiagonalApex (v:ℕ→V) (i:ℕ) (r:V):Prop :=
  Between (v (i+2)) (v (i+4)) r ∧ Between (v (i+3)) (v (i+5)) r
theorem exists_apex {v:ℕ→V} (h:CyclicHex v) (i:ℕ) : ∃ r,DiagonalApex v i r := by
  exact diagonal_crossing
    (by simpa [Nat.add_assoc] using h.ccw (i+2) 1 2 (by decide) (by decide) (by decide))
    (by simpa [Nat.add_assoc] using h.ccw (i+2) 1 3 (by decide) (by decide) (by decide))
    (by simpa [Nat.add_assoc] using h.ccw (i+2) 2 3 (by decide) (by decide) (by decide))
    (by simpa [Nat.add_assoc] using h.ccw (i+3) 1 2 (by decide) (by decide) (by decide))
theorem outer_cover {v:ℕ→V} (h:CyclicHex v) (i:ℕ) (R S:V)
    (hr:DiagonalApex v i R) (hs:DiagonalApex v (i+1) S) (hbad:cross (v i) (v (i+2))≤0) :
    PositiveTriangle (v i) (v (i+1)) R ∨ PositiveTriangle (v (i+1)) (v (i+2)) S := by
  apply outer_ear_cover (e:=v (i+4))
  · exact h.ccw i 1 2 (by decide) (by decide) (by decide)
  · exact h.ccw i 1 4 (by decide) (by decide) (by decide)
  · exact h.ccw i 2 4 (by decide) (by decide) (by decide)
  · simpa [Nat.add_assoc] using h.ccw (i+1) 1 3 (by decide) (by decide) (by decide)
  · exact h.origin i
  · simpa [Nat.add_assoc] using h.origin (i+1)
  · rw [cross_anti]; linarith
  · exact hr.1
  · simpa [Nat.add_assoc,h.period] using hs.2
theorem inner_apex_cone {v:ℕ→V} (h:CyclicHex v) (hi:∀ i,0<cross (v i) (v (i+2))) (i:ℕ) (R:V)
    (hr:DiagonalApex v i R) :
    ∃ s t:ℝ,0<s ∧ 0<t ∧ R=s•v (i+3)+t•v (i+4) :=
  inner_cone (by simpa [Nat.add_assoc] using hi (i+2)) (by simpa [Nat.add_assoc] using hi (i+3))
    (by simpa [Nat.add_assoc] using h.origin (i+3)) hr.1 hr.2
theorem cross_plus_shift {v:ℕ→V} (h:CyclicHex v) (hi:∀ i,0<cross (v i) (v (i+2)))
    (R:ℕ→V) (hr:∀ i,DiagonalApex v i (R i)) (i:ℕ)
    (hp:cross (v (i+1)) (R i)≤0) :
    cross (v (i+1)) (v (i+4))<0 ∧ cross (v (i+1)) (R (i+1))<0 := by
  obtain ⟨s,t,hs,ht,H⟩:=inner_apex_cone h hi i _ (hr i)
  rw [H,cross_add_right,cross_smul_right,cross_smul_right] at hp
  have hbD:0<cross (v (i+1)) (v (i+3)):=by simpa [Nat.add_assoc] using hi (i+1)
  have hbE:cross (v (i+1)) (v (i+4))<0:=by
    by_contra! H
    have H':0<s*cross (v (i+1)) (v (i+3))+t*cross (v (i+1)) (v (i+4)) := by positivity
    linarith
  obtain ⟨ss,tt,hss,htt,H'⟩:=inner_apex_cone h hi (i+1) _ (hr (i+1))
  have hbF:cross (v (i+1)) (v (i+5))<0 := by
    have H : 0<cross (v (i+5)) (v (i+1)) := by
      have H:=hi (i+5)
      rw [show i+5+2=i+1+6 by omega,h.period] at H
      exact H
    rw [cross_anti];linarith
  refine ⟨hbE,?_⟩
  rw [H',cross_add_right,cross_smul_right,cross_smul_right]
  simp only [Nat.add_assoc]
  exact add_neg (mul_neg_of_pos_of_neg hss hbE) (mul_neg_of_pos_of_neg htt hbF)
theorem cross_minus {v:ℕ→V} (h:CyclicHex v) (hi:∀ i,0<cross (v i) (v (i+2)))
    (R:ℕ→V) (hr:∀ i,DiagonalApex v i (R i)) (i:ℕ)
    (hm:0≤cross (v i) (R i)) : 0<cross (v i) (v (i+3)) := by
  obtain ⟨s,t,hs,ht,H⟩:=inner_apex_cone h hi i _ (hr i)
  rw [H,cross_add_right,cross_smul_right,cross_smul_right] at hm
  have hneg:cross (v i) (v (i+4))<0:=by
    have H:0<cross (v (i+4)) (v i) := by simpa [Nat.add_assoc,h.period] using hi (i+4)
    rw [cross_anti];linarith
  by_contra! H'
  have H: s*cross (v i) (v (i+3))+t*cross (v i) (v (i+4))<0 :=
    add_neg_of_nonpos_of_neg (mul_nonpos_of_nonneg_of_nonpos hs.le H') (mul_neg_of_pos_of_neg ht hneg)
  linarith
theorem inner_cover {v:ℕ→V} (h:CyclicHex v) (hi:∀ i,0<cross (v i) (v (i+2)))
    (R:ℕ→V) (hr:∀ i,DiagonalApex v i (R i)) :
    ∃ i,PositiveTriangle (v i) (v (i+1)) (R i) := by
  by_contra! H
  have choice (i:ℕ):0≤cross (v i) (R i) ∨ cross (v (i+1)) (R i)≤0:=by
    by_contra! hh
    have h3:0<cross (R i) (v i):=by rw [cross_anti];linarith [hh.1]
    exact H i (positive_triangle_of_cross (h.origin i) hh.2 h3)
  by_cases hp:∃ i,cross (v (i+1)) (R i)≤0
  · obtain ⟨i,hp⟩:=hp
    have pp (j:ℕ) (hj:cross (v (j+1)) (R j)≤0) : cross (v (j+1+1)) (R (j+1))≤0 := by
      rcases choice (j+1) with H|H
      · exact False.elim (not_lt_of_ge H (cross_plus_shift h hi R hr j hj).2)
      · exact H
    have h1:=pp i hp
    have h2:=pp (i+1) h1
    have h3:=pp (i+1+1) h2
    have h3':cross (v (i+3+1)) (R (i+3))≤0:=by simpa [Nat.add_assoc] using h3
    have ha:cross (v (i+1)) (v (i+4))<0:=(cross_plus_shift h hi R hr i hp).1
    have hb:cross (v (i+3+1)) (v (i+3+4))<0:=(cross_plus_shift h hi R hr (i+3) h3').1
    have hb':cross (v (i+4)) (v (i+1))<0:=by
      rw [show i+3+4=i+1+6 by omega,h.period] at hb
      simpa [Nat.add_assoc] using hb
    linarith [cross_anti (v (i+1)) (v (i+4))]
  · have Hm (i:ℕ):0≤cross (v i) (R i):= (choice i).resolve_right (fun H=>hp ⟨i,H⟩)
    have ha:=cross_minus h hi R hr 0 (Hm 0)
    have hb:=cross_minus h hi R hr 3 (Hm 3)
    have ha':0<cross (v 0) (v 3):=by simpa using ha
    have hb':0<cross (v 3) (v 0):=by simpa [show (3+3:ℕ)=0+6 by decide,h.period] using hb
    linarith [cross_anti (v 0) (v 3)]
theorem six_triangle_cover {v:ℕ→V} (h:CyclicHex v) :
    ∃ i R,DiagonalApex v i R ∧ PositiveTriangle (v i) (v (i+1)) R := by
  choose R hr using fun i=>exists_apex h i
  by_cases hi:∀ i,0<cross (v i) (v (i+2))
  · obtain ⟨i,hh⟩:=inner_cover h hi R hr
    exact ⟨i,R i,hr i,hh⟩
  · push Not at hi
    obtain ⟨i,hi⟩:=hi
    rcases outer_cover h i (R i) (R (i+1)) (hr i) (hr (i+1)) hi with hh|hh
    · exact ⟨i,R i,hr i,hh⟩
    · exact ⟨i+1,R (i+1),hr (i+1),hh⟩
end KleeHexagon

#print axioms KleeHexagon.CyclicHex
#print axioms KleeHexagon.DiagonalApex
#print axioms KleeHexagon.exists_apex
#print axioms KleeHexagon.outer_cover
#print axioms KleeHexagon.inner_apex_cone
#print axioms KleeHexagon.cross_plus_shift
#print axioms KleeHexagon.cross_minus
#print axioms KleeHexagon.inner_cover
#print axioms KleeHexagon.six_triangle_cover
