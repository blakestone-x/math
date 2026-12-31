import Counting.AscentBlock
namespace A202062.Counting

def bit (h : Bool) : ℤ := if h then 1 else 0

def stateA (w : Word) : ℤ := ((legalBelow w).length:ℤ)-1
def stateS (w : Word) : ℤ := (slack w:ℤ)-1
def mode (w : Word) : Bool := decide (w.headD 0=peak w)

def Local (A S A' S' j D : ℤ) (h h' : Bool) : Prop :=
  0≤A ∧ 0≤S ∧ bit h≤j ∧ j≤S+1 ∧ 0≤D ∧ D≤A+j ∧
  (h'=true → D=0) ∧ A'=A+j-D ∧ S'=S+1-j

def ShiftValid (z1 z2 : ℤ) (h : Bool) : Prop := bit h≤z1 ∧ 1-bit h≤z2

def ShiftStep (z1 z2 z1' z2' g D : ℤ) (h h' : Bool) : Prop :=
  ShiftValid z1 z2 h ∧ ShiftValid z1' z2' h' ∧ 0≤g ∧ 0≤D ∧
  (h'=true → D=0) ∧ z1'=z1+g+bit h'-D ∧ z2'=z2+1-g-bit h'

/-- Exact bijective mode shift. The step inventory depends only on the new
mode h', nonnegative g=j−h and D, not the previous mode. -/
theorem mode_shift_iff (A S A' S' j D : ℤ) (h h' : Bool) :
    Local A S A' S' j D h h' ↔
      ShiftStep (A+bit h) (S+1-bit h) (A'+bit h') (S'+1-bit h') (j-bit h) D h h' := by
  unfold Local ShiftStep ShiftValid
  constructor
  · rintro ⟨hA,hS,hj1,hj2,hD,hD2,hh,he1,he2⟩
    exact ⟨⟨by omega,by omega⟩,⟨by omega,by omega⟩,by omega,hD,hh,by omega,by omega⟩
  · rintro ⟨⟨hA,hS⟩,⟨hA',hS'⟩,hg,hD,hh,he1,he2⟩
    exact ⟨by omega,by omega,by omega,by omega,hD,by omega,hh,by omega,by omega⟩

theorem mode_true (w : Word) : mode w=true ↔ highMode w := by simp [mode,highMode]
theorem bit_nonnegative (h : Bool) : 0≤bit h := by cases h <;> decide

theorem slack_positive {w : Word} (h : Valid w) : 1≤slack w := by
  have := peak_le_rises h.1
  unfold slack; omega

theorem stateA_nonnegative {w : Word} (h : 1≤(legalBelow w).length) : 0≤stateA w := by
  unfold stateA; omega

theorem stateS_nonnegative {w : Word} (h : Valid w) : 0≤stateS w := by
  have := slack_positive h
  unfold stateS; omega

theorem descent_positive (a : ℕ) (w ds : Word) (hd : DescentBlock (a::w) ds)
    (hv : Valid (a::w)) (hp : Primitive (a::w)) (hh : a=peak (a::w)) (hn : ds≠[]) :
    1≤(legalBelow (ds++a::w)).length := by
  cases ds with
  | nil => contradiction
  | cons b ds =>
    have hs := (descentBlock_iff_sublist a w (b::ds) hv hp hh).mp hd
    have hb : b∈legalBelow (a::w) := hs.subset (by simp)
    rw [legal_desc_filter (a::w) b ds hd.1]
    have hin : b∈(legalBelow (a::w)).filter (fun c => decide (c≤b)) := List.mem_filter.mpr ⟨hb,by simp⟩
    have hne : (legalBelow (a::w)).filter (fun c => decide (c≤b))≠[] := by intro he; rw [he] at hin; simp at hin
    cases hL : (legalBelow (a::w)).filter (fun c => decide (c≤b)) with
    | nil => contradiction
    | cons x xs => simp

theorem literal_block_local {w v : Word} (hw : Valid w) (hp : Primitive w)
    (hA : 1≤(legalBelow w).length) (step : BlockStep w v) :
    ∃ j D : ℤ, Local (stateA w) (stateS w) (stateA v) (stateS v) j D
      (mode w) (mode v) := by
  rcases step with ⟨x,ds,rfl,hn,hx,hv',hp',hd⟩
  cases w with
  | nil => contradiction
  | cons a w =>
    let W := a::w
    have hx' : a<x := hx
    rcases (ascent_append_iff a w x hw hp).mp ⟨hv',hp',hx'⟩ with ⟨j,rfl,hj,hj0⟩
    let u := (peak W+j)::W
    have hst := ascent_state a w j hw hj hj0
    change peak u=peak W+j ∧ rises u=rises W+1 ∧
      (legalBelow u).length=(legalBelow W).length+j ∧ slack u=slack W+1-j ∧ highMode u at hst
    have hU : (legalBelow u).length=(legalBelow W).length+j := hst.2.2.1
    have hUs : slack u=slack W+1-j := hst.2.2.2.1
    change j≤slack W at hj
    change 1≤(legalBelow W).length at hA
    have hUsZ : (slack u:ℤ)=(slack W:ℤ)+1-(j:ℤ) := by omega
    have hUZ : ((legalBelow u).length:ℤ)=((legalBelow W).length:ℤ)+(j:ℤ) := by omega
    have hbit : bit (mode W) ≤ (j:ℤ) := by
      by_cases hM : highMode W
      · have he : mode W=true := (mode_true W).mpr hM
        rw [he]; change (1:ℤ)≤j
        have hJ := hj0 hM; omega
      · have he : mode W=false := by rw [mode]; exact decide_eq_false (show W.headD 0≠peak W from hM)
        rw [he]; change (0:ℤ)≤j; omega
    have hjs : (j:ℤ)≤stateS W+1 := by unfold stateS; omega
    have hposA : 0≤stateA W := stateA_nonnegative hA
    have hposS : 0≤stateS W := stateS_nonnegative hw
    change ∃ j D : ℤ, Local (stateA W) (stateS W) (stateA (ds++u)) (stateS (ds++u)) j D (mode W) (mode (ds++u))
    by_cases hzero : ds=[]
    · subst ds
      have hM : mode u=true := (mode_true u).mpr hst.2.2.2.2
      refine ⟨j,0,hposA,hposS,hbit,hjs,by omega,by omega,fun _ => rfl,?_ ,?_⟩
      · change stateA u=stateA W+j-0; unfold stateA; omega
      · change stateS u=stateS W+1-j; unfold stateS; omega
    · have hds := descent_state (peak W+j) W ds hd hzero
      have hs : slack (ds++u)=slack u := hds.2.2.1
      have hsZ : (slack (ds++u):ℤ)=(slack u:ℤ) := by rw [hs]
      have hl : (legalBelow (ds++u)).length≤(legalBelow u).length := by
        cases ds with
        | nil => contradiction
        | cons b tail =>
          rw [legal_desc_filter u b tail hd.1]
          exact List.length_filter_le _ _
      have hlpos : 1≤(legalBelow (ds++u)).length :=
        descent_positive (peak W+j) W ds hd hv' hp' hst.2.2.2.2 hzero
      let D : ℤ := ((legalBelow u).length:ℤ)-(legalBelow (ds++u)).length
      have hmode : mode (ds++u)=false := by rw [mode]; exact decide_eq_false (show (ds++u).headD 0≠peak (ds++u) from hds.2.2.2)
      change ∃ j D : ℤ, Local (stateA W) (stateS W) (stateA (ds++u)) (stateS (ds++u)) j D
        (mode W) (mode (ds++u))
      refine ⟨j,D,hposA,hposS,hbit,hjs,by dsimp [D]; omega,?_ ,?_ ,?_ ,?_⟩
      · unfold stateA; dsimp [D]; omega
      · rw [hmode]; simp
      · unfold stateA; dsimp [D]; omega
      · unfold stateS; omega

theorem literal_block_shifted {w v : Word} (hw : Valid w) (hp : Primitive w)
    (hA : 1≤(legalBelow w).length) (step : BlockStep w v) :
    ∃ g D : ℤ,
      ShiftStep (stateA w+bit (mode w)) (stateS w+1-bit (mode w))
        (stateA v+bit (mode v)) (stateS v+1-bit (mode v)) g D (mode w) (mode v) := by
  rcases literal_block_local hw hp hA step with ⟨j,D,h⟩
  exact ⟨j-bit (mode w),D,(mode_shift_iff _ _ _ _ _ _ _ _).mp h⟩

theorem literal_block_realize {w : Word} (hn : w≠[]) (hw : Valid w) (hp : Primitive w)
    (hA : 1≤(legalBelow w).length) {A' S' j D : ℤ} {h' : Bool}
    (h : Local (stateA w) (stateS w) A' S' j D (mode w) h') :
    ∃ v : Word, BlockStep w v ∧ stateA v=A' ∧ stateS v=S' ∧ mode v=h' := by
  cases w with
  | nil => contradiction
  | cons a w =>
    let W := a::w
    rcases h with ⟨hA0,hS0,hj,hj2,hD,hD2,hh,heA,heS⟩
    have hj0 : 0≤j := (bit_nonnegative _).trans hj
    let jn : ℕ := j.toNat
    let dn : ℕ := D.toNat
    have hjZ : (jn:ℤ)=j := Int.toNat_of_nonneg hj0
    have hdZ : (dn:ℤ)=D := Int.toNat_of_nonneg hD
    change j≤stateS W+1 at hj2
    have hjn : jn≤slack W := by unfold stateS at hj2; omega
    have hjn0 : a=peak W → 0<jn := by
      intro he
      have hm : mode W=true := (mode_true W).mpr he
      change bit (mode W)≤j at hj
      rw [hm] at hj
      change (1:ℤ)≤j at hj
      omega
    let x := peak W+jn
    let u := x::W
    have hasc := (ascent_append_iff a w x hw hp).mpr ⟨jn,rfl,hjn,hjn0⟩
    have hst := ascent_state a w jn hw hjn hjn0
    change peak u=x ∧ rises u=rises W+1 ∧
      (legalBelow u).length=(legalBelow W).length+jn ∧ slack u=slack W+1-jn ∧ highMode u at hst
    have hU := hst.2.2.1
    have hUs := hst.2.2.2.1
    have hUZ : ((legalBelow u).length:ℤ)=((legalBelow W).length:ℤ)+j := by omega
    have hUsZ : (slack u:ℤ)=(slack W:ℤ)+1-j := by omega
    change A'=stateA W+j-D at heA
    change S'=stateS W+1-j at heS
    have hstateS : stateS u=S' := by unfold stateS at *; omega
    cases h' with
    | true =>
      have hD0 := hh rfl
      have hm : mode u=true := (mode_true u).mpr hst.2.2.2.2
      have hstateA : stateA u=A' := by unfold stateA at *; omega
      exact ⟨u,⟨x,[],rfl,hn,hasc.2.2,hasc.1,hasc.2.1,True.intro,hasc.1,hasc.2.1⟩,hstateA,hstateS,hm⟩
    | false =>
      change D≤stateA W+j at hD2
      have hdn : dn<(legalBelow u).length := by unfold stateA at hD2; omega
      let i : Fin (legalBelow u).length := ⟨(legalBelow u).length-dn-1,by omega⟩
      let b := anchor u i
      have hsub : List.Sublist [b] (legalBelow u) :=
        anchor_tail_sublist u i (List.nil_sublist _)
      have hb : DescentBlock u [b] := (descentBlock_iff_sublist x W [b] hasc.1 hasc.2.1 hst.2.2.2.2).mpr hsub
      let v := [b]++u
      have hRank : (legalBelow v).length=i.val+1 := by
        change (legalBelow ([b]++u)).length=i.val+1
        rw [legal_desc_filter u b [] hb.1]
        exact rank_filter _ (legal_sorted _) i.val i.isLt
      have hstateA : stateA v=A' := by
        have hi : i.val=(legalBelow u).length-dn-1 := rfl
        unfold stateA at *
        omega
      have hds := descent_state x W [b] hb (by simp)
      have hstateS' : stateS v=S' := by unfold stateS at *; rw [hds.2.2.1]; exact hstateS
      have hm : mode v=false := by rw [mode]; exact decide_eq_false (show v.headD 0≠peak v from hds.2.2.2)
      exact ⟨v,⟨x,[b],rfl,hn,hasc.2.2,hasc.1,hasc.2.1,hb⟩,hstateA,hstateS',hm⟩

end A202062.Counting

#print axioms A202062.Counting.mode_shift_iff
#print axioms A202062.Counting.mode_true
#print axioms A202062.Counting.bit_nonnegative
#print axioms A202062.Counting.slack_positive
#print axioms A202062.Counting.stateA_nonnegative
#print axioms A202062.Counting.stateS_nonnegative
#print axioms A202062.Counting.descent_positive
#print axioms A202062.Counting.literal_block_local
#print axioms A202062.Counting.literal_block_shifted
#print axioms A202062.Counting.literal_block_realize
