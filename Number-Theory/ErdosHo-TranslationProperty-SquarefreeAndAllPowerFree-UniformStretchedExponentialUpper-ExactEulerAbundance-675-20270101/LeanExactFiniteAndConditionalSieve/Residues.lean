import Preservation
namespace Translation675
open Finset
noncomputable def goodPositions (B:Set ℕ) (N:ℕ) : Finset ℕ := by
  classical
  exact (range (N+1)).filter (fun a=>0<a∧allowed B a)
theorem mem_goodPositions (B:Set ℕ) (N a:ℕ) : a∈goodPositions B N↔0<a∧a≤N∧allowed B a := by
  classical
  simp only [goodPositions,mem_filter,mem_range,Nat.lt_succ_iff]
  tauto
def forbiddenResidue (M b:ℕ) (h:Nat.Coprime M b) (a:ℕ) : ZMod b :=
  -(↑((ZMod.unitOfCoprime M h)⁻¹):(ZMod b))*(a:ZMod b)
theorem forbiddenResidue_eq_zero (M b:ℕ) (h:Nat.Coprime M b) (a k:ℕ) :
    (k:ZMod b)=forbiddenResidue M b h a↔b∣a+M*k := by
  let u:=ZMod.unitOfCoprime M h
  have hu : (↑u:ZMod b)=M:=ZMod.coe_unitOfCoprime M h
  have hu1 : (↑u:ZMod b)*(↑u⁻¹:ZMod b)=1:=Units.mul_inv u
  have hu2 : (↑u⁻¹:ZMod b)*(↑u:ZMod b)=1:=Units.inv_mul u
  rw [←ZMod.natCast_eq_zero_iff,Nat.cast_add,Nat.cast_mul,←hu]
  change (k:ZMod b)=-(↑u⁻¹:ZMod b)*a ↔ (a:ZMod b)+↑u*k=0
  constructor
  · intro hk
    rw [hk,←mul_assoc,mul_neg,hu1,neg_one_mul,add_neg_cancel]
  · intro hh
    have he : (↑u:ZMod b)*(k:ZMod b)=-(a:ZMod b):=eq_neg_of_add_eq_zero_right (by simpa [add_comm] using hh)
    have hh':(↑u⁻¹:ZMod b)*(↑u*k)=(↑u⁻¹:ZMod b)*(-a):=congrArg (fun z:ZMod b=>↑u⁻¹*z) he
    rw [←mul_assoc,hu2,one_mul,mul_neg] at hh'
    simpa [neg_mul] using hh'
theorem forbiddenResidue_injective_bounded (M b:ℕ) (h:Nat.Coprime M b) {a c:ℕ} (ha:a<b) (hc:c<b)
    (he:forbiddenResidue M b h a=forbiddenResidue M b h c) : a=c := by
  let u:=ZMod.unitOfCoprime M h
  have hu1 : (↑u:ZMod b)*(↑u⁻¹:ZMod b)=1:=Units.mul_inv u
  have hu:-(↑u⁻¹:ZMod b)*(a:ZMod b)=-(↑u⁻¹:ZMod b)*(c:ZMod b):=he
  have h2:=congrArg (fun z:ZMod b=>↑u*z) hu
  change ↑u*(-(↑u⁻¹:ZMod b)*a)=↑u*(-(↑u⁻¹:ZMod b)*c) at h2
  simp_rw [←mul_assoc,mul_neg,hu1,neg_one_mul,neg_inj] at h2
  have hv:=congrArg ZMod.val h2
  simpa [ZMod.val_natCast_of_lt ha,ZMod.val_natCast_of_lt hc] using hv
noncomputable def badResidues (M b:ℕ) (h:Nat.Coprime M b) (S:Finset ℕ) : Finset (ZMod b) := by
  classical
  exact S.image (forbiddenResidue M b h)
theorem badResidues_card (M b:ℕ) (h:Nat.Coprime M b) (S:Finset ℕ) (hS:∀ a∈S,a<b) :
    (badResidues M b h S).card=S.card := by
  classical
  apply card_image_of_injOn
  intro a ha c hc he
  exact forbiddenResidue_injective_bounded M b h (hS a ha) (hS c hc) he
theorem mem_badResidues (M b:ℕ) (h:Nat.Coprime M b) (S:Finset ℕ) (k:ℕ) :
    (k:ZMod b)∈badResidues M b h S↔∃ a∈S,b∣a+M*k := by
  classical
  simp only [badResidues,mem_image]
  exact exists_congr fun a=>and_congr_right fun _=>by rw [eq_comm,forbiddenResidue_eq_zero]
theorem actual_goodPositions_residue_count (B:Set ℕ) (N b:ℕ) (hb:b∈B) (hN:N<b)
    (hB:∀ x∈B,∀ y∈B,x≠y→Nat.Coprime x y) :
    (badResidues (smallProduct B N) b (smallProduct_coprime B N b hb hN hB) (goodPositions B N)).card=(goodPositions B N).card := by
  apply badResidues_card
  intro a ha
  exact lt_of_le_of_lt ((mem_goodPositions B N a).mp ha).2.1 hN
end Translation675

#print axioms Translation675.goodPositions
#print axioms Translation675.mem_goodPositions
#print axioms Translation675.forbiddenResidue
#print axioms Translation675.forbiddenResidue_eq_zero
#print axioms Translation675.forbiddenResidue_injective_bounded
#print axioms Translation675.badResidues
#print axioms Translation675.badResidues_card
#print axioms Translation675.mem_badResidues
#print axioms Translation675.actual_goodPositions_residue_count
