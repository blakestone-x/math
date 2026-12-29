import Mathlib.Tactic

namespace RelativeTriangle

structure Dist (X : Type*) where
  d : X → X → ℝ
  nonneg : ∀ x y, 0 ≤ d x y
  symm : ∀ x y, d x y = d y x
  tri : ∀ x y z, d x z ≤ d x y + d y z

variable {X : Type*}

def Near (D : Dist X) (x y z : X) : Prop :=
  D.d x y ≤ D.d x z ∧ D.d x y ≤ D.d y z

def Transfer (D E : Dist X) : Prop := ∀ x y z, Near D x y z → Near E x y z

theorem weak_factor_two (D E : Dist X) (h : Transfer D E) (x y z : X)
    (hxy : D.d x y ≤ D.d x z) : E.d x y ≤ 2 * E.d x z := by
  by_cases hs : D.d x y ≤ D.d y z
  · have hn := (h x y z ⟨hxy,hs⟩).1
    linarith [E.nonneg x z]
  · have ht : Near D y z x := by
      unfold Near
      rw [D.symm y x, D.symm z x]
      constructor <;> linarith
    have hn := (h y z x ht).2
    rw [E.symm z x] at hn
    have htr := E.tri x z y
    rw [E.symm z y] at htr
    linarith

theorem adjacent_tie (D E : Dist X) (h : Transfer D E) (a b c : X) (t : ℝ)
    (hab : D.d a b = t) (hbc : D.d b c = t) (hac : t ≤ D.d a c) :
    E.d a b = E.d b c := by
  have h1 := (h a b c ⟨by linarith, by linarith⟩).2
  have h2 := (h b c a ⟨by rw [D.symm b a]; linarith, by rw [D.symm c a]; linarith⟩).1
  rw [E.symm b a] at h2
  linarith

theorem chain_equal (D E : Dist X) (h : Transfer D E) (u : ℕ → X) (t : ℝ) (N : ℕ)
    (step : ∀ i < N+1, D.d (u i) (u (i+1)) = t)
    (skip : ∀ i < N, t ≤ D.d (u i) (u (i+2))) :
    ∀ i ≤ N, E.d (u i) (u (i+1)) = E.d (u 0) (u 1) := by
  intro i hi
  induction i with
  | zero => rfl
  | succ i ih =>
    have h1 := adjacent_tie D E h (u i) (u (i+1)) (u (i+2)) t
      (step i (by omega)) (step (i+1) (by omega)) (skip i (by omega))
    exact h1.symm.trans (ih (by omega))

theorem near_antipodal_radial (D E : Dist X) (h : Transfer D E) (x z a b : X)
    (r M : ℝ) (hz : D.d x z = r)
    (ha : r ≤ D.d x a) (hb : r ≤ D.d x b)
    (hab : 2*r ≤ D.d a b) (ea : E.d x a ≤ M) (eb : E.d x b ≤ M) :
    E.d x z ≤ M := by
  by_cases hs : r ≤ D.d z a
  · exact le_trans (h x z a ⟨by linarith,by linarith⟩).1 ea
  · have ht := D.tri a z b
    rw [D.symm a z] at ht
    exact le_trans (h x z b ⟨by linarith,by linarith⟩).1 eb

theorem near_shortest_skip (D : Dist X) (u : ℕ → X) (s : ℕ → ℝ) (t δ : ℝ) (N : ℕ)
    (step : ∀ i < N+1, D.d (u i) (u (i+1)) = t)
    (arc : ∀ i j, i ≤ j → j ≤ N+1 → D.d (u i) (u j) ≤ s j - s i)
    (excess : ∀ i j, i ≤ j → j ≤ N+1 → s j - s i - δ ≤ D.d (u i) (u j))
    (hδ : δ ≤ t) :
    ∀ i < N, t ≤ D.d (u i) (u (i+2)) := by
  intro i hi
  have ha := arc i (i+1) (by omega) (by omega)
  have hb := arc (i+1) (i+2) (by omega) (by omega)
  have hc := excess i (i+2) (by omega) (by omega)
  rw [step i (by omega)] at ha
  rw [step (i+1) (by omega)] at hb
  linarith

theorem end_transfer (D E : Dist X) (h : Transfer D E)
    (u v a b c z z' : X) (t H : ℝ)
    (h0 : E.d u a = H) (hba : E.d b c = H)
    (hbc : D.d b c = t) (hres : D.d c v ≤ t)
    (hremote : t ≤ D.d v b)
    (hz : D.d v z = t) (hz' : D.d u z' = t)
    (hua : D.d u a = t) :
    E.d v z ≤ 12 * E.d u z' := by
  have h1 := weak_factor_two D E h c v b (by rwa [D.symm c b,hbc])
  rw [E.symm c b,hba] at h1
  have h2 := weak_factor_two D E h v z b (by rwa [hz])
  have h3 := E.tri v c b
  rw [E.symm v c,E.symm c b,hba] at h3
  have h4 := weak_factor_two D E h u a z' (by rw [hua,hz'])
  rw [h0] at h4
  linarith

theorem nonisolated_topology (D E : Dist X) (h : Transfer D E)
    (hn : ∀ x ε, 0 < ε → ∃ y, 0 < D.d x y ∧ E.d x y < ε) :
    ∀ x ε, 0 < ε → ∃ δ > 0, ∀ z, D.d x z < δ → E.d x z < ε := by
  intro x ε he
  obtain ⟨y,hy,hy'⟩ := hn x (ε/2) (by linarith)
  refine ⟨D.d x y,hy,?_⟩
  intro z hz
  have := weak_factor_two D E h x z y hz.le
  linarith

theorem endpoint_last_two (D E : Dist X) (h : Transfer D E)
    (u a b c f v z z' : X) (t H : ℝ)
    (h0 : E.d u a = H) (h1 : E.d b c = H) (h2 : E.d c f = H)
    (hcf : D.d c f = t) (hres : D.d f v ≤ t)
    (hremote : t ≤ D.d v b) (hz : D.d v z = t)
    (hz' : D.d u z' = t) (hua : D.d u a = t) :
    E.d v z ≤ 16 * E.d u z' := by
  have hr := weak_factor_two D E h f v c (by rwa [D.symm f c,hcf])
  rw [E.symm f c,h2] at hr
  have h4 := E.tri v f c
  rw [E.symm v f,E.symm f c,h2] at h4
  have h5 := E.tri v c b
  rw [E.symm c b,h1] at h5
  have h6 := weak_factor_two D E h v z b (by rwa [hz])
  have h7 := weak_factor_two D E h u a z' (by rw [hua,hz'])
  rw [h0] at h7
  linarith

/-- Uniform radial error, expressed with an explicit radius bound; includes zero residual. -/
def Radial (D E : Dist X) (x : X) (c : ℝ) : Prop :=
  ∀ ε > 0, ∃ η > 0, ∀ z, D.d x z < η →
    |E.d x z - c * D.d x z| ≤ ε * D.d x z

theorem terminal_speed_inequality (D E : Dist X) (x y : X) (cx cy : ℝ)
    (hx : Radial D E x cx) (hy : Radial D E y cy)
    (_hcx : 0 ≤ cx) (hcy : 0 ≤ cy)
    (chain : ∀ η > 0, ∃ t δ a b c, 0 < t ∧ t < η ∧
       0 ≤ δ ∧ δ ≤ η*t ∧ D.d x a = t ∧
       D.d y c < t ∧ t + D.d y c - δ ≤ D.d y b ∧
       D.d y b ≤ t + D.d y c ∧ E.d b c = E.d x a) :
    cy ≤ cx := by
  by_contra hf
  have hlt : cx < cy := lt_of_not_ge hf
  let ε := (cy-cx)/(cy+5)
  have he : 0 < ε := by
    dsimp [ε]
    exact div_pos (sub_pos.mpr hlt) (by linarith)
  obtain ⟨ηx,hηx,Hx⟩ := hx ε he
  obtain ⟨ηy,hηy,Hy⟩ := hy ε he
  let η := min ε (min ηx (ηy/3))
  have hη : 0 < η := by
    dsimp [η]
    positivity
  obtain ⟨t,δ,a,b,c,ht,htη,hδ,hδb,ha,hc,hb,hb',heq⟩ := chain η hη
  have htx : t < ηx := lt_of_lt_of_le htη (le_trans (min_le_right _ _) (min_le_left _ _))
  have hty : t < ηy/3 := lt_of_lt_of_le htη (le_trans (min_le_right _ _) (min_le_right _ _))
  have hA := Hx a (by rwa [ha])
  have hB := Hy b (by linarith)
  have hC := Hy c (by linarith)
  rw [ha,abs_le] at hA
  rw [abs_le] at hB hC
  have tri := E.tri y c b
  rw [E.symm c b,heq] at tri
  have hεb : ε * D.d y b ≤ ε * (2*t) :=
    mul_le_mul_of_nonneg_left (by linarith) he.le
  have hεc : ε * D.d y c ≤ ε*t :=
    mul_le_mul_of_nonneg_left hc.le he.le
  have hd : δ ≤ ε*t := le_trans hδb (mul_le_mul_of_nonneg_right (min_le_left _ _) ht.le)
  have hcδ := mul_le_mul_of_nonneg_left hd hcy
  have hcyb := mul_le_mul_of_nonneg_left hb hcy
  have hbound : (cy-cx)*t ≤ (cy+4)*ε*t := by nlinarith
  have heq' : (cy+5)*ε = cy-cx := by
    dsimp [ε]
    field_simp
  have ht' : 0 < ε*t := mul_pos he ht
  nlinarith [congrArg (fun q : ℝ => q*t) heq']

end RelativeTriangle
#print axioms RelativeTriangle.weak_factor_two
#print axioms RelativeTriangle.adjacent_tie
#print axioms RelativeTriangle.chain_equal
#print axioms RelativeTriangle.near_antipodal_radial
#print axioms RelativeTriangle.near_shortest_skip
#print axioms RelativeTriangle.end_transfer
#print axioms RelativeTriangle.nonisolated_topology
#print axioms RelativeTriangle.endpoint_last_two
#print axioms RelativeTriangle.terminal_speed_inequality
