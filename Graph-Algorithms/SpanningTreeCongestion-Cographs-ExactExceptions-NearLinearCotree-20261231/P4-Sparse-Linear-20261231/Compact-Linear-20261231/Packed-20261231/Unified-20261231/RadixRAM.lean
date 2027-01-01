import ExecuteRAM
namespace Compact.Machine
open List

/-- A two-digit direct-address radix directory. Pages are allocated lazily. -/
structure Vec (α : Type) (n : Nat) where
  data : Array α
  len : data.size=n

variable {α : Type} {n m : Nat}
def repeatV (n : Nat) (a : α) : Vec α n := ⟨Array.replicate n a,by simp⟩
def rd (a : Vec α n) (i : Fin n) := a.data[i.val]'(by rw [a.len];exact i.isLt)
def wr (a : Vec α n) (i : Fin n) (x : α) : Vec α n :=
  ⟨a.data.set i.val x (by rw [a.len];exact i.isLt),by simp [a.len]⟩

@[simp] theorem read_default (a : α) (i : Fin n) : rd (repeatV n a) i = a := by
  unfold rd repeatV
  exact Array.getElem_replicate _
@[simp] theorem read_write (a : Vec α n) (i j : Fin n) (x : α) :
    rd (wr a i x) j = if i=j then x else rd a j := by
  simp [rd,wr,Array.getElem_set,Fin.ext_iff]

def massV (f : α → Nat) (a : Vec α n) := (a.data.toList.map f).sum
theorem mass_default (f : α → Nat) (a : α) (e : f a=0) :
    massV f (repeatV n a) = 0 := by
  simp only [massV,repeatV,Array.toList_replicate,map_replicate,e]
  induction n <;> simp_all [replicate_succ]
theorem mass_change (f : α → Nat) (a : Vec α n) (i : Fin n) (x : α) :
    massV f (wr a i x) + f (rd a i) = massV f a + f x := by
  have k (s : List α) (j : Nat) (h : j < s.length) :
      ((s.set j x).map f).sum + f s[j] = (s.map f).sum + f x := by
    induction s generalizing j with
    | nil => simp at h
    | cons v t ih =>
      cases j with
      | zero => simp;omega
      | succ j =>
        have := ih j (by simpa using h)
        simp only [set_cons_succ,map_cons,sum_cons,getElem_cons_succ];omega
  simp only [massV,wr,rd,Array.toList_set]
  exact k _ _ (by simp [a.len])
theorem mass_le (f : α → Nat) (a : Vec α n) (k : Nat) (p : ∀ y, f y ≤ k) :
    massV f a ≤ n*k := by
  have h := Engine.sumR a.data.toList f 1 k (fun y _ => by simpa using p y)
  simpa [massV,a.len] using h

abbrev Page (α : Type) (n : Nat) := Vec (Option α) n
abbrev Directory (α : Type) (m n : Nat) := Vec (Option (Page α n)) m
abbrev Address (m n : Nat) := Fin m × Fin n
def row (a : Directory α m n) (i : Fin m) : Page α n :=
  match rd a i with
  | none => repeatV n none
  | some t => t

def peek (a : Directory α m n) (k : Address m n) := rd (row a k.1) k.2
def put (a : Directory α m n) (k : Address m n) (v : α) :=
  wr a k.1 (some (wr (row a k.1) k.2 (some v)))

theorem after (a : Directory α m n) (k j : Address m n) (v : α) :
    peek (put a k v) j = if k=j then some v else peek a j := by
  rcases k with ⟨x,y⟩
  rcases j with ⟨i,l⟩
  by_cases h : x=i
  · subst i;simp [peek,put,row]
  · simp [peek,put,row,h]

def flag (o : Option α) : Nat := if o.isSome then 1 else 0
def used : Option (Page α n) → Nat
| none => 0
| some p => massV flag p
def countDir (a : Directory α m n) := massV used a

theorem capacity (a : Directory α m n) : countDir a ≤ m*n := by
  apply mass_le
  intro v
  cases v with
  | none => exact Nat.zero_le _
  | some p => simpa [used] using (mass_le flag p 1 (by intro;unfold flag;split <;> omega))

theorem fresh (a : Directory α m n) (k : Address m n) (v : α)
    (e : peek a k=none) : countDir (put a k v)=countDir a+1 := by
  have z := mass_change used a k.1 (some (wr (row a k.1) k.2 (some v)))
  have u := mass_change flag (row a k.1) k.2 (some v)
  have h : used (rd a k.1) = massV flag (row a k.1) := by
    unfold row
    cases rd a k.1 with
    | none => exact (mass_default (n:=n) flag (none : Option α) rfl).symm
    | some => rfl
  unfold peek at e
  rw [e] at u
  rw [h] at z
  change _ + massV flag (row a k.1) = massV used a + massV flag (wr (row a k.1) k.2 (some v)) at z
  rw [show flag (none : Option α) = 0 from rfl,show flag (some v) = 1 from rfl] at u
  unfold countDir put
  omega

end Compact.Machine
#print axioms Compact.Machine.fresh
namespace Compact.Machine
open List
variable {α β : Type} {m n : Nat}
def ValidDir (addr : β → Address m n) (fn : β → α) (a : Directory α m n) :=
  ∀ x v, peek a (addr x) = some v → fn x = v

structure BatchD (α : Type) (m n : Nat) where
  state : Directory α m n
  out : List α
  misses : Nat

/-- Miss evaluation is in the none branch, never a strict default argument. -/
def evalKeys (addr : β → Address m n) (fn : β → α) :
    List β → Directory α m n → BatchD α m n
| [],a => ⟨a,[],0⟩
| x::s,a =>
  let k := addr x
  match peek a k with
  | some v =>
    let b := evalKeys addr fn s a
    ⟨b.state,v::b.out,b.misses⟩
  | none =>
    let v := fn x
    let b := evalKeys addr fn s (put a k v)
    ⟨b.state,v::b.out,b.misses+1⟩

theorem cache_law (addr : β → Address m n) (fn : β → α)
    (inj : ∀ x y, addr x=addr y → x=y) (s : List β) (a : Directory α m n)
    (v : ValidDir addr fn a) :
    let b := evalKeys addr fn s a
    b.out = s.map fn ∧ countDir b.state = countDir a+b.misses ∧ ValidDir addr fn b.state := by
  induction s generalizing a with
  | nil => exact ⟨rfl,by simp [evalKeys],v⟩
  | cons x s ih =>
    rw [evalKeys]
    dsimp only
    cases h : peek a (addr x) with
    | some y =>
      obtain ⟨e,k,z⟩ := ih a v
      exact ⟨by simpa only [map_cons,v x y h] using congrArg (List.cons y) e,k,z⟩
    | none =>
      have z : ValidDir addr fn (put a (addr x) (fn x)) := by
        intro y t e
        rw [after] at e
        split at e
        · next he => rw [←inj _ _ he];exact Option.some.inj e
        · exact v y t e
      obtain ⟨e,k,u⟩ := ih _ z
      rw [fresh a _ _ h] at k
      refine ⟨congrArg (List.cons _) e,?_,u⟩
      dsimp only;omega

def batch (addr : β → Address m n) (fn : β → α) (s : List β) :=
  evalKeys addr fn s (repeatV m none)

theorem cache_price (addr : β → Address m n) (fn : β → α)
    (inj : ∀ x y, addr x=addr y → x=y) (s : List β) (price : Nat) :
    let b := batch addr fn s
    b.out = s.map fn ∧ b.misses ≤ m*n ∧
    m + s.length*4 + b.misses*(n+price) ≤ m + s.length*4 + m*n*(n+price) := by
  have v : ValidDir addr fn (repeatV m none) := by
    intro x y h
    simp [peek,row] at h
  obtain ⟨e,h,_⟩ := cache_law _ _ inj s _ v
  have c := capacity (batch addr fn s).state
  unfold batch at *
  rw [h] at c
  refine ⟨e,by omega,Nat.add_le_add_left (Nat.mul_le_mul_right _ (by omega)) _⟩
end Compact.Machine
#print axioms Compact.Machine.cache_price
