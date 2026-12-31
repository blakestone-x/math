import LFMIS.Balanced
namespace LFMIS
variable {b : ℕ}
theorem rank_zero_iff (hb : 0 < b) (x : List (Fin b)) :
    rank x = 0 ↔ ∀ a ∈ x, a.val=0 := by
  induction x with
  | nil => simp [rank]
  | cons a x ih =>
    simp [rank,Nat.add_eq_zero_iff,hb.ne',ih]
theorem rank_max_iff (hb : 0 < b) (x : List (Fin b)) :
    rank x+1=b ^ x.length ↔ ∀ a ∈ x, a.val+1=b := by
  induction x with
  | nil => simp [rank]
  | cons a x ih =>
    have hx := rank_lt hb x
    have ha := a.isLt
    have hp : 0 < b ^ x.length := pow_pos hb _
    simp only [rank,List.length_cons,pow_succ,List.mem_cons,forall_eq_or_imp]
    rw [← ih]
    constructor
    · intro he
      have hmax : a.val+1=b := by
        by_contra hn
        have hle : a.val+2 ≤ b := by omega
        have hmul := Nat.mul_le_mul_right (b ^ x.length) hle
        rw [Nat.add_mul] at hmul
        rw [Nat.mul_comm (b^x.length) b] at he
        nlinarith
      have hh := congrArg (fun n : ℕ => n * b ^ x.length) hmax
      dsimp only at hh
      rw [Nat.add_mul,one_mul] at hh
      rw [Nat.mul_comm (b^x.length) b] at he
      exact ⟨hmax,by omega⟩
    · rintro ⟨ha,hx⟩
      have hh := congrArg (fun n : ℕ => n * b ^ x.length) ha
      dsimp only at hh
      rw [Nat.add_mul,one_mul] at hh
      rw [Nat.mul_comm (b^x.length) b]
      omega
theorem wrap_exact_literal (hb : 2 ≤ b) (d : ℕ) (hd : 0 < d) (x y : List (Fin b))
    (hx : x.length=d) (hy : y.length=d) :
    edge (wrapFormula d) x y ↔ (∀ a ∈ x, a.val+1=b) ∧ (∀ a ∈ y, a.val=0) := by
  rw [wrap_exact (by omega) d hd x y hx hy]
  unfold wrapEdge
  rw [rank_max_iff (by omega : 0<b),rank_zero_iff (by omega : 0<b)]
  simp [hx,hy]
def lexSuccessor (x y : List (Fin b)) : Prop :=
  List.Lex (· < ·) x y ∧ ¬∃ z : List (Fin b), z.length=x.length ∧ List.Lex (· < ·) x z ∧ List.Lex (· < ·) z y
theorem actual_lex_paths (hb : 2 ≤ b) (d : ℕ) (hd : 0 < d) :
    ∃ f g : Formula b,
      wellFormed f ∧ wellFormed g ∧ vertices f={x | x.length=d} ∧ vertices g={x | x.length=d} ∧
      leaves f ≤ d*(1+Nat.clog 2 d) ∧ leaves g ≤ d*(1+Nat.clog 2 d) ∧
      (∀ x y : List (Fin b), x.length=d → y.length=d →
        (edge f x y ↔ lexSuccessor x y) ∧ (edge g x y ↔ lexSuccessor y x)) := by
  obtain ⟨f,g,hf,hg,ha,hb',hl,hl',he⟩ := exact_path_and_reverse hb d hd
  refine ⟨f,g,hf,hg,by simp [vertices,ha],by simp [vertices,hb'],hl,hl',?_⟩
  intro x y hx hy
  have hxy := he x y hx hy
  exact ⟨hxy.1.trans (immediate_lex_iff (by omega) x y (hx.trans hy.symm)),
    hxy.2.trans (immediate_lex_iff (by omega) y x (hy.trans hx.symm))⟩
end LFMIS

#print axioms LFMIS.rank_zero_iff
#print axioms LFMIS.rank_max_iff
#print axioms LFMIS.wrap_exact_literal
#print axioms LFMIS.lexSuccessor
#print axioms LFMIS.actual_lex_paths
