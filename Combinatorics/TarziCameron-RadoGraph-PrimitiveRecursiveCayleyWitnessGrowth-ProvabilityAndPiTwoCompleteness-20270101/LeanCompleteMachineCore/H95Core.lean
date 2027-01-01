import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Int.Basic
import Mathlib.Tactic
namespace TarziCameron
def blockLen (s:ℕ):ℕ := (s+1)*2^s
def blockBit (s k:ℕ):Bool :=
  if k%(s+1)=s then false else (k/(s+1)).testBit (k%(s+1))
theorem blockLen_pos (s:ℕ):0<blockLen s:=Nat.mul_pos (by omega) (Nat.two_pow_pos _)
theorem blockBit_delimiter (s k:ℕ) (h:k%(s+1)=s) : blockBit s k=false := by simp [blockBit,h]
theorem blockBit_last (s:ℕ) : blockBit s (blockLen s-1)=false := by
  apply blockBit_delimiter
  have hp:0<2^s:=Nat.two_pow_pos _
  have he:blockLen s-1=(s+1)*(2^s-1)+s:=by
    unfold blockLen
    rw [Nat.mul_sub_left_distrib,Nat.mul_one]
    have hp':s+1≤(s+1)*2^s:=by nth_rw 1 [←Nat.mul_one (s+1)];exact Nat.mul_le_mul_left _ (by omega)
    omega
  rw [he,Nat.mul_add_mod_self_left,Nat.mod_eq_of_lt (by omega)]
theorem exists_word_code (s:ℕ) (b:ℕ→Bool) :
    ∃ r<2^s,∀ i<s,r.testBit i=b i := by
  induction s generalizing b with
  | zero => exact ⟨0,by decide,fun i hi=>by omega⟩
  | succ s ih =>
    obtain ⟨r,hr,hb⟩:=ih (fun i=>b (i+1))
    refine ⟨Nat.bit (b 0) r,Nat.bit_lt_two_pow_succ_iff.mpr hr,?_⟩
    intro i hi
    cases i with
    | zero => simp
    | succ i => rw [Nat.testBit_bit_succ]; exact hb i (by omega)
theorem block_contains_pattern (s:ℕ) (b:ℕ→Bool) :
    ∃ k,k+s≤blockLen s∧∀ i<s,blockBit s (k+i)=b i := by
  obtain ⟨r,hr,hb⟩:=exists_word_code s b
  refine ⟨r*(s+1),?_,?_⟩
  · unfold blockLen
    have H:=Nat.mul_le_mul_right (s+1) (Nat.succ_le_of_lt hr)
    rw [Nat.succ_mul,mul_comm (2^s)] at H
    omega
  · intro i hi
    have Hmod:(r*(s+1)+i)%(s+1)=i:=by rw [Nat.mul_add_mod_self_right,Nat.mod_eq_of_lt (by omega)]
    have Hdiv:(r*(s+1)+i)/(s+1)=r:=by
      rw [mul_comm r (s+1),Nat.mul_add_div (by omega : 0<s+1),Nat.div_eq_of_lt (by omega),Nat.add_zero]
    simp [blockBit,Hmod,Hdiv,ne_of_lt hi,hb i hi]
inductive State where
  | wait (stage:ℕ)
  | emit (stage offset:ℕ)
  deriving DecidableEq
def State.stage : State→ℕ
  | .wait s=>s
  | .emit s _=>s
def step (ready:ℕ→ℕ→Bool) (d:ℕ):State→State
  | .wait s=>if ready s (d+1) then .emit s 0 else .wait s
  | .emit s k=>if k+1<blockLen s then .emit s (k+1) else .wait (s+1)
def state (ready:ℕ→ℕ→Bool):ℕ→State
  | 0=>.wait 1
  | d+1=>step ready d (state ready d)
def out (ready:ℕ→ℕ→Bool) (d:ℕ):Bool :=
  match state ready d with
  | .wait _=>false
  | .emit s k=>blockBit s k
def distanceWord (ready:ℕ→ℕ→Bool) : ℕ→Bool
  | 0=>false
  | d+1=>out ready d
theorem state_succ (ready:ℕ→ℕ→Bool) (d:ℕ):state ready (d+1)=step ready d (state ready d):=rfl
theorem state_valid (ready:ℕ→ℕ→Bool) (d:ℕ) :
    match state ready d with
    | .wait s=>0<s
    | .emit s k=>0<s∧k<blockLen s := by
  induction d with
  | zero => simp [state]
  | succ d ih =>
    rw [state_succ]
    cases he:state ready d with
    | wait s =>
      rw [he] at ih
      simp only [step]
      by_cases h:ready s (d+1)=true
      · simp [h,ih,blockLen_pos]
      · simp [h,ih]
    | emit s k =>
      rw [he] at ih
      simp only [step]
      by_cases h:k+1<blockLen s
      · simp [ih,h]
      · simp [h]
theorem emit_valid {ready:ℕ→ℕ→Bool} {d s k:ℕ} (h:state ready d=.emit s k) :
    0<s∧k<blockLen s := by
  have H:=state_valid ready d
  rwa [h] at H
theorem emit_advance {ready:ℕ→ℕ→Bool} {d s k:ℕ} (h:state ready d=.emit s k) :
    ∀ j,k+j<blockLen s→state ready (d+j)=.emit s (k+j) := by
  intro j
  induction j with
  | zero => simpa using fun _=>h
  | succ j ih =>
    intro hj
    rw [show d+(j+1)=d+j+1 by omega,state_succ,ih (by omega),step]
    simpa [show k+j+1<blockLen s by omega,Nat.add_assoc]
theorem emit_finishes {ready:ℕ→ℕ→Bool} {d s:ℕ} (h:state ready d=.emit s 0) :
    state ready (d+blockLen s)=.wait (s+1) := by
  have hp:=blockLen_pos s
  have H:=emit_advance h (blockLen s-1) (by omega)
  rw [show d+blockLen s=d+(blockLen s-1)+1 by omega,state_succ,H,step]
  simp only [Nat.zero_add]
  split
  · omega
  · rfl
theorem wait_reaches_emit {ready:ℕ→ℕ→Bool} {d s:ℕ}
    (hw:state ready d=.wait s) (j:ℕ) (hr:ready s (d+j+1)=true) :
    ∃ e,d<e∧e≤d+j+1∧state ready e=.emit s 0 := by
  induction j generalizing d with
  | zero =>
    refine ⟨d+1,by omega,by omega,?_⟩
    rw [state_succ,hw,step]
    simpa using hr
  | succ j ih =>
    by_cases h:ready s (d+1)=true
    · refine ⟨d+1,by omega,by omega,?_⟩
      rw [state_succ,hw,step,h]
      rfl
    · have hn:state ready (d+1)=.wait s:=by rw [state_succ,hw,step];simp [h]
      have hr':ready s (d+1+j+1)=true:=by convert hr using 2; omega
      obtain ⟨e,he,het,hs⟩:=ih hn hr'
      exact ⟨e,by omega,by omega,hs⟩
end TarziCameron

#print axioms TarziCameron.blockLen
#print axioms TarziCameron.blockBit
#print axioms TarziCameron.blockLen_pos
#print axioms TarziCameron.blockBit_delimiter
#print axioms TarziCameron.blockBit_last
#print axioms TarziCameron.exists_word_code
#print axioms TarziCameron.block_contains_pattern
#print axioms TarziCameron.State
#print axioms TarziCameron.State.stage
#print axioms TarziCameron.step
#print axioms TarziCameron.state
#print axioms TarziCameron.out
#print axioms TarziCameron.distanceWord
#print axioms TarziCameron.state_succ
#print axioms TarziCameron.state_valid
#print axioms TarziCameron.emit_valid
#print axioms TarziCameron.emit_advance
#print axioms TarziCameron.emit_finishes
#print axioms TarziCameron.wait_reaches_emit
