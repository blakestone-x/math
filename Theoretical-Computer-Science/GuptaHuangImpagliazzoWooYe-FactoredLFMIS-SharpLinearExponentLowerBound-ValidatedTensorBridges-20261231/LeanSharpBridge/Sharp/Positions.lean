import Sharp.Order
namespace Sharp
variable {b d : ℕ}
abbrev DigitBlock (b d : ℕ) := {x : List (Fin b) // x.length=d}
abbrev GridPos (b d : ℕ) := DigitBlock b d × DigitBlock b d
def fullDigits (p : GridPos b d) : List (Fin b) := p.1.val ++ p.2.val
theorem fullDigits_length (p : GridPos b d) : (fullDigits p).length=2*d := by
  simp [fullDigits,p.1.property,p.2.property]; omega
def directionValid (dir : Direction) (t p : GridPos b d) : Prop :=
  match dir with
  | .V => LFMIS.rank t.1.val=LFMIS.rank p.1.val+1 ∧ t.2.val=p.2.val
  | .H => t.1.val=p.1.val ∧ LFMIS.rank t.2.val=LFMIS.rank p.2.val+1
  | .R => LFMIS.rank t.1.val=LFMIS.rank p.1.val+1 ∧ LFMIS.rank t.2.val=LFMIS.rank p.2.val+1
  | .L => LFMIS.rank t.1.val=LFMIS.rank p.1.val+1 ∧ LFMIS.rank p.2.val=LFMIS.rank t.2.val+1
theorem direction_unique (hb : 0<b) (dir : Direction) (t p p' : GridPos b d)
    (h : directionValid dir t p) (h' : directionValid dir t p') : p=p' := by
  have h1 : LFMIS.rank p.1.val = LFMIS.rank p'.1.val := by
    cases dir <;> simp only [directionValid] at h h'
    · omega
    · rw [← h.1,← h'.1]
    · omega
    · omega
  have h2 : LFMIS.rank p.2.val = LFMIS.rank p'.2.val := by
    cases dir <;> simp only [directionValid] at h h'
    · rw [← h.2,← h'.2]
    · omega
    · omega
    · omega
  exact Prod.ext (Subtype.ext (LFMIS.rank_inj hb _ _ (p.1.property.trans p'.1.property.symm) h1))
    (Subtype.ext (LFMIS.rank_inj hb _ _ (p.2.property.trans p'.2.property.symm) h2))
noncomputable def gridPred (dir : Direction) (t : GridPos b d) : Option (GridPos b d) := by
  classical
  exact if h : ∃ p, directionValid dir t p then some (Classical.choose h) else none
theorem gridPred_iff (hb : 0<b) (dir : Direction) (t p : GridPos b d) :
    gridPred dir t=some p ↔ directionValid dir t p := by
  unfold gridPred
  split
  · rename_i h
    simp only [Option.some.injEq]
    exact ⟨fun he => he ▸ Classical.choose_spec h,fun hp => direction_unique hb dir t _ _ (Classical.choose_spec h) hp⟩
  · rename_i h
    exact ⟨by simp,fun hp => False.elim (h ⟨p,hp⟩)⟩
theorem earlier_position (hb : 0<b) (dir : Direction) (t p : GridPos b d)
    (h : directionValid dir t p) : List.Lex (· < ·) (fullDigits p) (fullDigits t) := by
  apply (LFMIS.lex_iff_rank_lt hb _ _ ((fullDigits_length p).trans (fullDigits_length t).symm)).2
  simp only [fullDigits,LFMIS.rank_append,p.2.property,t.2.property]
  have hbound := LFMIS.rank_lt hb p.2.val
  rw [p.2.property] at hbound
  have hrow (hh : LFMIS.rank t.1.val = LFMIS.rank p.1.val+1) :
      LFMIS.rank p.1.val*b^d+LFMIS.rank p.2.val < LFMIS.rank t.1.val*b^d+LFMIS.rank t.2.val := by
    rw [hh,Nat.add_mul,one_mul]
    omega
  cases dir <;> simp only [directionValid] at h
  · exact hrow h.1
  · rw [h.1,h.2]; omega
  · exact hrow h.1
  · exact hrow h.1
theorem fullDigits_inj (p p' : GridPos b d) (h : fullDigits p=fullDigits p') : p=p' := by
  have he := congrArg (List.take d) h
  have he' := congrArg (List.drop d) h
  dsimp [fullDigits] at he he'
  have h1 : (p.1.val++p.2.val).take d = p.1.val := by simpa only [p.1.property] using (List.take_left (l₁:=p.1.val) (l₂:=p.2.val))
  have h2 : (p'.1.val++p'.2.val).take d = p'.1.val := by simpa only [p'.1.property] using (List.take_left (l₁:=p'.1.val) (l₂:=p'.2.val))
  have h3 : (p.1.val++p.2.val).drop d = p.2.val := by simpa only [p.1.property] using (List.drop_left (l₁:=p.1.val) (l₂:=p.2.val))
  have h4 : (p'.1.val++p'.2.val).drop d = p'.2.val := by simpa only [p'.1.property] using (List.drop_left (l₁:=p'.1.val) (l₂:=p'.2.val))
  rw [h1,h2] at he
  rw [h3,h4] at he'
  exact Prod.ext (Subtype.ext he) (Subtype.ext he')
def candidateRole (k : ℕ) (z : Fin k) : ℕ := 8*k+z.val
def queryRole {k : ℕ} (dir : Direction) (z : Fin k) (second : Bool) : ℕ :=
  2*((match dir with | .V => 0 | .H => 1 | .R => 2 | .L => 3)*k+z.val) + if second then 1 else 0
theorem query_role_lt {k : ℕ} (dir : Direction) (z y : Fin k) (s : Bool) :
    queryRole dir z s < candidateRole k y := by
  have hz := z.isLt
  cases dir <;> cases s <;> simp [queryRole,candidateRole] <;> omega
theorem query_roles_order {k : ℕ} (dir : Direction) (z : Fin k) :
    queryRole dir z false < queryRole dir z true := by simp [queryRole]
def candLabel {k : ℕ} (c : Cand (GridPos b d) (Fin k)) : VertexLabel b :=
  candidate (primary (2*d)) (fullDigits c.1) (candidateRole k c.2)
def candEarlier {k : ℕ} (c c' : Cand (GridPos b d) (Fin k)) : Prop :=
  earlier (candLabel c) (candLabel c')
def candRank {k : ℕ} (c : Cand (GridPos b d) (Fin k)) : ℕ :=
  LFMIS.rank (fullDigits c.1)*k+c.2.val
theorem candEarlier_iff_rank (hb : 0<b) {k : ℕ} (a c : Cand (GridPos b d) (Fin k)) :
    candEarlier a c ↔ candRank a < candRank c := by
  let ar := LFMIS.rank (fullDigits a.1)
  let cr := LFMIS.rank (fullDigits c.1)
  have hlen := (fullDigits_length a.1).trans (fullDigits_length c.1).symm
  have ha := a.2.isLt
  have hc := c.2.isLt
  rcases lt_trichotomy ar cr with hh | hh | hh
  · have hlex := (LFMIS.lex_iff_rank_lt hb _ _ hlen).2 hh
    have hr : candRank a < candRank c := by
      have hle := Nat.mul_le_mul_right k (show ar+1≤cr by omega)
      rw [Nat.add_mul,one_mul] at hle
      change ar*k+a.2.val<cr*k+c.2.val; omega
    exact iff_of_true (Or.inl (candidate_order _ _ _ hlex)) hr
  · have hdigits := LFMIS.rank_inj hb _ _ hlen hh
    have hpos := fullDigits_inj _ _ hdigits
    rcases a with ⟨p,x⟩; rcases c with ⟨q,y⟩
    dsimp at hpos
    subst q
    have hsame : (candLabel (p,x)).digits = (candLabel (p,y)).digits := rfl
    constructor
    · rintro (hlex | ⟨_,hrole⟩)
      · rw [hsame] at hlex; exact False.elim (List.lex_asymm localLess_asymm hlex hlex)
      · change 8*k+x.val < 8*k+y.val at hrole
        change LFMIS.rank (fullDigits p)*k+x.val < LFMIS.rank (fullDigits p)*k+y.val
        omega
    · intro hr
      change LFMIS.rank (fullDigits p)*k+x.val < LFMIS.rank (fullDigits p)*k+y.val at hr
      exact Or.inr ⟨hsame,by change 8*k+x.val<8*k+y.val; omega⟩
  · have hlex := (LFMIS.lex_iff_rank_lt hb _ _ hlen.symm).2 hh
    have hr : candRank c < candRank a := by
      have hle := Nat.mul_le_mul_right k (show cr+1≤ar by omega)
      rw [Nat.add_mul,one_mul] at hle
      change cr*k+c.2.val<ar*k+a.2.val; omega
    exact iff_of_false (earlier_asymm (Or.inl (candidate_order _ _ _ hlex))) (not_lt_of_gt hr)
theorem cand_wellFounded (hb : 0<b) (k : ℕ) : WellFounded (candEarlier (b := b) (d := d) (k := k)) := by
  apply (measure candRank).wf.mono
  intro a c h
  exact (candEarlier_iff_rank hb _ _).1 h
end Sharp

#print axioms Sharp.DigitBlock
#print axioms Sharp.GridPos
#print axioms Sharp.fullDigits
#print axioms Sharp.fullDigits_length
#print axioms Sharp.directionValid
#print axioms Sharp.direction_unique
#print axioms Sharp.gridPred
#print axioms Sharp.gridPred_iff
#print axioms Sharp.earlier_position
#print axioms Sharp.fullDigits_inj
#print axioms Sharp.candidateRole
#print axioms Sharp.queryRole
#print axioms Sharp.query_role_lt
#print axioms Sharp.query_roles_order
#print axioms Sharp.candLabel
#print axioms Sharp.candEarlier
#print axioms Sharp.candRank
#print axioms Sharp.candEarlier_iff_rank
#print axioms Sharp.cand_wellFounded
