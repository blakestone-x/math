import DGKHomotopy
namespace DGK
open Set Classical unitInterval
noncomputable section

theorem exp_difference_constant {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    (f g : X→ℝ) (hf : Continuous f) (hg : Continuous g) (he : ∀ x,Circle.exp (f x)=Circle.exp (g x))
    (x y : X) : f x-g x=f y-g y := by
  choose k hk using fun x => Circle.exp_eq_exp.mp (he x)
  have hconst : ∀ x,(k x:ℝ)=(f x-g x)/(2*Real.pi) := by
    intro x
    apply (eq_div_iff (by positivity)).2
    linarith [hk x]
  have hkc : Continuous k := Real.isClosedEmbedding_intCast.isEmbedding.continuous_iff.mpr (by
    change Continuous (fun x => (k x:ℝ))
    simp_rw [hconst]
    exact (hf.sub hg).div_const _)
  have hxy := TotallyDisconnectedSpace.eq_of_continuous k hkc x y
  rw [hk x,hk y,hxy]
  ring

def circleInv : C(Circle,Circle) := ⟨Inv.inv,continuous_inv⟩

theorem circle_no_reflection_homotopy : ¬ContinuousMap.Homotopic (ContinuousMap.id Circle) circleInv := by
  rintro ⟨H⟩
  let f : C(unitInterval,ℝ) := ⟨fun u => 2*Real.pi*(u:ℝ),by fun_prop⟩
  let H' : C(unitInterval×unitInterval,Circle) :=
    H.toContinuousMap.comp ⟨fun z => (z.1,Circle.exp (f z.2)),continuous_fst.prodMk
      (Circle.isCoveringMap_exp.continuous.comp (f.continuous.comp continuous_snd))⟩
  have h0 : ∀ u,H' (0,u)=Circle.exp (f u) := fun u => H.map_zero_left _
  let L := Circle.isCoveringMap_exp.liftHomotopy H' f h0
  have hL : ∀ z,Circle.exp (L z)=H' z := fun z => congr_fun (Circle.isCoveringMap_exp.liftHomotopy_lifts H' f h0) z
  have hL0 : ∀ u,L (0,u)=f u := Circle.isCoveringMap_exp.liftHomotopy_zero H' f h0
  have he : ∀ t : unitInterval,Circle.exp (L (t,1))=Circle.exp (L (t,0)) := by
    intro t
    rw [hL,hL]
    have hf1 : f 1=2*Real.pi := by simp [f]
    have hf0 : f 0=0 := by simp [f]
    simp [H',hf1,hf0,Circle.exp_two_pi]
  have hconst := exp_difference_constant (fun t : unitInterval => L (t,1)) (fun t : unitInterval => L (t,0))
    (L.continuous.comp (continuous_id.prodMk continuous_const)) (L.continuous.comp (continuous_id.prodMk continuous_const)) he 1 0
  rw [hL0,hL0] at hconst
  have hend : ∀ u : unitInterval,Circle.exp (L (1,u))=Circle.exp (-f u) := by
    intro u
    rw [hL]
    change H (1,Circle.exp (f u))=Circle.exp (-f u)
    change H.toFun (1,Circle.exp (f u))=Circle.exp (-f u)
    rw [H.map_one_left]
    exact (Circle.exp_neg _).symm
  have hconst' := exp_difference_constant (fun u : unitInterval => L (1,u)) (fun u => -f u)
    (L.continuous.comp (continuous_const.prodMk continuous_id)) f.continuous.neg hend 1 0
  simp [f] at hconst hconst'
  linarith [Real.pi_pos]

end
end DGK

#print axioms DGK.exp_difference_constant
#print axioms DGK.circleInv
#print axioms DGK.circle_no_reflection_homotopy
