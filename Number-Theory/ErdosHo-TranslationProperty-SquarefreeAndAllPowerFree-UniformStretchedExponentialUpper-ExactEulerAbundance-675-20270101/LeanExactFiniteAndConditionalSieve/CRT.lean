import Residues
namespace Translation675
open Finset
open scoped Function
variable {I:Type*} [Fintype I]
noncomputable def crtResidues (b:I→ℕ) (h:Pairwise (Nat.Coprime on b))
    [∀ i,NeZero (b i)] (R:∀ i,Finset (ZMod (b i))) : Finset (ZMod (∏ i,b i)) := by
  classical
  letI : NeZero (∏ i,b i):=⟨prod_ne_zero_iff.mpr (fun i _=>NeZero.ne _)⟩
  exact univ.filter (fun z=>∀ i,ZMod.prodEquivPi b h z i∈R i)
theorem mem_crtResidues (b:I→ℕ) (h:Pairwise (Nat.Coprime on b))
    [∀ i,NeZero (b i)] (R:∀ i,Finset (ZMod (b i))) (z:ZMod (∏ i,b i)) :
    z∈crtResidues b h R↔∀ i,ZMod.prodEquivPi b h z i∈R i := by
  classical
  simp [crtResidues]
theorem crt_cast (b:I→ℕ) (h:Pairwise (Nat.Coprime on b)) (k:ℕ) (i:I) :
    ZMod.prodEquivPi b h (k:ZMod (∏ i,b i)) i=(k:ZMod (b i)) := by
  simp
theorem crtResidues_card (b:I→ℕ) (h:Pairwise (Nat.Coprime on b))
    [∀ i,NeZero (b i)] (R:∀ i,Finset (ZMod (b i))) :
    (crtResidues b h R).card=∏ i,(R i).card := by
  classical
  let e:=ZMod.prodEquivPi b h
  let f : ↥(crtResidues b h R) ≃ ((i:I)→↥(R i)) :=
    { toFun:=fun z i=>⟨e z.val i,(mem_crtResidues b h R z.val).mp z.prop i⟩
      invFun:=fun z=>⟨e.symm (fun i=>(z i).val),(mem_crtResidues b h R _).mpr (fun i=>by simp [e])⟩
      left_inv:=by intro z; apply Subtype.ext; simp [e]
      right_inv:=by intro z; funext i; apply Subtype.ext; simp [e] }
  have he:=Fintype.card_congr f
  simpa [Fintype.card_pi] using he
theorem crt_bad_residue_count (b:I→ℕ) (h:Pairwise (Nat.Coprime on b))
    [∀ i,NeZero (b i)] (M:ℕ) (hm:∀ i,Nat.Coprime M (b i)) (S:Finset ℕ)
    (hS:∀ i a,a∈S→a<b i) :
    (crtResidues b h (fun i=>badResidues M (b i) (hm i) S)).card=S.card^Fintype.card I := by
  rw [crtResidues_card]
  simp_rw [badResidues_card M _ _ S (hS _)]
  simp
end Translation675

#print axioms Translation675.crtResidues
#print axioms Translation675.mem_crtResidues
#print axioms Translation675.crt_cast
#print axioms Translation675.crtResidues_card
#print axioms Translation675.crt_bad_residue_count
