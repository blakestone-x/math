import Std
namespace RiisDirectCrossGap
set_option maxHeartbeats 3000000

def adjacentSorted : List Int→Bool
  | []=>true
  | [_]=>true
  | a::b::R=>decide (a≤b) && adjacentSorted (b::R)

theorem adjacentSorted_sound (R:List Int) (H:adjacentSorted R=true):R.Pairwise (·≤·):=by
  induction R with
  | nil=>simp
  | cons a R ih=>
    cases R with
    | nil=>simp
    | cons b R=>
      simp only [adjacentSorted,Bool.and_eq_true] at H
      have HT:=ih H.2
      apply List.pairwise_cons.mpr
      refine ⟨?_,HT⟩
      intro c hc
      rcases List.mem_cons.mp hc with rfl|hc
      · exact of_decide_eq_true H.1
      · exact Int.le_trans (of_decide_eq_true H.1) ((List.pairwise_cons.mp HT).1 c hc)

def nextGe (a g:Int):List Int→Bool
  | []=>true
  | b::_=>decide (a+g≤b)

theorem nextGe_sound (a g:Int) (R:List Int) (HR:R.Pairwise (·≤·)) (H:nextGe a g R=true):
    ∀ b∈R,a+g≤b:=by
  intro b hb
  cases R with
  | nil=>simp at hb
  | cons c R=>
    have E:a+g≤c:=of_decide_eq_true H
    rcases List.mem_cons.mp hb with rfl|hb
    · exact E
    · exact Int.le_trans E ((List.pairwise_cons.mp HR).1 b hb)

/-- Exact linear merge checker. For equal heads with permitted equality, both
    next-head distances are checked before dropping both. No cross pair can
    vanish merely because a head equals another head. Exhausted fuel fails. -/
def crossFuel (g:Int) (skip:Bool) : Nat→List Int→List Int→Bool
  | _,[],_=>true
  | _,_,[]=>true
  | 0,_::_,_::_=>false
  | f+1,a::A,b::B=>
    if skip && decide (a=b) then (nextGe a g A && nextGe a g B) && crossFuel g skip f A B
    else if a≤b then decide (a+g≤b) && crossFuel g skip f A (b::B)
    else decide (b+g≤a) && crossFuel g skip f (a::A) B

def Separated (g:Int) (skip:Bool) (a b:Int):Prop := (skip=true ∧ a=b) ∨ a+g≤b ∨ b+g≤a

theorem crossFuel_sound (g:Int) (skip:Bool) (f:Nat) (A B:List Int)
    (HA:A.Pairwise (·≤·)) (HB:B.Pairwise (·≤·)) (H:crossFuel g skip f A B=true):
    ∀ a∈A,∀ b∈B,Separated g skip a b:=by
  induction f generalizing A B with
  | zero=>
    intro a ha b hb
    cases A with
    | nil=>simp at ha
    | cons x A=>
      cases B with
      | nil=>simp at hb
      | cons y B=>simp [crossFuel] at H
  | succ f ih=>
    cases A with
    | nil=>simp
    | cons x A=>
      cases B with
      | nil=>simp
      | cons y B=>
        have TA:=List.pairwise_cons.mp HA
        have TB:=List.pairwise_cons.mp HB
        simp only [crossFuel] at H
        split at H
        · rename_i Hskip
          simp only [Bool.and_eq_true] at Hskip
          obtain ⟨hs,he⟩:=Hskip
          have Eq:x=y:=of_decide_eq_true he
          simp only [Bool.and_eq_true] at H
          obtain ⟨⟨HnextA,HnextB⟩,Htail⟩:=H
          have J:=ih A B TA.2 TB.2 Htail
          intro a ha b hb
          rcases List.mem_cons.mp ha with rfl|ha
          · rcases List.mem_cons.mp hb with rfl|hb
            · exact Or.inl ⟨hs,Eq⟩
            · exact Or.inr (Or.inl (nextGe_sound a g B TB.2 HnextB b hb))
          · rcases List.mem_cons.mp hb with rfl|hb
            · exact Or.inr (Or.inr (by rw [←Eq];exact nextGe_sound x g A TA.2 HnextA a ha))
            · exact J a ha b hb
        · split at H
          · simp only [Bool.and_eq_true] at H
            obtain ⟨Hxy,HT⟩:=H
            have J:=ih A (y::B) TA.2 HB HT
            intro a ha b hb
            rcases List.mem_cons.mp ha with rfl|ha
            · have E:a+g≤y:=of_decide_eq_true Hxy
              rcases List.mem_cons.mp hb with rfl|hb
              · exact Or.inr (Or.inl E)
              · exact Or.inr (Or.inl (Int.le_trans E (TB.1 b hb)))
            · exact J a ha b hb
          · simp only [Bool.and_eq_true] at H
            obtain ⟨Hyx,HT⟩:=H
            have J:=ih (x::A) B HA TB.2 HT
            intro a ha b hb
            rcases List.mem_cons.mp hb with rfl|hb
            · have E:b+g≤x:=of_decide_eq_true Hyx
              rcases List.mem_cons.mp ha with rfl|ha
              · exact Or.inr (Or.inr E)
              · exact Or.inr (Or.inr (Int.le_trans E (TA.1 a ha)))
            · exact J a ha b hb

def rotateShift (D sh:Int) (A:List Int):List Int:=
  let R:=A.map fun a=>(a+sh)%D
  (R.filter fun x=>decide (x<sh))++(R.filter fun x=>decide (sh≤x))

theorem mem_rotateShift (D sh:Int) (A:List Int) (a:Int) (ha:a∈A):
    (a+sh)%D∈rotateShift D sh A:=by
  have Hm:(a+sh)%D∈A.map (fun a=>(a+sh)%D):=List.mem_map.mpr ⟨a,ha,rfl⟩
  unfold rotateShift
  apply List.mem_append.mpr
  by_cases E:(a+sh)%D<sh
  · exact Or.inl (List.mem_filter.mpr ⟨Hm,decide_eq_true E⟩)
  · exact Or.inr (List.mem_filter.mpr ⟨Hm,decide_eq_true (by omega)⟩)

def directShiftCheck (D g AF m:Int) (A B:List Int):Bool:=
  let S:=rotateShift D ((m*AF)%D) A
  (adjacentSorted S && adjacentSorted B) && crossFuel g (decide (m=0)) (S.length+B.length) S B

theorem directShiftCheck_sound (D g AF m:Int) (A B:List Int) (H:directShiftCheck D g AF m A B=true):
    ∀ a∈A,∀ b∈B,Separated g (decide (m=0)) ((a+(m*AF)%D)%D) b:=by
  unfold directShiftCheck at H
  simp only [Bool.and_eq_true] at H
  obtain ⟨⟨Ha,Hb⟩,Hcross⟩:=H
  intro a ha b hb
  exact crossFuel_sound g _ _ _ _ (adjacentSorted_sound _ Ha) (adjacentSorted_sound _ Hb) Hcross _ (mem_rotateShift _ _ _ _ ha) _ hb
end RiisDirectCrossGap
#print axioms RiisDirectCrossGap.crossFuel_sound
#print axioms RiisDirectCrossGap.directShiftCheck_sound
