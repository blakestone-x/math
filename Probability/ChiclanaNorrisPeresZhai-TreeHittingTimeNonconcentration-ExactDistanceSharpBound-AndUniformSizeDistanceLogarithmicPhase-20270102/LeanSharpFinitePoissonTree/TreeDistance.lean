import SpineCauchy
noncomputable section
open scoped BigOperators
namespace TreeHit
open SimpleGraph
variable {V : Type*} [Fintype V] [DecidableEq V]

def arcEnergy (w : V→V→ℝ) (g h : V→ℝ) (a b : V) := g a*w a b*(h a-h b)^2

def energyOn (w : V→V→ℝ) (g h : V→ℝ) (A : Finset V) :=
  ∑ a∈A,∑ b∈A,arcEnergy w g h a b

omit [Fintype V] [DecidableEq V] in
theorem arcEnergy_nonneg (w : V→V→ℝ) (g h : V→ℝ) (hw : ∀ a b,0≤w a b)
    (hg : ∀ a,0≤g a) (a b : V) : 0≤arcEnergy w g h a b :=
  mul_nonneg (mul_nonneg (hg a) (hw a b)) (sq_nonneg _)

omit [Fintype V] [DecidableEq V] in
theorem energyOn_nonneg (w : V→V→ℝ) (g h : V→ℝ) (hw : ∀ a b,0≤w a b)
    (hg : ∀ a,0≤g a) (A : Finset V) : 0≤energyOn w g h A :=
  Finset.sum_nonneg (fun a _=>Finset.sum_nonneg (fun b _=>arcEnergy_nonneg w g h hw hg a b))

omit [Fintype V] in
theorem energyOn_erase (w : V→V→ℝ) (g h : V→ℝ) (A : Finset V) (a : V) (ha:a∈A) :
    energyOn w g h A=energyOn w g h (A.erase a)+
      (∑ v∈A.erase a,arcEnergy w g h a v)+(∑ v∈A.erase a,arcEnergy w g h v a) := by
  unfold energyOn
  rw [← Finset.sum_erase_add A (fun u=>∑ v∈A,arcEnergy w g h u v) ha]
  have he (u : V) : (∑ v∈A,arcEnergy w g h u v)=
      (∑ v∈A.erase a,arcEnergy w g h u v)+arcEnergy w g h u a :=
    (Finset.sum_erase_add A _ ha).symm
  simp_rw [he,Finset.sum_add_distrib]
  have hz : arcEnergy w g h a a=0 := by simp [arcEnergy]
  rw [hz,add_zero]
  ring

omit [Fintype V] in
theorem pathEnergy_le_energyOn {G : SimpleGraph V} [DecidableRel G.Adj] (g h : V→ℝ) (hg : ∀ a,0≤g a)
    {a b : V} (p : G.Walk a b) (hp:p.IsPath) (A : Finset V) (hA : ∀ v∈p.support,v∈A) :
    pathEnergy g h p≤energyOn (graphWeight G) g h A := by
  induction p generalizing A with
  | nil=>exact energyOn_nonneg _ _ _ (graphWeight_nonneg G) hg A
  | @cons a b c hab p ih=>
      have hP := (Walk.cons_isPath_iff hab p).mp hp
      have ha : a∈A := hA a (by simp)
      have hb : b∈A.erase a := Finset.mem_erase.mpr ⟨hab.ne.symm,hA b (by simp [Walk.support_cons,p.start_mem_support])⟩
      have htail : ∀ v∈p.support,v∈A.erase a := by
        intro v hv
        exact Finset.mem_erase.mpr ⟨fun he=>hP.2 (he ▸ hv),hA v (by simp [Walk.support_cons,hv])⟩
      have hh:=ih hP.1 (A.erase a) htail
      have h1 : arcEnergy (graphWeight G) g h a b≤∑ v∈A.erase a,arcEnergy (graphWeight G) g h a v :=
        Finset.single_le_sum (fun v _=>arcEnergy_nonneg _ _ _ (graphWeight_nonneg G) hg a v) hb
      have h2 : arcEnergy (graphWeight G) g h b a≤∑ v∈A.erase a,arcEnergy (graphWeight G) g h v a :=
        Finset.single_le_sum (fun v _=>arcEnergy_nonneg _ _ _ (graphWeight_nonneg G) hg v a) hb
      have he : arcEnergy (graphWeight G) g h a b+arcEnergy (graphWeight G) g h b a=
          (g a+g b)*(h a-h b)^2 := by
        simp [arcEnergy,graphWeight,hab,hab.symm]
        ring
      rw [energyOn_erase _ _ _ A a ha]
      simp only [pathEnergy]
      linarith

theorem tree_moment_sharp_distance (G : SimpleGraph V) [DecidableRel G.Adj] (hG:G.IsTree)
    (g h q : V→ℝ) (x y : V) (hxy:x≠y) (hgpos:∀ a,0≤g a)
    (hh:h y=0) (hq:q y=0) (hg0:g y=0)
    (hp:∀ a≠y,lap (graphWeight G) h a=deg (graphWeight G) a)
    (hpq:∀ a≠y,lap (graphWeight G) q a=2*deg (graphWeight G) a*h a-deg (graphWeight G) a)
    (hg:∀ a≠y,lap (graphWeight G) g a=if a=x then 1 else 0) :
    (h x)^2≤oddSum (G.dist x y)*(q x-(h x)^2+h x) := by
  obtain ⟨p,hP,hlen⟩ := hG.connected.exists_path_of_dist x y
  have hag : FlowAgrees G g p := fun u _ v _=>grad_eq_walkFlow G hG.isAcyclic g x y hxy p hg u v
  have hc := path_cauchy g h hgpos p hP hag hg0
  rw [hh,sub_zero,hlen] at hc
  have he := pathEnergy_le_energyOn g h hgpos p hP Finset.univ (fun _ _=>Finset.mem_univ _)
  change pathEnergy g h p ≤ energy (graphWeight G) g h at he
  have hm := moment_energy (graphWeight G) (graphWeight_symm G) g h q x y hxy hh hq hg0 hp hpq hg
  rw [← hm] at he
  exact hc.trans (mul_le_mul_of_nonneg_left he (oddSum_nonneg _))

end TreeHit

#print axioms TreeHit.arcEnergy
#print axioms TreeHit.energyOn
#print axioms TreeHit.arcEnergy_nonneg
#print axioms TreeHit.energyOn_nonneg
#print axioms TreeHit.energyOn_erase
#print axioms TreeHit.pathEnergy_le_energyOn
#print axioms TreeHit.tree_moment_sharp_distance
