import H95Graph
import Mathlib.Computability.Primrec.List
namespace TarziCameron
open Primrec
theorem prim_pow : Primrec₂ (fun a b:ℕ=>a^b) := Primrec₂.unpaired'.mp Nat.Primrec.pow
theorem prim_blockLen:Primrec blockLen := by
  unfold blockLen
  exact Primrec.nat_mul.comp Primrec.succ (prim_pow.comp (Primrec.const 2) Primrec.id)
theorem prim_testBit:Primrec₂ (fun a i:ℕ=>a.testBit i) := by
  apply (Primrec.eq.decide.comp
    (Primrec.nat_mod.comp (Primrec.nat_div.comp Primrec.fst (prim_pow.comp (Primrec.const 2) Primrec.snd)) (Primrec.const 2))
    (Primrec.const 1)).to₂.of_eq
  intro a i
  simp [Nat.testBit_eq_decide_div_mod_eq]
theorem prim_blockBit:Primrec₂ blockBit := by
  let m:ℕ×ℕ→ℕ:=fun p=>p.2%(p.1+1)
  have hm:Primrec m:=Primrec.nat_mod.comp Primrec.snd (Primrec.succ.comp Primrec.fst)
  have hd:Primrec (fun p:ℕ×ℕ=>p.2/(p.1+1)):=Primrec.nat_div.comp Primrec.snd (Primrec.succ.comp Primrec.fst)
  exact (Primrec.ite (Primrec.eq.comp hm Primrec.fst) (Primrec.const false) (prim_testBit.comp hd hm)).to₂
def stateCode : State→ℕ×ℕ
  | .wait s=>(s,0)
  | .emit s k=>(s,k+1)
def codeStep (ready:ℕ→ℕ→Bool) (d:ℕ) (p:ℕ×ℕ):ℕ×ℕ :=
  if p.2=0 then
    if ready p.1 (d+1) then (p.1,1) else p
  else if p.2<blockLen p.1 then (p.1,p.2+1) else (p.1+1,0)
theorem codeStep_correct (ready:ℕ→ℕ→Bool) (d:ℕ) (st:State) :
    codeStep ready d (stateCode st)=stateCode (step ready d st) := by
  cases st with
  | wait s => by_cases h:ready s (d+1)=true <;> simp [stateCode,codeStep,step,h]
  | emit s k => simp [stateCode,codeStep,step];split <;> rfl
theorem prim_codeStep {ready:ℕ→ℕ→Bool} (hr:Primrec₂ ready) : Primrec₂ (codeStep ready) := by
  let A:=ℕ×(ℕ×ℕ)
  have hS:Primrec (fun a:A=>a.2.1):=Primrec.fst.comp Primrec.snd
  have hK:Primrec (fun a:A=>a.2.2):=Primrec.snd.comp Primrec.snd
  have hD:Primrec (fun a:A=>a.1+1):=Primrec.succ.comp Primrec.fst
  have hR:Primrec (fun a:A=>ready a.2.1 (a.1+1)):=hr.comp hS hD
  exact (Primrec.ite (Primrec.eq.comp hK (Primrec.const 0))
    (Primrec.ite (Primrec.eq.comp hR (Primrec.const true)) (hS.pair (Primrec.const 1)) Primrec.snd)
    (Primrec.ite (Primrec.nat_lt.comp hK (prim_blockLen.comp hS))
      (hS.pair (Primrec.succ.comp hK)) ((Primrec.succ.comp hS).pair (Primrec.const 0)))).to₂
def codeState (ready:ℕ→ℕ→Bool):ℕ→ℕ×ℕ :=
  Nat.rec (1,0) (codeStep ready)
theorem codeState_correct (ready:ℕ→ℕ→Bool) (d:ℕ) :
    codeState ready d=stateCode (state ready d) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    change codeStep ready d (codeState ready d)=_
    rw [ih,state_succ,codeStep_correct]
theorem prim_codeState {ready:ℕ→ℕ→Bool} (hr:Primrec₂ ready):Primrec (codeState ready) :=
  Primrec.nat_rec₁ (1,0) (prim_codeStep hr)
def codeOut (p:ℕ×ℕ):Bool :=
  if p.2=0 then false else blockBit p.1 (p.2-1)
theorem codeOut_correct (st:State) :
    codeOut (stateCode st)=(match st with | .wait _=>false | .emit s k=>blockBit s k) := by
  cases st <;> simp [codeOut,stateCode]
theorem prim_codeOut:Primrec codeOut :=
  Primrec.ite (Primrec.eq.comp Primrec.snd (Primrec.const 0)) (Primrec.const false)
    (prim_blockBit.comp Primrec.fst (Primrec.pred.comp Primrec.snd))
theorem prim_out {ready:ℕ→ℕ→Bool} (hr:Primrec₂ ready) : Primrec (out ready) :=
  (prim_codeOut.comp (prim_codeState hr)).of_eq fun d=>by rw [codeState_correct,codeOut_correct];rfl
theorem prim_distanceWord {ready:ℕ→ℕ→Bool} (hr:Primrec₂ ready) : Primrec (distanceWord ready) :=
  (Primrec.nat_casesOn₁ false (prim_out hr)).of_eq fun n=>by cases n <;> rfl
def boundedReady (R:ℕ→ℕ→Bool) (s d:ℕ):Bool :=
  (List.range (d+1)).any (fun m=>R (s-1) m)
theorem boundedReady_iff (R:ℕ→ℕ→Bool) (s d:ℕ):
    boundedReady R s d=true ↔ ∃ m≤d,R (s-1) m=true := by
  simp [boundedReady]
theorem boundedReady_monotone (R:ℕ→ℕ→Bool) (s a b:ℕ) (hab:a≤b)
    (h:boundedReady R s a=true):boundedReady R s b=true := by
  obtain ⟨m,hm,hR⟩:=(boundedReady_iff R s a).mp h
  exact (boundedReady_iff R s b).mpr ⟨m,hm.trans hab,hR⟩
theorem boundedReady_total_iff (R:ℕ→ℕ→Bool) :
    (∀ s>0,∃ d,boundedReady R s (d+1)=true) ↔ ∀ n,∃ m,R n m=true := by
  constructor
  · intro h n
    obtain ⟨d,hd⟩:=h (n+1) (by omega)
    obtain ⟨m,_,hm⟩:=(boundedReady_iff R (n+1) (d+1)).mp hd
    exact ⟨m,by simpa using hm⟩
  · intro h s hs
    obtain ⟨m,hm⟩:=h (s-1)
    exact ⟨m,(boundedReady_iff R s (m+1)).mpr ⟨m,by omega,hm⟩⟩
theorem prim_boundedReady {R:ℕ→ℕ→Bool} (hR:Primrec₂ R) : Primrec₂ (boundedReady R) := by
  have hrel:PrimrecRel (fun m s:ℕ=>R (s-1) m=true):=(Primrec.eq.comp
    (hR.comp (Primrec.pred.comp Primrec.snd) Primrec.fst) (Primrec.const true))
  have hpred:PrimrecRel (fun d s:ℕ=>∃ m<d,R (s-1) m=true):=hrel.exists_lt
  apply (hpred.decide.comp (Primrec.succ.comp Primrec.snd) Primrec.fst).to₂.of_eq
  intro s d
  rw [Bool.eq_iff_iff]
  simp [boundedReady_iff]
theorem primitive_recursive_realization {R:ℕ→ℕ→Bool} (hR:Primrec₂ R) :
    ∃ w:ℕ→Bool,Primrec w ∧ (Extension w ↔ ∀ n,∃ m,R n m=true) := by
  refine ⟨distanceWord (boundedReady R),prim_distanceWord (prim_boundedReady hR),?_⟩
  exact (extension_iff_monotone_readiness (boundedReady_monotone R)).trans (boundedReady_total_iff R)
end TarziCameron

#print axioms TarziCameron.prim_pow
#print axioms TarziCameron.prim_blockLen
#print axioms TarziCameron.prim_testBit
#print axioms TarziCameron.prim_blockBit
#print axioms TarziCameron.stateCode
#print axioms TarziCameron.codeStep
#print axioms TarziCameron.codeStep_correct
#print axioms TarziCameron.prim_codeStep
#print axioms TarziCameron.codeState
#print axioms TarziCameron.codeState_correct
#print axioms TarziCameron.prim_codeState
#print axioms TarziCameron.codeOut
#print axioms TarziCameron.codeOut_correct
#print axioms TarziCameron.prim_codeOut
#print axioms TarziCameron.prim_out
#print axioms TarziCameron.prim_distanceWord
#print axioms TarziCameron.boundedReady
#print axioms TarziCameron.boundedReady_iff
#print axioms TarziCameron.boundedReady_monotone
#print axioms TarziCameron.boundedReady_total_iff
#print axioms TarziCameron.prim_boundedReady
#print axioms TarziCameron.primitive_recursive_realization
