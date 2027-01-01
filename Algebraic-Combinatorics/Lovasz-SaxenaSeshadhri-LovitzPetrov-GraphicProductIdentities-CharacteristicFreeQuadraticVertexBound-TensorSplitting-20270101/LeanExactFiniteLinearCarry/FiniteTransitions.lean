import ReachableSpan

namespace GraphicCarry
open Classical
variable {ι K:Type*} [Field K]
abbrev CarryState (ι:Type*) (q:ℕ) := ι→Fin (q+1)
def carryVal {q:ℕ} (c:CarryState ι q) : ι→ℕ := fun i=>(c i).val
theorem carryVal_bound {q:ℕ} (c:CarryState ι q) : ∀ i,carryVal c i≤q := by
  intro i
  exact Nat.le_of_lt_succ (c i).isLt
def nextState {p q:ℕ} (hp:2≤p) (c:CarryState ι q) (e:ι→ℕ) (he:∀ i,e i≤q*(p-1)) : CarryState ι q :=
  fun i=>⟨nextCarry p (carryVal c) e i, Nat.lt_succ_of_le (nextCarry_bound hp (carryVal_bound c) he i)⟩
theorem nextState_val {p q:ℕ} (hp:2≤p) (c:CarryState ι q) (e:ι→ℕ) (he:∀ i,e i≤q*(p-1)) :
    carryVal (nextState hp c e he)=nextCarry p (carryVal c) e := rfl
noncomputable def oneTransition {p q:ℕ} (hp:2≤p) (e:ι→ℕ) (he:∀ i,e i≤q*(p-1))
    (a:K) (z:ι→ℕ) : (CarryState ι q→K)→ₗ[K](CarryState ι q→K) where
  toFun f c:=if carryMatches p (carryVal c) e z then a*f (nextState hp c e he) else 0
  map_add' f g:=by
    funext c
    change (if carryMatches p (carryVal c) e z then a*(f (nextState hp c e he)+g (nextState hp c e he)) else 0)=_
    simp only [Pi.add_apply]
    split_ifs <;> simp [mul_add]
  map_smul' r f:=by
    funext c
    change (if carryMatches p (carryVal c) e z then a*(r*f (nextState hp c e he)) else 0)=_
    simp only [Pi.smul_apply,RingHom.id_apply,smul_eq_mul]
    split_ifs <;> ring
noncomputable def transitionMap {p q:ℕ} (hp:2≤p) (A:List ((ι→ℕ)×K)) (hA:∀ a∈A,∀ i,a.1 i≤q*(p-1)) (z:ι→ℕ) :
    (CarryState ι q→K)→ₗ[K](CarryState ι q→K) :=
  (A.attach.map fun a=>oneTransition hp a.val.1 (hA a.val a.property) a.val.2 z).sum
theorem transitionMap_eval {p q:ℕ} (hp:2≤p) (A:List ((ι→ℕ)×K)) (hA:∀ a∈A,∀ i,a.1 i≤q*(p-1)) (z:ι→ℕ)
    (f:CarryState ι q→K) (c:CarryState ι q) :
    transitionMap hp A hA z f c=
      (A.attach.map fun a=>if carryMatches p (carryVal c) a.val.1 z then a.val.2*f (nextState hp c a.val.1 (hA a.val a.property)) else 0).sum := by
  unfold transitionMap
  induction A.attach with
  | nil=>rfl
  | cons a L ih=>
    simp only [List.map_cons,List.sum_cons,LinearMap.add_apply,Pi.add_apply,ih]
    rfl
noncomputable def terminalState (q:ℕ) : CarryState ι q→K := fun c=>if carryVal c=0 then 1 else 0
noncomputable def digitLinearRun {p q:ℕ} (hp:2≤p) (As:List (List ((ι→ℕ)×K)))
    (hA:∀ A∈As,∀ a∈A,∀ i,a.1 i≤q*(p-1)) (zs:List (ι→ℕ)) :
    CarryState ι q→K :=
  match As,zs with
  | A::As,z::zs => transitionMap hp A (hA A (by simp)) z
      (digitLinearRun hp As (fun B hB=>hA B (by simp [hB])) zs)
  | [],[]=>terminalState q
  | _,_=>0
theorem digitLinearRun_DP {p q:ℕ} (hp:2≤p) (As:List (List ((ι→ℕ)×K)))
    (hA:∀ A∈As,∀ a∈A,∀ i,a.1 i≤q*(p-1)) (zs:List (ι→ℕ)) (c:CarryState ι q) :
    digitLinearRun hp As hA zs c=weightedDP p q (carryVal c) As zs := by
  induction As generalizing zs c with
  | nil=>cases zs <;> rfl
  | cons A As ih=>
    cases zs with
    | nil=>rfl
    | cons z zs=>
      rw [digitLinearRun,transitionMap_eval,weightedDP]
      simp only [ih,nextState_val]
      let g:((ι→ℕ)×K)→K:=fun a=>if carryMatches p (carryVal c) a.1 z then a.2*weightedDP p q (nextCarry p (carryVal c) a.1) As zs else 0
      exact congrArg List.sum (List.attach_map_val (l:=A) (f:=g))
theorem carryState_card [Fintype ι] (q:ℕ) : Fintype.card (CarryState ι q)=(q+1)^Fintype.card ι := by
  simp [CarryState]
end GraphicCarry

#print axioms GraphicCarry.CarryState
#print axioms GraphicCarry.carryVal
#print axioms GraphicCarry.carryVal_bound
#print axioms GraphicCarry.nextState
#print axioms GraphicCarry.nextState_val
#print axioms GraphicCarry.oneTransition
#print axioms GraphicCarry.transitionMap
#print axioms GraphicCarry.transitionMap_eval
#print axioms GraphicCarry.terminalState
#print axioms GraphicCarry.digitLinearRun
#print axioms GraphicCarry.digitLinearRun_DP
#print axioms GraphicCarry.carryState_card
