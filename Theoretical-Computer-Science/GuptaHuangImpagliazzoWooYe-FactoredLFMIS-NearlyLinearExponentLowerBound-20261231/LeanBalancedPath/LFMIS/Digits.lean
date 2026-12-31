import Mathlib.Data.Nat.Log
import Mathlib.Tactic
namespace LFMIS
variable {b : ℕ}
def rank : List (Fin b) → ℕ
  | [] => 0
  | a::l => a.val * b ^ l.length + rank l
theorem rank_append (x y : List (Fin b)) :
    rank (x++y) = rank x * b ^ y.length + rank y := by
  induction x with
  | nil => simp [rank]
  | cons a x ih => simp only [List.cons_append,rank,List.length_append,ih,pow_add]; ring
theorem rank_lt (_h : 0 < b) (x : List (Fin b)) : rank x < b ^ x.length := by
  induction x with
  | nil => simp [rank]
  | cons a x ih =>
    simp only [rank,List.length_cons,pow_succ]
    have ha := a.isLt
    have hh := Nat.mul_le_mul_right (b ^ x.length) (show a.val+1 ≤ b by omega)
    rw [Nat.add_mul,one_mul] at hh
    rw [Nat.mul_comm (b ^ x.length) b]
    omega
theorem rank_inj (h : 0 < b) (x y : List (Fin b)) (hlen : x.length = y.length) :
    rank x = rank y → x = y := by
  induction x generalizing y with
  | nil => cases y <;> simp_all
  | cons a x ih =>
    cases y with
    | nil => simp at hlen
    | cons c y =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at hlen
      have hx := rank_lt h x
      have hy := rank_lt h y
      rw [← hlen] at hy
      intro he
      simp only [rank,← hlen] at he
      have ha : a.val = c.val := by
        by_contra hne
        rcases lt_or_gt_of_ne hne with hlt | hgt
        · have hh := Nat.mul_le_mul_right (b ^ x.length) (show a.val+1 ≤ c.val by omega)
          rw [Nat.add_mul,one_mul] at hh
          omega
        · have hh := Nat.mul_le_mul_right (b ^ x.length) (show c.val+1 ≤ a.val by omega)
          rw [Nat.add_mul,one_mul] at hh
          omega
      rw [ha] at he
      exact congrArg₂ List.cons (Fin.ext ha) (ih y hlen (by omega))
theorem lex_iff_rank_lt (h : 0 < b) (x y : List (Fin b)) (hlen : x.length = y.length) :
    List.Lex (· < ·) x y ↔ rank x < rank y := by
  induction x generalizing y with
  | nil => cases y <;> simp_all [rank]
  | cons a x ih =>
    cases y with
    | nil => simp at hlen
    | cons c y =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at hlen
      have hx := rank_lt h x
      have hy := rank_lt h y
      rw [← hlen] at hy
      constructor
      · intro hl
        cases hl with
        | rel hlt =>
          simp only [rank,← hlen]
          have hh := Nat.mul_le_mul_right (b ^ x.length) (show a.val+1 ≤ c.val by exact hlt)
          rw [Nat.add_mul,one_mul] at hh
          omega
        | cons hl =>
          simp only [rank,← hlen]
          have := (ih y hlen).1 hl
          omega
      · intro hr
        simp only [rank,← hlen] at hr
        rcases lt_trichotomy a.val c.val with hlt | he | hgt
        · exact List.Lex.rel hlt
        · have he' : a = c := Fin.ext he
          subst c
          exact List.Lex.cons ((ih y hlen).2 (by omega))
        · have hh := Nat.mul_le_mul_right (b ^ x.length) (show c.val+1 ≤ a.val by omega)
          rw [Nat.add_mul,one_mul] at hh
          omega
theorem rank_exists (h : 0 < b) (d r : ℕ) (hr : r < b ^ d) :
    ∃ x : List (Fin b), x.length = d ∧ rank x = r := by
  induction d generalizing r with
  | zero => refine ⟨[],rfl,?_⟩; simp [rank] at *; omega
  | succ d ih =>
    have hb : 0 < b ^ d := pow_pos h _
    have hq : r / b ^ d < b := by
      apply (Nat.div_lt_iff_lt_mul hb).2
      simpa [pow_succ,Nat.mul_comm] using hr
    obtain ⟨x,hx,hrx⟩ := ih (r % b ^ d) (Nat.mod_lt _ hb)
    refine ⟨⟨r / b ^ d,hq⟩::x,by simp [hx],?_⟩
    simp only [rank,hx,hrx]
    have := Nat.mod_add_div r (b ^ d)
    rw [Nat.mul_comm] at this
    omega
def pathEdge (x y : List (Fin b)) : Prop := x.length = y.length ∧ rank y = rank x + 1
def wrapEdge (x y : List (Fin b)) : Prop :=
  x.length = y.length ∧ rank x + 1 = b ^ x.length ∧ rank y = 0
theorem immediate_lex_iff (h : 0 < b) (x y : List (Fin b)) (hlen : x.length = y.length) :
    pathEdge x y ↔ List.Lex (· < ·) x y ∧
      ¬∃ z : List (Fin b), z.length = x.length ∧ List.Lex (· < ·) x z ∧ List.Lex (· < ·) z y := by
  constructor
  · rintro ⟨_,he⟩
    refine ⟨(lex_iff_rank_lt h x y hlen).2 (by omega),?_⟩
    rintro ⟨z,hz,hxz,hzy⟩
    have h1 := (lex_iff_rank_lt h x z hz.symm).1 hxz
    have h2 := (lex_iff_rank_lt h z y (hz.trans hlen)).1 hzy
    omega
  · rintro ⟨hlt,hn⟩
    have hr := (lex_iff_rank_lt h x y hlen).1 hlt
    refine ⟨hlen,?_⟩
    by_contra hne
    have hh := rank_lt h y
    rw [← hlen] at hh
    obtain ⟨z,hz,he⟩ := rank_exists h x.length (rank x+1) (by omega)
    exact hn ⟨z,hz,(lex_iff_rank_lt h x z hz.symm).2 (by omega),
      (lex_iff_rank_lt h z y (hz.trans hlen)).2 (by omega)⟩
end LFMIS

#print axioms LFMIS.rank
#print axioms LFMIS.rank_append
#print axioms LFMIS.rank_lt
#print axioms LFMIS.rank_inj
#print axioms LFMIS.lex_iff_rank_lt
#print axioms LFMIS.rank_exists
#print axioms LFMIS.pathEdge
#print axioms LFMIS.wrapEdge
#print axioms LFMIS.immediate_lex_iff
