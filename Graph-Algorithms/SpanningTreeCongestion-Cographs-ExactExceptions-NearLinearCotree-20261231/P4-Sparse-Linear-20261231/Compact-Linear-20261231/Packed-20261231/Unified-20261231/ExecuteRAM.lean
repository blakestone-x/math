import StreamRAM
namespace Compact.Machine
open List Packed Engine

def dispatchW (q : Nat) (tab : Array Data) (d : Bool) (A : Bag) (j : Job) : Finish :=
  let cuts := order j.points
  let xs := stream q (bins j.a j.h cuts)
  let ys := stream q (bins j.b j.h cuts)
  let result := payScan q tab xs ys 0
  let out := decode result.1
  let v := j.a j.h-j.b j.h
  let z := turn d (fun t => max (j.a t-j.b t) (probe cuts out v t))
  ⟨result.1.length, d || decide (0 ≤ z j.h), if d then z else White (qty A) z⟩

theorem same_dispatch (q : Nat) (d : Bool) (A : Bag) (j : Job) :
    dispatchW q (init q) d A j = dispatch q d A j := by
  obtain ⟨u,e⟩ := pay_scan q j.x j.y 0
  have r := congrArg Prod.fst (u.trans (packed_scan q 0 pay j.x j.y 0).1.symm)
  change decode (payScan q (init q) (stream q j.x) (stream q j.y) 0).1 =
    decode (applyBlocks q pay (cursor (stream q j.x) (stream q j.y)) 0).1 at r
  simp only [Job.x,Job.y] at r e
  simp only [dispatchW,dispatch,r,e,rounds]

def applyJob (tab : Array Data) (big : Bool) (q : Nat) (d : Bool) (A : Bag) (a : Job) :=
  if big then dispatchW q tab d A (trimJob a) else fire false q d A a

theorem same_job (big : Bool) (q : Nat) (d : Bool) (A : Bag) (a : Job) :
    applyJob (init q) big q d A a = fire big q d A a := by
  cases big with
  | false => rfl
  | true => simp only [applyJob,if_true,same_dispatch];rfl

def drive (tab : Array Data) (j b q : Nat) (T : Int) : Tree → Nat → Tail → Report
| .tip x c s,base,u =>
  {idle with hits := if test x (White (qty (x++c::s)) u) then [base] else []}
| .fork d l r,base,u =>
  let big := decide (2^j ≤ size l)
  let a := applyJob tab big q d (labels l) (side d true T (labels l) (labels r) u)
  let c := applyJob tab big q d (labels r) (side d false T (labels r) (labels l) u)
  shrink <| bundle b (size l) big a c (follow a (drive tab j b q T l base))
    (follow c (drive tab j b q T r (base+size l)))


def issue (tab : Array Data) (x : Input) (j : Nat) (b : List HeadR) :=
  let f := indexRate x j b
  fun k : Nat =>
    let t := quoted f k x 0
    drive tab j (portionR x j) (widthQ x) k t 0 (qty (labels t))

def cycleR (tab : Array Data) (x : Input) : Nat → Shelf → Nat → Nat → Runs
| 0,s,l,h => [(0,askR (issue tab x 0 (s.headD [])) 4 l h)]
| j+1,s,l,h =>
  let a := askR (issue tab x (j+1) (s.headD [])) 4 l h
  (j+1,a)::cycleR tab x j s.tail (2*a.limit-6) (2*a.limit+8)

def compute (x : Input) : Transcript :=
  let tab := init (widthQ x)
  let j := firstLevel x
  let s := tower x j
  ⟨stored s,cycleR tab x j s 0 6⟩



theorem same_drive (j b q : Nat) (T : Int) (t : Tree) :
    drive (init q) j b q T t = slim j b q T t := by
  induction t with
  | tip => rfl
  | fork d l r il ir =>
    funext i u
    rw [drive,slim,il,ir]
    simp only [same_job]

theorem same_issue (x : Input) (j : Nat) (b : List HeadR) :
    issue (init (widthQ x)) x j b = shortProbe x j b := by
  unfold issue shortProbe
  simp only [same_drive]

theorem same_cycle (x : Input) (j : Nat) (s : Shelf) (l h : Nat) :
    cycleR (init (widthQ x)) x j s l h = shortLoop x j s l h := by
  induction j generalizing s l h with
  | zero => rw [cycleR,shortLoop,same_issue]
  | succ j ih => rw [cycleR,shortLoop,same_issue,ih]

theorem equivalent (x : Input) : compute x = concise x := by
  unfold compute concise
  simp only [same_cycle]

/-- One row has a fixed prologue and three bounded field loops. -/
def setup (q : Nat) := cells q * (1+3*q)
def perPair (q : Nat) := 1 + 4 * (if eager q then 1 else 1+3*q)

theorem prepare_cost (x : Input) : setup (widthQ x) ≤ vertices x := by
  let q := widthQ x
  have e : 12 ≤ q := Nat.le_max_left _ _
  by_cases l : 12 < q
  · have h : 4*q+5 ≤ (vertices x).log2 := by unfold q widthQ rank at *;omega
    have k : 1+3*q ≤ 2^(q+2) := by
      have := Nat.lt_two_pow_self (n:=q)
      rw [Nat.pow_succ,Nat.pow_succ];omega
    have r : cells q ≤ 2^(3*q+3) := by
      unfold cells radix
      rw [←Nat.pow_add,←Nat.pow_add,show q+1+(q+1)+(q+1)=3*q+3 by omega]
      split <;> first | exact Nat.le_refl _ | exact Nat.zero_le _
    have d := Nat.mul_le_mul r k
    rw [←Nat.pow_add,show 3*q+3+(q+2)=4*q+5 by omega] at d
    exact Nat.le_trans d (Nat.le_trans (Nat.pow_le_pow_right (by decide) h)
      (Nat.log2_self_le (Nat.ne_of_gt (order_pos x))))
  · have a : eager q=false := by simp [eager];omega
    change cells q * _ ≤ _
    simp [cells,a]

theorem pair_cost (q : Nat) : perPair q ≤ 149 := by
  unfold perPair
  split
  · decide
  · next h => simp [eager] at h;omega

def ticksR (s : Runs) := weightR (fun _ z => z.ticks) s

theorem tick_charge (t : Transcript) : ticksR t.rows ≤ charge t := by
  apply Nat.le_trans _ (Nat.le_add_left _ _)
  unfold ticksR workR
  generalize t.rows = a
  induction a with
  | nil => exact Nat.le_refl _
  | cons p a ih =>
    simp only [weightR,map_cons,sum_cons] at ih ⊢
    apply Nat.add_le_add _ ih
    generalize p.2.trace = b
    induction b with
    | nil => exact Nat.le_refl _
    | cons e b hb =>
      simp only [map_cons,sum_cons]
      exact Nat.add_le_add (by omega) hb

def innerBudget (x : Input) :=
  setup (widthQ x) + perPair (widthQ x) * ticksR (compute x).rows

theorem priced_pay (x : Input) (ok : ConnectedRoot x) :
    let t := compute x
    let a := lastR t.rows
    yes x a.limit ∧ (∀ i, yes x i → a.limit ≤ i) ∧
    (∃ z, (a.limit,z) ∈ a.trace ∧ z.hits ≠ []) ∧
    charge t ≤ 1843557*vertices x ∧ innerBudget x ≤ 274689994*vertices x := by
  obtain ⟨v,m,u,_,k⟩ := compact_schedule x ok
  simp only [innerBudget,equivalent]
  have b := Nat.mul_le_mul (pair_cost (widthQ x)) (Nat.le_trans (tick_charge _) k)
  have := prepare_cost x
  exact ⟨v,m,u,k,by omega⟩
end Compact.Machine
#print axioms Compact.Machine.priced_pay
