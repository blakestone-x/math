import WordCore
namespace Compact.Machine
open List Packed

def index (r x y z : Nat) := (x*r+y)*r+z
def cell (r : Nat) (f : Nat → Nat → Nat → α) (i : Nat) :=
  f (i/r/r) (i/r%r) (i%r)
theorem at_index {r x y z : Nat} (f : Nat → Nat → Nat → α) (a : y < r) (b : z < r) :
    cell r f (index r x y z) = f x y z := by
  unfold cell index
  rw [Nat.mul_comm (x*r+y),Nat.mul_add_div (by omega),Nat.mul_add_mod,
    Nat.div_eq_of_lt b,Nat.mod_eq_of_lt b,Nat.add_zero,Nat.mul_comm x r,
    Nat.mul_add_div (by omega),Nat.mul_add_mod,Nat.div_eq_of_lt a,Nat.mod_eq_of_lt a,Nat.add_zero]

def eager (q : Nat) : Bool := decide (q ≤ 4 ∨ 12 < q)
def cells (q : Nat) := if eager q then radix q * radix q * radix q else 0

structure Data where
  len : Nat
  sides : Pair
  result : Pair

def assemble (q x y z : Nat) : Data :=
  ⟨countReg q x,splitReg (min y q) 1 x,kernel q x y z 1⟩

def init (q : Nat) : Array Data :=
  Array.ofFn (fun i : Fin (cells q) => cell (radix q) (assemble q) i.val)

def fetch (q : Nat) (table : Array Data) (x y z : Nat) :=
  if eager q then
    let i := index (radix q) x y z
    if h : i < table.size then table[i] else assemble 0 0 0 0
  else assemble q x y z

theorem fetch_eq {q x y z : Nat}
    (a : x < radix q) (b : y < radix q) (c : z < radix q) :
    fetch q (init q) x y z = assemble q x y z := by
  unfold fetch init
  split
  · next h =>
    have k : index (radix q) x y z < (Array.ofFn
        (fun i : Fin (cells q) => cell (radix q) (assemble q) i.val)).size := by
      rw [Array.size_ofFn,cells,if_pos h]
      exact join_key (join_key a b) c
    rw [dif_pos k,Array.getElem_ofFn]
    exact at_index _ b c
  · rfl

def lengthW (q : Nat) (t : Array Data) (a : Nat) :=
  if a < radix q then (fetch q t a 0 0).len else 1
def cutW (q : Nat) (t : Array Data) (a i : Nat) : Pair :=
  if a < radix q then (fetch q t a i 0).sides
  else if i=0 then (1,a) else (a,1)

variable {q a : Nat}
theorem rp (q : Nat) : 0 < radix q := Nat.pow_pos (by decide)
theorem rq (q : Nat) : q < radix q := by
  exact Nat.lt_trans (Nat.lt_succ_self _) (Nat.lt_two_pow_self)

theorem lengthW_eq (h : ready q a) : lengthW q (init q) a = (unpack a).length := by
  unfold lengthW
  split
  · next s =>
    rw [fetch_eq s (rp q) (rp q)]
    change countReg q a = _
    exact (congrArg (countReg q) h.1).trans (count_eq _ _
      (Nat.le_trans (span_len _) (small_ready h s)))
  · next s => exact (wide_ready h s).symm

theorem cutW_eq (h : ready q a) (i : Nat) (v : i ≤ (unpack a).length) :
    cutW q (init q) a i = (pack ((unpack a).take i),pack ((unpack a).drop i)) := by
  unfold cutW
  split
  · next s =>
    have l := Nat.le_trans v (Nat.le_trans (span_len _) (small_ready h s))
    rw [fetch_eq s (Nat.lt_of_le_of_lt l (rq q)) (rp q)]
    change splitReg (min i q) 1 a = _
    rw [Nat.min_eq_left l]
    exact (congrArg (splitReg i 1) h.1).trans (cut_eq i [] (unpack a))
  · next s =>
    obtain ⟨x,e⟩ := length_eq_one_iff.mp (wide_ready h s)
    have u := h.1
    rw [e] at v u ⊢
    cases i with
    | zero => exact Prod.ext rfl u
    | succ i =>
      have : i=0 := by simp at v;omega
      subst i;exact Prod.ext u rfl

def wordStep (q : Nat) (tab : Array Data) (p : Pair) (c : Nat) :=
  if p.1 < radix q ∧ p.2 < radix q then
    let k := min c (2^q)
    let r := (fetch q tab p.1 p.2 k).result
    (r.1,r.2+(c-k))
  else kernel 1 p.1 p.2 c 1

theorem saturated (x y : List Nat) (c d : Nat) (l : x.length = y.length)
    (s : x.sum ≤ d) :
    let t := scalar pay (x.zip y) (min c d)
    (t.1,t.2+(c-min c d)) = scalar pay (x.zip y) c := by
  by_cases h : c ≤ d
  · simp [Nat.min_eq_left h,Nat.sub_self]
  · simp only [Nat.min_eq_right (by omega : d ≤ c),skip_pay x y d l s,
      skip_pay x y c l (by omega)]
    exact Prod.ext rfl (by simp only;omega)

theorem fused (p : Pair) (c : Nat) (h : alignedPair q p) :
    wordStep q (init q) p c =
    (pack (scalar pay (fields p) c).1,(scalar pay (fields p) c).2) := by
  obtain ⟨a,b,l⟩ := h
  have eq (n k : Nat) (u : (unpack p.1).length ≤ n) :
      kernel n p.1 p.2 k 1 = (pack (scalar pay (fields p) k).1,(scalar pay (fields p) k).2) := by
    have z := kernel_ok' n _ _ [] k u l
    rw [←a.1,←b.1] at z
    exact z
  rw [wordStep]
  split
  · next s =>
    have r := small_ready a s.1
    have u : (unpack p.1).sum ≤ 2^q := by
      have := Nat.le_trans (mass_bits _) (Nat.pow_le_pow_right (by decide : 0<2) r)
      omega
    have d : min c (2^q) < radix q := by rw [radix,Nat.pow_succ];have : 0<2^q := Nat.pow_pos (by decide);omega
    simp only [fetch_eq s.1 s.2 d]
    simp only [assemble,eq q _ (Nat.le_trans (span_len _) r)]
    have z := saturated _ _ c (2^q) l u
    exact congrArg (fun z => (pack z.1,z.2)) z
  · next s =>
    apply eq
    by_cases v : p.1 < radix q
    · have := wide_ready b (fun k => s ⟨v,k⟩);omega
    have := wide_ready a v;omega
end Compact.Machine
#print axioms Compact.Machine.fused
#print axioms Compact.Machine.cutW_eq
