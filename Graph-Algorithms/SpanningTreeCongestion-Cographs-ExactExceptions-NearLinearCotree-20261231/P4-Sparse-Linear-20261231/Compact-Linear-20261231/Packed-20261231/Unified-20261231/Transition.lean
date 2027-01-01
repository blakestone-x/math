import Sparse
namespace Compact.Engine
open List Packed
def State (D u : Tail) := (∃ U, u = qty U) ∧ (∃ W, White D u = qty W)
def offers (T : Int) (B : Bag) := B.map (fun v => T-v)
def sumT (a b : Tail) : Tail := fun t => a t + b t
def desk (A B : Bag) := qty (B++A)
def side (join light : Bool) (T : Int) (A B : Bag) (u : Tail) : Job :=
  let c := offers T B
  let w := White (desk A B) u
  let h := wall (B++A++c)
  if join then
    if light then sparse true true A (qty A) (sumT (qty c) w) h
    else sparse true false (B++c) u (qty (B++c)) h
  else
    if light then sparse false true A (qty A) u h
    else sparse false false B w (qty B) h

def residue (q : Nat) (join : Bool) (j : Job) := turn join (j.value q)
def pass (q : Nat) (join : Bool) (j : Job) : Bool :=
  join || decide (0 ≤ residue q join j j.h)
def child (q : Nat) (join : Bool) (A : Bag) (j : Job) :=
  if join then residue q join j else White (qty A) (residue q join j)

theorem colors {D U W : Bag} {h : Int} (s : White (qty D) (qty U) = qty W)
    (d : bound D h) : bound U h ∧ bound W h ∧ U.length+W.length=D.length := by
  have eq (t : Int) : qty D t = qty U t + qty W t := by
    have x := congrFun s t;unfold White at x;omega
  have high : qty D h = 0 := by
    obtain ⟨_,r,_,k⟩ := stable D
    rw [jumps D h (max h r) (by omega) (fun x m => .inl (d x m).2),k _ (by omega)]
  have low : qty D (-h) = D.length := by
    obtain ⟨l,_,k,_⟩ := stable D
    rw [←jumps D (min (-h) l) (-h) (by omega) (fun x m => .inr (d x m).1),k _ (by omega)]
  have p := eq h
  have := nonneg U h
  have := nonneg W h
  have v := eq (-h)
  have := count_bound U (-h)
  have := count_bound W (-h)
  obtain ⟨l,_,a,_⟩ := stable U
  obtain ⟨r,_,b,_⟩ := stable W
  have z := eq (min l r)
  rw [a _ (by omega),b _ (by omega)] at z
  have := count_bound D (min l r)
  have part (xs : Bag) (top : qty xs h = 0) (bot : qty xs (-h) = xs.length) : bound xs h := by
    intro x m
    obtain ⟨y,t,rfl⟩ := append_of_mem m
    rw [qplus,qty] at top bot
    rw [length_append,length_cons] at bot
    have := nonneg y h
    have := nonneg t h
    have := count_bound y (-h)
    have := count_bound t (-h)
    split at top <;> split at bot <;> omega
  exact ⟨part U (by omega) (by omega),part W (by omega) (by omega),by omega⟩

theorem sum_eq (x y : Bag) : sumT (qty x) (qty y) = qty (x++y) :=
  (funext (qplus x y)).symm

variable {A B U W : Bag} {u : Tail} {T : Int}

def Sized (l H : Nat) (j : Job) := Packed.Fits 0 4 H l j.x j.y

theorem resources (join light : Bool) (T : Int) (A B : Bag) (u : Tail)
    (s : State (desk A B) u) (H : Nat) (h : A.length+B.length ≤ H) :
    let j := side join light T A B u
    Legal j ∧ Sized (if light then A.length else B.length) H j := by
  obtain ⟨⟨U,rfl⟩,W,hw⟩ := s
  let c := offers T B
  let r := wall (B++A++c)
  have z := wall_ok (B++A++c)
  rw [bound_cat] at z
  obtain ⟨hu,hy,len⟩ := colors hw z.1
  rw [length_append] at len
  have k := (bound_cat _ _ _).mp z.1
  have lc : c.length = B.length := length_map _
  have data (d l : Bool) (x y e : Bag) (hx : bound x r) (he : bound y r)
      (hxy : e = if l then x else y) (n : Nat) (en : e.length ≤ 2*n)
      (hm : x.length+y.length ≤ 4*H) :
      Legal (sparse d l e (qty x) (qty y) r) ∧ Sized n H (sparse d l e (qty x) (qty y) r) := by
    have a := legal d l hx he hxy
    obtain ⟨f,g⟩ := sparse_cost d l a
    exact ⟨a,by unfold Sized Packed.Fits;rw [f];simp only [Nat.pow_zero,Nat.one_mul];omega⟩
  unfold side
  rw [hw]
  cases join <;> cases light <;> simp only [if_true, Bool.false_eq_true,if_false,sum_eq]
  · exact data false false W B B hy k.1 rfl _ (by omega) (by omega)
  · exact data false true A U A k.2 hu rfl _ (by omega) (by omega)
  · exact data true false U (B++c) (B++c) hu ((bound_cat _ _ _).mpr ⟨k.1,z.2⟩)
      rfl _ (by rw [length_append];omega) (by rw [length_append];omega)
  · exact data true true A (c++W) A k.2 ((bound_cat _ _ _).mpr ⟨z.2,hy⟩)
      rfl _ (by omega) (by rw [length_append];omega)

theorem local_law {d l : Bool} {xs : Bag} {a b : Tail} {h : Int}
    (q : Nat) (ok : Legal (sparse d l xs a b h)) :
    Law d a b (residue q d (sparse d l xs a b h)) :=
  turn_law (envelope q ok)

theorem give (q : Nat) (light : Bool) (T : Int)
    (h : White (desk A B) (qty U) = qty W) :
    let j := side true light T A B (qty U)
    Red (qty U) (qty (B++offers T B)) (residue q true j) := by
  have l := (resources true light T A B (qty U) ⟨⟨U,rfl⟩,W,h⟩ _ (Nat.le_refl _)).1
  cases light with
  | false =>
    simp only [side,if_true,Bool.false_eq_true,if_false] at l ⊢
    exact local_law q l
  | true =>
    simp only [side,if_true,h,sum_eq] at l ⊢
    obtain ⟨v,k⟩ := scan_exists (B++offers T B) U
    have z := unique_red (join_scan h k) (local_law q l)
    rw [←z];exact scan_red k

theorem take_law (q : Nat) (light : Bool) (T : Int)
    (h : White (desk A B) (qty U) = qty W) :
    let j := side false light T A B (qty U)
    Remainder (qty W) (qty B) (residue q false j) ∧
    (pass q false j ↔ Compact.Fits (qty B) (qty W)) := by
  intro j
  have l := (resources false light T A B (qty U) ⟨⟨U,rfl⟩,W,h⟩ _ (Nat.le_refl _)).1
  have a : Remainder (qty W) (qty B) (residue q false j) := by
    unfold j
    cases light with
    | false =>
      simp only [side,Bool.false_eq_true,if_false,h] at l ⊢
      exact local_law q l
    | true =>
      simp only [side,Bool.false_eq_true,if_false,if_true] at l ⊢
      rw [←h]
      apply (union_identity (A:=qty A) (by intro t;unfold desk;rw [qplus];omega)).mpr
      exact local_law q l
  have z := (bound_cat _ _ _).mp (wall_ok (B++A++offers T B))
  have k := (colors h z.1).2.1
  have b := ((bound_cat _ _ _).mp z.1).1
  have hh : j.h = wall (B++A++offers T B) := by cases light <;> rfl
  refine ⟨a,?_⟩
  simp only [pass,Bool.false_or,decide_eq_true_eq]
  rw [hh]
  exact valid_test (turn_flat k true) (turn_flat b true) a

def extend (d : Bool) (T : Int) (B : Bag) {D : Bag} (p : Plan D) : Plan (B++D) :=
  if d then .supply B (offers T B) p else .request B p

theorem project {D : Bag} (p : Plan D) (q : Nat) (join light : Bool) (T : Int)
    (s : State (desk A B) u) (eq : qty D = qty A) :
    let j := side join light T A B u
    let v := child q join A j
    (pass q join j → State (qty A) v) ∧
    (Accept q (extend join T B p) u (White (desk A B) u) ↔
      pass q join j ∧ Accept q p v (White (qty A) v)) := by
  obtain ⟨⟨U,rfl⟩,W,h⟩ := s
  cases join with
  | true =>
    let j := side true light T A B (qty U)
    have r := give q light T h
    obtain ⟨V,k⟩ := scan_exists (B++offers T B) U
    obtain ⟨Y,v⟩ := split_scan k
    obtain ⟨X,c⟩ := scan_exists (offers T B++W) A
    obtain ⟨Z,g⟩ := split_scan c
    rw [unique_red (scan_red c) (join_scan h k),unique_red (scan_red k) r] at g
    refine ⟨fun _ => ⟨⟨V,unique_red r (scan_red k)⟩,Z,g⟩,?_⟩
    change Accept q (.supply _ _ p) _ _ ↔ _
    rw [Accept,eq]
    constructor
    · rintro ⟨x,hx,m⟩
      rw [unique hx (ranges q (d:=true) r)] at m
      exact ⟨rfl,m⟩
    · exact fun m => ⟨_,ranges q (d:=true) r,m.2⟩
  | false =>
    let j := side false light T A B (qty U)
    obtain ⟨r,ok⟩ := take_law q light T h
    have e : White (qty A) (child q false A j) = residue q false j := by
      funext t; simp [child,White];omega
    constructor
    · intro y
      obtain ⟨Y,k⟩ := sufficient (ok.mp y) true
      obtain ⟨V,c⟩ := scan_exists Y A
      have b := unique_red (union_scan h k) (scan_red c)
      have z : residue q false j = qty Y := unique_rem r (pay_rem k)
      refine ⟨⟨V,?_⟩,Y,e.trans z⟩
      change White (qty A) (residue q false j) = _
      rw [z,b]
    · change Accept q (.request _ p) _ _ ↔ _
      rw [Accept,h,eq,e]
      constructor
      · rintro ⟨y,x,hx,m⟩
        rw [unique hx (ranges q (d:=false) r)] at m
        exact ⟨ok.mpr y,m⟩
      · exact fun m => ⟨ok.mp m.1,_,ranges q (d:=false) r,m.2⟩
end Compact.Engine
#print axioms Compact.Engine.resources
#print axioms Compact.Engine.project
