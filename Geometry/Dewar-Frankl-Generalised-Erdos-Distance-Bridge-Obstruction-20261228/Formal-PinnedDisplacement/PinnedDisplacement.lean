import Mathlib.Data.Int.Interval
import Mathlib.Data.Int.GCD
import Mathlib.Data.Nat.Log
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Tactic
namespace PinnedDisplacement

abbrev Vec := ℤ × ℤ
def add (x y : Vec) : Vec := (x.1+y.1,x.2+y.2)
def sub (x y : Vec) : Vec := (x.1-y.1,x.2-y.2)
def scale (k : ℤ) (x : Vec) : Vec := (k*x.1,k*x.2)
def rot (x : Vec) : Vec := (-x.2,x.1)
def dot (x y : Vec) : ℤ := x.1*y.1+x.2*y.2
def normSq (x : Vec) : ℤ := dot x x
def det (x y : Vec) : ℤ := x.1*y.2-x.2*y.1

theorem equal_norm_orthogonal (u w : Vec) :
  normSq u = normSq w ↔ dot (sub u w) (add u w) = 0 := by
  dsimp [normSq,dot,sub,add]
  constructor <;> intro h <;> nlinarith

theorem endpoint_equation (A B u w : Vec) (h : normSq u = normSq w) :
    normSq (sub A u) = normSq (sub B w) ↔
    dot (sub A B) (add u w) + dot (add A B) (sub u w) = normSq A - normSq B := by
  dsimp [normSq,dot,sub,add] at *
  constructor <;> intro h' <;> nlinarith

theorem determinant_identity (A B : Vec) :
    det (rot (sub A B)) (add A B) = -(normSq A - normSq B) := by
  dsimp [det,rot,sub,add,normSq,dot]
  ring

theorem primitive_orthogonal (a s : Vec) (hg : Int.gcd a.1 a.2 = 1)
    (h : dot a s = 0) : ∃ k : ℤ, s = scale k (rot a) := by
  have hb := Int.gcd_eq_gcd_ab a.1 a.2
  rw [hg] at hb
  norm_num at hb
  let m := Int.gcdA a.1 a.2
  let n := Int.gcdB a.1 a.2
  have hbez : a.1*m+a.2*n = 1 := hb.symm
  let k := m*s.2 - n*s.1
  refine ⟨k,Prod.ext ?_ ?_⟩
  · dsimp [scale,rot,k,dot] at *
    linear_combination m*h - s.1*hbez
  · dsimp [scale,rot,k,dot] at *
    linear_combination n*h - s.2*hbez

theorem primitive_representation (u w : Vec) (h : normSq u = normSq w)
    (hd : sub u w ≠ (0,0)) :
    ∃ (a : Vec) (l k : ℤ), Int.gcd a.1 a.2 = 1 ∧ l ≠ 0 ∧
      sub u w = scale l a ∧ add u w = scale k (rot a) := by
  let d := sub u w
  have hd' : d.1 ≠ 0 ∨ d.2 ≠ 0 := by
    by_contra! hh
    exact hd (Prod.ext hh.1 hh.2)
  have hg : 0 < Int.gcd d.1 d.2 := by
    rcases hd' with hh | hh
    · exact Int.gcd_pos_of_ne_zero_left _ hh
    · exact Int.gcd_pos_of_ne_zero_right _ hh
  obtain ⟨x,y,hgxy,hx,hy⟩ := Int.exists_gcd_one hg
  let a : Vec := (x,y)
  let l : ℤ := Int.gcd d.1 d.2
  have hl : l ≠ 0 := by dsimp [l]; exact_mod_cast hg.ne'
  have he : d = scale l a := by
    apply Prod.ext <;> dsimp [scale,a,l] <;> linarith [hx,hy]
  have hh := (equal_norm_orthogonal u w).mp h
  change dot d (add u w) = 0 at hh
  rw [he] at hh
  have hmul : l * dot a (add u w) = 0 := by
    dsimp [dot,scale] at *
    nlinarith
  have hdot : dot a (add u w) = 0 := (mul_eq_zero.mp hmul).resolve_left hl
  obtain ⟨k,hk⟩ := primitive_orthogonal a (add u w) hgxy hdot
  exact ⟨a,l,k,hgxy,hl,he,hk⟩

def coefK (A B a : Vec) : ℤ := dot (sub A B) (rot a)
def coefL (A B a : Vec) : ℤ := dot (add A B) a

theorem parameter_equation (A B u w a : Vec) (l k : ℤ)
    (h : normSq u = normSq w) (h' : normSq (sub A u) = normSq (sub B w))
    (hd : sub u w = scale l a) (hs : add u w = scale k (rot a)) :
    k*coefK A B a+l*coefL A B a = normSq A-normSq B := by
  have he := (endpoint_equation A B u w h).mp h'
  rw [hd,hs] at he
  dsimp [dot,scale,coefK,coefL] at *
  nlinarith

def weights (A B : Vec) (l k : ℤ) : Vec :=
    (k*(A.2-B.2)+l*(A.1+B.1),-k*(A.1-B.1)+l*(A.2+B.2))

theorem weight_equation (A B a : Vec) (l k : ℤ) :
    dot (weights A B l k) a = k*coefK A B a+l*coefL A B a := by
  dsimp [dot,weights,coefK,coefL,sub,add,rot]
  ring

theorem weights_nonzero (A B : Vec) (l k : ℤ)
    (h : normSq A ≠ normSq B) (hn : l ≠ 0 ∨ k ≠ 0) :
    weights A B l k ≠ (0,0) := by
  intro he
  have h1 := congrArg Prod.fst he
  have h2 := congrArg Prod.snd he
  dsimp [weights] at h1 h2
  have hl : l*(normSq A-normSq B) = 0 := by
    dsimp [normSq,dot]
    linear_combination (A.1-B.1)*h1 + (A.2-B.2)*h2
  have hk : k*(normSq A-normSq B) = 0 := by
    dsimp [normSq,dot]
    linear_combination (A.2+B.2)*h1 - (A.1+B.1)*h2
  have hn' : normSq A-normSq B ≠ 0 := sub_ne_zero.mpr h
  exact hn.elim (fun hh => hh ((mul_eq_zero.mp hl).resolve_right hn'))
    (fun hh => hh ((mul_eq_zero.mp hk).resolve_right hn'))

noncomputable def ints (R : ℕ) : Finset ℤ := Finset.Icc (-(R:ℤ)) R
noncomputable def box (R : ℕ) : Finset Vec := (ints R).product (ints R)
abbrev Param := Vec × ℤ × ℤ
noncomputable def candidates (R L : ℕ) : Finset Param := (box R).product ((ints L).product (ints L))
noncomputable def solutions (A B : Vec) (R L : ℕ) : Finset Param :=
  (candidates R L).filter (fun p =>
    p.2.2 * coefK A B p.1 + p.2.1 * coefL A B p.1 = normSq A - normSq B)

theorem card_ints (R : ℕ) : (ints R).card = 2*R+1 := by
  rw [ints, Int.card_Icc]
  omega

theorem card_box (R : ℕ) : (box R).card = (2*R+1)^2 := by
  rw [box,Finset.product_eq_sprod,Finset.card_product,card_ints]
  ring

theorem mem_solutions (A B : Vec) (R L : ℕ) (p : Param) :
    p ∈ solutions A B R L ↔
      p.1 ∈ box R ∧ p.2.1 ∈ ints L ∧ p.2.2 ∈ ints L ∧
      p.2.2 * coefK A B p.1 + p.2.1 * coefL A B p.1 = normSq A - normSq B := by
  simp only [solutions,candidates,Finset.mem_filter,Finset.product_eq_sprod,Finset.mem_product]
  tauto

def projectA (A B : Vec) (p : Param) : Vec × ℤ :=
  (p.1, if coefK A B p.1 ≠ 0 then p.2.1 else p.2.2)

def projectLK (A B : Vec) (p : Param) : (ℤ × ℤ) × ℤ :=
  (p.2, if (weights A B p.2.1 p.2.2).1 ≠ 0 then p.1.2 else p.1.1)

theorem first_injection (A B : Vec) (R L : ℕ) (h : normSq A ≠ normSq B) :
    (solutions A B R L : Set Param).InjOn (projectA A B) := by
  intro p hp q hq he
  obtain ⟨a,l,k⟩ := p
  obtain ⟨b,m,j⟩ := q
  have hpa := (mem_solutions A B R L (a,l,k)).mp hp
  have hqa := (mem_solutions A B R L (b,m,j)).mp hq
  have hab := congrArg Prod.fst he
  change a=b at hab
  subst b
  have hsecond := congrArg Prod.snd he
  dsimp [projectA] at hsecond
  rcases hpa with ⟨_,_,_,hpa⟩
  rcases hqa with ⟨_,_,_,hqa⟩
  dsimp at hpa hqa
  by_cases hk : coefK A B a ≠ 0
  · simp [hk] at hsecond
    subst m
    have hh : (k-j)*coefK A B a = 0 := by nlinarith
    have hkj := sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right hk)
    subst j
    rfl
  · simp only [not_ne_iff.mp hk, mul_zero,zero_add] at hpa hqa
    have hl : coefL A B a ≠ 0 := by
      intro heq
      rw [heq,mul_zero] at hpa
      exact h (sub_eq_zero.mp hpa.symm)
    simp [hk] at hsecond
    subst j
    have hh : (l-m)*coefL A B a = 0 := by nlinarith
    have hlm := sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right hl)
    subst m
    rfl

theorem second_injection (A B : Vec) (R L : ℕ) (h : normSq A ≠ normSq B) :
    (solutions A B R L : Set Param).InjOn (projectLK A B) := by
  intro p hp q hq he
  obtain ⟨⟨x,y⟩,l,k⟩ := p
  obtain ⟨⟨x',y'⟩,m,j⟩ := q
  have hpa := (mem_solutions A B R L ((x,y),l,k)).mp hp
  have hqa := (mem_solutions A B R L ((x',y'),m,j)).mp hq
  have hz := congrArg Prod.fst he
  change (l,k)=(m,j) at hz
  have hlm := congrArg Prod.fst hz
  have hkj := congrArg Prod.snd hz
  dsimp at hlm hkj
  subst m; subst j
  have hsecond := congrArg Prod.snd he
  dsimp [projectLK] at hsecond
  rcases hpa with ⟨_,_,_,hpa⟩
  rcases hqa with ⟨_,_,_,hqa⟩
  dsimp at hpa hqa
  have hw1 : dot (weights A B l k) (x,y) = normSq A-normSq B :=
    (weight_equation A B (x,y) l k).trans hpa
  have hw2 : dot (weights A B l k) (x',y') = normSq A-normSq B :=
    (weight_equation A B (x',y') l k).trans hqa
  have hn : weights A B l k ≠ (0,0) := by
    intro hh
    rw [hh] at hw1
    simp [dot] at hw1
    exact h (sub_eq_zero.mp hw1.symm)
  dsimp [dot] at hw1 hw2
  by_cases hfirst : (weights A B l k).1 ≠ 0
  · simp [hfirst] at hsecond
    subst y'
    have hh : (weights A B l k).1*(x-x') = 0 := by nlinarith
    have hxx := sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left hfirst)
    subst x'
    rfl
  · have hfirst' := not_ne_iff.mp hfirst
    have hlast : (weights A B l k).2 ≠ 0 := by
      intro hh
      exact hn (Prod.ext hfirst' hh)
    simp [hfirst] at hsecond
    subst x'
    have hh : (weights A B l k).2*(y-y') = 0 := by nlinarith
    have hyy := sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left hlast)
    subst y'
    rfl

theorem shell_bound (A B : Vec) (R L : ℕ) (h : normSq A ≠ normSq B) :
    (solutions A B R L).card ≤ min ((2*R+1)^2*(2*L+1)) ((2*L+1)^2*(2*R+1)) := by
  have h1 : (solutions A B R L).card ≤ ((box R).product (ints L)).card := by
    apply Finset.card_le_card_of_injOn (projectA A B) _ (first_injection A B R L h)
    intro p hp
    have hh := (mem_solutions A B R L p).mp hp
    change projectA A B p ∈ (box R).product (ints L)
    simp only [projectA,Finset.product_eq_sprod,Finset.mem_product]
    exact ⟨hh.1,by split <;> tauto⟩
  have h2 : (solutions A B R L).card ≤ (((ints L).product (ints L)).product (ints R)).card := by
    apply Finset.card_le_card_of_injOn (projectLK A B) _ (second_injection A B R L h)
    intro p hp
    have hh := (mem_solutions A B R L p).mp hp
    have ha : p.1.1 ∈ ints R ∧ p.1.2 ∈ ints R := Finset.mem_product.mp hh.1
    change projectLK A B p ∈ ((ints L).product (ints L)).product (ints R)
    simp only [projectLK,Finset.product_eq_sprod,Finset.mem_product]
    exact ⟨⟨hh.2.1,hh.2.2.1⟩,by split <;> tauto⟩
  rw [Finset.product_eq_sprod,Finset.card_product,card_box,card_ints] at h1
  simp only [Finset.product_eq_sprod,Finset.card_product,card_ints] at h2
  exact le_min h1 (by simpa [pow_two] using h2)

def pairOf (p : Param) : Vec × Vec :=
  let d := scale p.2.1 p.1
  let s := scale p.2.2 (rot p.1)
  (((s.1+d.1)/2,(s.2+d.2)/2),((s.1-d.1)/2,(s.2-d.2)/2))

theorem reconstruction (u w a : Vec) (l k : ℤ)
    (hd : sub u w = scale l a) (hs : add u w = scale k (rot a)) :
    pairOf (a,l,k) = (u,w) := by
  dsimp [pairOf]
  rw [← hd,← hs]
  apply Prod.ext <;> apply Prod.ext <;> dsimp [sub,add] <;> omega

noncomputable def shellPairs (A B : Vec) (M R L : ℕ) : Finset (Vec × Vec) := by
  classical
  exact ((box M).product (box M)).filter (fun p =>
    normSq p.1 = normSq p.2 ∧ normSq (sub A p.1) = normSq (sub B p.2) ∧
    ∃ a ∈ box R, ∃ l ∈ ints L, ∃ k ∈ ints L,
      sub p.1 p.2 = scale l a ∧ add p.1 p.2 = scale k (rot a))

theorem actual_shell_bound (A B : Vec) (M R L : ℕ) (h : normSq A ≠ normSq B) :
    (shellPairs A B M R L).card ≤ min ((2*R+1)^2*(2*L+1)) ((2*L+1)^2*(2*R+1)) := by
  classical
  have hsub : shellPairs A B M R L ⊆ (solutions A B R L).image pairOf := by
    intro p hp
    simp only [shellPairs,Finset.mem_filter] at hp
    obtain ⟨_,he,he',a,ha,l,hl,k,hk,hd,hs⟩ := hp
    have hparam : (a,l,k) ∈ solutions A B R L := by
      apply (mem_solutions A B R L _).mpr
      exact ⟨ha,hl,hk,parameter_equation A B p.1 p.2 a l k he he' hd hs⟩
    exact Finset.mem_image.mpr ⟨(a,l,k),hparam,reconstruction p.1 p.2 a l k hd hs⟩
  exact (Finset.card_le_card hsub).trans (Finset.card_image_le.trans (shell_bound A B R L h))

theorem dot_det_sq (x y : Vec) : dot x y ^ 2 + det x y ^ 2 = normSq x * normSq y := by
  dsimp [dot,det,normSq]
  ring

theorem dot_det_unique (B w w' : Vec) (hB : B ≠ (0,0))
    (hd : dot B w = dot B w') (he : det B w = det B w') : w=w' := by
  have hN : normSq B ≠ 0 := by
    intro h0
    dsimp [normSq,dot] at h0
    have h1 : B.1 = 0 := by nlinarith [sq_nonneg B.1,sq_nonneg B.2]
    have h2 : B.2 = 0 := by nlinarith [sq_nonneg B.1,sq_nonneg B.2]
    exact hB (Prod.ext h1 h2)
  have h1 : normSq B*(w.1-w'.1) = 0 := by
    dsimp [normSq,dot,det] at *
    linear_combination B.1*hd-B.2*he
  have h2 : normSq B*(w.2-w'.2) = 0 := by
    dsimp [normSq,dot,det] at *
    linear_combination B.2*hd+B.1*he
  exact Prod.ext (sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left hN))
    (sub_eq_zero.mp ((mul_eq_zero.mp h2).resolve_left hN))

noncomputable def twoPair (A B : Vec) (M : ℕ) : Finset (Vec × Vec) :=
  ((box M).product (box M)).filter (fun p =>
    normSq p.1 = normSq p.2 ∧ normSq (sub A p.1) = normSq (sub B p.2))

def circleProjection (B : Vec) (p : Vec × Vec) : Vec × Bool :=
  (p.1, decide (0 ≤ det B p.2))

theorem nonzero_second_bound (A B : Vec) (M : ℕ)
    (hB : B ≠ (0,0)) : (twoPair A B M).card ≤ 2*(2*M+1)^2 := by
  have hinj : (twoPair A B M : Set (Vec × Vec)).InjOn (circleProjection B) := by
    intro p hp q hq he
    obtain ⟨u,w⟩ := p
    obtain ⟨v,w'⟩ := q
    have hu := congrArg Prod.fst he
    change u=v at hu
    subst v
    change (u,w) ∈ twoPair A B M at hp
    change (u,w') ∈ twoPair A B M at hq
    simp only [twoPair,Finset.mem_filter] at hp hq
    rcases hp with ⟨_,h1,h2⟩
    rcases hq with ⟨_,h1',h2'⟩
    have hdot : dot B w = dot B w' := by
      dsimp [normSq,dot,sub] at *
      nlinarith
    have hn : normSq w = normSq w' := h1.symm.trans h1'
    have hsq : det B w ^ 2 = det B w' ^ 2 := by
      have hw := dot_det_sq B w
      have hw' := dot_det_sq B w'
      rw [hdot,hn] at hw
      linarith
    have hsign := congrArg Prod.snd he
    change decide (0 ≤ det B w) = decide (0 ≤ det B w') at hsign
    have heq : det B w = det B w' := by
      have hh : (det B w-det B w')*(det B w+det B w')=0 := by nlinarith
      rcases mul_eq_zero.mp hh with hh|hh
      · exact sub_eq_zero.mp hh
      · by_cases hs : 0 ≤ det B w
        · have hs' : 0 ≤ det B w' := by
            exact of_decide_eq_true (hsign.symm.trans (decide_eq_true hs))
          linarith
        · have hs' : ¬0 ≤ det B w' := by
            intro hp
            exact hs (of_decide_eq_true (hsign.trans (decide_eq_true hp)))
          omega
    rw [dot_det_unique B w w' hB hdot heq]
  have hcard : (twoPair A B M).card ≤ ((box M).product (Finset.univ : Finset Bool)).card := by
    apply Finset.card_le_card_of_injOn (circleProjection B) _ hinj
    intro p hp
    change p ∈ twoPair A B M at hp
    simp only [twoPair,Finset.mem_filter,Finset.product_eq_sprod,Finset.mem_product] at hp
    change circleProjection B p ∈ (box M).product (Finset.univ : Finset Bool)
    rw [Finset.product_eq_sprod]
    exact Finset.mem_product.mpr ⟨hp.1.1,Finset.mem_univ _⟩
  simp only [Finset.product_eq_sprod,Finset.card_product,card_box,Finset.card_univ,
    Fintype.card_bool] at hcard
  simpa [Nat.mul_comm] using hcard

def magnitude (a : Vec) : ℕ := max a.1.natAbs a.2.natAbs

theorem mem_ints_iff (R : ℕ) (x : ℤ) : x ∈ ints R ↔ x.natAbs ≤ R := by
  simp only [ints,Finset.mem_Icc]
  omega

theorem mem_box_iff (R : ℕ) (x : Vec) : x ∈ box R ↔ magnitude x ≤ R := by
  simp only [box,Finset.product_eq_sprod,Finset.mem_product,mem_ints_iff,magnitude,max_le_iff]

theorem displacement_magnitude (M : ℕ) (u w : Vec) (hu : u ∈ box M) (hw : w ∈ box M) :
    magnitude (sub u w) ≤ 2*M ∧ magnitude (add u w) ≤ 2*M := by
  have h1 : -(M:ℤ) ≤ u.1 ∧ u.1 ≤ M := by
    have h := (Finset.mem_product.mp hu).1
    simpa [ints] using h
  have h2 : -(M:ℤ) ≤ u.2 ∧ u.2 ≤ M := by
    have h := (Finset.mem_product.mp hu).2
    simpa [ints] using h
  have h3 : -(M:ℤ) ≤ w.1 ∧ w.1 ≤ M := by
    have h := (Finset.mem_product.mp hw).1
    simpa [ints] using h
  have h4 : -(M:ℤ) ≤ w.2 ∧ w.2 ≤ M := by
    have h := (Finset.mem_product.mp hw).2
    simpa [ints] using h
  simp only [magnitude,sub,add,max_le_iff]
  omega

theorem magnitude_scale (k : ℤ) (a : Vec) : magnitude (scale k a) = k.natAbs * magnitude a := by
  simp only [magnitude,scale,Int.natAbs_mul]
  rcases le_total a.1.natAbs a.2.natAbs with h|h
  · rw [max_eq_right h,max_eq_right (Nat.mul_le_mul_left _ h)]
  · rw [max_eq_left h,max_eq_left (Nat.mul_le_mul_left _ h)]

theorem magnitude_rot (a : Vec) : magnitude (rot a) = magnitude a := by
  simp [magnitude,rot,max_comm]

theorem bounded_shell_membership (A B u w a : Vec) (M R r : ℕ) (l k : ℤ)
    (hr : 0 < r) (har : r ≤ magnitude a) (haR : magnitude a ≤ R)
    (hu : u ∈ box M) (hw : w ∈ box M)
    (he : normSq u = normSq w) (he' : normSq (sub A u) = normSq (sub B w))
    (hd : sub u w = scale l a) (hs : add u w = scale k (rot a)) :
    (u,w) ∈ shellPairs A B M R (2*M/r) := by
  classical
  have hb := displacement_magnitude M u w hu hw
  rw [hd,hs,magnitude_scale,magnitude_scale,magnitude_rot] at hb
  have hl : l.natAbs ≤ 2*M/r :=
    (Nat.le_div_iff_mul_le hr).mpr ((Nat.mul_le_mul_left _ har).trans hb.1)
  have hk : k.natAbs ≤ 2*M/r :=
    (Nat.le_div_iff_mul_le hr).mpr ((Nat.mul_le_mul_left _ har).trans hb.2)
  simp only [shellPairs,Finset.mem_filter,Finset.product_eq_sprod,Finset.mem_product]
  exact ⟨⟨hu,hw⟩,he,he',a,(mem_box_iff R a).mpr haR,l,(mem_ints_iff _ _).mpr hl,
    k,(mem_ints_iff _ _).mpr hk,hd,hs⟩

theorem exact_shell_bound (A B : Vec) (M r : ℕ) (h : normSq A ≠ normSq B) :
    (shellPairs A B M (2*r) (2*M/r)).card ≤
    min ((4*r+1)^2*(2*(2*M/r)+1)) ((2*(2*M/r)+1)^2*(4*r+1)) := by
  have he : 2*(2*r)+1 = 4*r+1 := by omega
  simpa only [he] using actual_shell_bound A B M (2*r) (2*M/r) h

theorem dyadic_membership (A B u w : Vec) (M : ℕ)
    (hu : u ∈ box M) (hw : w ∈ box M)
    (he : normSq u = normSq w) (he' : normSq (sub A u) = normSq (sub B w))
    (hd : sub u w ≠ (0,0)) :
    ∃ j ≤ Nat.log 2 (2*M), (u,w) ∈ shellPairs A B M (2*(2^j)) (2*M/(2^j)) := by
  obtain ⟨a,l,k,hg,hl,hds,hss⟩ := primitive_representation u w he hd
  have hn : magnitude a ≠ 0 := by
    intro hz
    have h1 : a.1.natAbs ≤ 0 := by
      rw [← hz,magnitude]
      exact le_max_left _ _
    have h2 : a.2.natAbs ≤ 0 := by
      rw [← hz,magnitude]
      exact le_max_right _ _
    have hA : a = (0,0) := Prod.ext (by omega) (by omega)
    rw [hA] at hds
    exact hd (hds.trans (by simp [scale]))
  have hb := (displacement_magnitude M u w hu hw).1
  rw [hds,magnitude_scale] at hb
  have hl' : 1 ≤ l.natAbs := by omega
  have hmag : magnitude a ≤ 2*M := by
    have := Nat.mul_le_mul_right (magnitude a) hl'
    omega
  let j := Nat.log 2 (magnitude a)
  have hj : j ≤ Nat.log 2 (2*M) := Nat.log_mono_right hmag
  have hlower : 2^j ≤ magnitude a := Nat.pow_log_le_self 2 hn
  have hupper : magnitude a ≤ 2*(2^j) := by
    have hh := Nat.lt_pow_succ_log_self (b := 2) (by decide) (magnitude a)
    rw [show (Nat.log 2 (magnitude a)).succ = j+1 from rfl,pow_succ] at hh
    omega
  exact ⟨j,hj,bounded_shell_membership A B u w a M (2*(2^j)) (2^j) l k
    (by positivity) hlower hupper hu hw he he' hds hss⟩

noncomputable def offDiagonal (A B : Vec) (M : ℕ) : Finset (Vec × Vec) :=
  (twoPair A B M).filter (fun p => sub p.1 p.2 ≠ (0,0))

theorem dyadic_total_bound (A B : Vec) (M : ℕ) (h : normSq A ≠ normSq B) :
    (offDiagonal A B M).card ≤
    ∑ j ∈ Finset.range (Nat.log 2 (2*M)+1),
      min ((4*(2^j)+1)^2*(2*(2*M/(2^j))+1))
        ((2*(2*M/(2^j))+1)^2*(4*(2^j)+1)) := by
  classical
  let F := Finset.range (Nat.log 2 (2*M)+1)
  let S := fun j : ℕ => shellPairs A B M (2*(2^j)) (2*M/(2^j))
  have hs : offDiagonal A B M ⊆ F.biUnion S := by
    intro p hp
    simp only [offDiagonal,twoPair,Finset.mem_filter,Finset.product_eq_sprod,
      Finset.mem_product] at hp
    obtain ⟨⟨⟨hu,hw⟩,he,he'⟩,hd⟩ := hp
    obtain ⟨j,hj,hmem⟩ := dyadic_membership A B p.1 p.2 M hu hw he he' hd
    exact Finset.mem_biUnion.mpr ⟨j,Finset.mem_range.mpr (by omega),hmem⟩
  exact (Finset.card_le_card hs).trans (Finset.card_biUnion_le.trans
    (Finset.sum_le_sum (fun j _ => exact_shell_bound A B M (2^j) h)))

noncomputable def diagonal (A B : Vec) (M : ℕ) : Finset (Vec × Vec) :=
  (twoPair A B M).filter (fun p => sub p.1 p.2 = (0,0))

def diagonalProjection (A B : Vec) (p : Vec × Vec) : ℤ :=
  if A.1-B.1 ≠ 0 then p.1.2 else p.1.1

theorem diagonal_bound (A B : Vec) (M : ℕ) (h : normSq A ≠ normSq B) :
    (diagonal A B M).card ≤ 2*M+1 := by
  have hinj : (diagonal A B M : Set (Vec × Vec)).InjOn (diagonalProjection A B) := by
    intro p hp q hq he
    obtain ⟨u,w⟩ := p
    obtain ⟨v,w'⟩ := q
    change (u,w) ∈ diagonal A B M at hp
    change (v,w') ∈ diagonal A B M at hq
    simp only [diagonal,twoPair,Finset.mem_filter] at hp hq
    obtain ⟨⟨_,hp1,hp2⟩,hp3⟩ := hp
    obtain ⟨⟨_,hq1,hq2⟩,hq3⟩ := hq
    have hu : u=w := by
      apply Prod.ext
      · have hh := congrArg Prod.fst hp3
        dsimp [sub] at hh
        omega
      · have hh := congrArg Prod.snd hp3
        dsimp [sub] at hh
        omega
    have hv : v=w' := by
      apply Prod.ext
      · have hh := congrArg Prod.fst hq3
        dsimp [sub] at hh
        omega
      · have hh := congrArg Prod.snd hq3
        dsimp [sub] at hh
        omega
    subst w; subst w'
    have hline : (A.1-B.1)*(u.1-v.1)+(A.2-B.2)*(u.2-v.2)=0 := by
      dsimp [normSq,dot,sub] at *
      nlinarith
    by_cases hx : A.1-B.1 ≠ 0
    · have hsnd : u.2=v.2 := by simpa [diagonalProjection,hx] using he
      rw [hsnd,sub_self,mul_zero,add_zero] at hline
      have hfst := sub_eq_zero.mp ((mul_eq_zero.mp hline).resolve_left hx)
      rw [show u=v from Prod.ext hfst hsnd]
    · have hy : A.2-B.2 ≠ 0 := by
        intro hy
        exact h (congrArg normSq (Prod.ext (sub_eq_zero.mp (not_ne_iff.mp hx)) (sub_eq_zero.mp hy)))
      have hfst : u.1=v.1 := by simpa [diagonalProjection,hx] using he
      rw [hfst,sub_self,mul_zero,zero_add] at hline
      have hsnd := sub_eq_zero.mp ((mul_eq_zero.mp hline).resolve_left hy)
      rw [show u=v from Prod.ext hfst hsnd]
  have hc : (diagonal A B M).card ≤ (ints M).card := by
    apply Finset.card_le_card_of_injOn (diagonalProjection A B) _ hinj
    intro p hp
    change p ∈ diagonal A B M at hp
    simp only [diagonal,twoPair,Finset.mem_filter,Finset.product_eq_sprod,
      Finset.mem_product] at hp
    have hbox := Finset.mem_product.mp hp.1.1.1
    change diagonalProjection A B p ∈ ints M
    unfold diagonalProjection
    split <;> tauto
  simpa only [card_ints] using hc

theorem full_unequal_two_pair_bound (A B : Vec) (M : ℕ) (h : normSq A ≠ normSq B) :
    (twoPair A B M).card ≤ (2*M+1) +
      ∑ j ∈ Finset.range (Nat.log 2 (2*M)+1),
      min ((4*(2^j)+1)^2*(2*(2*M/(2^j))+1))
        ((2*(2*M/(2^j))+1)^2*(4*(2^j)+1)) := by
  classical
  have he : twoPair A B M = diagonal A B M ∪ offDiagonal A B M := by
    ext p
    simp only [diagonal,offDiagonal,Finset.mem_union,Finset.mem_filter]
    tauto
  rw [he]
  exact (Finset.card_union_le _ _).trans (Nat.add_le_add (diagonal_bound A B M h)
    (dyadic_total_bound A B M h))

end PinnedDisplacement

#print axioms PinnedDisplacement.Vec
#print axioms PinnedDisplacement.add
#print axioms PinnedDisplacement.sub
#print axioms PinnedDisplacement.scale
#print axioms PinnedDisplacement.rot
#print axioms PinnedDisplacement.dot
#print axioms PinnedDisplacement.normSq
#print axioms PinnedDisplacement.det
#print axioms PinnedDisplacement.equal_norm_orthogonal
#print axioms PinnedDisplacement.endpoint_equation
#print axioms PinnedDisplacement.determinant_identity
#print axioms PinnedDisplacement.primitive_orthogonal
#print axioms PinnedDisplacement.primitive_representation
#print axioms PinnedDisplacement.coefK
#print axioms PinnedDisplacement.coefL
#print axioms PinnedDisplacement.parameter_equation
#print axioms PinnedDisplacement.weights
#print axioms PinnedDisplacement.weight_equation
#print axioms PinnedDisplacement.weights_nonzero
#print axioms PinnedDisplacement.ints
#print axioms PinnedDisplacement.box
#print axioms PinnedDisplacement.Param
#print axioms PinnedDisplacement.candidates
#print axioms PinnedDisplacement.solutions
#print axioms PinnedDisplacement.card_ints
#print axioms PinnedDisplacement.card_box
#print axioms PinnedDisplacement.mem_solutions
#print axioms PinnedDisplacement.projectA
#print axioms PinnedDisplacement.projectLK
#print axioms PinnedDisplacement.first_injection
#print axioms PinnedDisplacement.second_injection
#print axioms PinnedDisplacement.shell_bound
#print axioms PinnedDisplacement.pairOf
#print axioms PinnedDisplacement.reconstruction
#print axioms PinnedDisplacement.shellPairs
#print axioms PinnedDisplacement.actual_shell_bound
#print axioms PinnedDisplacement.dot_det_sq
#print axioms PinnedDisplacement.dot_det_unique
#print axioms PinnedDisplacement.twoPair
#print axioms PinnedDisplacement.circleProjection
#print axioms PinnedDisplacement.nonzero_second_bound
#print axioms PinnedDisplacement.magnitude
#print axioms PinnedDisplacement.mem_ints_iff
#print axioms PinnedDisplacement.mem_box_iff
#print axioms PinnedDisplacement.displacement_magnitude
#print axioms PinnedDisplacement.magnitude_scale
#print axioms PinnedDisplacement.magnitude_rot
#print axioms PinnedDisplacement.bounded_shell_membership
#print axioms PinnedDisplacement.exact_shell_bound
#print axioms PinnedDisplacement.dyadic_membership
#print axioms PinnedDisplacement.offDiagonal
#print axioms PinnedDisplacement.dyadic_total_bound
#print axioms PinnedDisplacement.diagonal
#print axioms PinnedDisplacement.diagonalProjection
#print axioms PinnedDisplacement.diagonal_bound
#print axioms PinnedDisplacement.full_unequal_two_pair_bound
