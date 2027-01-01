import Seams
namespace Compact.Packed
open List

/-- The mass of a short block is bounded without a log q overhead. -/
theorem mass_bits (x : List Nat) : x.sum + 1 ≤ 2^span x := by
  induction x with
  | nil => simp [span]
  | cons x xs ih =>
    have k : x+1 ≤ 2^width x := Nat.le_of_lt ((Nat.log2_lt (by omega)).mp
      (show (x+1).log2 < width x by unfold width;omega))
    have p := Nat.mul_le_mul k ih
    rw [Nat.succ_mul,Nat.mul_succ] at p
    rw [sum_cons,span,Nat.pow_add]; omega

theorem span_len (xs : List Nat) : xs.length ≤ span xs := by
  induction xs with
  | nil => simp
  | cons x xs ih => rw [length_cons,span,width];omega

theorem field_mono {a b : Nat} (h : a ≤ b) : width a ≤ width b := by
  have := (Nat.le_log2 (by omega : b+1 ≠ 0)).mpr
    (Nat.le_trans (Nat.log2_self_le (by omega : a+1 ≠ 0)) (by omega))
  unfold width; omega

theorem pay_span (x y : List Nat) (c : Nat) :
    span (scalar pay (x.zip y) c).1 ≤ span x := by
  induction x generalizing y c with
  | nil => simp [scalar,span]
  | cons x xs ih =>
    cases y with
    | nil => simp [scalar,span]
    | cons y ys =>
      simp only [zip_cons_cons,scalar,pay,span]
      exact Nat.add_le_add (field_mono (by omega)) (ih _ _)

theorem skip_pay (x y : List Nat) (c : Nat) (same : x.length = y.length)
    (enough : x.sum ≤ c) :
    scalar pay (x.zip y) c = (replicate x.length 0,c + y.sum - x.sum) := by
  induction x generalizing y c with
  | nil =>
    have : y=[] := length_eq_zero_iff.mp same.symm
    subst y; simp [scalar]
  | cons x xs ih =>
    cases y with
    | nil => simp at same
    | cons y ys =>
      simp only [sum_cons,length_cons] at enough same
      simp only [zip_cons_cons,scalar,pay,ih ys (c+y-x) (by omega) (by omega),
        replicate_succ,length_cons,sum_cons]
      rw [show x-(c+y)=0 by omega]; exact Prod.ext rfl (by simp only; omega)

def ready (q a : Nat) :=
  a = pack (unpack a) ∧ ((unpack a).length ≤ 1 ∨ span (unpack a) ≤ q)
def Ready (q : Nat) (a : List Nat) := ∀ x ∈ a, ready q x
variable {q a b : Nat}
theorem ready_stream (q : Nat) (xs : List Nat) : Ready q (stream q xs) := by
  intro x hx
  obtain ⟨z,hz,rfl⟩ := mem_map.mp hx
  have m := ((build q xs).2.2 z hz).2
  simp only [ready,roundtrip]
  exact ⟨True.intro, by omega⟩

theorem ready_split (h : ready q a) (i : Nat) :
    ready q (pack ((unpack a).take i)) ∧ ready q (pack ((unpack a).drop i)) := by
  have e := span_append ((unpack a).take i) ((unpack a).drop i)
  rw [take_append_drop] at e
  simp only [ready,roundtrip,length_take,length_drop] at *
  exact ⟨⟨True.intro,by omega⟩,⟨True.intro,by omega⟩⟩

def alignedPair (q : Nat) (z : Pair) :=
  ready q z.1 ∧ ready q z.2 ∧ (unpack z.1).length=(unpack z.2).length

theorem eligible (n : Nat) (x y : List Nat) (hx : Ready q x) (hy : Ready q y) :
    ∀ z ∈ align n x y, alignedPair q z := by
  induction n generalizing x y with
  | zero => simp [align]
  | succ n ih =>
    cases x with
    | nil => simp [align]
    | cons a x =>
      cases y with
      | nil => simp [align]
      | cons b y =>
        have u := hx a (by simp)
        have v := hy b (by simp)
        have ax : Ready q x := fun z hz => hx _ (mem_cons_of_mem _ hz)
        have bys : Ready q y := fun z hz => hy _ (mem_cons_of_mem _ hz)
        rw [align]
        split
        · intro z hz
          rcases mem_cons.mp hz with rfl|hz
          · exact ⟨u,(ready_split v _).1,by simp [roundtrip];omega⟩
          apply ih _ _ ax _ _ hz
          intro z h
          rcases mem_cons.mp h with rfl|h
          · exact (ready_split v _).2
          · exact bys _ h
        · intro z hz
          rcases mem_cons.mp hz with rfl|hz
          · exact ⟨(ready_split u _).1,v,by simp [roundtrip];omega⟩
          apply ih _ _ _ bys _ hz
          intro z h
          rcases mem_cons.mp h with rfl|h
          · exact (ready_split u _).2
          · exact ax _ h

-- A mixed radix index is an injection witness for the set of legal
-- argument triples. The trie need not allocate that many entries.
def key (q a b c : Nat) := (a * 2^(q+1) + b) * 2^q + c

theorem join_key {x y r m : Nat} (h : x < r) (k : y < m) : x*m+y < r*m := by
  have := Nat.mul_le_mul_right m (show x+1 ≤ r from h)
  rw [Nat.succ_mul] at this; omega

theorem split_key {a b c d m : Nat} (lo : b < m) (hi : d < m)
    (e : a*m+b = c*m+d) : a=c ∧ b=d := by
  have eq := congrArg (fun x => x / m) e
  simp only [Nat.mul_add_div (show 0 < m by omega),Nat.div_eq_of_lt lo,
    Nat.div_eq_of_lt hi,Nat.add_zero,Nat.mul_comm a m,Nat.mul_comm c m] at eq
  subst c;omega

theorem inject_key {a' b' c c' : Nat} (h : b < 2^(q+1)) (k : b' < 2^(q+1))
    (u : c < 2^q) (v : c' < 2^q) (e : key q a b c = key q a' b' c') :
    a=a' ∧ b=b' ∧ c=c' := by
  unfold key at e
  obtain ⟨p,rfl⟩ := split_key u v e
  obtain ⟨rfl,rfl⟩ := split_key h k p
  exact ⟨rfl,rfl,rfl⟩

def lookup (z : Pair) (c : Nat) :=
  1 < (unpack z.1).length ∧ c < (unpack z.1).sum

theorem bounds {z : Pair} {c : Nat} (h : alignedPair q z) (call : lookup z c) :
    z.1 < 2^(q+1) ∧ z.2 < 2^(q+1) ∧ c < 2^q ∧ key q z.1 z.2 c < 2^(3*q+2) ∧
    (stream q (scalar pay (fields z) c).1).length ≤ 3 := by
  obtain ⟨⟨ea,sa⟩,⟨eb,sb⟩,eq⟩ := h
  unfold lookup at call
  have u : span (unpack z.1) ≤ q := by omega
  have v : span (unpack z.2) ≤ q := by omega
  have e : z.1 < 2^(q+1) := by rw [ea,word_fits];omega
  have f : z.2 < 2^(q+1) := by rw [eb,word_fits];omega
  have g : c < 2^q := by
    have := Nat.le_trans (mass_bits (unpack z.1)) (Nat.pow_le_pow_right (by decide) u)
    omega
  refine ⟨e,f,g,?_,?_⟩
  · have m := join_key (join_key e f) g
    rw [←Nat.pow_add,←Nat.pow_add,show q+1+(q+1)+q=3*q+2 by omega] at m
    exact m
  · let y := (scalar pay (fields z) c).1
    have s : span y ≤ q := Nat.le_trans (pay_span _ _ _) u
    have p := count q _ (build q y).2.1
    rw [(build q y).1] at p
    have := span_len (unpack z.1)
    simp only [stream,encode,length_map]
    change (chunks q y).length ≤ 3
    exact Nat.le_of_mul_le_mul_left (by rw [Nat.mul_comm]; omega) (show 0 < q by omega)

def stepPay (z : Pair) (c : Nat) :=
  let x := unpack z.1
  let y := unpack z.2
  if x.sum ≤ c then (replicate x.length 0,c+y.sum-x.sum)
  else scalar pay (x.zip y) c

theorem cursor_calls (q : Nat) (x y : List Nat) (p : Pair)
    (hp : p ∈ cursor (stream q x) (stream q y)) (c : Nat) :
    stepPay p c = scalar pay (fields p) c ∧
    (lookup p c → key q p.1 p.2 c < 2^(3*q+2) ∧
       (stream q (stepPay p c).1).length ≤ 3) := by
  have h := eligible _ _ _ (ready_stream q x) (ready_stream q y) p hp
  have e : stepPay p c = scalar pay (fields p) c := by
    unfold stepPay fields
    dsimp
    split
    · next a => exact (skip_pay _ _ c h.2.2 a).symm
    · rfl
  refine ⟨e,?_⟩
  rw [e]
  intro s
  exact (bounds h s).2.2.2
end Compact.Packed
#print axioms Compact.Packed.cursor_calls
#print axioms Compact.Packed.inject_key

namespace Compact.Packed
theorem carry_bound (x y : List Nat) (c : Nat) :
    (scalar pay (x.zip y) c).2 ≤ c+y.sum := by
  induction x generalizing y c with
  | nil => simp [scalar]
  | cons x xs ih =>
    cases y with
    | nil => simp [scalar]
    | cons y ys =>
      simp only [List.zip_cons_cons,scalar,pay,List.sum_cons]
      have := ih ys (c+y-x)
      omega

theorem outgoing {q c : Nat} {z : Pair} (h : alignedPair q z) (r : lookup z c) :
    (scalar pay (fields z) c).2 < 2^(q+1) := by
  have v : span (unpack z.2) ≤ q := by
    have := h.2.1.2
    have := h.2.2
    have := r.1
    omega
  have := (bounds h r).2.2.1
  have := Nat.le_trans (mass_bits (unpack z.2)) (Nat.pow_le_pow_right (by decide) v)
  have := carry_bound (unpack z.1) (unpack z.2) c
  unfold fields
  rw [Nat.pow_succ];omega

-- Includes a 2^(w/2) allowance per distinct PAY triple. Within this
-- allowance the implementation must cover miss evaluation and trie pages.
theorem pay_budget {w n q per : Nat} (large : 768 ≤ w)
    (mode : q = max 12 (w/64)) (word : 2^w ≤ 4*n) (miss : per ≤ 2^(w/2)) :
    2^(3*q+2)*per ≤ 4*n := by
  apply Nat.le_trans (Nat.mul_le_mul_left _ miss)
  rw [←Nat.pow_add]
  exact Nat.le_trans (Nat.pow_le_pow_right (by decide) (by omega)) word
end Compact.Packed
#print axioms Compact.Packed.outgoing
#print axioms Compact.Packed.pay_budget
