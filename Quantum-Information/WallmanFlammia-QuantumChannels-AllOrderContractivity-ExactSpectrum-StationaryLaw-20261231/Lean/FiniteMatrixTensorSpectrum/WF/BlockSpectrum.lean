import WF.Blocks
open scoped BigOperators
open Matrix Finset
namespace WF
noncomputable section
variable {ι Ω : Type*} [Fintype ι] [DecidableEq ι] [Fintype Ω]
variable {r : ℕ}

def sectorLabelEquiv (J : Finset (Fin r)) : {i : Index (Option ι) r // label i=maskLabel J} ≃ Sector J ι :=
  ⟨fun i=>⟨i.val,maskLabel_injective i.property⟩,
    fun i=>⟨i.val,congrArg maskLabel i.property⟩,fun _=>rfl,fun _=>rfl⟩

def sectorFin (J : Finset (Fin r)) : J ≃ Fin J.card := Fintype.equivFinOfCardEq (Fintype.card_coe J)

def blockEquiv (J : Finset (Fin r)) : {i : Index (Option ι) r // label i=maskLabel J} ≃ Index ι J.card :=
  (sectorLabelEquiv J).trans ((sectorEquiv J).trans (Equiv.arrowCongr (sectorFin J) (Equiv.refl ι)))

omit [Fintype ι] [DecidableEq ι] in
theorem blockEquiv_symm_apply (J : Finset (Fin r)) (x : Index ι J.card) :
    ((blockEquiv J).symm x).val=liftMask J (fun k=>x (sectorFin J k)) := rfl

omit [Fintype ι] [DecidableEq ι] in
theorem block_reindex (J : Finset (Fin r)) (w : Ω→ℝ)
    (A : Ω→Matrix ι ι ℝ) (b : Ω→ι→ℝ) :
    Matrix.reindex (blockEquiv J) (blockEquiv J) ((fullMean r w A b).toSquareBlock label (maskLabel J))=
      tensorMean J.card w A := by
  ext x y
  change fullMean r w A b ((blockEquiv J).symm x).val ((blockEquiv J).symm y).val=_
  rw [blockEquiv_symm_apply,blockEquiv_symm_apply]
  unfold fullMean tensorMean
  simp only [Matrix.sum_apply,Matrix.smul_apply,smul_eq_mul]
  apply Finset.sum_congr rfl
  intro o _
  rw [tensor_lift_entry]
  congr 1
  unfold tensor
  exact Fintype.prod_equiv (sectorFin J) _ _ (fun k=>rfl)

theorem block_charpoly (J : Finset (Fin r)) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) (b : Ω→ι→ℝ) :
    ((fullMean r w A b).toSquareBlock label (maskLabel J)).charpoly=(tensorMean J.card w A).charpoly := by
  rw [←Matrix.charpoly_reindex (blockEquiv J),block_reindex]

omit [DecidableEq ι] in
theorem label_image [Nonempty ι] :
    image (label (ι:=ι) (r:=r)) univ=image (maskLabel (r:=r)) univ := by
  ext x
  constructor
  · intro hx
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    exact mem_image_of_mem _ (mem_univ (mask i))
  · intro hx
    obtain ⟨J,_,rfl⟩ := mem_image.mp hx
    obtain ⟨a⟩ := ‹Nonempty ι›
    exact mem_image.mpr ⟨liftMask J (fun _=>a),mem_univ _,by simp [label,mask_lift]⟩

theorem full_charpoly_factor [Nonempty ι] (r : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) (b : Ω→ι→ℝ) :
    (fullMean r w A b).charpoly=∏ J : Finset (Fin r),(tensorMean J.card w A).charpoly := by
  rw [(fullMean_triangular r w A b).charpoly,label_image,Finset.prod_image]
  · apply Finset.prod_congr rfl
    intro J _
    exact block_charpoly J w A b
  · intro J _ K _ h
    exact maskLabel_injective h

end
end WF

#print axioms WF.sectorLabelEquiv
#print axioms WF.sectorFin
#print axioms WF.blockEquiv
#print axioms WF.blockEquiv_symm_apply
#print axioms WF.block_reindex
#print axioms WF.block_charpoly
#print axioms WF.label_image
#print axioms WF.full_charpoly_factor
