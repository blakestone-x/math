import FlatTorus.Distance
namespace FlatTorus
noncomputable section

def a : E := (0,0)
def b : E := (1/3,3/8)
def c : E := (2/3,3/16)
def sources : Set Torus := {pi a,pi b,pi c}

def B : Set E := {p |
  (0 < p.2 ∧ p.2 < 3/8) ∨
  (p.2 = 0 ∧ ∃ m : ℤ, p.1 = m) ∨
  (p.2 = 3/8 ∧ ∃ m : ℤ, p.1 = 1/3+(m:ℝ))}

def U : Set Torus := pi '' B

theorem B_bounds {p : E} (hp : p ∈ B) : 0 ≤ p.2 ∧ p.2 ≤ 3/8 := by
  rcases hp with h|h|h
  · exact ⟨h.1.le,h.2.le⟩
  · constructor <;> linarith [h.1]
  · constructor <;> linarith [h.1]

theorem B_horiz {p : E} (hp : p ∈ B) (m : ℤ) : shift p m 0 ∈ B := by
  rcases hp with h|h|h
  · exact Or.inl (by simpa [shift,deck] using h)
  · rcases h with ⟨hy,k,hx⟩
    exact Or.inr (Or.inl ⟨by simpa [shift,deck] using hy, k+m,by simp [shift,deck,hx]⟩)
  · rcases h with ⟨hy,k,hx⟩
    exact Or.inr (Or.inr ⟨by simpa [shift,deck] using hy, k+m,by simp [shift,deck,hx]; ring⟩)

theorem B_sources : sources ⊆ U := by
  intro z hz
  rcases hz with h|h|h
  · exact ⟨a,Or.inr (Or.inl ⟨rfl,0,by simp [a]⟩),h.symm⟩
  · exact ⟨b,Or.inr (Or.inr ⟨rfl,0,by simp [b]⟩),h.symm⟩
  · exact ⟨c,Or.inl (by norm_num [c]),h.symm⟩

theorem normalize (p q : E) : ∃ m : ℤ, |(shift q m 0).1-p.1| ≤ 1/2 := by
  let k := ⌊q.1-p.1+1/2⌋
  refine ⟨-k,abs_le.mpr ?_⟩
  have h1 := Int.floor_le (q.1-p.1+1/2)
  have h2 := Int.lt_floor_add_one (q.1-p.1+1/2)
  simp [shift,deck,k]; constructor <;> linarith

theorem no_half_integer_third (k : ℤ) : |(1/3:ℝ)+(k:ℝ)| ≠ 1/2 := by
  intro h
  rcases le_or_gt 0 ((1/3:ℝ)+(k:ℝ)) with hk|hk
  · rw [abs_of_nonneg hk] at h
    have h' : (k:ℝ) = 1/6 := by linarith
    have h0 : 0 < k := by exact_mod_cast (show 0 < (k:ℝ) by linarith)
    have h1 : k < 1 := by exact_mod_cast (show (k:ℝ)<1 by linarith)
    omega
  · rw [abs_of_neg hk] at h
    have h' : (k:ℝ) = -5/6 := by linarith
    have h0 : -1 < k := by exact_mod_cast (show -1 < (k:ℝ) by linarith)
    have h1 : k < 0 := by exact_mod_cast (show (k:ℝ)<0 by linarith)
    omega

theorem opposite_strict {p q : E} (hp : p ∈ B) (hq : q ∈ B)
    (hx : |q.1-p.1| ≤ 1/2) (hy : |q.2-p.2| = 3/8) :
    |q.1-p.1| < 1/2 := by
  have hpB := B_bounds hp
  have hqB := B_bounds hq
  have hpair : (p.2=0 ∧ q.2=3/8) ∨ (p.2=3/8 ∧ q.2=0) := by
    rcases le_or_gt 0 (q.2-p.2) with h|h
    · rw [abs_of_nonneg h] at hy; exact Or.inl ⟨by linarith [hpB.1,hqB.2],by linarith [hpB.1,hqB.2]⟩
    · rw [abs_of_neg h] at hy; exact Or.inr ⟨by linarith [hpB.2,hqB.1],by linarith [hpB.2,hqB.1]⟩
  apply lt_of_le_of_ne hx
  rcases hpair with ⟨hp0,hq1⟩|⟨hp1,hq0⟩
  · rcases hp with h|h|h
    · linarith [h.1]
    · rcases hq with g|g|g
      · linarith [g.2]
      · linarith [g.1]
      · rcases h.2 with ⟨m,hm⟩; rcases g.2 with ⟨n,hn⟩
        rw [hm,hn,show (1/3:ℝ)+(n:ℝ)-(m:ℝ)=1/3+((n-m:ℤ):ℝ) by push_cast; ring]
        exact no_half_integer_third _
    · linarith [h.1]
  · rcases hp with h|h|h
    · linarith [h.2]
    · linarith [h.1]
    · rcases hq with g|g|g
      · linarith [g.1]
      · rcases h.2 with ⟨m,hm⟩; rcases g.2 with ⟨n,hn⟩
        rw [hm,hn,show (n:ℝ)-(1/3+(m:ℝ))= -(1/3+((m-n:ℤ):ℝ)) by push_cast; ring,abs_neg]
        exact no_half_integer_third _
      · linarith [g.1]

theorem same_proj_nearest {p q : E} (h : pi p = pi q) (hm : Nearest p q) : q = p := by
  rcases pi_eq_iff.mp h.symm with ⟨m,n,hmn⟩
  specialize hm m n
  rw [← hmn] at hm
  simp [sqDist] at hm
  apply Prod.ext <;> nlinarith [sq_nonneg (q.1-p.1),sq_nonneg (q.2-p.2)]

theorem boundary_same {p q : E} (hp : p ∈ B) (hq : q ∈ B)
    (hy : p.2=q.2) (hb : p.2=0 ∨ p.2=3/8) : pi p = pi q := by
  rcases hb with hb|hb
  · have hq0 : q.2=0 := by linarith
    rcases hp with h|h|h
    · linarith [h.1]
    · rcases hq with g|g|g
      · linarith [g.1]
      · rcases h.2 with ⟨m,hm⟩; rcases g.2 with ⟨n,hn⟩
        apply pi_eq_iff.mpr; refine ⟨n-m,0,?_⟩
        apply Prod.ext <;> simp [shift,deck,hm,hn,hb,hq0]
      · linarith [g.1]
    · linarith [h.1]
  · have hq1 : q.2=3/8 := by linarith
    rcases hp with h|h|h
    · linarith [h.2]
    · linarith [h.1]
    · rcases hq with g|g|g
      · linarith [g.2]
      · linarith [g.1]
      · rcases h.2 with ⟨m,hm⟩; rcases g.2 with ⟨n,hn⟩
        apply pi_eq_iff.mpr; refine ⟨n-m,0,?_⟩
        apply Prod.ext <;> simp [shift,deck,hm,hn,hb,hq1]

theorem interp_B {p q : E} (hp : p ∈ B) (hq : q ∈ B) (hm : Nearest p q)
    (t : ℝ) (ht : 0 ≤ t) (ht1 : t ≤ 1) : interp p q t ∈ B := by
  rcases eq_or_lt_of_le ht with he|he
  · subst t; simpa [interp]
  rcases eq_or_lt_of_le ht1 with hf|hf
  · subst t; simpa [interp]
  have hpB := B_bounds hp
  have hqB := B_bounds hq
  by_cases hsame : p.2=q.2 ∧ (p.2=0 ∨ p.2=3/8)
  · have h := same_proj_nearest (boundary_same hp hq hsame.1 hsame.2) hm
    subst q
    convert hp using 1
    apply Prod.ext <;> simp [interp] <;> ring
  · have h0 : 0 < (1-t)*p.2+t*q.2 := by
      by_contra! hn
      have h1 := mul_nonneg (by linarith : 0 ≤ 1-t) hpB.1
      have h2 := mul_nonneg ht hqB.1
      have hp0 : p.2=0 := by
        by_contra hh; have := mul_pos (by linarith : 0 < 1-t) (lt_of_le_of_ne hpB.1 (Ne.symm hh)); linarith
      have hq0 : q.2=0 := by
        by_contra hh; have := mul_pos he (lt_of_le_of_ne hqB.1 (Ne.symm hh)); linarith
      exact hsame ⟨hp0.trans hq0.symm,Or.inl hp0⟩
    have h1 : (1-t)*p.2+t*q.2 < 3/8 := by
      by_contra! hn
      have h1 := mul_nonneg (by linarith : 0 ≤ 1-t) (show 0 ≤ 3/8-p.2 by linarith [hpB.2])
      have h2 := mul_nonneg ht (show 0 ≤ 3/8-q.2 by linarith [hqB.2])
      have hp1 : p.2=3/8 := by
        by_contra hh; have := mul_pos (by linarith : 0 < 1-t) (show 0 < 3/8-p.2 by exact sub_pos.mpr (lt_of_le_of_ne hpB.2 hh)); nlinarith
      have hq1 : q.2=3/8 := by
        by_contra hh; have := mul_pos he (show 0 < 3/8-q.2 by exact sub_pos.mpr (lt_of_le_of_ne hqB.2 hh)); nlinarith
      exact hsame ⟨hp1.trans hq1.symm,Or.inr hp1⟩
    exact Or.inl ⟨h0,h1⟩

theorem U_strong : Strong U := by
  intro p q hp hq hm t ht ht1
  rcases hp with ⟨p0,hp0,hpeq⟩
  rcases hq with ⟨q0,hq0,hqeq⟩
  rcases pi_eq_iff.mp hpeq with ⟨m,n,rfl⟩
  rcases pi_eq_iff.mp hqeq with ⟨k,l,rfl⟩
  let r := shift q0 (k-m) (l-n)
  have hqr : shift r m n = shift q0 k l := by simp [r,shift_add]
  rw [← hqr,nearest_shift] at hm
  rw [← hqr,interp_shift,pi_shift]
  rcases normalize p0 q0 with ⟨i,hx⟩
  let q1 := shift q0 i 0
  have hq1 : q1 ∈ B := B_horiz hq0 i
  have hy : |q1.2-p0.2| ≤ 3/8 := by
    have h1 := B_bounds hp0
    have h2 := B_bounds hq1
    exact abs_le.mpr ⟨by linarith [h1.2,h2.1],by linarith [h1.1,h2.2]⟩
  have hlt : |q1.1-p0.1| < 1/2 ∨ |q1.2-p0.2| < 3/8 := by
    rcases lt_or_eq_of_le hy with h|h
    · exact Or.inr h
    · exact Or.inl (opposite_strict hp0 hq1 hx h)
  have he : shift q1 (k-m-i) (l-n) = r := by simp [q1,r,shift_add]
  have hz : l-n=0 := by
    by_contra h
    have hstrict := strict_offaxis p0 q1 hx hy hlt (k-m-i) (l-n) h
    rw [he] at hstrict
    have hback : shift r (i-(k-m)) (-(l-n)) = q1 := by
      simp [r,q1,shift_add]
    have hle := hm (i-(k-m)) (-(l-n))
    rw [hback] at hle
    linarith
  have hr : r ∈ B := by
    simp [r,hz]; exact B_horiz hq0 (k-m)
  exact ⟨interp p0 r t,interp_B hp0 hr hm t ht ht1,rfl⟩

end
end FlatTorus

#print axioms FlatTorus.B_bounds
#print axioms FlatTorus.B_horiz
#print axioms FlatTorus.B_sources
#print axioms FlatTorus.normalize
#print axioms FlatTorus.no_half_integer_third
#print axioms FlatTorus.opposite_strict
#print axioms FlatTorus.same_proj_nearest
#print axioms FlatTorus.boundary_same
#print axioms FlatTorus.interp_B
#print axioms FlatTorus.U_strong
