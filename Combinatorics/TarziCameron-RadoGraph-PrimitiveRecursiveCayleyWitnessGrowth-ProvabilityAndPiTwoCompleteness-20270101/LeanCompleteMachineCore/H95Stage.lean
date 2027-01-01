import H95Core
namespace TarziCameron
def ReadyTotal (ready:ℕ→ℕ→Bool):Prop := ∀ s>0,∀ N:ℕ,∃ d≥N,ready s (d+1)=true
theorem stage_wait {ready:ℕ→ℕ→Bool} (ht:ReadyTotal ready) (s:ℕ) :
    ∃ d,state ready d=.wait (s+1) := by
  induction s with
  | zero => exact ⟨0,rfl⟩
  | succ s ih =>
    obtain ⟨d,hd⟩:=ih
    obtain ⟨t,htd,hr⟩:=ht (s+1) (by omega) d
    have hr':ready (s+1) (d+(t-d)+1)=true:=by rwa [Nat.add_sub_of_le htd]
    obtain ⟨e,_,_,he⟩:=wait_reaches_emit hd (t-d) hr'
    exact ⟨e+blockLen (s+1),emit_finishes he⟩
theorem stage_emit {ready:ℕ→ℕ→Bool} (ht:ReadyTotal ready) {s:ℕ} (hs:0<s) :
    ∃ d,state ready d=.emit s 0 := by
  obtain ⟨d,hd⟩:=stage_wait ht (s-1)
  have he:s-1+1=s:=by omega
  rw [he] at hd
  obtain ⟨t,htd,hr⟩:=ht s hs d
  have hr':ready s (d+(t-d)+1)=true:=by rwa [Nat.add_sub_of_le htd]
  obtain ⟨e,_,_,he⟩:=wait_reaches_emit hd (t-d) hr'
  exact ⟨e,he⟩
def Run (ready:ℕ→ℕ→Bool) (s d:ℕ):Prop := ∀ j<s,out ready (d+j)=true
theorem out_true_emit {ready:ℕ→ℕ→Bool} {d:ℕ} (h:out ready d=true) :
    ∃ s k,state ready d=.emit s k∧blockBit s k=true := by
  unfold out at h
  cases he:state ready d with
  | wait s => simp [he] at h
  | emit s k => exact ⟨s,k,rfl,by simpa [he] using h⟩
theorem consecutive_true {ready:ℕ→ℕ→Bool} {d s k:ℕ}
    (h:state ready d=.emit s k) (hn:out ready (d+1)=true) :
    state ready (d+1)=.emit s (k+1) := by
  rw [state_succ,h,step]
  split
  · rfl
  · rename_i hbad
    exfalso
    unfold out at hn
    rw [state_succ,h,step,if_neg hbad] at hn
    contradiction
theorem run_same_stage {ready:ℕ→ℕ→Bool} {s d:ℕ} (hr:Run ready s d) (hs:0<s) :
    ∃ r k,∀ j<s,state ready (d+j)=.emit r (k+j)∧blockBit r (k+j)=true := by
  obtain ⟨r,k,h,b⟩:=out_true_emit (show out ready d=true by simpa using hr 0 hs)
  refine ⟨r,k,?_⟩
  intro j hj
  have H:state ready (d+j)=.emit r (k+j) := by
    induction j with
    | zero => simpa using h
    | succ j ih =>
      rw [show d+(j+1)=d+j+1 by omega,show k+(j+1)=k+j+1 by omega]
      exact consecutive_true (ih (by omega)) (by simpa [Nat.add_assoc] using hr (j+1) hj)
  refine ⟨H,?_⟩
  have ht:=hr j hj
  unfold out at ht
  simpa [H] using ht
theorem run_len_le_stage {ready:ℕ→ℕ→Bool} {s d r k:ℕ}
    (h:∀ j<s,state ready (d+j)=.emit r (k+j)∧blockBit r (k+j)=true) :
    s≤r := by
  by_contra! hn
  let j:=r-k%(r+1)
  have hk:k%(r+1)≤r:=by have:=Nat.mod_lt k (by omega : 0<r+1);omega
  have hj:j<s:=by dsimp [j];omega
  have Hmod:(k+j)%(r+1)=r:=by
    rw [Nat.add_mod]
    have hj':j<r+1:=by dsimp [j];omega
    rw [Nat.mod_eq_of_lt hj']
    have he:k%(r+1)+j=r:=by dsimp [j];omega
    rw [he,Nat.mod_eq_of_lt (by omega)]
  have hb: blockBit r (k+j)=false:=blockBit_delimiter _ _ Hmod
  exact Bool.false_ne_true (hb.symm.trans (h j hj).2)
theorem run_exposes_stage {ready:ℕ→ℕ→Bool} {s d:ℕ} (hr:Run ready s d) (hs:0<s) :
    ∃ r≥s,∃ k,state ready d=.emit r k := by
  obtain ⟨r,k,h⟩:=run_same_stage hr hs
  exact ⟨r,run_len_le_stage h,k,by simpa using (h 0 hs).1⟩
def Passed (s:ℕ) : State→Prop
  | .wait r=>s<r
  | .emit r _=>s≤r
theorem passed_requires_ready {ready:ℕ→ℕ→Bool} {s:ℕ} (hs:0<s) (d:ℕ)
    (hp:Passed s (state ready d)) : ∃ t<d,ready s (t+1)=true := by
  induction d with
  | zero => simp [state,Passed] at hp; omega
  | succ d ih =>
    rw [state_succ] at hp
    cases he:state ready d with
    | wait r =>
      by_cases h:ready r (d+1)=true
      · rw [he,step,if_pos h,Passed] at hp
        by_cases hr:s=r
        · subst r; exact ⟨d,by omega,h⟩
        · obtain ⟨t,ht,htr⟩:=ih (by rw [he,Passed];omega)
          exact ⟨t,by omega,htr⟩
      · rw [he,step,if_neg h,Passed] at hp
        obtain ⟨t,ht,htr⟩:=ih (by rwa [he,Passed])
        exact ⟨t,by omega,htr⟩
    | emit r k =>
      have hr:s≤r:=by
        rw [he,step] at hp
        split at hp <;> simp only [Passed] at hp <;> omega
      obtain ⟨t,ht,htr⟩:=ih (by rwa [he,Passed])
      exact ⟨t,by omega,htr⟩
theorem run_requires_ready {ready:ℕ→ℕ→Bool} {s d:ℕ} (hs:0<s) (hr:Run ready s d) :
    ∃ t<d,ready s (t+1)=true := by
  obtain ⟨r,hr,k,h⟩:=run_exposes_stage hr hs
  exact passed_requires_ready hs d (by rwa [h,Passed])
theorem no_run_without_ready {ready:ℕ→ℕ→Bool} {s:ℕ} (hs:0<s)
    (hn:∀ t,ready s (t+1)=false) : ∀ d,¬Run ready s d := by
  intro d hr
  obtain ⟨t,_,h⟩:=run_requires_ready hs hr
  rw [hn] at h
  contradiction
theorem run_threshold {ready:ℕ→ℕ→Bool} (F:ℕ→ℕ)
    (hready:∀ s d,ready s (d+1)=true→F s≤d+1)
    {s d:ℕ} (hs:0<s) (hr:Run ready s d) : F s≤d+1 := by
  obtain ⟨t,ht,h⟩:=run_requires_ready hs hr
  exact (hready s t h).trans (by omega)
theorem universal_patterns {ready:ℕ→ℕ→Bool} (ht:ReadyTotal ready)
    {s:ℕ} (hs:0<s) (b:ℕ→Bool) : ∃ d,∀ i<s,out ready (d+i)=b i := by
  obtain ⟨d,hd⟩:=stage_emit ht hs
  obtain ⟨k,hk,hb⟩:=block_contains_pattern s b
  refine ⟨d+k,?_⟩
  intro i hi
  have H:=emit_advance hd (k+i) (by omega)
  rw [show d+k+i=d+(k+i) by omega,out,H]
  simpa using hb i hi
end TarziCameron

#print axioms TarziCameron.ReadyTotal
#print axioms TarziCameron.stage_wait
#print axioms TarziCameron.stage_emit
#print axioms TarziCameron.Run
#print axioms TarziCameron.out_true_emit
#print axioms TarziCameron.consecutive_true
#print axioms TarziCameron.run_same_stage
#print axioms TarziCameron.run_len_le_stage
#print axioms TarziCameron.run_exposes_stage
#print axioms TarziCameron.Passed
#print axioms TarziCameron.passed_requires_ready
#print axioms TarziCameron.run_requires_ready
#print axioms TarziCameron.no_run_without_ready
#print axioms TarziCameron.run_threshold
#print axioms TarziCameron.universal_patterns
