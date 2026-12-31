import Kotzig.Intervals
namespace Kotzig

def tabA (m q : ℕ) : ℕ :=
  if q%2=0 then (if m%5=0 ∨ m%5=4 then 1 else 0)
  else (if m%5=0 ∨ m%5=1 then 1 else 0)

def tabB (m q : ℕ) : ℕ :=
  if m=1 ∧ 0<q ∧ q%2=0 then 2 else
  if q%2=0 then (if m%5=0 ∨ m%5=1 then 1 else if m%5=4 then 2 else 0)
  else (if m%5=1 ∨ m%5=2 then 1 else if m%5=0 then 2 else 0)

theorem tabA_le (m q : ℕ) : tabA m q≤1 := by
  unfold tabA; split <;> split <;> omega

theorem table_one (q:ℕ) : tabA 1 q=q%2 ∧ tabB 1 q=(if q=0 ∨ q%2=1 then 1 else 2) := by
  have h : q%2<2 := Nat.mod_lt _ (by decide)
  by_cases hq : q=0
  · subst q; decide
  · by_cases hp:q%2=0
    · simp [tabA,tabB,hq,hp,show 0<q by omega]
    · have hp' : q%2=1 := by omega
      simp [tabA,tabB,hq,hp']

theorem table_two (q:ℕ) : tabA 2 q=0 ∧ tabB 2 q=flip (flip (tabA 1 q)) := by
  by_cases hp:q%2=0 <;> simp [tabA,tabB,hp,flip,mex]

theorem table_step (m q:ℕ) (hm:3≤m) :
    tabA m q=flip (tabB (m-2) q) ∧
    tabB m q=mex (some (flip (tabA (m-1) q))) (some (tabB (m-2) q)) := by
  by_cases h3 : m=3
  · subst m
    by_cases hq : q=0
    · subst q; decide
    · by_cases hp:q%2=0 <;> simp [tabA,tabB,hp,show 0<q by omega,flip,mex]
  · have hm4:4≤m := by omega
    have hne : m≠1 := by omega
    have hne2 : m-2≠1 := by omega
    have h1 : (m-1)%5=(m%5+4)%5 := by omega
    have h2 : (m-2)%5=(m%5+3)%5 := by omega
    have hr : m%5=0 ∨ m%5=1 ∨ m%5=2 ∨ m%5=3 ∨ m%5=4 := by omega
    rcases hr with hr|hr|hr|hr|hr <;>
      by_cases hp:q%2=0 <;> simp [tabA,tabB,hne,hne2,h1,h2,hr,hp,flip,mex]

theorem interval_table (n b m q : ℕ) (h : valid n b m q) :
    A n b m q=tabA m q ∧ B n b m q=tabB m q := by
  obtain ⟨hm,hn,hb⟩ := h
  have hh : valid n b m q := ⟨hm,hn,hb⟩
  by_cases h1:m=1
  · subst m
    rw [A_one n b q hh, B_one n b q hh]
    exact ⟨(table_one q).1.symm,(table_one q).2.symm⟩
  · by_cases h2:m=2
    · subst m
      rw [A_two n b q hh, B_two n b q hh, A_one n b q ⟨by omega,by omega,hb⟩,
          ← (table_one q).1]
      exact ⟨(table_two q).1.symm,(table_two q).2.symm⟩
    · have hm3 : 3≤m := by omega
      have u := interval_table n b (m-1) q ⟨by omega,by omega,hb⟩
      have v := interval_table n b (m-2) q ⟨by omega,by omega,hb⟩
      rw [A_step n b m q hh hm3, B_step n b m q hh hm3,u.1,v.2]
      exact ⟨(table_step m q hm3).1.symm,(table_step m q hm3).2.symm⟩
termination_by m
decreasing_by all_goals omega

end Kotzig

#print axioms Kotzig.tabA_le
#print axioms Kotzig.table_one
#print axioms Kotzig.table_two
#print axioms Kotzig.table_step
#print axioms Kotzig.interval_table
