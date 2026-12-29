import Brackets
namespace PinwheelGap
variable {A : Type*} [DecidableEq A]

noncomputable def nextVisit (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (v : {n : ℤ // word n=i}) : {n : ℤ // word n=i} :=
  ⟨v.val+(nextGap word P hP hp i v.val v.property:ℤ),(next_gap_spec word P hP hp i v.val v.property).2⟩

noncomputable def visits (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (a : ℤ) (ha : word a=i) : ℕ→{n : ℤ // word n=i}
  | 0=>⟨a,ha⟩
  | j+1=>nextVisit word P hP hp i (visits word P hP hp i a ha j)

noncomputable def visit (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (a : ℤ) (ha : word a=i) (j : ℕ) : ℤ := (visits word P hP hp i a ha j).val

omit [DecidableEq A] in
theorem visit_label (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (a : ℤ) (ha : word a=i) (j : ℕ) : word (visit word P hP hp i a ha j)=i := (visits word P hP hp i a ha j).property

omit [DecidableEq A] in
theorem visit_zero (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (a : ℤ) (ha : word a=i) : visit word P hP hp i a ha 0=a := rfl

omit [DecidableEq A] in
theorem visit_succ (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (a : ℤ) (ha : word a=i) (j : ℕ) :
    visit word P hP hp i a ha (j+1)=visit word P hP hp i a ha j+(nextGap word P hP hp i (visit word P hP hp i a ha j) (visit_label word P hP hp i a ha j):ℤ) := rfl

omit [DecidableEq A] in
theorem visits_strict (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (a : ℤ) (ha : word a=i) : StrictMono (visit word P hP hp i a ha) := by
  apply strictMono_nat_of_lt_succ
  intro j
  rw [visit_succ]
  have h := (next_gap_spec word P hP hp i (visit word P hP hp i a ha j) (visit_label word P hP hp i a ha j)).1
  omega

omit [DecidableEq A] in
theorem visit_growth (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (a : ℤ) (ha : word a=i) (j : ℕ) : a+j≤visit word P hP hp i a ha j := by
  induction j with
  | zero => rw [visit_zero]; simp
  | succ j ih =>
    have hh := visits_strict word P hP hp i a ha (Nat.lt_succ_self j)
    change visit word P hP hp i a ha j < visit word P hP hp i a ha (j+1) at hh
    omega

-- No label visit after the first is omitted by repeated least positive gaps.
omit [DecidableEq A] in
theorem visits_complete (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (a : ℤ) (ha : word a=i)
    (u : ℤ) (hu : word u=i) (hau : a≤u) : ∃ j,visit word P hP hp i a ha j=u := by
  classical
  let v := visit word P hP hp i a ha
  have hex : ∃ j : ℕ,u<v j := by
    refine ⟨(u-a).toNat+1,?_⟩
    have hh := visit_growth word P hP hp i a ha ((u-a).toNat+1)
    change a+(((u-a).toNat+1:ℕ):ℤ)≤v ((u-a).toNat+1) at hh
    omega
  let l:=Nat.find hex
  have hl : u<v l := Nat.find_spec hex
  have hl0 : 0<l := by
    by_contra! hn
    have hz : l=0 := by omega
    rw [hz,show v 0=a from visit_zero _ _ _ _ _ _ _] at hl
    omega
  let j := l-1
  have hj : j<l := by dsimp [j]; omega
  have hle : v j≤u := le_of_not_gt (Nat.find_min hex hj)
  have hnext : u<v (j+1) := by
    have he : j+1=l := by dsimp [j]; omega
    rwa [he]
  refine ⟨j,?_⟩
  by_contra hne
  have hlt : v j<u := lt_of_le_of_ne hle hne
  let g := (u-v j).toNat
  have hcast : (g:ℤ)=u-v j := Int.toNat_of_nonneg (by omega)
  have hpred : nextPred word i (v j) g := ⟨by omega,by rw [hcast,show v j+(u-v j)=u from by ring]; exact hu⟩
  have hh := next_gap_min word P hP hp i (v j) (visit_label _ _ _ _ _ _ _ _) g hpred
  have hvs : v (j+1)=v j+(nextGap word P hP hp i (v j) (visit_label _ _ _ _ _ _ _ _):ℤ) := visit_succ _ _ _ _ _ _ _ _
  omega
end PinwheelGap

#print axioms PinwheelGap.nextVisit
#print axioms PinwheelGap.visits
#print axioms PinwheelGap.visit
#print axioms PinwheelGap.visit_label
#print axioms PinwheelGap.visit_zero
#print axioms PinwheelGap.visit_succ
#print axioms PinwheelGap.visits_strict
#print axioms PinwheelGap.visit_growth
#print axioms PinwheelGap.visits_complete
