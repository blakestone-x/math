import H95Zig
namespace TarziCameron
open Nat.Partrec.Code
theorem prim_machineReady_uniform :
    Primrec (fun p:Nat.Partrec.Code×(ℕ×ℕ)=>machineReady p.1 p.2.1 p.2.2) := by
  let A:=Nat.Partrec.Code×(ℕ×ℕ)
  have hC:Primrec (fun p:A=>p.1):=Primrec.fst
  have hS:Primrec (fun p:A=>p.2.1):=Primrec.fst.comp Primrec.snd
  have hD:Primrec (fun p:A=>p.2.2):=Primrec.snd.comp Primrec.snd
  have he:Primrec (fun p:A=>evaln p.2.2 p.1 (p.2.1-1)):=
    primrec_evaln.comp ((hD.pair hC).pair (Primrec.pred.comp hS))
  exact (Primrec.option_casesOn he (Primrec.const false)
    (Primrec.nat_le.decide.comp Primrec.snd (hD.comp Primrec.fst)).to₂).of_eq
      (fun p=>by unfold machineReady; cases evaln p.2.2 p.1 (p.2.1-1) <;> rfl)
theorem prim_machine_codeStep_uniform :
    Primrec (fun p:Nat.Partrec.Code×(ℕ×(ℕ×ℕ))=>codeStep (machineReady p.1) p.2.1 p.2.2) := by
  let A:=Nat.Partrec.Code×(ℕ×(ℕ×ℕ))
  have hC:Primrec (fun p:A=>p.1):=Primrec.fst
  have hP:Primrec (fun p:A=>p.2.2):=Primrec.snd.comp Primrec.snd
  have hS:Primrec (fun p:A=>p.2.2.1):=Primrec.fst.comp hP
  have hK:Primrec (fun p:A=>p.2.2.2):=Primrec.snd.comp hP
  have hD:Primrec (fun p:A=>p.2.1+1):=Primrec.succ.comp (Primrec.fst.comp Primrec.snd)
  have hR:Primrec (fun p:A=>machineReady p.1 p.2.2.1 (p.2.1+1)):=
    prim_machineReady_uniform.comp (hC.pair (hS.pair hD))
  exact Primrec.ite (Primrec.eq.comp hK (Primrec.const 0))
    (Primrec.ite (Primrec.eq.comp hR (Primrec.const true)) (hS.pair (Primrec.const 1)) hP)
    (Primrec.ite (Primrec.nat_lt.comp hK (prim_blockLen.comp hS))
      (hS.pair (Primrec.succ.comp hK)) ((Primrec.succ.comp hS).pair (Primrec.const 0)))
theorem prim_machine_codeState_uniform :
    Primrec₂ (fun c d=>codeState (machineReady c) d) :=
  Primrec.nat_rec (Primrec.const (1,0)) prim_machine_codeStep_uniform.to₂
theorem prim_machine_out_uniform :
    Primrec₂ (fun c d=>out (machineReady c) d) :=
  (prim_codeOut.comp₂ prim_machine_codeState_uniform).of_eq fun c d=>by rw [codeState_correct,codeOut_correct];rfl
theorem prim_machineWord_uniform : Primrec₂ machineWord :=
  (Primrec.nat_casesOn' (Primrec.const false) prim_machine_out_uniform).of_eq fun c d=>by
    cases d <;> rfl
theorem primitive_recursive_code_transform :
    ∃ T:Nat.Partrec.Code→Nat.Partrec.Code,Primrec T∧
    ∀ c n,eval (T c) n=Part.some ((machineWord c n).toNat) := by
  have hu:Primrec (fun p:ℕ×ℕ=> (machineWord (Denumerable.ofNat Nat.Partrec.Code p.1) p.2).toNat):=
    (Primrec.dom_bool Bool.toNat).comp
      (prim_machineWord_uniform.comp ((Primrec.ofNat Nat.Partrec.Code).comp Primrec.fst) Primrec.snd)
  have hf:Primrec (fun n:ℕ=>(machineWord (Denumerable.ofNat Nat.Partrec.Code n.unpair.1) n.unpair.2).toNat):=
    hu.comp Primrec.unpair
  have hp:Nat.Partrec (fun n:ℕ=>Part.some ((machineWord (Denumerable.ofNat Nat.Partrec.Code n.unpair.1) n.unpair.2).toNat)) :=
    Partrec.nat_iff.mp hf.to_comp.partrec
  obtain ⟨pc,hpc⟩:=exists_code.mp hp
  refine ⟨fun c=>curry pc (Encodable.encode c),primrec₂_curry.comp (Primrec.const pc) Primrec.encode,?_⟩
  intro c n
  rw [eval_curry,hpc]
  simp
end TarziCameron

#print axioms TarziCameron.prim_machineReady_uniform
#print axioms TarziCameron.prim_machine_codeStep_uniform
#print axioms TarziCameron.prim_machine_codeState_uniform
#print axioms TarziCameron.prim_machine_out_uniform
#print axioms TarziCameron.prim_machineWord_uniform
#print axioms TarziCameron.primitive_recursive_code_transform
