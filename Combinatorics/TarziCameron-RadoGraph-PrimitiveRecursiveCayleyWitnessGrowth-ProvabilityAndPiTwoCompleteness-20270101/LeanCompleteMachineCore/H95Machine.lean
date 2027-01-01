import H95PR
import Mathlib.Computability.PartrecCode
namespace TarziCameron
open Nat.Partrec.Code
def machineReady (c:Nat.Partrec.Code) (s d:ℕ):Bool :=
  match evaln d c (s-1) with
  | none=>false
  | some v=>decide (v≤d)
theorem machineReady_iff (c:Nat.Partrec.Code) (s d:ℕ) :
    machineReady c s d=true ↔ ∃ v,v∈evaln d c (s-1)∧v≤d := by
  unfold machineReady
  cases evaln d c (s-1) <;> simp
theorem prim_machineReady (c:Nat.Partrec.Code) : Primrec₂ (machineReady c) := by
  have he:Primrec (fun p:ℕ×ℕ=>evaln p.2 c (p.1-1)):=
    primrec_evaln.comp ((Primrec.snd.pair (Primrec.const c)).pair (Primrec.pred.comp Primrec.fst))
  exact (Primrec.option_casesOn he (Primrec.const false)
    (Primrec.nat_le.decide.comp Primrec.snd (Primrec.snd.comp Primrec.fst)).to₂).to₂.of_eq
      (fun s d=>by unfold machineReady; cases evaln d c (s-1) <;> rfl)
theorem machineReady_monotone (c:Nat.Partrec.Code) (s a b:ℕ) (hab:a≤b)
    (h:machineReady c s a=true):machineReady c s b=true := by
  obtain ⟨v,hv,hva⟩:=(machineReady_iff c s a).mp h
  exact (machineReady_iff c s b).mpr ⟨v,evaln_mono hab hv,hva.trans hab⟩
theorem machineReady_total_iff (c:Nat.Partrec.Code) :
    (∀ s>0,∃ d,machineReady c s (d+1)=true) ↔ ∀ n,∃ v,v∈eval c n := by
  constructor
  · intro h n
    obtain ⟨d,hd⟩:=h (n+1) (by omega)
    obtain ⟨v,hv,_⟩:=(machineReady_iff c (n+1) (d+1)).mp hd
    exact ⟨v,by simpa using evaln_sound hv⟩
  · intro h s hs
    obtain ⟨v,hv⟩:=h (s-1)
    obtain ⟨k,hk⟩:=evaln_complete.mp hv
    let d:=max k v
    exact ⟨d,(machineReady_iff c s (d+1)).mpr
      ⟨v,evaln_mono (by dsimp [d];omega) hk,by dsimp [d];omega⟩⟩
def machineWord (c:Nat.Partrec.Code):ℕ→Bool:=distanceWord (machineReady c)
theorem machineWord_primrec (c:Nat.Partrec.Code) : Primrec (machineWord c) :=
  prim_distanceWord (prim_machineReady c)
theorem machine_word_extension_iff (c:Nat.Partrec.Code) :
    Extension (machineWord c) ↔ ∀ n,∃ v,v∈eval c n :=
  (extension_iff_monotone_readiness (machineReady_monotone c)).trans (machineReady_total_iff c)
theorem machine_threshold {c:Nat.Partrec.Code} {F:ℕ→ℕ}
    (hF:∀ s>0,F s∈eval c (s-1)) {s d:ℕ} (hs:0<s)
    (hr:machineReady c s (d+1)=true) : F s≤d+1 := by
  obtain ⟨v,hv,hvd⟩:=(machineReady_iff c s (d+1)).mp hr
  have he:=Part.mem_unique (hF s hs) (evaln_sound hv)
  rwa [←he] at hvd
theorem machine_witness_threshold {c:Nat.Partrec.Code} {F:ℕ→ℕ}
    (hF:∀ s>0,F s∈eval c (s-1)) {s:ℕ} (hs:0<s) {z:ℤ}
    (hw:Witness (machineWord c) (positiveInterval s) ∅ z) : F s≤z.natAbs := by
  obtain ⟨d,hd,hr⟩:=witness_run hs hw
  obtain ⟨t,ht,hready⟩:=run_requires_ready hs hr
  exact (machine_threshold hF hs hready).trans (by omega)
theorem diagonal_machine_realization (f:ℕ→ℕ→ℕ)
    (c:Nat.Partrec.Code) (hc:∀ n,diagonal f (n+1)∈eval c n) :
    Primrec (machineWord c)∧Extension (machineWord c)∧
    ∀ e s,e<s→∀ z:ℤ,Witness (machineWord c) (positiveInterval s) ∅ z→f e s<z.natAbs := by
  refine ⟨machineWord_primrec c,(machine_word_extension_iff c).mpr (fun n=>⟨_,hc n⟩),?_⟩
  intro e s he z hz
  have hF:∀ t>0,diagonal f t∈eval c (t-1):=by
    intro t ht
    have H:=hc (t-1)
    rwa [show t-1+1=t by omega] at H
  exact (diagonal_gt f he).trans_le (machine_witness_threshold hF (by omega) hz)
end TarziCameron

#print axioms TarziCameron.machineReady
#print axioms TarziCameron.machineReady_iff
#print axioms TarziCameron.prim_machineReady
#print axioms TarziCameron.machineReady_monotone
#print axioms TarziCameron.machineReady_total_iff
#print axioms TarziCameron.machineWord
#print axioms TarziCameron.machineWord_primrec
#print axioms TarziCameron.machine_word_extension_iff
#print axioms TarziCameron.machine_threshold
#print axioms TarziCameron.machine_witness_threshold
#print axioms TarziCameron.diagonal_machine_realization
