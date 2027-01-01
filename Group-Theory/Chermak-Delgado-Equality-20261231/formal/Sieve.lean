import SylowCounts
open Finset
namespace Solvability
/- Each entry in a bill charges an entire order at most once. -/
structure Bill where
  seen : Finset ℕ
  cost : ℕ

def add (b : Bill) (d w : ℕ) : Bill :=
  if d ∈ b.seen then b else ⟨insert d b.seen,b.cost + w⟩

def charge (b : Bill) (p l : ℕ) : ℕ → Bill
  | 0 => b
  | a+1 => add (charge b p l a) (p^(a+1)) l

def valid (f : ℕ → ℕ) (b : Bill) : Prop := b.cost ≤ ∑ d ∈ b.seen, f d

theorem more {f : ℕ → ℕ} {b : Bill} {d w : ℕ} (h : valid f b) (v : w ≤ f d) :
    valid f (add b d w) := by
  unfold add
  split
  · exact h
  rename_i hn
  unfold valid at *
  simp only [sum_insert hn]
  omega

theorem levels {f : ℕ → ℕ} {b : Bill} {p l a : ℕ} (h : valid f b)
    (v : ∀ i, 0 < i → i ≤ a → l ≤ f (p^i)) : valid f (charge b p l a) := by
  induction a with
  | zero => exact h
  | succ a ih =>
    exact more (ih (fun i hi le => v i hi (by omega))) (v _ (by omega) le_rfl)

def score (n p a t : ℕ) (b : Bill) : Bill :=
  let c := add (add b (p^a) t) (n/t) t
  let e := if n = 168 ∧ p = 3 ∧ t = 7 then add c 6 7 else c
  charge e p (lower n 19) (a-1)

def possible (n p a t : ℕ) : Bool :=
  decide (lower n 19 ≤ t ∧ t % p = 1 ∧ (p^a)*t ∣ n ∧ (2 < a ∨ (p^a)*t ≠ n))

/-- An exhaustive branch on each possible Sylow number. -/
def search (n : ℕ) : List ℕ → Bill → Bool
  | [], b => decide (58 < b.cost)
  | p::ps, b =>
    if 58 < b.cost then true else
    if p.Prime ∧ p ∣ n then
      let a := n.factorization p
      (List.range 59).all fun t =>
        if possible n p a t then search n ps (score n p a t b) else true
    else search n ps b

def seeds (n : ℕ) := add (add ⟨∅,0⟩ 1 1) n 1

def screen (n : ℕ) : Bool :=
  let ps := [2,3,5,7,11,13,17]
  if 4 < n ∧ (2 ∣ n → 4 ∣ n) then
    if n = 60 then search n ps (add (seeds n) 2 15)
    else search n ps (seeds n)
  else true

def divisors : List (ℕ × ℕ) → List ℕ
  | [] => [1]
  | (p,a)::l =>
    let r := divisors l
    (List.range (a+1)).flatMap fun i => r.map fun d => p^i*d

def factors : List (ℕ × ℕ) := [(2,15),(3,8),(5,3),(7,2),(11,1),(13,1),(17,1)]

theorem covers {l : List (ℕ × ℕ)} {n : ℕ} (pr : ∀ u ∈ l, Nat.Prime u.1)
    (dv : n ∣ (l.map (fun u => u.1^u.2)).prod) : n ∈ divisors l := by
  induction l generalizing n with
  | nil => simpa [divisors] using dv
  | cons u l ih =>
    obtain ⟨p,a⟩ := u
    rw [List.map_cons,List.prod_cons] at dv
    obtain ⟨c,d,hc,hd,rfl⟩ := Nat.dvd_mul.mp dv
    obtain ⟨i,hi,rfl⟩ := (Nat.dvd_prime_pow (pr (p,a) (by simp))).mp hc
    exact List.mem_flatMap.mpr ⟨i,List.mem_range.mpr (by omega),List.mem_map.mpr
      ⟨d,ih (fun u hu => pr u (by simp [hu])) hd,rfl⟩⟩

set_option maxRecDepth 6000 in
theorem all_checked : (divisors factors).all screen = true := by native_decide

theorem checked {n : ℕ} (dv : 2*n ∣ Nat.factorial 18) : screen n = true := by
  have h : n ∣ (factors.map (fun u => u.1^u.2)).prod := by
    change n ∣ Nat.factorial 18 / 2
    apply (Nat.dvd_div_iff_mul_dvd (by decide : 2 ∣ Nat.factorial 18)).mpr
    exact dv
  exact List.all_eq_true.mp all_checked _ (covers (by decide) h)
end Solvability
