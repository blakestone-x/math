import H52Affine
namespace H52
variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]
theorem aff_cases (g : G F) : ∃ (t : V F) (a b : F), a ≠ 0 ∧ b ≠ 0 ∧
    ((quadraticChar F (a*b) = 1 ∧ ∀ x, g • x = t + (a*x.1,b*x.2)) ∨
     (quadraticChar F (a*b) = -1 ∧ ∀ x, g • x = t + (a*x.2,b*x.1))) :=
  g.property

theorem stabilizer_cases (g : G F) (h : g • (0 : V F)=0) :
    ∃ a b : F, a ≠ 0 ∧ b ≠ 0 ∧
    ((quadraticChar F (a*b) = 1 ∧ ∀ x, g • x = (a*x.1,b*x.2)) ∨
     (quadraticChar F (a*b) = -1 ∧ ∀ x, g • x = (a*x.2,b*x.1))) := by
  obtain ⟨t,a,b,ha,hb,hg|hg⟩ := aff_cases g
  · have ht : t=0 := by simpa [hg.2,show ((0:F),0)=(0:V F) by rfl] using h
    exact ⟨a,b,ha,hb,Or.inl ⟨hg.1,by simp [hg.2,ht]⟩⟩
  · have ht : t=0 := by simpa [hg.2,show ((0:F),0)=(0:V F) by rfl] using h
    exact ⟨a,b,ha,hb,Or.inr ⟨hg.1,by simp [hg.2,ht]⟩⟩

def FixOrbit (s x y : V F) : Prop := ∃ g : G F, g • s=s ∧ g • x=y

theorem fixOrbit_symm {s x y : V F} (h : FixOrbit s x y) : FixOrbit s y x := by
  obtain ⟨g,hg,hxy⟩ := h
  refine ⟨g⁻¹,?_,?_⟩
  · calc
      g⁻¹ • s = g⁻¹ • (g • s) := congrArg (g⁻¹ • ·) hg.symm
      _ = s := inv_smul_smul g s
  · rw [← hxy,inv_smul_smul]

theorem fixOrbit_trans {s x y z : V F} (h : FixOrbit s x y) (h' : FixOrbit s y z) : FixOrbit s x z := by
  obtain ⟨g,hg,hxy⟩ := h
  obtain ⟨k,hk,hyz⟩ := h'
  exact ⟨k*g,by rw [mul_smul,hg,hk],by rw [mul_smul,hxy,hyz]⟩

theorem orbit_zero_translate (s x y : V F) :
    FixOrbit s x y ↔ FixOrbit 0 (x-s) (y-s) := by
  constructor
  · rintro ⟨g,hg,hxy⟩
    refine ⟨tr (-s)*g*tr s,?_,?_⟩
    · simp [mul_smul,hg]
    · simp [mul_smul,sub_eq_add_neg,add_comm,hxy]
  · rintro ⟨g,hg,hxy⟩
    refine ⟨tr s*g*tr (-s),?_,?_⟩
    · simp [mul_smul,hg]
    · simp only [mul_smul,tr_apply]; rw [show -s+x=x-s by abel,hxy]; abel

noncomputable def wt (x : V F) : ℕ := by
  classical
  exact (if x.1=0 then 0 else 1)+(if x.2=0 then 0 else 1)

omit [Fintype F] in
theorem wt_diag (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (x : V F) :
    wt (a*x.1,b*x.2) = wt x := by
  classical
  simp [wt,mul_eq_zero,ha,hb]

omit [Fintype F] in
theorem wt_exchange (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (x : V F) :
    wt (a*x.2,b*x.1) = wt x := by
  classical
  simp [wt,mul_eq_zero,ha,hb,add_comm]

theorem axis_orbit_first (a : F) (ha : a ≠ 0) : FixOrbit 0 (1,0) (a,0) := by
  have hc : quadraticChar F (a*a)=1 := by rw [← pow_two,quadraticChar_sq_one' ha]
  exact ⟨diag 0 a a ha ha hc,by simp,by simp⟩

theorem axis_orbit_second (hc : ringChar F ≠ 2) (b : F) (hb : b ≠ 0) :
    FixOrbit 0 (1,0) (0,b) := by
  obtain ⟨c,hc'⟩ := quadraticChar_exists_neg_one (F:=F) hc
  have hcn : c ≠ 0 := by intro h; subst c; simp at hc'
  have hchi : quadraticChar F (c/b*b)= -1 := by rw [div_mul_cancel₀ _ hb,hc']
  exact ⟨exchange 0 (c/b) b (div_ne_zero hcn hb) hb hchi,by simp,by simp⟩

theorem full_orbit (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) : FixOrbit 0 (1,1) (a,b) := by
  rcases quadraticChar_dichotomy (mul_ne_zero ha hb) with h|h
  · exact ⟨diag 0 a b ha hb h,by simp,by simp⟩
  · exact ⟨exchange 0 a b ha hb h,by simp,by simp⟩

omit [Fintype F] in
theorem wt_zero (x : V F) : wt x=0 ↔ x=0 := by
  classical
  rcases x with ⟨a,b⟩
  by_cases ha:a=0 <;> by_cases hb:b=0 <;> simp [wt,ha,hb,Prod.ext_iff]

omit [Fintype F] in
theorem wt_one (x : V F) : wt x=1 ↔ (x.1≠0 ∧ x.2=0) ∨ (x.1=0 ∧ x.2≠0) := by
  classical
  by_cases ha:x.1=0 <;> by_cases hb:x.2=0 <;> simp [wt,ha,hb]

omit [Fintype F] in
theorem wt_two (x : V F) : wt x=2 ↔ x.1≠0 ∧ x.2≠0 := by
  classical
  by_cases ha:x.1=0 <;> by_cases hb:x.2=0 <;> simp [wt,ha,hb]

omit [Fintype F] in
theorem wt_le_two (x : V F) : wt x≤2 := by
  classical
  by_cases ha:x.1=0 <;> by_cases hb:x.2=0 <;> simp [wt,ha,hb]

theorem orbit_iff_wt (hc : ringChar F ≠ 2) (x y : V F) : FixOrbit 0 x y ↔ wt x=wt y := by
  constructor
  · rintro ⟨g,hg,hxy⟩
    obtain ⟨a,b,ha,hb,h|h⟩ := stabilizer_cases g hg
    · rw [h.2] at hxy; rw [← hxy,wt_diag a b ha hb]
    · rw [h.2] at hxy; rw [← hxy,wt_exchange a b ha hb]
  · intro h
    have hh := wt_le_two x
    by_cases h0 : wt x=0
    · have hx := (wt_zero x).mp h0
      have hy := (wt_zero y).mp (h.symm.trans h0)
      subst x; subst y
      exact ⟨1,by simp,by simp⟩
    by_cases h1 : wt x=1
    · have aux : ∀ z : V F, wt z=1 → FixOrbit 0 (1,0) z := by
        intro z hz
        rcases z with ⟨a,b⟩
        rcases (wt_one (a,b)).mp hz with ⟨ha,hb⟩|⟨ha,hb⟩
        · change b=0 at hb; subst b; exact axis_orbit_first a ha
        · change a=0 at ha; subst a; exact axis_orbit_second hc b hb
      exact fixOrbit_trans (fixOrbit_symm (aux x h1)) (aux y (h.symm.trans h1))
    · have h2 : wt x=2 := by omega
      have hx := (wt_two x).mp h2
      have hy := (wt_two y).mp (h.symm.trans h2)
      exact fixOrbit_trans (fixOrbit_symm (full_orbit x.1 x.2 hx.1 hx.2)) (full_orbit y.1 y.2 hy.1 hy.2)

def BaseSet (S : Finset (V F)) : Prop := ∀ g : G F, (∀ x ∈ S, g • x=x) → g=1

theorem base_two : ∃ S : Finset (V F), S.card=2 ∧ BaseSet S := by
  classical
  refine ⟨{0,(1,1)},by simp [show (0:V F) ≠ (1,1) by simp [Prod.ext_iff]],?_⟩
  intro g hg
  have h0 := hg 0 (by simp)
  have h1 := hg (1,1) (by simp)
  obtain ⟨a,b,ha,hb,h|h⟩ := stabilizer_cases g h0
  · have hh : (a,b)=(1,1) := by simpa [h.2] using h1
    have ha1 := congrArg Prod.fst hh
    have hb1 := congrArg Prod.snd hh
    change a=1 at ha1; change b=1 at hb1
    apply Subtype.ext
    apply Equiv.ext
    intro x
    change g • x = x
    simp [h.2,ha1,hb1]
  · have hh : (a,b)=(1,1) := by simpa [h.2] using h1
    have ha1 := congrArg Prod.fst hh
    have hb1 := congrArg Prod.snd hh
    change a=1 at ha1; change b=1 at hb1
    have hc := h.1
    rw [ha1,hb1] at hc
    norm_num at hc

end H52

#print axioms H52.aff_cases
#print axioms H52.stabilizer_cases
#print axioms H52.FixOrbit
#print axioms H52.fixOrbit_symm
#print axioms H52.fixOrbit_trans
#print axioms H52.orbit_zero_translate
#print axioms H52.wt
#print axioms H52.wt_diag
#print axioms H52.wt_exchange
#print axioms H52.axis_orbit_first
#print axioms H52.axis_orbit_second
#print axioms H52.full_orbit
#print axioms H52.wt_zero
#print axioms H52.wt_one
#print axioms H52.wt_two
#print axioms H52.wt_le_two
#print axioms H52.orbit_iff_wt
#print axioms H52.BaseSet
#print axioms H52.base_two
