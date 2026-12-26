import ElmerKohls
open scoped BigOperators
namespace ElmerGlobal
open ElmerKohls
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
attribute [local instance] Classical.propDecidable
variable {K G ι : Type*} [Field K] [Group G] [Fintype G] [Fintype ι] [DecidableEq ι]

def dualForm (x : V ι K) : Form ι K := ∑ i,x i • LinearMap.proj i

theorem dualForm_eval (x y : V ι K) : dualForm x y=∑ i,x i*y i := by
  simp [dualForm,LinearMap.sum_apply,LinearMap.smul_apply,smul_eq_mul]

theorem dualForm_single (x : V ι K) (i : ι) : dualForm x (Pi.single i 1)=x i := by
  rw [dualForm_eval]
  simp [Pi.single_apply,mul_ite]

theorem dualPoly_nonzero (x : V ι K) (hx : x≠0) : linPoly (dualForm x)≠0 := by
  intro hz
  have h : ∀ i,x i=0 := by
    intro i
    have he := linPoly_eval (dualForm x) (Pi.single i 1)
    rw [hz,map_zero,dualForm_single] at he
    exact he.symm
  apply hx; ext i; exact h i

theorem orbit_vector_nonzero (ρ : Rep G ι K) (v : V ι K) (hv : v≠0) (g : G) :
    ρ g v≠0 := by
  intro h
  apply hv
  have he := congrArg (ρ g⁻¹) h
  rw [map_zero,←Module.End.mul_apply,←map_mul,inv_mul_cancel,map_one] at he
  exact he

def dualOrbitNorm (ρ : Rep G ι K) (v : V ι K) : MvPolynomial ι K :=
    ∏ g : G,linPoly (dualForm (ρ g v))

theorem dualOrbitNorm_nonzero (ρ : Rep G ι K) (v : V ι K) (hv : v≠0) :
    dualOrbitNorm ρ v≠0 := by
  apply Finset.prod_ne_zero_iff.mpr
  intro g hg
  exact dualPoly_nonzero _ (orbit_vector_nonzero ρ v hv g)

theorem dualOrbitNorm_homogeneous (ρ : Rep G ι K) (v : V ι K) :
    (dualOrbitNorm ρ v).IsHomogeneous (Fintype.card G) := by
  have h := MvPolynomial.IsHomogeneous.prod Finset.univ (fun g : G=>linPoly (dualForm (ρ g v)))
    (fun _=>1) (fun g _=>linPoly_homogeneous _)
  simpa [dualOrbitNorm] using h

theorem exists_form_nonzero_on_orbit [Infinite K] (ρ : Rep G ι K) (v : V ι K) (hv : v≠0) :
    ∃ L : Form ι K,∀ g,L (ρ g v)≠0 := by
  have h : ∃ x : V ι K,MvPolynomial.eval x (dualOrbitNorm ρ v)≠0 := by
    by_contra hc
    push Not at hc
    exact dualOrbitNorm_nonzero ρ v hv
      ((dualOrbitNorm_homogeneous ρ v).eq_zero_of_forall_eval_eq_zero hc)
  obtain ⟨x,hx⟩ := h
  refine ⟨dualForm x,?_⟩
  intro g hg
  have hswap : ∀ y : V ι K,dualForm y x=dualForm x y := by
    intro y; simp [dualForm_eval,mul_comm]
  have he : MvPolynomial.eval x (dualOrbitNorm ρ v)=∏ g : G,dualForm x (ρ g v) := by
    simp [dualOrbitNorm,linPoly_eval,hswap]
  rw [he] at hx
  exact hx (Finset.prod_eq_zero (Finset.mem_univ g) hg)

def normPoly (ρ : Rep G ι K) (L : Form ι K) : MvPolynomial ι K :=
  ∏ g : G, linPoly (L.comp (ρ g))

theorem normPoly_eval (ρ : Rep G ι K) (L : Form ι K) (x : V ι K) :
    MvPolynomial.eval x (normPoly ρ L)=∏ g : G,L (ρ g x) := by
  simp [normPoly,linPoly_eval]

theorem normPoly_homogeneous (ρ : Rep G ι K) (L : Form ι K) :
    (normPoly ρ L).IsHomogeneous (Fintype.card G) := by
  have h := MvPolynomial.IsHomogeneous.prod Finset.univ (fun g : G=>linPoly (L.comp (ρ g)))
    (fun _=>1) (fun g _=>linPoly_homogeneous _)
  simpa [normPoly] using h

theorem normPoly_invariant (ρ : Rep G ι K) (L : Form ι K) : Invariant ρ (normPoly ρ L) := by
  intro h x
  rw [normPoly_eval,normPoly_eval]
  calc
    _ = ∏ g : G,L (ρ (g*h) x) := by
      apply Finset.prod_congr rfl; intro g hg
      rw [map_mul]; rfl
    _ = _ := Equiv.prod_comp (Equiv.mulRight h) (fun g=>L (ρ g x))

theorem actual_pointwise_degree_bound [Infinite K] (ρ : Rep G ι K) (v : V ι K) (hv : v≠0) :
    ∃ f : MvPolynomial ι K,f.IsHomogeneous (Fintype.card G) ∧ Invariant ρ f ∧ MvPolynomial.eval v f≠0 := by
  obtain ⟨L,hL⟩ := exists_form_nonzero_on_orbit ρ v hv
  refine ⟨normPoly ρ L,normPoly_homogeneous ρ L,normPoly_invariant ρ L,?_⟩
  rw [normPoly_eval]
  exact Finset.prod_ne_zero_iff.mpr (fun g _=>hL g)

/-- Actual global zero-separating bound over all finite coordinate dimensions,
all linear representations, and all nonzero vectors. -/
def GlobalBound (G K : Type*) [Group G] [Fintype G] [Field K] (d : ℕ) : Prop :=
  ∀ (n : ℕ) (ρ : Rep G (Fin n) K) (v : V (Fin n) K), v≠0→
    ∃ j : ℕ,0<j ∧ j≤d ∧ ∃ f : MvPolynomial (Fin n) K,
      f.IsHomogeneous j ∧ Invariant ρ f ∧ MvPolynomial.eval v f≠0

theorem global_bound_card [Infinite K] : GlobalBound G K (Fintype.card G) := by
  intro n ρ v hv
  obtain ⟨f,h1,h2,h3⟩ := actual_pointwise_degree_bound ρ v hv
  exact ⟨Fintype.card G,Fintype.card_pos,le_rfl,f,h1,h2,h3⟩

theorem global_bound_exists [Infinite K] : ∃ d,GlobalBound G K d := ⟨Fintype.card G,global_bound_card⟩

/-- Least bound, as in the source's supremum invariant. The coordinate version
quantifies every finite dimension and representation over K. -/
def sigma (G K : Type*) [Group G] [Fintype G] [Field K] [Infinite K] : ℕ :=
  Nat.find (global_bound_exists (G:=G) (K:=K))

theorem sigma_is_bound [Infinite K] : GlobalBound G K (sigma G K) := Nat.find_spec _
theorem sigma_le_card [Infinite K] : sigma G K≤Fintype.card G :=
  Nat.find_min' _ global_bound_card

theorem maximal_sigma_actual_point [Infinite K] (h : sigma G K=Fintype.card G) :
    ∃ (n : ℕ) (ρ : Rep G (Fin n) K) (v : V (Fin n) K),v≠0 ∧ MaxPoint ρ v := by
  have hn : 0<Fintype.card G := Fintype.card_pos
  have hbad : ¬GlobalBound G K (Fintype.card G-1) := by
    intro hb
    have hle : sigma G K≤Fintype.card G-1 := Nat.find_min' _ hb
    omega
  unfold GlobalBound at hbad
  push Not at hbad
  obtain ⟨n,ρ,v,hv,hno⟩ := hbad
  refine ⟨n,ρ,v,hv,?_⟩
  intro j hpos hj f hf hinv
  exact hno j hpos (by omega) f hf hinv

section Modular
variable {p a m : ℕ} [Fact (Nat.Prime p)] [CharP K p] [Infinite K]

/-- Actual global maximal degree theorem (necessity), not a definition by
maximal-point existence. -/
theorem actual_global_sigma_necessity (h : sigma G K=Fintype.card G)
    (hN : Fintype.card G=p^a*m) (hm : ¬p∣m) :
    ∃ χ : G→*Kˣ, (∀ ζ : K,ζ^m=1→(Finset.univ.filter fun g=>ζ=((χ g:Kˣ):K)).card=p^a) ∧
      Nat.card ↥χ.ker=p^a ∧ ∃ P : Sylow p G,(P : Subgroup G)=χ.ker ∧
        (P : Subgroup G).Normal ∧ IsCyclic (G ⧸ χ.ker) := by
  obtain ⟨n,ρ,v,hv,hmx⟩ := maximal_sigma_actual_point h
  obtain ⟨χ,hχ,hfiber,hker,hP⟩ := actual_modular_maximal_point_necessity ρ v hv hmx hN hm
  exact ⟨χ,hfiber,hker,hP⟩
end Modular
end
end ElmerGlobal
