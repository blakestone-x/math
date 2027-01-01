import Q16Core
import Mathlib.GroupTheory.QuotientGroup.Basic
namespace MinkowskiQ16
open Finset
def scaled : AddSubgroup IVec where
  carrier:={x|∃ i j:ℤ,∃ z:IVec,∀ k,x k=i*a k+j*b k+16*z k}
  zero_mem':=⟨0,0,0,by simp⟩
  add_mem':=by
    rintro x y ⟨i,j,z,hx⟩ ⟨u,v,t,hy⟩
    refine ⟨i+u,j+v,z+t,?_⟩
    intro k
    simp [hx k,hy k]
    ring
  neg_mem':=by
    rintro x ⟨i,j,z,hx⟩
    refine ⟨-i,-j,-z,?_⟩
    intro k
    simp [hx k]
    ring
def grid16 : AddSubgroup scaled where
  carrier:={x|∀ k,16∣x.val k}
  zero_mem':=by simp
  add_mem':=by
    intro x y hx hy k
    exact dvd_add (hx k) (hy k)
  neg_mem':=by
    intro x hx k
    exact dvd_neg.mpr (hx k)
def residueHom : scaled→+Pair where
  toFun x:=((x.val 0:ZMod 16),(x.val 1:ZMod 16))
  map_zero':=by simp
  map_add':=by intro x y; simp
theorem scaled_residue (x:scaled) (k:Fin 6):
    (x.val k:ZMod 16)=residue (residueHom x).1 (residueHom x).2 k := by
  obtain ⟨i,j,z,h⟩:=x.property
  have h16:(16:ZMod 16)=0:=by decide
  have h0:(x.val 0:ZMod 16)=(i:ZMod 16):=by
    rw [h 0]
    push_cast
    simp [a,b,h16]
  have h1:(x.val 1:ZMod 16)=(j:ZMod 16):=by
    rw [h 1]
    push_cast
    simp [a,b,h16]
  change _=residue (x.val 0:ZMod 16) (x.val 1:ZMod 16) k
  rw [h0,h1,h k]
  push_cast
  fin_cases k <;> simp [a,b,residue,h16] <;> ring
theorem residueHom_ker : residueHom.ker=grid16 := by
  ext x
  constructor
  · intro hx k
    have hh:residueHom x=0:=hx
    have H:=scaled_residue x k
    rw [hh] at H
    have hz:residue (0:Pair).1 (0:Pair).2 k=0:=by fin_cases k <;> decide
    rw [hz] at H
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp H
  · intro hx
    show residueHom x=0
    apply Prod.ext
    · exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (hx 0)
    · exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (hx 1)
theorem residueHom_surj : Function.Surjective residueHom := by
  intro p
  let i:ℤ:=p.1.val
  let j:ℤ:=p.2.val
  let x:IVec:=fun k=>i*a k+j*b k
  have hx:x∈scaled:=⟨i,j,0,by simp [x]⟩
  refine ⟨⟨x,hx⟩,?_⟩
  apply Prod.ext
  · change (x 0:ZMod 16)=p.1
    simp [x,a,b,i]
  · change (x 1:ZMod 16)=p.2
    simp [x,a,b,j]
noncomputable def quotientEquiv : (scaled ⧸ grid16) ≃+ Pair := by
  rw [←residueHom_ker]
  exact QuotientAddGroup.quotientKerEquivOfSurjective residueHom residueHom_surj
theorem index256 : Nat.card (scaled ⧸ grid16)=256 := by
  rw [Nat.card_congr quotientEquiv.toEquiv,Nat.card_eq_fintype_card,Fintype.card_prod,ZMod.card]
def intNorm (x:IVec):ℕ:=∑ k,(x k).natAbs
theorem intNorm_lower {x:scaled} (hx:x≠0) : 16≤ intNorm x.val := by
  by_cases h:residueHom x=0
  · have hgrid:x∈grid16:=by rw [←residueHom_ker];exact h
    have hex:∃ k,x.val k≠0:=by
      by_contra! hn
      apply hx
      apply Subtype.ext
      funext k
      exact hn k
    obtain ⟨k,hk⟩:=hex
    obtain ⟨t,ht⟩:=hgrid k
    have ht':t≠0:=by intro H;rw [H,mul_zero] at ht;exact hk ht
    have hN:(16:ℕ)≤(x.val k).natAbs:=by
      rw [ht,Int.natAbs_mul]
      have hP:0<t.natAbs:=Int.natAbs_pos.mpr ht'
      change 16≤16*t.natAbs
      omega
    exact hN.trans (Finset.single_le_sum (f:=fun k=>(x.val k).natAbs) (fun k _=>Nat.zero_le _) (mem_univ k))
  · have hne:(residueHom x).1≠0∨(residueHom x).2≠0:=by
      by_contra! H
      exact h (Prod.ext H.1 H.2)
    refine (weight_lower _ _ hne).trans ?_
    unfold weight intNorm
    apply Finset.sum_le_sum
    intro k _
    rw [←scaled_residue]
    exact lee_le_abs _
theorem scaled_residue_iff (x:IVec) (p:Pair) :
    (∀ k,(x k:ZMod 16)=residue p.1 p.2 k) ↔
    ∃ hx:x∈scaled,residueHom ⟨x,hx⟩=p := by
  constructor
  · intro h
    let i:ℤ:=p.1.val
    let j:ℤ:=p.2.val
    have hd:∀ k,16∣x k-(i*a k+j*b k):=by
      intro k
      apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp
      push_cast
      rw [h k]
      have hi:(i:ZMod 16)=p.1:=by simp [i]
      have hj:(j:ZMod 16)=p.2:=by simp [j]
      rw [hi,hj]
      fin_cases k <;> simp [a,b,residue] <;> ring
    choose z hz using hd
    have hx:x∈scaled:=⟨i,j,z,fun k=>by have H:=hz k;omega⟩
    refine ⟨hx,Prod.ext ?_ ?_⟩
    · exact h 0
    · exact h 1
  · rintro ⟨hx,hp⟩ k
    have H:=scaled_residue ⟨x,hx⟩ k
    rw [hp] at H
    exact H
theorem exact_coset_minimum (p:Pair) :
    (∃ x:scaled,residueHom x=p∧intNorm x.val=weight p.1 p.2)∧
    ∀ x:scaled,residueHom x=p→weight p.1 p.2≤ intNorm x.val := by
  constructor
  · let x:IVec:=fun k=>balanced (residue p.1 p.2 k)
    have h:∀ k,(x k:ZMod 16)=residue p.1 p.2 k:=fun k=>balanced_cast _
    obtain ⟨hx,hp⟩:=(scaled_residue_iff x p).mp h
    refine ⟨⟨x,hx⟩,hp,?_⟩
    unfold intNorm weight x
    simp only [balanced_norm]
  · intro x hx
    unfold weight intNorm
    apply Finset.sum_le_sum
    intro k _
    have H:=scaled_residue x k
    rw [hx] at H
    rw [←H]
    exact lee_le_abs _
end MinkowskiQ16

#print axioms MinkowskiQ16.scaled
#print axioms MinkowskiQ16.grid16
#print axioms MinkowskiQ16.residueHom
#print axioms MinkowskiQ16.scaled_residue
#print axioms MinkowskiQ16.residueHom_ker
#print axioms MinkowskiQ16.residueHom_surj
#print axioms MinkowskiQ16.quotientEquiv
#print axioms MinkowskiQ16.index256
#print axioms MinkowskiQ16.intNorm
#print axioms MinkowskiQ16.intNorm_lower
#print axioms MinkowskiQ16.scaled_residue_iff
#print axioms MinkowskiQ16.exact_coset_minimum
