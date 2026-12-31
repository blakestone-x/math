import Lee.Trajectory
import Lee.Ferrers
namespace Lee
set_option linter.unnecessarySeqFocus false
open Function

theorem trace_length (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    (trace r b h).length = 3*b+3*r-1 := by
  simp only [trace,trI,trIs,trII,trIII,trIIIs,trIV,trV,trVI,trVIs,trVII,List.length_append,List.length_map,List.length_range]
  omega

theorem trace_head_tail (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    ∃ xs, trace r b h = initRamp r 0 :: xs ∧ ∀ x ∈ xs, 0 < x 0 := by
  have he : 2*r-1 = (2*r-2)+1 := by omega
  unfold trace trI
  rw [he,List.range_succ_eq_map,List.map_cons]
  simp only [List.cons_append]
  refine ⟨_,rfl,?_⟩
  intro x hx
  simp only [List.mem_append,trIs,trII,trIII,trIIIs,trIV,trV,trVI,trVIs,trVII,List.mem_map] at hx
  rcases hx with (((((((((⟨j,⟨k,hk,rfl⟩,rfl⟩ | ⟨j,hj,rfl⟩) | ⟨j,hj,rfl⟩) | ⟨j,hj,rfl⟩) | ⟨j,hj,rfl⟩) | ⟨j,hj,rfl⟩) | ⟨j,hj,rfl⟩) | ⟨j,hj,rfl⟩) | ⟨j,hj,rfl⟩) | ⟨j,hj,rfl⟩)
  all_goals simp only [Ishift,II,IIIramp,IIIshift,IV,V,VIramp,VIshift,VII,
    initRamp,shift,block,clip,D,Ramp,U,crowded,Nat.sub_zero,Nat.zero_sub,Nat.zero_add,
    show 0<2*r by omega,show 0<r by omega,if_true] <;> omega

theorem trace_first_return (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    (F r b h)^[(trace r b h).length] (initRamp r 0) = initRamp r 0 ∧
    (∀ n, 0<n → n<(trace r b h).length → (F r b h)^[n] (initRamp r 0) ≠ initRamp r 0) ∧
    (trace r b h).Nodup := by
  obtain ⟨htrace,hret⟩ := trace_segment r b h hr hb hh
  obtain ⟨xs,hxs,hpos⟩ := trace_head_tail r b h hr hb hh
  have hfirst : ∀ n, 0<n → n<(trace r b h).length → (F r b h)^[n] (initRamp r 0) ≠ initRamp r 0 := by
    intro n hn hN hzero
    have hn' : n-1 < xs.length := by rw [hxs] at hN; simp at hN; omega
    have hp := hpos xs[n-1] (List.getElem_mem hn')
    have hx := congrArg (fun l : List State => l[n]?) htrace
    have hNr : n < (List.range (trace r b h).length).length := by simpa using hN
    simp only [List.getElem?_eq_getElem hN,orbitList,List.getElem?_map,
      List.getElem?_eq_getElem hNr,List.getElem_range,Option.map_some] at hx
    have hx' := congrArg (fun l : List State => l[n]?) hxs
    dsimp only at hx'
    rw [List.getElem?_eq_getElem hN] at hx'
    cases n with
    | zero => omega
    | succ n =>
      simp only [List.getElem?_cons_succ,List.getElem?_eq_getElem (by omega : n<xs.length)] at hx'
      have he := Option.some.inj hx'
      have hiter := Option.some.inj hx
      simp only [Nat.succ_sub_one] at hp
      have hxeq := he.symm.trans (hiter.trans hzero)
      have hpos0 : 0 < (initRamp r 0) 0 := by
        simpa only [← hxeq] using hp
      simp [initRamp,clip,Ramp] at hpos0
  refine ⟨hret,hfirst,?_⟩
  rw [htrace]
  exact iterate_no_repeat _ _ _ hret hfirst

theorem trace_valid (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    ∀ n, admissible (2*r) (cap r b h) ((F r b h)^[n] (initRamp r 0)) := by
  intro n
  cases n with
  | zero => exact init_admissible r b h
  | succ n => rw [Function.iterate_succ_apply']; exact row_admissible _ _ _ (cap_mono r b h hr hb hh)

#print axioms Lee.trace_length
#print axioms Lee.trace_head_tail
#print axioms Lee.trace_first_return
#print axioms Lee.trace_valid

end Lee
