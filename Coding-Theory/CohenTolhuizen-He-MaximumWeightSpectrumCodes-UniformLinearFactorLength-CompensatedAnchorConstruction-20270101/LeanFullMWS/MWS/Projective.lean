import MWS.NewWeight
namespace MWS
noncomputable section
open Classical Finset
variable {F : Type*} [Field F] [Fintype F] {s : ℕ}
def scale (a : F) (u : Vec F s) : Vec F s := fun i=>a*u i
omit [Fintype F] in theorem scale_snoc (a z : F) (u : Vec F s) : scale a (Fin.snoc u z)=Fin.snoc (scale a u) (a*z) := by
  ext i; refine Fin.lastCases ?_ (fun j=>?_) i <;> simp [scale]
omit [Fintype F] in theorem scale_mul (a b : F) (u : Vec F s) : scale a (scale b u)=scale (a*b) u := by ext i; simp [scale,mul_assoc]
omit [Fintype F] in theorem scale_one (u : Vec F s) : scale 1 u=u := by ext i; simp [scale]
theorem wt_scale (c : Mult F s) (u : Vec F s) {a : F} (ha : a≠0) : wt c (scale a u)=wt c u := by
  unfold wt
  apply Finset.sum_congr rfl
  intro v _
  have hh : dot (scale a u) v=a*dot u v := dot_scale u v a
  rw [hh]
  simp [mul_eq_zero,ha]
/-- Last nonzero coordinate normalized to 1; valid representatives of every projective message. -/
def norm : {s : ℕ}→Vec F s→Prop
  | 0,_=>False
  | s+1,u=>u (Fin.last s)=1 ∨ u (Fin.last s)=0∧norm (Fin.init u)
omit [Fintype F] in theorem norm_snoc (u : Vec F s) (z : F) : norm (Fin.snoc u z)↔z=1∨z=0∧norm u := by
  simp [norm]
omit [Fintype F] in theorem norm_ne_zero {u : Vec F s} (h : norm u) : u≠0 := by
  induction s with
  | zero=>exact False.elim h
  | succ s ih=>
    intro he; subst u
    rcases h with h|⟨_,h⟩
    · exact zero_ne_one h
    · exact ih h rfl
omit [Fintype F] in theorem norm_exists (u : Vec F s) (hu : u≠0) : ∃ a : F,a≠0∧norm (scale a u) := by
  induction s with
  | zero=>exact False.elim (hu (Subsingleton.elim _ _))
  | succ s ih=>
    refine Fin.snocCases (motive:=fun u=>u≠0→∃ a : F,a≠0∧norm (scale a u)) (fun v z hz=>?_) u hu
    by_cases h : z=0
    · subst z
      have hv : v≠0 := by intro hv; subst v; apply hz; ext i; refine Fin.lastCases ?_ (fun j=>?_) i <;> simp
      obtain ⟨a,ha,hn⟩ := ih v hv
      refine ⟨a,ha,?_⟩
      rw [scale_snoc,mul_zero,norm_snoc]
      exact Or.inr ⟨rfl,hn⟩
    · refine ⟨z⁻¹,inv_ne_zero h,?_⟩
      rw [scale_snoc,inv_mul_cancel₀ h,norm_snoc]
      exact Or.inl rfl

def Good (c : Mult F s) : Prop := ∀ u v,norm u→norm v→wt c u=wt c v→u=v
/-- Actual projective injectivity, not merely the normalized encoding. -/
theorem projective_injective (c : Mult F s) (hg : Good c) {u v : Vec F s} (hu : u≠0) (hv : v≠0)
    (he : wt c u=wt c v) : ∃ a : F,a≠0∧v=scale a u := by
  obtain ⟨a,ha,ha'⟩ := norm_exists u hu
  obtain ⟨b,hb,hb'⟩ := norm_exists v hv
  have h := hg _ _ ha' hb' (by rw [wt_scale c u ha,wt_scale c v hb,he])
  refine ⟨b⁻¹*a,mul_ne_zero (inv_ne_zero hb) ha,?_⟩
  have hh := congrArg (scale b⁻¹) h
  rw [scale_mul,scale_mul,inv_mul_cancel₀ hb,scale_one] at hh
  exact hh.symm

theorem positive_weight_of_basis (c : Mult F s) (hr : ∀ j,0<c (basis j)) {u : Vec F s} (hu : u≠0) : 0<wt c u := by
  have hj : ∃ j,u j≠0 := by
    by_contra! h; apply hu; funext j; exact h j
  obtain ⟨j,hj⟩ := hj
  have hh : (if dot u (basis j)=0 then 0 else c (basis j))≤wt c u :=
    Finset.single_le_sum (f:=fun v=>if dot u v=0 then 0 else c v) (fun _ _=>Nat.zero_le _) (Finset.mem_univ (basis j))
  rw [dot_basis,if_neg hj] at hh
  exact (hr j).trans_le hh
/-- Induction from exact bundle identities, digit injectivity and disjoint residue classes. -/
theorem extend_good (c : Mult F s) (C : Fin s→ℕ) (b : Fin s→F→ℕ) (L : ℕ)
    (hr : ∀ j,C j≤c (basis j)) (hb : ∀ j,∑ a,b j a=Fintype.card F*C j)
    (hg : Good c) (hinj : Function.Injective (fun u : Vec F s=>∑ j,b j (-u j)))
    (hres : ∀ u : Vec F s,wt (extend c C b L) (Fin.snoc u 1)%Fintype.card F≠0) : Good (extend c C b L) := by
  intro u v hu hv he
  refine Fin.snocCases (motive:=fun u=>norm u→wt (extend c C b L) u=wt (extend c C b L) v→u=v) (fun u z hu he=>?_) u hu he
  refine Fin.snocCases (motive:=fun v=>norm v→wt (extend c C b L) (Fin.snoc u z)=wt (extend c C b L) v→Fin.snoc u z=v) (fun v w hv he=>?_) v hv he
  rw [norm_snoc] at hu hv
  rcases hu with rfl|⟨rfl,hu⟩ <;> rcases hv with rfl|⟨rfl,hv⟩
  · have h1:=extend_new_weight c C b L hb u
    have h2:=extend_new_weight c C b L hb v
    have hn : (∑ j,b j (-u j))=(∑ j,b j (-v j)) := by omega
    rw [hinj hn]
  · rw [extend_old_weight c C b L hr hb] at he
    have hh := congrArg (fun a : ℕ=>a%Fintype.card F) he
    simp at hh
    exact False.elim (hres u hh)
  · rw [extend_old_weight c C b L hr hb] at he
    have hh := congrArg (fun a : ℕ=>a%Fintype.card F) he.symm
    simp at hh
    exact False.elim (hres v hh)
  · rw [extend_old_weight c C b L hr hb,extend_old_weight c C b L hr hb] at he
    have hu' : wt c u=wt c v := Nat.eq_of_mul_eq_mul_left (Fintype.card_pos) he
    rw [hg u v hu hv hu']
end
end MWS

#print axioms MWS.scale
#print axioms MWS.scale_snoc
#print axioms MWS.scale_mul
#print axioms MWS.scale_one
#print axioms MWS.wt_scale
#print axioms MWS.norm
#print axioms MWS.norm_snoc
#print axioms MWS.norm_ne_zero
#print axioms MWS.norm_exists
#print axioms MWS.Good
#print axioms MWS.projective_injective
#print axioms MWS.positive_weight_of_basis
#print axioms MWS.extend_good
