import Mathlib.Tactic
namespace PecaComb
structure Quad where
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ
  deriving DecidableEq, Repr

def step (r : ℕ) (x : Quad) : Quad :=
  if x.b ≤ x.a ∧ x.c ≤ x.a ∧ x.d ≤ x.a then {x with a := x.a-r}
  else if x.a ≤ x.b ∧ x.c ≤ x.b ∧ x.d ≤ x.b then {x with b := x.b-r}
  else if x.a ≤ x.c ∧ x.b ≤ x.c ∧ x.d ≤ x.c then {x with c := x.c-r}
  else {x with d := x.d-r}

def run : ℕ → ℕ → Quad → Quad
  | 0, _, x => x
  | n+1,r,x => run n (r-2) (step r x)

def corner (q : ℕ) : Quad := ⟨16*q*q-1+3,16*q*q-1+2,16*q*q-1+1,16*q*q-1+0⟩
def inner (q : ℕ) : Quad := ⟨16*q*q-1+2,16*q*q-1+1,16*q*q-1+1,16*q*q-1+0⟩

theorem run_add (n m r : ℕ) (x : Quad) :
    run (n+m) r x = run m (r-2*n) (run n r x) := by
  induction n generalizing r x with
  | zero => simp [run]
  | succ n ih =>
    rw [show n+1+m = n+m+1 by omega]
    change run (n+m) (r-2) (step r x) = run m (r-2*(n+1)) (run n (r-2) (step r x))
    rw [ih]
    rw [show r-2-2*n = r-2*(n+1) by omega]

theorem step_a (r a b c d : ℕ) (hb : b≤a) (hc : c≤a) (hd : d≤a) :
    step r ⟨a,b,c,d⟩ = ⟨a-r,b,c,d⟩ := by simp [step,hb,hc,hd]
theorem step_b (r a b c d : ℕ) (ha : a<b) (hc : c≤b) (hd : d≤b) :
    step r ⟨a,b,c,d⟩ = ⟨a,b-r,c,d⟩ := by
  simp [step, Nat.not_le.mpr ha, Nat.le_of_lt ha,hc,hd]
theorem step_c (r a b c d : ℕ) (ha : a<c) (hb : b<c) (hd : d≤c) :
    step r ⟨a,b,c,d⟩ = ⟨a,b,c-r,d⟩ := by
  simp [step, Nat.not_le.mpr ha,Nat.not_le.mpr hb,Nat.le_of_lt ha,Nat.le_of_lt hb,hd]
theorem step_d (r a b c d : ℕ) (ha : a<d) (hb : b<d) (hc : c<d) :
    step r ⟨a,b,c,d⟩ = ⟨a,b,c,d-r⟩ := by
  simp [step, Nat.not_le.mpr ha,Nat.not_le.mpr hb,Nat.not_le.mpr hc]

theorem eight_step_block (L r a b c d : ℕ) (hr : 31≤r) (hL : 2*r≤L)
    (hab : b≤a) (hbc : c≤b) (hcd : d≤c)
    (hab' : a≤b+1) (hbc' : b≤c+1) (hcd' : c≤d+1) :
    run 8 r ⟨L+a,L+b,L+c,L+d⟩ =
      ⟨L+a-(2*r-14),L+b-(2*r-14),L+c-(2*r-14),L+d-(2*r-14)⟩ := by
  have h1 : step (r) ⟨L+a,L+b,L+c,L+d⟩ = ⟨(L+a)-(r),L+b,L+c,L+d⟩ := by
    apply step_a <;> omega
  have h2 : step (r-2) ⟨(L+a)-(r),L+b,L+c,L+d⟩ = ⟨(L+a)-(r),(L+b)-(r-2),L+c,L+d⟩ := by
    apply step_b <;> omega
  have h3 : step (r-4) ⟨(L+a)-(r),(L+b)-(r-2),L+c,L+d⟩ = ⟨(L+a)-(r),(L+b)-(r-2),(L+c)-(r-4),L+d⟩ := by
    apply step_c <;> omega
  have h4 : step (r-6) ⟨(L+a)-(r),(L+b)-(r-2),(L+c)-(r-4),L+d⟩ = ⟨(L+a)-(r),(L+b)-(r-2),(L+c)-(r-4),(L+d)-(r-6)⟩ := by
    apply step_d <;> omega
  have h5 : step (r-8) ⟨(L+a)-(r),(L+b)-(r-2),(L+c)-(r-4),(L+d)-(r-6)⟩ = ⟨(L+a)-(r),(L+b)-(r-2),(L+c)-(r-4),((L+d)-(r-6))-(r-8)⟩ := by
    apply step_d <;> omega
  have h6 : step (r-10) ⟨(L+a)-(r),(L+b)-(r-2),(L+c)-(r-4),((L+d)-(r-6))-(r-8)⟩ = ⟨(L+a)-(r),(L+b)-(r-2),((L+c)-(r-4))-(r-10),((L+d)-(r-6))-(r-8)⟩ := by
    apply step_c <;> omega
  have h7 : step (r-12) ⟨(L+a)-(r),(L+b)-(r-2),((L+c)-(r-4))-(r-10),((L+d)-(r-6))-(r-8)⟩ = ⟨(L+a)-(r),((L+b)-(r-2))-(r-12),((L+c)-(r-4))-(r-10),((L+d)-(r-6))-(r-8)⟩ := by
    apply step_b <;> omega
  have h8 : step (r-14) ⟨(L+a)-(r),((L+b)-(r-2))-(r-12),((L+c)-(r-4))-(r-10),((L+d)-(r-6))-(r-8)⟩ = ⟨((L+a)-(r))-(r-14),((L+b)-(r-2))-(r-12),((L+c)-(r-4))-(r-10),((L+d)-(r-6))-(r-8)⟩ := by
    apply step_a <;> omega
  simp only [run]
  rw [h1]
  have hr2 : r-2-2=r-4 := by omega
  rw [h2,hr2,h3]
  rw [show r-4-2 = r-6 by omega, h4]
  rw [show r-6-2 = r-8 by omega, h5]
  rw [show r-8-2 = r-10 by omega, h6]
  rw [show r-10-2 = r-12 by omega, h7]
  rw [show r-12-2 = r-14 by omega, h8]
  congr 1 <;> omega
theorem block_reduces (q a b c d : ℕ) (hq : 1≤q)
    (hab : b≤a) (hbc : c≤b) (hcd : d≤c)
    (hab' : a≤b+1) (hbc' : b≤c+1) (hcd' : c≤d+1) :
    run 8 (16*(q+1)-1)
      ⟨16*(q+1)*(q+1)-1+a,16*(q+1)*(q+1)-1+b,
       16*(q+1)*(q+1)-1+c,16*(q+1)*(q+1)-1+d⟩ =
      ⟨16*q*q-1+a,16*q*q-1+b,16*q*q-1+c,16*q*q-1+d⟩ := by
  have hsq : 16*(q+1)*(q+1)=16*q*q+32*q+16 := by ring
  have hq2 : 16≤16*q*q := by nlinarith
  rw [eight_step_block (16*(q+1)*(q+1)-1) (16*(q+1)-1) a b c d
    (by omega) (by omega) hab hbc hcd hab' hbc' hcd']
  congr 1 <;> omega

theorem corner_reduces (q : ℕ) (hq : 1≤q) :
    run 8 (16*(q+1)-1) (corner (q+1)) = corner q :=
  block_reduces q 3 2 1 0 hq (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

theorem inner_reduces (q : ℕ) (hq : 1≤q) :
    run 8 (16*(q+1)-1) (inner (q+1)) = inner q :=
  block_reduces q 2 1 1 0 hq (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

theorem corner_final (q : ℕ) (hq : 1≤q) :
    run (8*q) (16*q-1) (corner q) = ⟨2,1,0,0⟩ := by
  induction q with
  | zero => omega
  | succ q ih =>
    by_cases h : q=0
    · subst q; decide
    · have hp : 1≤q := by omega
      rw [show 8*(q+1)=8+8*q by omega,run_add,corner_reduces q hp]
      rw [show 16*(q+1)-1-2*8=16*q-1 by omega]
      exact ih hp

theorem inner_final (q : ℕ) (hq : 1≤q) :
    run (8*q) (16*q-1) (inner q) = ⟨1,0,0,0⟩ := by
  induction q with
  | zero => omega
  | succ q ih =>
    by_cases h : q=0
    · subst q; decide
    · have hp : 1≤q := by omega
      rw [show 8*(q+1)=8+8*q by omega,run_add,inner_reduces q hp]
      rw [show 16*(q+1)-1-2*8=16*q-1 by omega]
      exact ih hp
def bag (x : Quad) : Multiset ℕ := {x.a}+{x.b}+{x.c}+{x.d}

def GreedyStep (r : ℕ) (X Y : Multiset ℕ) : Prop :=
  ∃ v∈X, (∀ w∈X,w≤v) ∧ Y = (v-r) ::ₘ X.erase v

theorem greedyStep_unique {r : ℕ} {X Y Z : Multiset ℕ}
    (hy : GreedyStep r X Y) (hz : GreedyStep r X Z) : Y=Z := by
  obtain ⟨v,hv,hmax,rfl⟩ := hy
  obtain ⟨u,hu,humax,rfl⟩ := hz
  have he : v=u := le_antisymm (humax v hv) (hmax u hu)
  rw [he]

theorem erase_insert_bag (r v : ℕ) (s : Multiset ℕ) :
    {v-r}+s = (v-r) ::ₘ ({v}+s).erase v := by
  rw [Multiset.singleton_add, Multiset.singleton_add, Multiset.erase_cons_head]

theorem step_realizes_greedy (r : ℕ) (x : Quad) :
    GreedyStep r (bag x) (bag (step r x)) := by
  rcases x with ⟨a,b,c,d⟩
  unfold step
  split
  next h =>
    refine ⟨a,by simp [bag], ?_,?_⟩
    · intro w hw
      simp [bag] at hw
      simp at h
      rcases hw with ((ha|hb)|hc)|hd <;> omega
    · simp only [bag]
      have e : ({a}:Multiset ℕ)+{b}+{c}+{d} = {a}+({b}+{c}+{d}) := by ac_rfl
      rw [e]
      calc
        _ = {a-r}+({b}+{c}+{d}) := by ac_rfl
        _ = _ := erase_insert_bag r a _
  next h =>
    split
    next hb =>
      refine ⟨b,by simp [bag], ?_,?_⟩
      · intro w hw
        simp [bag] at hw
        simp at hb
        rcases hw with ((ha|hb')|hc)|hd <;> omega
      · simp only [bag]
        have e : ({a}:Multiset ℕ)+{b}+{c}+{d} = {b}+({a}+{c}+{d}) := by ac_rfl
        rw [e]
        calc
          _ = {b-r}+({a}+{c}+{d}) := by ac_rfl
          _ = _ := erase_insert_bag r b _
    next hb =>
      split
      next hc =>
        refine ⟨c,by simp [bag], ?_,?_⟩
        · intro w hw
          simp [bag] at hw
          simp at hc
          rcases hw with ((ha|hb')|hc')|hd <;> omega
        · simp only [bag]
          have e : ({a}:Multiset ℕ)+{b}+{c}+{d} = {c}+({a}+{b}+{d}) := by ac_rfl
          rw [e]
          calc
            _ = {c-r}+({a}+{b}+{d}) := by ac_rfl
            _ = _ := erase_insert_bag r c _
      next hc =>
        refine ⟨d,by simp [bag], ?_,?_⟩
        · intro w hw
          simp [bag] at hw
          simp at h hb hc
          rcases hw with ((ha|hb')|hc')|hd <;> omega
        · simp only [bag]
          have e : ({a}:Multiset ℕ)+{b}+{c}+{d} = {d}+({a}+{b}+{c}) := by ac_rfl
          rw [e]
          calc
            _ = {d-r}+({a}+{b}+{c}) := by ac_rfl
            _ = _ := erase_insert_bag r d _

def GreedyRun : ℕ → ℕ → Multiset ℕ → Multiset ℕ → Prop
  | 0,_,X,Y => X=Y
  | n+1,r,X,Y => ∃ Z, GreedyStep r X Z ∧ GreedyRun n (r-2) Z Y

theorem greedyRun_bag_unique (n r : ℕ) (x : Quad) (Y : Multiset ℕ)
    (h : GreedyRun n r (bag x) Y) : Y=bag (run n r x) := by
  induction n generalizing r x Y with
  | zero => exact h.symm
  | succ n ih =>
    obtain ⟨Z,hZ,hY⟩ := h
    have he := greedyStep_unique hZ (step_realizes_greedy r x)
    subst Z
    exact ih (r-2) (step r x) Y hY

theorem all_corner_greedy_fail (q : ℕ) (hq : 1≤q) (Y : Multiset ℕ)
    (h : GreedyRun (8*q) (16*q-1) (bag (corner q)) Y) : Y=bag ⟨2,1,0,0⟩ := by
  rw [greedyRun_bag_unique _ _ _ _ h,corner_final q hq]
theorem all_inner_greedy_fail (q : ℕ) (hq : 1≤q) (Y : Multiset ℕ)
    (h : GreedyRun (8*q) (16*q-1) (bag (inner q)) Y) : Y=bag ⟨1,0,0,0⟩ := by
  rw [greedyRun_bag_unique _ _ _ _ h,inner_final q hq]
def odds (q : ℕ) : Multiset ℕ := ((List.range (8*q)).map (fun x=>2*x+1) : List ℕ)

theorem odds_next (q : ℕ) :
    odds (q+1) = odds q +
      ({16*q+1}+{16*q+3}+{16*q+5}+{16*q+7}+{16*q+9}+{16*q+11}+{16*q+13}+{16*q+15}) := by
  unfold odds
  rw [show 8*(q+1)=8*q+8 by omega, List.range_add,List.map_append, ← Multiset.coe_add]
  congr 1
  rw [List.map_map,show List.range 8=[0,1,2,3,4,5,6,7] by decide]
  simp only [List.map_cons,List.map_nil,Function.comp_apply]
  have e (n : ℕ) : 2*(8*q+n)+1 =16*q+2*n+1 := by omega
  simp only [e]
  norm_num
  rfl

theorem capacity_partition (q : ℕ) (hq : 1≤q) :
    ∃ A B C D : Multiset ℕ, A+B+C+D=odds q ∧
      A.sum=16*q*q ∧ B.sum=16*q*q-1 ∧ C.sum=16*q*q ∧ D.sum=16*q*q+1 := by
  induction q with
  | zero => omega
  | succ q ih =>
    by_cases h : q=0
    · subst q
      refine ⟨{13,3},{15},{11,5},{9,7,1}, ?_⟩
      decide
    · obtain ⟨A,B,C,D,he,hA,hB,hC,hD⟩ := ih (by omega)
      let a : Multiset ℕ := {16*q+1}+{16*q+15}
      let b : Multiset ℕ := {16*q+3}+{16*q+13}
      let c : Multiset ℕ := {16*q+5}+{16*q+11}
      let d : Multiset ℕ := {16*q+7}+{16*q+9}
      have hss : 16*(q+1)*(q+1)=16*q*q+32*q+16 := by ring
      have hp : 0<16*q*q := by positivity
      refine ⟨A+a,B+b,C+c,D+d,?_,?_,?_,?_,?_⟩
      · rw [odds_next,← he]
        simp only [a,b,c,d]
        ac_rfl
      · simp [a,Multiset.sum_add,hA]; omega
      · simp [b,Multiset.sum_add,hB]; omega
      · simp [c,Multiset.sum_add,hC]; omega
      · simp [d,Multiset.sum_add,hD]; omega

theorem odd_capacity_sum (r : ℕ) : (∑ i∈Finset.range r, (2*i+1))=r*r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Finset.sum_range_succ,ih]
    ring

theorem insufficient_capacity (q : ℕ) (hq : 1≤q) :
    (∑ i∈Finset.range (8*q), (2*i+1)) < 4*(16*q*q+8*q-(8*q-1)) := by
  rw [odd_capacity_sum]
  have h2 : 16*q*q+8*q-(8*q-1)=16*q*q+1 := by omega
  rw [h2]
  nlinarith
end PecaComb

#print axioms PecaComb.run_add
#print axioms PecaComb.eight_step_block
#print axioms PecaComb.block_reduces
#print axioms PecaComb.corner_reduces
#print axioms PecaComb.inner_reduces
#print axioms PecaComb.corner_final
#print axioms PecaComb.inner_final
#print axioms PecaComb.greedyStep_unique
#print axioms PecaComb.step_realizes_greedy
#print axioms PecaComb.greedyRun_bag_unique
#print axioms PecaComb.all_corner_greedy_fail
#print axioms PecaComb.all_inner_greedy_fail
#print axioms PecaComb.odds_next
#print axioms PecaComb.capacity_partition
#print axioms PecaComb.odd_capacity_sum
#print axioms PecaComb.insufficient_capacity
