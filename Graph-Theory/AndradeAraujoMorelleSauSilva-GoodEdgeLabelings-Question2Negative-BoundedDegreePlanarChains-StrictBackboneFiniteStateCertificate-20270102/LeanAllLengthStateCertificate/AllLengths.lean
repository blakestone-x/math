import StateMachine
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace GelChain

theorem row_bounds (r : Row) (hr : r∈rows) : -4≤r.delta ∧ r.delta≤2 := by
  simp only [rows,List.mem_cons,List.not_mem_nil,or_false] at hr
  rcases hr with h|h|h|h|h|h|h|h|h <;> subst r <;> decide

theorem prefix_schedule (M : Nat) (hM : 8≤M) (t : Int) (ht : t≤4) :
    schedule M t=schedule 8 t := by
  unfold schedule
  congr 1
  apply List.filter_congr
  intro r hr
  obtain ⟨_,hd⟩:=row_bounds r hr
  have h1 : t+r.delta≤(M:Int)+(if r.backbone then 1 else -1) := by
    split <;> omega
  have h2 : t+r.delta≤(8:Int)+(if r.backbone then 1 else -1) := by
    split <;> omega
  simp [allowed,h1,h2]

theorem full_schedule (M : Nat) (t : Int) (ht : 5≤t) (hT : t≤(M:Int)-3) :
    schedule M t=bulkSchedule := by
  unfold schedule bulkSchedule
  congr 1
  apply List.filter_eq_self.mpr
  intro r hr
  obtain ⟨hl,hu⟩:=row_bounds r hr
  have h1 : t+r.delta≤(M:Int)+(if r.backbone then 1 else -1) := by split <;> omega
  have h0 : 0≤t+r.delta := by omega
  simp [allowed,h1,h0]

theorem seam_schedule (M : Nat) (hM : 8≤M) (t : Int) (ht : (M:Int)-2≤t) :
    schedule M t=schedule 8 (t-(M:Int)+8) := by
  unfold schedule
  congr 1
  apply List.filter_congr
  intro r hr
  obtain ⟨hl,hu⟩:=row_bounds r hr
  have h0 : 0≤t+r.delta := by omega
  have h0' : 0≤t-(M:Int)+8+r.delta := by omega
  have hiff : (t+r.delta≤(M:Int)+(if r.backbone then 1 else -1)) ↔
      (t-(M:Int)+8+r.delta≤(8:Int)+(if r.backbone then 1 else -1)) := by omega
  simp [allowed,h0,h0',hiff]

theorem runFrom_add (M : Nat) (t : Int) (k l : Nat) (s : State) :
    runFrom M t (k+l) s=(runFrom M t k s).bind (runFrom M (t+k) l) := by
  induction k generalizing t s with
  | zero=>simp [runFrom]
  | succ k ih=>
      rw [show k+1+l=(k+l)+1 by omega]
      simp only [runFrom,Option.bind_assoc]
      congr 1
      funext s'
      rw [ih]
      congr 2
      push_cast
      ring

theorem prefix_run (M : Nat) (hM : 8≤M) (t : Int) (k : Nat) (s : State)
    (ht : t+k≤5) : runFrom M t k s=runFrom 8 t k s := by
  induction k generalizing t s with
  | zero=>rfl
  | succ k ih=>
      simp only [runFrom]
      rw [prefix_schedule M hM t (by omega)]
      congr 1
      funext s'
      exact ih (t+1) s' (by omega)

theorem bulk_run (M : Nat) (t : Int) (k : Nat)
    (ht : 5≤t) (hl : t+k≤(M:Int)-2) :
    runFrom M t k fixed=some fixed := by
  induction k generalizing t with
  | zero=>rfl
  | succ k ih=>
      simp only [runFrom]
      rw [full_schedule M t ht (by omega),bulk_certificate]
      exact ih (t+1) (by omega) (by omega)

theorem seam_run (M : Nat) (hM : 8≤M) (t : Int) (k : Nat) (s : State)
    (ht : (M:Int)-2≤t) :
    runFrom M t k s=runFrom 8 (t-(M:Int)+8) k s := by
  induction k generalizing t s with
  | zero=>rfl
  | succ k ih=>
      simp only [runFrom]
      rw [seam_schedule M hM t ht]
      congr 1
      funext s'
      rw [ih (t+1) _ (by omega)]
      have he : t+1-(M:Int)+8=t-(M:Int)+8+1 := by ring
      rw [he]

theorem complete_good (M : Nat) (hM : 0<M) : (complete M).isSome=true := by
  by_cases h : M≤8
  · have hm : M-1<8 := by omega
    have he : M-1+1=M := by omega
    simpa [he] using short_certificate ⟨M-1,hm⟩
  · have hm : 8≤M := by omega
    have hlen : M+6=7+(M-7)+6 := by omega
    unfold complete
    rw [hlen,runFrom_add,runFrom_add]
    have hp : runFrom M (-2) 7 initial=some fixed :=
      (prefix_run M hm (-2) 7 initial (by norm_num)).trans prefix_certificate
    rw [hp]
    simp only [Option.bind_some]
    norm_num
    rw [bulk_run M 5 (M-7) (by norm_num) (by omega)]
    simp only [Option.bind_some]
    have ht : (-2:Int)+(7+(↑(M-7):Int))=(M:Int)-2 := by omega
    rw [ht,seam_run M hm ((M:Int)-2) 6 fixed (by omega)]
    have he : (M:Int)-2-(M:Int)+8=6 := by ring
    simpa [he] using seam_certificate

end GelChain

#print axioms GelChain.row_bounds
#print axioms GelChain.prefix_schedule
#print axioms GelChain.full_schedule
#print axioms GelChain.seam_schedule
#print axioms GelChain.runFrom_add
#print axioms GelChain.prefix_run
#print axioms GelChain.bulk_run
#print axioms GelChain.seam_run
#print axioms GelChain.complete_good
