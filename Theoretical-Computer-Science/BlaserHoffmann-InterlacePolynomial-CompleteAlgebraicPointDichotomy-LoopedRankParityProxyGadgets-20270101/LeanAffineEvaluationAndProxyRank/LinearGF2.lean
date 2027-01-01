import CancelRank
import Mathlib.LinearAlgebra.Dual.Lemmas
namespace InterlaceGF2
open scoped BigOperators Matrix
open Matrix

variable {ι:Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem dot_symm (D:Matrix ι ι F) (hD:Dᵀ=D) (x y:ι→F):
    x ⬝ᵥ (D*ᵥy)=(D*ᵥx)⬝ᵥy := by
  rw [Matrix.dotProduct_mulVec,←Matrix.mulVec_transpose,hD]

def dotLin (e:ι→F):(ι→F)→ₗ[F]F where
  toFun x:=e⬝ᵥx
  map_add' x y:=by simp [dotProduct,Finset.sum_add_distrib,mul_add]
  map_smul' r x:=by simp [dotProduct,Finset.mul_sum,mul_left_comm]

theorem dotLin_rep (f:(ι→F)→ₗ[F]F):
    f=dotLin (fun i=>f (Pi.single i 1)) := by
  apply LinearMap.ext
  intro x
  change f x=∑i,f (Pi.single i 1)*x i
  have H:x=∑i:ι,x i • Pi.single i (1:F):=by
    funext i
    simp [Pi.single_apply]
  conv_lhs=> rw [H,map_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [map_smul]
  simp [mul_comm]

theorem dot_zero_all (e:ι→F) (h:∀x,e⬝ᵥx=0):e=0 := by
  funext i
  have H:=h (Pi.single i 1)
  rwa [dotProduct_single_one] at H

theorem image_iff_orthogonal (D:Matrix ι ι F) (hD:Dᵀ=D) (e:ι→F):
    (∃z,D*ᵥz=e) ↔ ∀x,D*ᵥx=0→e⬝ᵥx=0 := by
  constructor
  · rintro ⟨z,rfl⟩ x hx
    rw [←dot_symm D hD,hx,dotProduct_zero]
  · intro h
    have H:(dotLin e)∈(LinearMap.ker D.mulVecLin).dualAnnihilator := by
      apply (Submodule.mem_dualAnnihilator _).mpr
      intro x hx
      exact h x hx
    rw [←LinearMap.range_dualMap_eq_dualAnnihilator_ker] at H
    obtain ⟨f,hf⟩:=H
    let z:ι→F:=fun i=>f (Pi.single i 1)
    have hz:f=dotLin z:=dotLin_rep f
    refine ⟨z,?_⟩
    funext i
    have HH:=congrArg (fun f:(ι→F)→ₗ[F]F=>f (Pi.single i 1)) hf
    change f (D*ᵥPi.single i 1)=e⬝ᵥPi.single i 1 at HH
    rw [hz] at HH
    change z⬝ᵥ(D*ᵥPi.single i 1)=e⬝ᵥPi.single i 1 at HH
    rw [dot_symm D hD,dotProduct_single_one,dotProduct_single_one] at HH
    exact HH

theorem radical_witness (D:Matrix ι ι F) (hD:Dᵀ=D) (e:ι→F)
    (hn:¬∃z,D*ᵥz=e):∃z,D*ᵥz=0 ∧ e⬝ᵥz=1 := by
  rw [image_iff_orthogonal D hD e] at hn
  push Not at hn
  obtain ⟨z,hz,hne⟩:=hn
  exact ⟨z,hz,(bit_cases _).resolve_left hne⟩

theorem dot_self_diag (D:Matrix ι ι F) (hD:Dᵀ=D) (x:ι→F):
    x⬝ᵥ(D*ᵥx)=(fun i=>D i i)⬝ᵥx := by
  classical
  have hsym(i j:ι):D i j=D j i:=by exact (congrFun (congrFun hD j) i)
  change (∑i:ι,x i*(∑j:ι,D i j*x j))=∑i:ι,D i i*x i
  simp_rw [Finset.mul_sum]
  let f:ι×ι→F:=fun ij=>x ij.1*(D ij.1 ij.2*x ij.2)
  change (∑i:ι,∑j:ι,f (i,j))=_
  rw [←Fintype.sum_prod_type]
  change (∑p:ι×ι,f p)=_
  rw [←Finset.sum_filter_add_sum_filter_not Finset.univ (fun p:ι×ι=>p.1=p.2)]
  have H0:∑p∈Finset.univ.filter (fun p:ι×ι=>¬p.1=p.2),f p=0:=by
    apply Finset.sum_involution (fun p _=>p.swap)
    · intro p hp
      have H:f p.swap=f p:=by dsimp [f]; rw [hsym p.2 p.1]; ring
      rw [H,bit_add_self]
    · intro p hp hn he
      exact (Finset.mem_filter.mp hp).2 (congrArg Prod.fst he).symm
    · intro p hp
      exact Prod.swap_swap p
    · intro p hp
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,fun h=> (Finset.mem_filter.mp hp).2 h.symm⟩
  rw [H0,add_zero]
  apply Finset.sum_bij (fun p hp=>p.1)
  · intro p hp; exact Finset.mem_univ _
  · intro p hp q hq hpq
    have H1: p.1=p.2:=(Finset.mem_filter.mp hp).2
    have H2: q.1=q.2:=(Finset.mem_filter.mp hq).2
    exact Prod.ext hpq (H1.symm.trans (hpq.trans H2))
  · intro i _
    exact ⟨(i,i),by simp,rfl⟩
  · intro p hp
    have H:p.1=p.2:=(Finset.mem_filter.mp hp).2
    dsimp [f]
    rw [←H]
    rcases bit_cases (x p.1) with h|h <;> simp [h]

theorem diag_in_range (D:Matrix ι ι F) (hD:Dᵀ=D):
    ∃z,D*ᵥz=fun i=>D i i := by
  apply (image_iff_orthogonal D hD _).2
  intro x hx
  rw [←dot_self_diag D hD x,hx,dotProduct_zero]

end InterlaceGF2
#print axioms InterlaceGF2.dot_symm
#print axioms InterlaceGF2.dotLin_rep
#print axioms InterlaceGF2.dot_zero_all
#print axioms InterlaceGF2.image_iff_orthogonal
#print axioms InterlaceGF2.radical_witness
#print axioms InterlaceGF2.dot_self_diag
#print axioms InterlaceGF2.diag_in_range
