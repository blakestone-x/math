import Facet
noncomputable section
namespace KleeHexagon
open Set MeasureTheory
abbrev H3:=Fin 3→ℝ
abbrev Param:=H3×H3×H3
abbrev HexArray:=Fin 6→V
def dot3 (a b:H3):ℝ:=a 0*b 0+a 1*b 1+a 2*b 2
def host3 {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ):Set H3:={y|∀ j,dot3 (n j) y≤c j}
def affineChart (p:Param) (x:V):H3:=p.1+x.1•p.2.1+x.2•p.2.2
def restrictedNormal {m:ℕ} (n:Fin m→H3) (p:Param) (j:Fin m):V:=
    (dot3 (n j) p.2.1,dot3 (n j) p.2.2)
def restrictionSlack {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ) (p:Param) (j:Fin m):ℝ:=
    c j-dot3 (n j) p.1
theorem restricted_row {m:ℕ} (n:Fin m→H3) (p:Param) (j:Fin m) (x:V) :
    dot3 (n j) (affineChart p x)=dot3 (n j) p.1+dot (restrictedNormal n p j) x := by
  simp [dot3,affineChart,dot,restrictedNormal]
  ring
theorem affine_preimage {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ) (p:Param):
    (affineChart p)⁻¹'host3 n c=halfspaces (restrictedNormal n p) (restrictionSlack n c p) := by
  ext x
  change (∀ j,dot3 (n j) (affineChart p x)≤c j) ↔ ∀ j,dot (restrictedNormal n p j) x≤restrictionSlack n c p j
  simp only [restricted_row,restrictionSlack]
  exact forall_congr' (fun j=>by constructor <;> intro H <;> linarith)
def chartDomain {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ) (f:Fin 6→Fin m):Set Param:=
    {p|∀ i,restrictionSlack n c p (f i)≠0}
def normalChart {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ) (f:Fin 6→Fin m) (p:Param):HexArray:=
    fun i=>(restrictionSlack n c p (f i))⁻¹•restrictedNormal n p (f i)
theorem chart_contDiffAt {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ) (f:Fin 6→Fin m) {p:Param}
    (hp:p∈chartDomain n c f) : ContDiffAt ℝ 1 (normalChart n c f) p := by
  apply contDiffAt_pi.mpr
  intro i
  have H : ContDiffAt ℝ 1 (fun p:Param=>restrictionSlack n c p (f i)) p := by unfold restrictionSlack dot3;fun_prop
  have H' : ContDiffAt ℝ 1 (fun p:Param=>restrictedNormal n p (f i)) p := by unfold restrictedNormal dot3;fun_prop
  exact (H.inv (hp i)).smul H'
theorem chart_dim {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ) (f:Fin 6→Fin m) :
    dimH (normalChart n c f '' chartDomain n c f)≤9 := by
  have H : dimH (normalChart n c f '' chartDomain n c f)≤dimH (chartDomain n c f) := by
    apply dimH_image_le_of_locally_lipschitzOn
    intro p hp
    obtain ⟨K,t,ht,hL⟩:=(chart_contDiffAt n c f hp).exists_lipschitzOnWith
    exact ⟨K,t,nhdsWithin_le_nhds ht,hL⟩
  apply H.trans
  have H':dimH (chartDomain n c f)≤dimH (univ:Set Param):=dimH_mono (subset_univ _)
  rw [Real.dimH_univ_eq_finrank] at H'
  norm_num [Param,H3,Module.finrank_prod] at H' ⊢
  exact H'
def chartUnion {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ):Set HexArray:=
    ⋃ f:Fin 6→Fin m, normalChart n c f '' chartDomain n c f
theorem chart_union_dim {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ) :
    dimH (chartUnion n c)≤9 := by
  rw [chartUnion,dimH_iUnion]
  exact iSup_le (fun f=>chart_dim n c f)
def Realizable3 {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ) (v:HexArray):Prop :=
    ∃ p:Param,(affineChart p)⁻¹'host3 n c=targetFinite v
theorem realizable_in_chart_union {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ) {v:HexArray}
    (hv:StrongNormals v) (h:Realizable3 n c v) : v∈chartUnion n c := by
  obtain ⟨p,hp⟩:=h
  rw [affine_preimage] at hp
  choose f hf using fun i=>normal_recovery hv hp i
  apply mem_iUnion.mpr
  refine ⟨f,p,(fun i=>(hf i).1.ne'),?_⟩
  funext i
  exact (hf i).2.symm
theorem affineChart_representation (A:V→ₗ[ℝ]H3) (b:H3) :
    ∃ p:Param,∀ x:V,affineChart p x=b+A x := by
  refine ⟨(b,A (1,0),A (0,1)),?_⟩
  intro x
  have H : x=x.1•(1,0)+x.2•(0,1):=by apply Prod.ext <;> simp
  change b+x.1•A (1,0)+x.2•A (0,1)=b+A x
  conv_rhs => rw [H,map_add,map_smul,map_smul]
  abel
end KleeHexagon

#print axioms KleeHexagon.H3
#print axioms KleeHexagon.Param
#print axioms KleeHexagon.HexArray
#print axioms KleeHexagon.dot3
#print axioms KleeHexagon.host3
#print axioms KleeHexagon.affineChart
#print axioms KleeHexagon.restrictedNormal
#print axioms KleeHexagon.restrictionSlack
#print axioms KleeHexagon.restricted_row
#print axioms KleeHexagon.affine_preimage
#print axioms KleeHexagon.chartDomain
#print axioms KleeHexagon.normalChart
#print axioms KleeHexagon.chart_contDiffAt
#print axioms KleeHexagon.chart_dim
#print axioms KleeHexagon.chartUnion
#print axioms KleeHexagon.chart_union_dim
#print axioms KleeHexagon.Realizable3
#print axioms KleeHexagon.realizable_in_chart_union
#print axioms KleeHexagon.affineChart_representation
