import AffineBearing
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Option
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

namespace F9Plane
abbrev F := QuadraticAlgebra (ZMod 3) (-1) 0
instance f9Irred : Fact (∀ r : ZMod 3, r ^ 2 ≠ (-1 : ZMod 3) + 0 * r) := ⟨by decide⟩
instance : Fintype F := Fintype.ofEquiv ((ZMod 3) × (ZMod 3)) (QuadraticAlgebra.equivProd (-1) 0).symm
def fn (tw : Bool) (m x : F) : F :=
  if tw && (m.re != 0 && m.im != 0) then m*x^3 else m*x
abbrev Point := F × F
abbrev Dir := Option F
abbrev Line := Dir × F
def inc (tw : Bool) (p : Point) (l : Line) : Prop :=
  match l.1 with
  | none => p.1 = l.2
  | some m => p.2 = fn tw m p.1 + l.2
instance (tw : Bool) : DecidableRel (inc tw) := fun p l => by
  cases l with
  | mk d b => cases d <;> unfold inc <;> infer_instance

theorem field_card : Fintype.card F = 9 := by decide
set_option maxHeartbeats 0 in
theorem fn_sub : ∀ (t : Bool) (m x y : F), fn t m (x-y) = fn t m x - fn t m y := by decide

set_option maxHeartbeats 0 in
theorem fn_noncollision : ∀ (t : Bool) (m n x : F), m ≠ n → x ≠ 0 → fn t m x ≠ fn t n x := by decide

theorem fn_diff_inj (tw : Bool) (m n : F) (hmn : m ≠ n) :
 Function.Injective (fun x => fn tw m x - fn tw n x) := by
  intro x y h
  by_contra hxy
  apply fn_noncollision tw m n (x-y) hmn (sub_ne_zero.mpr hxy)
  rw [fn_sub,fn_sub]
  linear_combination h

theorem slope_diff_inj (tw : Bool) (x y : F) (hxy : x ≠ y) :
 Function.Injective (fun m => fn tw m x - fn tw m y) := by
  intro m n h
  by_contra hmn
  apply fn_noncollision tw m n (x-y) hmn (sub_ne_zero.mpr hxy)
  simpa only [fn_sub] using h

open Finset

def through (tw : Bool) (p : Point) (d : Dir) : Line :=
  (d, match d with | none => p.1 | some m => p.2 - fn tw m p.1)

theorem through_inc (tw : Bool) (p : Point) (d : Dir) : inc tw p (through tw p d) := by
  cases d <;> simp [inc,through]

theorem through_unique (tw : Bool) (p : Point) (l : Line) (h : inc tw p l) :
    through tw p l.1 = l := by
  rcases l with ⟨d,b⟩
  cases d with
  | none => simpa [through,inc] using h
  | some m =>
    simp only [through,Prod.mk.injEq,true_and]
    change p.2 = fn tw m p.1 + b at h
    linear_combination h

theorem parallelThrough (tw : Bool) (p : Point) (l : Line) :
    ∃! m : Line, inc tw p m ∧ m.1 = l.1 := by
  refine ⟨through tw p l.1,⟨through_inc tw p _,rfl⟩,?_⟩
  intro m hm
  rw [← hm.2,through_unique tw p m hm.1]

theorem parallelDisjoint (tw : Bool) (p : Point) (l m : Line) (hl : inc tw p l)
    (hm : inc tw p m) (hd : l.1 = m.1) : l = m := by
  rw [← through_unique tw p l hl, ← through_unique tw p m hm,hd]

theorem join (tw : Bool) (p r : Point) (hne : p ≠ r) :
    ∃! l : Line, inc tw p l ∧ inc tw r l := by
  by_cases h : p.1 = r.1
  · refine ⟨through tw p none,⟨through_inc tw p none,?_⟩,?_⟩
    · exact h.symm
    · intro l hl
      have hdir : l.1 = none := by
        rcases l with ⟨d,b⟩
        cases d with
        | none => rfl
        | some m =>
          exfalso
          apply hne
          apply Prod.ext h
          have hp : p.2 = fn tw m p.1+b := hl.1
          have hr : r.2 = fn tw m r.1+b := hl.2
          rw [hp,hr,h]
      rw [← hdir,through_unique tw p l hl.1]
  · obtain ⟨m,hm⟩ := (Finite.injective_iff_surjective.1 (slope_diff_inj tw p.1 r.1 h)) (p.2-r.2)
    refine ⟨through tw p (some m),⟨through_inc tw p _,?_⟩,?_⟩
    · change r.2 = fn tw m r.1 + (p.2 - fn tw m p.1)
      linear_combination hm
    · intro l hl
      rcases l with ⟨d,b⟩
      cases d with
      | none =>
        have hp : p.1=b := hl.1
        have hr : r.1=b := hl.2
        exact False.elim (h (hp.trans hr.symm))
      | some n =>
        have hp : p.2 = fn tw n p.1+b := hl.1
        have hr : r.2 = fn tw n r.1+b := hl.2
        have hn : fn tw n p.1-fn tw n r.1 = p.2-r.2 := by linear_combination -hp+hr
        have hnm : n=m := slope_diff_inj tw p.1 r.1 h (hn.trans hm.symm)
        subst n
        exact (through_unique tw p (some m,b) hl.1).symm

theorem meet (tw : Bool) (l m : Line) (hd : l.1 ≠ m.1) :
    ∃! p : Point, inc tw p l ∧ inc tw p m := by
  rcases l with ⟨d,b⟩
  rcases m with ⟨e,c⟩
  cases d with
  | none =>
    cases e with
    | none => exact False.elim (hd rfl)
    | some n =>
      refine ⟨(b,fn tw n b+c),⟨rfl,rfl⟩,?_⟩
      intro p hp
      have hp0 : p.1=b := hp.1
      apply Prod.ext hp0
      have h : p.2 = fn tw n p.1+c := hp.2
      rw [hp0] at h
      exact h
  | some n =>
    cases e with
    | none =>
      refine ⟨(c,fn tw n c+b),⟨rfl,rfl⟩,?_⟩
      intro p hp
      have hp0 : p.1=c := hp.2
      apply Prod.ext hp0
      have h : p.2 = fn tw n p.1+b := hp.1
      rw [hp0] at h
      exact h
    | some k =>
      have hnk : n ≠ k := fun e => hd (congrArg some e)
      obtain ⟨x,hx⟩ := (Finite.injective_iff_surjective.1 (fn_diff_inj tw n k hnk)) (c-b)
      refine ⟨(x,fn tw n x+b),⟨rfl,?_⟩,?_⟩
      · change fn tw n x+b = fn tw k x+c
        linear_combination hx
      · intro p hp
        have hn : p.2=fn tw n p.1+b := hp.1
        have hk : p.2=fn tw k p.1+c := hp.2
        have hpx : fn tw n p.1 - fn tw k p.1 = c-b := by linear_combination -hn+hk
        have e : p.1=x := fn_diff_inj tw n k hnk (hpx.trans hx.symm)
        apply Prod.ext e
        simpa [e] using hn

def pointOn (tw : Bool) (l : Line) (x : F) : Point :=
  match l.1 with
  | none => (l.2,x)
  | some m => (x,fn tw m x + l.2)

theorem pointOn_inc (tw : Bool) (l : Line) (x : F) : inc tw (pointOn tw l x) l := by
  rcases l with ⟨d,b⟩
  cases d <;> rfl

theorem pointOn_injective (tw : Bool) (l : Line) : Function.Injective (pointOn tw l) := by
  rcases l with ⟨d,b⟩
  intro x y h
  cases d with
  | none => exact congrArg Prod.snd h
  | some m => exact congrArg Prod.fst h

theorem pointOn_surj (tw : Bool) (l : Line) (p : Point) (h : inc tw p l) :
    ∃ x, pointOn tw l x = p := by
  rcases l with ⟨d,b⟩
  cases d with
  | none => exact ⟨p.2,Prod.ext h.symm rfl⟩
  | some m => exact ⟨p.1,Prod.ext rfl h.symm⟩

theorem line_size (tw : Bool) (l : Line) :
    (univ.filter (fun p => decide (inc tw p l))).card = 9 := by
  have he : univ.filter (fun p => decide (inc tw p l)) = (univ : Finset F).image (pointOn tw l) := by
    ext p
    simp
    exact ⟨pointOn_surj tw l p,fun ⟨x,h⟩ => h ▸ pointOn_inc tw l x⟩
  rw [he,card_image_of_injective _ (pointOn_injective tw l),card_univ,field_card]

theorem point_size (tw : Bool) (p : Point) :
    (univ.filter (fun l => decide (inc tw p l))).card = 10 := by
  have he : univ.filter (fun l => decide (inc tw p l)) = (univ : Finset Dir).image (through tw p) := by
    ext l
    simp
    exact ⟨fun h => ⟨l.1,through_unique tw p l h⟩,fun ⟨d,h⟩ => h ▸ through_inc tw p d⟩
  have hi : Function.Injective (through tw p) := fun _ _ h => congrArg Prod.fst h
  rw [he,card_image_of_injective _ hi,card_univ,Fintype.card_option,field_card]

theorem class_size (l : Line) : (univ.filter (fun m : Line => m.1=l.1)).card = 9 := by
  have he : univ.filter (fun m : Line => m.1=l.1) = (univ : Finset F).image (fun b => (l.1,b)) := by
    ext m
    simp
    constructor
    · intro h
      exact ⟨m.2,Prod.ext h.symm rfl⟩
    · rintro ⟨b,rfl⟩
      rfl
  rw [he,card_image_of_injective _ (fun _ _ h => congrArg Prod.snd h),card_univ,field_card]

end F9Plane

namespace ParallelPappus
variable {K : Type*} [Field K]

def col (a b c : K × K) : Prop :=
  (b.1-a.1)*(c.2-a.2) = (b.2-a.2)*(c.1-a.1)

theorem horizontal_cross (a b A B : K) (X : K × K)
    (hab : a ≠ b) (h1 : col (a,0) (B,1) X) (h2 : col (b,0) (A,1) X) :
    B-a-A+b ≠ 0 ∧ X.2 = (b-a)/(B-a-A+b) ∧
      X.1 = a+(B-a)*((b-a)/(B-a-A+b)) := by
  unfold col at h1 h2
  simp only [sub_zero,one_mul] at h1 h2
  have hx : (B-a-A+b)*X.2 = b-a := by linear_combination h1-h2
  have hn : B-a-A+b ≠ 0 := by
    intro h
    rw [h,zero_mul] at hx
    exact hab (sub_eq_zero.mp hx.symm).symm
  have hy : X.2 = (b-a)/(B-a-A+b) := (eq_div_iff hn).2 (by simpa [mul_comm] using hx)
  refine ⟨hn,hy,?_⟩
  rw [← hy]
  linear_combination -h1

theorem horizontal_pappus (a b c A B C : K) (X Y Z : K × K)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hx1 : col (a,0) (B,1) X) (hx2 : col (b,0) (A,1) X)
    (hy1 : col (a,0) (C,1) Y) (hy2 : col (c,0) (A,1) Y)
    (hz1 : col (b,0) (C,1) Z) (hz2 : col (c,0) (B,1) Z) : col X Y Z := by
  obtain ⟨dx,xy,xx⟩ := horizontal_cross a b A B X hab hx1 hx2
  obtain ⟨dy,yy,yx⟩ := horizontal_cross a c A C Y hac hy1 hy2
  obtain ⟨dz,zy,zx⟩ := horizontal_cross b c B C Z hbc hz1 hz2
  unfold col
  rw [xx,xy,yx,yy,zx,zy]
  field_simp
  ring

theorem col_shear (m b s : K) (hs : s ≠ 0) (p q r : K × K) :
    col (p.1,(p.2-m*p.1-b)/s) (q.1,(q.2-m*q.1-b)/s) (r.1,(r.2-m*r.1-b)/s) ↔ col p q r := by
  unfold col
  dsimp only
  constructor
  · intro h
    field_simp [hs] at h
    linear_combination h
  · intro h
    field_simp [hs]
    linear_combination h

theorem col_swap (p q r : K × K) : col (p.2,p.1) (q.2,q.1) (r.2,r.1) ↔ col p q r := by
  unfold col
  exact eq_comm

end ParallelPappus

namespace F9Plane
open ParallelPappus

theorem ordinary_col (a b c : Point) (l : Line)
    (ha : inc false a l) (hb : inc false b l) (hc : inc false c l) : col a b c := by
  rcases l with ⟨d,k⟩
  cases d with
  | none =>
    have h1 : a.1=k := ha
    have h2 : b.1=k := hb
    have h3 : c.1=k := hc
    simp [col,h1,h2,h3]
  | some m =>
    have h1 : a.2=m*a.1+k := ha
    have h2 : b.2=m*b.1+k := hb
    have h3 : c.2=m*c.1+k := hc
    unfold col
    rw [h1,h2,h3]
    ring

theorem ordinary_join_col (a b c : Point) (hab : a ≠ b) (h : col a b c) :
    ∃ l : Line, inc false a l ∧ inc false b l ∧ inc false c l := by
  by_cases hx : a.1=b.1
  · have hy : b.2-a.2 ≠ 0 := by
      intro hzero
      exact hab (Prod.ext hx (sub_eq_zero.mp hzero).symm)
    unfold col at h
    rw [← hx,sub_self,zero_mul] at h
    have hcx : c.1=a.1 := sub_eq_zero.mp ((mul_eq_zero.mp h.symm).resolve_left hy)
    exact ⟨(none,a.1),rfl,hx.symm,hcx⟩
  · let m := (b.2-a.2)/(b.1-a.1)
    have hm : m*(b.1-a.1)=b.2-a.2 := div_mul_cancel₀ _ (sub_ne_zero.mpr (Ne.symm hx))
    have hmc : m*(c.1-a.1)=c.2-a.2 := by
      dsimp [m]
      rw [div_mul_eq_mul_div]
      apply (div_eq_iff (sub_ne_zero.mpr (Ne.symm hx))).2
      unfold col at h
      linear_combination -h
    refine ⟨(some m,a.2-m*a.1),?_,?_,?_⟩
    · change a.2=m*a.1+(a.2-m*a.1)
      ring
    · change b.2=m*b.1+(a.2-m*a.1)
      linear_combination -hm
    · change c.2=m*c.1+(a.2-m*a.1)
      linear_combination -hmc

def normalize (d : Dir) (u v : F) (p : Point) : Point :=
  match d with
  | none => (p.2,(p.1-u)/(v-u))
  | some m => (p.1,(p.2-m*p.1-u)/(v-u))

theorem normalize_injective (d : Dir) (u v : F) (h : u ≠ v) :
    Function.Injective (normalize d u v) := by
  have hden : v-u ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
  intro p q he
  cases d with
  | none =>
    have h2 : p.2=q.2 := congrArg Prod.fst he
    have h1 : (p.1-u)/(v-u) = (q.1-u)/(v-u) := congrArg Prod.snd he
    have h1' := (div_left_inj' hden).mp h1
    exact Prod.ext (sub_left_inj.mp h1') h2
  | some m =>
    have h1 : p.1=q.1 := by simpa only [normalize] using congrArg (fun x : Point => x.1) he
    have h2 : (p.2-m*p.1-u)/(v-u) = (q.2-m*q.1-u)/(v-u) := congrArg Prod.snd he
    have h2' := (div_left_inj' hden).mp h2
    rw [h1] at h2'
    exact Prod.ext h1 (by linear_combination h2')

theorem normalize_col (d : Dir) (u v : F) (h : u ≠ v) (p q r : Point) :
    col (normalize d u v p) (normalize d u v q) (normalize d u v r) ↔ col p q r := by
  have hden : v-u ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
  cases d with
  | none =>
    have hh := col_shear 0 u (v-u) hden (p.2,p.1) (q.2,q.1) (r.2,r.1)
    simpa [normalize,col_swap] using hh
  | some m => exact col_shear m u (v-u) hden p q r

theorem normalize_lower (d : Dir) (u v : F) (p : Point) (h : inc false p (d,u)) :
    (normalize d u v p).2 = 0 := by
  cases d with
  | none =>
    have hh : p.1=u := h
    simp [normalize,hh]
  | some m =>
    have hh : p.2=m*p.1+u := h
    simp [normalize,hh]

theorem normalize_upper (d : Dir) (u v : F) (h : u ≠ v) (p : Point) (hp : inc false p (d,v)) :
    (normalize d u v p).2 = 1 := by
  have hden : v-u ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
  cases d with
  | none =>
    have hh : p.1=v := hp
    simp [normalize,hh,hden]
  | some m =>
    have hh : p.2=m*p.1+v := hp
    simp [normalize,hh,hden]

theorem ordinary_pappus_parallel
    (d : Dir) (u v : F) (huv : u ≠ v) (a b c A B C X Y Z : Point)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) (hXY : X ≠ Y)
    (ha : inc false a (d,u)) (hb : inc false b (d,u)) (hc : inc false c (d,u))
    (hA : inc false A (d,v)) (hB : inc false B (d,v)) (hC : inc false C (d,v))
    (L1 L2 L3 L4 L5 L6 : Line)
    (h1 : inc false a L1 ∧ inc false B L1 ∧ inc false X L1)
    (h2 : inc false b L2 ∧ inc false A L2 ∧ inc false X L2)
    (h3 : inc false a L3 ∧ inc false C L3 ∧ inc false Y L3)
    (h4 : inc false c L4 ∧ inc false A L4 ∧ inc false Y L4)
    (h5 : inc false b L5 ∧ inc false C L5 ∧ inc false Z L5)
    (h6 : inc false c L6 ∧ inc false B L6 ∧ inc false Z L6) :
    ∃ L, inc false X L ∧ inc false Y L ∧ inc false Z L := by
  let f := normalize d u v
  have hf := normalize_injective d u v huv
  have hl : ∀ p, inc false p (d,u) → f p=((f p).1,0) := fun p hp => Prod.ext rfl (normalize_lower d u v p hp)
  have hr : ∀ p, inc false p (d,v) → f p=((f p).1,1) := fun p hp => Prod.ext rfl (normalize_upper d u v huv p hp)
  have hd : ∀ p q, inc false p (d,u) → inc false q (d,u) → p ≠ q → (f p).1 ≠ (f q).1 := by
    intro p q hp hq hneq e
    apply hneq (hf (Prod.ext e ?_))
    rw [(normalize_lower d u v p hp),(normalize_lower d u v q hq)]
  have hcol : ∀ p q r L, inc false p L → inc false q L → inc false r L → col (f p) (f q) (f r) := by
    intro p q r L hp hq hr
    exact (normalize_col d u v huv p q r).2 (ordinary_col p q r L hp hq hr)
  have h1' := hcol a B X L1 h1.1 h1.2.1 h1.2.2
  have h2' := hcol b A X L2 h2.1 h2.2.1 h2.2.2
  have h3' := hcol a C Y L3 h3.1 h3.2.1 h3.2.2
  have h4' := hcol c A Y L4 h4.1 h4.2.1 h4.2.2
  have h5' := hcol b C Z L5 h5.1 h5.2.1 h5.2.2
  have h6' := hcol c B Z L6 h6.1 h6.2.1 h6.2.2
  rw [hl a ha,hr B hB] at h1'
  rw [hl b hb,hr A hA] at h2'
  rw [hl a ha,hr C hC] at h3'
  rw [hl c hc,hr A hA] at h4'
  rw [hl b hb,hr C hC] at h5'
  rw [hl c hc,hr B hB] at h6'
  have hp := horizontal_pappus (f a).1 (f b).1 (f c).1 (f A).1 (f B).1 (f C).1
    (f X) (f Y) (f Z) (hd a b ha hb hab) (hd a c ha hc hac) (hd b c hb hc hbc)
    h1' h2' h3' h4' h5' h6'
  exact ordinary_join_col X Y Z hXY ((normalize_col d u v huv X Y Z).1 hp)

/-- Source incidence obstruction: Pappus cross-intersections for parallel base lines. -/
structure Failure (tw : Bool) where
  a : Point
  b : Point
  c : Point
  A : Point
  B : Point
  C : Point
  X : Point
  Y : Point
  Z : Point
  base : Line
  top : Line
  L1 : Line
  L2 : Line
  L3 : Line
  L4 : Line
  L5 : Line
  L6 : Line
  base_ne : base ≠ top
  base_par : base.1 = top.1
  hab : a ≠ b
  hac : a ≠ c
  hbc : b ≠ c
  hXY : X ≠ Y
  lower : inc tw a base ∧ inc tw b base ∧ inc tw c base
  upper : inc tw A top ∧ inc tw B top ∧ inc tw C top
  cross1 : inc tw a L1 ∧ inc tw B L1 ∧ inc tw X L1
  cross2 : inc tw b L2 ∧ inc tw A L2 ∧ inc tw X L2
  cross3 : inc tw a L3 ∧ inc tw C L3 ∧ inc tw Y L3
  cross4 : inc tw c L4 ∧ inc tw A L4 ∧ inc tw Y L4
  cross5 : inc tw b L5 ∧ inc tw C L5 ∧ inc tw Z L5
  cross6 : inc tw c L6 ∧ inc tw B L6 ∧ inc tw Z L6
  not_col : ∀ l, ¬(inc tw X l ∧ inc tw Y l ∧ inc tw Z l)

theorem ordinary_no_failure (f : Failure false) : False := by
  have hdiff : f.base.2 ≠ f.top.2 := fun h => f.base_ne (Prod.ext f.base_par h)
  have he1 : f.base = (f.base.1,f.base.2) := rfl
  have he2 : f.top = (f.base.1,f.top.2) := Prod.ext f.base_par.symm rfl
  obtain ⟨l,hl⟩ := ordinary_pappus_parallel f.base.1 f.base.2 f.top.2 hdiff
    f.a f.b f.c f.A f.B f.C f.X f.Y f.Z f.hab f.hac f.hbc f.hXY
    (he1 ▸ f.lower.1) (he1 ▸ f.lower.2.1) (he1 ▸ f.lower.2.2)
    (he2 ▸ f.upper.1) (he2 ▸ f.upper.2.1) (he2 ▸ f.upper.2.2)
    f.L1 f.L2 f.L3 f.L4 f.L5 f.L6 f.cross1 f.cross2 f.cross3 f.cross4 f.cross5 f.cross6
  exact f.not_col l hl

def i : F := ⟨0,1⟩

def witness : Failure true where
  a := (0,0)
  b := (1,0)
  c := (2,0)
  A := (0,1)
  B := (1,1)
  C := (i,1)
  X := (2,2)
  Y := (1+2*i,2+2*i)
  Z := (1+2*i,1+i)
  base := (some 0,0)
  top := (some 0,1)
  L1 := (some 1,0)
  L2 := (some 2,1)
  L3 := (some (2*i),0)
  L4 := (some 1,1)
  L5 := (some (1+2*i),2+i)
  L6 := (some 2,2)
  base_ne := by decide
  base_par := by decide
  hab := by decide
  hac := by decide
  hbc := by decide
  hXY := by decide
  lower := by decide
  upper := by decide
  cross1 := by decide
  cross2 := by decide
  cross3 := by decide
  cross4 := by decide
  cross5 := by decide
  cross6 := by decide
  not_col := by decide

def plane (tw : Bool) : AffineBearing.Plane Point Line Dir where
  inc := inc tw
  decInc := inferInstance
  cls := Prod.fst
  q := 9
  qpos := by decide
  pointCard := by rw [Fintype.card_prod,field_card]
  lineCard := by rw [Fintype.card_prod,Fintype.card_option,field_card]
  lineSize := line_size tw
  pointSize := point_size tw
  classSize := class_size
  join := join tw
  meet := meet tw
  parallelThrough := parallelThrough tw
  disjoint := parallelDisjoint tw

theorem graph_no_iso (e : (Point ⊕ Line) ≃ (Point ⊕ Line))
    (he : ∀ x y, (plane true).adj x y ↔ (plane false).adj (e x) (e y)) : False := by
  classical
  let P := plane true
  let Q := plane false
  let ep : Point → Point := fun p => Classical.choose (P.point_type_preserved Q rfl (by decide) e he p)
  let el : Line → Line := fun l => Classical.choose (P.line_type_preserved Q rfl (by decide) e he l)
  have hp : ∀ p, e (.inl p) = .inl (ep p) := fun p => Classical.choose_spec (P.point_type_preserved Q rfl (by decide) e he p)
  have hl : ∀ l, e (.inr l) = .inr (el l) := fun l => Classical.choose_spec (P.line_type_preserved Q rfl (by decide) e he l)
  have epi : Function.Injective ep := by
    intro x y h
    have hh : e (.inl x) = e (.inl y) := by rw [hp,hp,h]
    exact Sum.inl.inj (e.injective hh)
  have eli : Function.Injective el := by
    intro x y h
    have hh : e (.inr x) = e (.inr y) := by rw [hl,hl,h]
    exact Sum.inr.inj (e.injective hh)
  have els := Finite.injective_iff_surjective.1 eli
  have hi : ∀ p l, inc true p l ↔ inc false (ep p) (el l) := fun p l =>
    P.incidence_preserved Q e he p l (ep p) (el l) (hp p) (hl l)
  have hpar : ∀ l m : Line, l ≠ m → l.1=m.1 → (el l).1=(el m).1 := by
    intro l m hne hc
    have hh := (he (.inr l) (.inr m)).1 (show P.adj (.inr l) (.inr m) from ⟨hne,hc⟩)
    rw [hl,hl] at hh
    exact hh.2
  let f := witness
  have hno : ∀ l, ¬(inc false (ep f.X) l ∧ inc false (ep f.Y) l ∧ inc false (ep f.Z) l) := by
    intro l hh
    obtain ⟨m,hm⟩ := els l
    rw [← hm] at hh
    exact f.not_col m ⟨(hi _ _).2 hh.1,(hi _ _).2 hh.2.1,(hi _ _).2 hh.2.2⟩
  have htrip : ∀ a b c l, inc true a l ∧ inc true b l ∧ inc true c l →
      inc false (ep a) (el l) ∧ inc false (ep b) (el l) ∧ inc false (ep c) (el l) :=
    fun a b c l hh => ⟨(hi a l).1 hh.1,(hi b l).1 hh.2.1,(hi c l).1 hh.2.2⟩
  exact ordinary_no_failure {
    a := ep f.a
    b := ep f.b
    c := ep f.c
    A := ep f.A
    B := ep f.B
    C := ep f.C
    X := ep f.X
    Y := ep f.Y
    Z := ep f.Z
    base := el f.base
    top := el f.top
    L1 := el f.L1
    L2 := el f.L2
    L3 := el f.L3
    L4 := el f.L4
    L5 := el f.L5
    L6 := el f.L6
    base_ne := fun h => f.base_ne (eli h)
    base_par := hpar _ _ f.base_ne f.base_par
    hab := fun h => f.hab (epi h)
    hac := fun h => f.hac (epi h)
    hbc := fun h => f.hbc (epi h)
    hXY := fun h => f.hXY (epi h)
    lower := htrip _ _ _ _ f.lower
    upper := htrip _ _ _ _ f.upper
    cross1 := htrip _ _ _ _ f.cross1
    cross2 := htrip _ _ _ _ f.cross2
    cross3 := htrip _ _ _ _ f.cross3
    cross4 := htrip _ _ _ _ f.cross4
    cross5 := htrip _ _ _ _ f.cross5
    cross6 := htrip _ _ _ _ f.cross6
    not_col := hno }

theorem exact_sizes : Fintype.card Point = 81 ∧ Fintype.card Line = 90 ∧ Fintype.card (Point ⊕ Line) = 171 := by
  rw [Fintype.card_sum,Fintype.card_prod,Fintype.card_prod,Fintype.card_option,field_card]
  decide

theorem explicit_counterexample :
  (∀ t : Bool, ∀ x y : Point ⊕ Line, x ≠ y → ¬ (plane t).adj x y →
    ∃! z, (plane t).adj x z ∧ (plane t).adj z y) ∧
  (∃ e : (Point ⊕ Line) ≃ (Point ⊕ Line), ∀ x,
    Nonempty (AffineBearing.Plane.BearingIso (plane true) (plane false) x (e x))) ∧
  ¬ (∃ e : (Point ⊕ Line) ≃ (Point ⊕ Line),
    ∀ x y, (plane true).adj x y ↔ (plane false).adj (e x) (e y)) := by
  refine ⟨fun t => (plane t).nonadj_unique_common, (plane true).matching_bearing_multisets (plane false) rfl, ?_⟩
  rintro ⟨e,he⟩
  exact graph_no_iso e he

end F9Plane

#print axioms F9Plane.fn
#print axioms F9Plane.inc
#print axioms F9Plane.field_card
#print axioms F9Plane.fn_sub
#print axioms F9Plane.fn_noncollision
#print axioms F9Plane.fn_diff_inj
#print axioms F9Plane.slope_diff_inj
#print axioms F9Plane.through
#print axioms F9Plane.through_inc
#print axioms F9Plane.through_unique
#print axioms F9Plane.parallelThrough
#print axioms F9Plane.parallelDisjoint
#print axioms F9Plane.join
#print axioms F9Plane.meet
#print axioms F9Plane.pointOn
#print axioms F9Plane.pointOn_inc
#print axioms F9Plane.pointOn_injective
#print axioms F9Plane.pointOn_surj
#print axioms F9Plane.line_size
#print axioms F9Plane.point_size
#print axioms F9Plane.class_size
#print axioms ParallelPappus.col
#print axioms ParallelPappus.horizontal_cross
#print axioms ParallelPappus.horizontal_pappus
#print axioms ParallelPappus.col_shear
#print axioms ParallelPappus.col_swap
#print axioms F9Plane.ordinary_col
#print axioms F9Plane.ordinary_join_col
#print axioms F9Plane.normalize
#print axioms F9Plane.normalize_injective
#print axioms F9Plane.normalize_col
#print axioms F9Plane.normalize_lower
#print axioms F9Plane.normalize_upper
#print axioms F9Plane.ordinary_pappus_parallel
#print axioms F9Plane.ordinary_no_failure
#print axioms F9Plane.i
#print axioms F9Plane.witness
#print axioms F9Plane.plane
#print axioms F9Plane.graph_no_iso
#print axioms F9Plane.exact_sizes
#print axioms F9Plane.explicit_counterexample
#print axioms F9Plane.f9Irred
