import OddEarly
namespace OddSwitchGraph
open EvenSwitchGraph SwitchingWalk

def repComp {m : ℕ} (x : OV m → Bool) (u : OV m) : Bool :=
  decide (2 ≤ ∑ v : OV m, (if degreeO x v=degreeO x u then 1 else 0 : ℕ))

theorem repComp_eq {m : ℕ} (x : OV m → Bool) (u : OV m) :
    repComp x u=true ↔ RepeatedO x u := by
  classical
  unfold repComp
  rw [decide_eq_true_eq,← Finset.card_filter]
  let S := (Finset.univ : Finset (OV m)).filter (fun v => degreeO x v=degreeO x u)
  change 2 ≤ S.card ↔ RepeatedO x u
  have hu : u∈S := by simp [S]
  constructor
  · intro h
    obtain ⟨v,hv,w,hw,hne⟩ := Finset.one_lt_card.mp h
    by_cases hh : v=u
    · subst v
      exact ⟨w,Ne.symm hne,(Finset.mem_filter.mp hw).2⟩
    · exact ⟨v,hh,(Finset.mem_filter.mp hv).2⟩
  · rintro ⟨v,hv,he⟩
    have hv' : v∈S := by simp [S,he]
    exact Finset.one_lt_card.mpr ⟨u,hu,v,hv',Ne.symm hv⟩

def gaugeComp {m : ℕ} (x : OV m → Bool) : OV m → Bool :=
  fun u => toggle (x u) (repComp x u != repComp x none)

theorem gaugeComp_eq {m : ℕ} (x : OV m → Bool) : gaugeComp x=GaugeStep x := by
  classical
  funext u
  have hu : repComp x u=decide (RepeatedO x u) := Bool.eq_iff_iff.mpr (by simp [repComp_eq])
  have hn : repComp x none=decide (RepeatedO x none) := Bool.eq_iff_iff.mpr (by simp [repComp_eq])
  unfold GaugeStep gaugeComp
  rw [hu,hn]
  by_cases h : RepeatedO x none <;> simp [h,QSignsO,QUniqueSignsO]

def oddComp (m : ℕ) : ℕ→(OV m→Bool)
  | 0 => fun _ => true
  | n+1 => gaugeComp (oddComp m n)

theorem oddComp_eq (m n : ℕ) : oddComp m n=OddOrbit m n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [oddComp,OddOrbit,ih,gaugeComp_eq]

def encode {m : ℕ} (x : OV m → Bool) : Bool×List (Bool×Bool) :=
  (x none,List.ofFn (fun i : Fin m => (x (some (i,false)),x (some (i,true)))))

theorem encode_injective (m : ℕ) : Function.Injective (@encode m) := by
  intro x y he
  have hn := congrArg Prod.fst he
  have hp := congrArg Prod.snd he
  have hf := List.ofFn_injective hp
  funext u
  cases u with
  | none => exact hn
  | some u =>
    rcases u with ⟨i,b⟩
    have hh := congrFun hf i
    cases b
    · exact congrArg Prod.fst hh
    · exact congrArg Prod.snd hh

def smallT (m : ℕ) : ℕ := ([1,1,1,2,3,6,4,2,3,4,4,4,4,6,3]:List ℕ)[m-1]!
def smallP (m : ℕ) : ℕ := if m=2 then 2 else 1

def decode (m : ℕ) (s : Bool×List (Bool×Bool)) : OV m → Bool
  | none => s.1
  | some (i,b) => if b then s.2[i.val]!.2 else s.2[i.val]!.1

theorem decode_encode {m : ℕ} (x : OV m → Bool) : decode m (encode x)=x := by
  funext u
  cases u with
  | none => rfl
  | some u =>
    rcases u with ⟨i,b⟩
    cases b <;> simp [decode,encode,i.isLt]

def smallTrace : ℕ → List (Bool×List (Bool×Bool))
| 1 => [(true,[(true,true)]),
  (true,[(false,false)]),
  (true,[(false,false)])]
| 2 => [(true,[(true,true),(true,true)]),
  (true,[(false,false),(true,true)]),
  (true,[(true,true),(true,false)]),
  (true,[(false,false),(true,true)])]
| 3 => [(true,[(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true)])]
| 4 => [(true,[(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false)]),
  (true,[(true,true),(false,false),(false,false),(false,false)])]
| 5 => [(true,[(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(false,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(false,true)])]
| 6 => [(true,[(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(false,true),(false,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(false,false),(false,false)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(false,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(false,true),(false,false)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(false,true),(false,false)])]
| 7 => [(true,[(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(false,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,false),(true,false),(false,false)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,false),(true,false),(false,false)])]
| 8 => [(true,[(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true)])]
| 9 => [(true,[(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false)])]
| 10 => [(true,[(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(false,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(false,true)])]
| 11 => [(true,[(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(false,true),(false,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(false,true),(false,true)])]
| 12 => [(true,[(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(false,true),(false,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(false,true),(false,true),(true,true)])]
| 13 => [(true,[(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(false,true),(false,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(false,true),(false,true),(true,true),(true,true)])]
| 14 => [(true,[(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(false,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(false,true),(false,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,false),(true,false),(false,false),(false,false),(false,false)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,false),(true,false),(false,false),(false,false),(false,false)])]
| 15 => [(true,[(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(true,true),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)]),
  (true,[(false,false),(true,true),(true,true),(true,true),(false,false),(false,false),(false,false),(false,false),(false,false),(true,true),(true,true),(true,true),(true,true),(true,true),(true,true)])]
| _ => []

set_option maxRecDepth 100000 in
set_option maxHeartbeats 20000000 in
theorem small_trace_local (m n : ℕ) (hm : 1 ≤ m) (hM : m ≤ 15) (hn : n < smallT m+smallP m) :
    encode (gaugeComp (decode m (smallTrace m)[n]!))=(smallTrace m)[n+1]! := by
  interval_cases m <;> norm_num [smallT,smallP] at hn
  all_goals interval_cases n <;> decide

theorem small_trace_initial (m : ℕ) (hm : 1 ≤ m) (hM : m ≤ 15) :
    encode (fun _ : OV m => true)=(smallTrace m)[0]! := by
  interval_cases m <;> decide

theorem small_trace_end (m : ℕ) (hm : 1 ≤ m) (hM : m ≤ 15) :
    (smallTrace m)[smallT m+smallP m]! = (smallTrace m)[smallT m]! ∧
      ((List.range (smallT m+smallP m)).map (fun n => (smallTrace m)[n]!)).Nodup := by
  interval_cases m <;> decide

theorem odd_small_trace (m n : ℕ) (hm : 1 ≤ m) (hM : m ≤ 15) (hn : n ≤ smallT m+smallP m) :
    encode (oddComp m n)=(smallTrace m)[n]! := by
  induction n with
  | zero => exact small_trace_initial m hm hM
  | succ n ih =>
    rw [oddComp]
    have hh := ih (by omega)
    have h := congrArg (decode m) hh
    rw [decode_encode] at h
    rw [h]
    exact small_trace_local m n hm hM (by omega)

theorem odd_small_certificate (m : ℕ) (hm : 1 ≤ m) (hM : m ≤ 15) :
    encode (oddComp m (smallT m+smallP m))=encode (oddComp m (smallT m)) ∧
      ((List.range (smallT m+smallP m)).map (fun n => encode (oddComp m n))).Nodup := by
  have h := small_trace_end m hm hM
  constructor
  · rw [odd_small_trace m _ hm hM (by omega),odd_small_trace m _ hm hM (by omega)]
    exact h.1
  · have hl : ((List.range (smallT m+smallP m)).map (fun n => encode (oddComp m n)))=
      ((List.range (smallT m+smallP m)).map (fun n => (smallTrace m)[n]!)) := by
      apply List.map_congr_left
      intro n hn
      exact odd_small_trace m n hm hM (by have := List.mem_range.mp hn; omega)
    rw [hl]
    exact h.2

#print axioms repComp_eq
#print axioms gaugeComp_eq
#print axioms oddComp_eq
#print axioms encode_injective
#print axioms decode_encode
#print axioms small_trace_local
#print axioms small_trace_initial
#print axioms small_trace_end
#print axioms odd_small_trace
#print axioms odd_small_certificate

end OddSwitchGraph
