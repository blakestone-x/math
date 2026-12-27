import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic

open scoped BigOperators
set_option linter.unusedSectionVars false
namespace RunCollapse

variable {X V : Type*} [Fintype X] [Fintype V] [DecidableEq X] [DecidableEq V]

def changes (s : X → X) (f : X → V) : Finset X :=
  Finset.univ.filter (fun x => f x ≠ f (s x))

theorem change_mem (s : X → X) (f : X → V) (x : X) :
    x ∈ changes s f ↔ f x ≠ f (s x) := by simp [changes]

theorem outgoing_surj (s : X → X) (f : X → V) (hf : Function.Surjective f)
    (horbit : ∀ x y : X, ∃ n : ℕ, s^[n] x = y)
    (hV : ∀ v : V, ∃ w : V, w ≠ v) :
    ∀ v : V, ∃ x ∈ changes s f, f x = v := by
  intro v
  obtain ⟨x,hx⟩ := hf v
  obtain ⟨w,hw⟩ := hV v
  obtain ⟨y,hy⟩ := hf w
  by_contra hn
  have hs (z : X) (hz : f z = v) : f (s z) = v := by
    by_contra h
    exact hn ⟨z,(change_mem s f z).mpr (fun he => h (he.symm.trans hz)),hz⟩
  have hiter (n : ℕ) : f (s^[n] x) = v := by
    induction n with
    | zero => exact hx
    | succ n ih => rw [Function.iterate_succ_apply']; exact hs _ ih
  obtain ⟨n,hn'⟩ := horbit x y
  exact hw (hy.symm.trans (hn' ▸ hiter n))

theorem change_card_ge (s : X → X) (f : X → V) (hf : Function.Surjective f)
    (horbit : ∀ x y : X, ∃ n : ℕ, s^[n] x = y)
    (hV : ∀ v : V, ∃ w : V, w ≠ v) : Fintype.card V ≤ (changes s f).card := by
  have he : (changes s f).image f = Finset.univ := by
    ext v
    simp only [Finset.mem_image,Finset.mem_univ,iff_true]
    exact outgoing_surj s f hf horbit hV v
  rw [← Finset.card_univ,←he]
  exact Finset.card_image_le

theorem exact_changes (s : X → X) (f : X → V) (hf : Function.Surjective f)
    (horbit : ∀ x y : X, ∃ n : ℕ, s^[n] x = y)
    (hV : ∀ v : V, ∃ w : V, w ≠ v)
    (cost : V → V → ℕ) (h0 : ∀ v, cost v v = 0)
    (hpos : ∀ v w, v ≠ w → 1 ≤ cost v w)
    (hcost : ∑ x : X, cost (f x) (f (s x)) ≤ Fintype.card V) :
    (changes s f).card = Fintype.card V ∧
    Set.InjOn f (↑(changes s f) : Set X) ∧
    (∀ x ∈ changes s f, cost (f x) (f (s x)) = 1) := by
  have hsum : ∑ x ∈ changes s f, cost (f x) (f (s x)) = ∑ x : X, cost (f x) (f (s x)) := by
    unfold changes
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro x hx
    by_cases h : f x = f (s x)
    · simp [h,h0]
    · simp [h]
  have hge := change_card_ge s f hf horbit hV
  have hle : (changes s f).card ≤ ∑ x ∈ changes s f, cost (f x) (f (s x)) := by
    have h := Finset.sum_le_sum (s := changes s f) (f := fun _ => 1)
      (g := fun x => cost (f x) (f (s x))) (fun x hx => hpos _ _ ((change_mem s f x).mp hx))
    simpa using h
  have hcard : (changes s f).card = Fintype.card V := by omega
  have himage : (changes s f).image f = Finset.univ := by
    ext v
    simp only [Finset.mem_image,Finset.mem_univ,iff_true]
    exact outgoing_surj s f hf horbit hV v
  have hinj : Set.InjOn f (↑(changes s f) : Set X) := by
    apply Finset.card_image_iff.mp
    rw [himage, Finset.card_univ, hcard]
  refine ⟨hcard,hinj,?_⟩
  intro x hx
  have h1 := hpos _ _ ((change_mem s f x).mp hx)
  have hrest : ((changes s f).erase x).card ≤
      ∑ y ∈ (changes s f).erase x, cost (f y) (f (s y)) := by
    have h := Finset.sum_le_sum (s := (changes s f).erase x) (f := fun _ => 1)
      (g := fun y => cost (f y) (f (s y))) (fun y hy => hpos _ _ ((change_mem s f y).mp (Finset.mem_of_mem_erase hy)))
    simpa using h
  have hsplit := Finset.sum_erase_add (s := changes s f) (f := fun y => cost (f y) (f (s y))) hx
  have hcardsplit := Finset.card_erase_add_one hx
  dsimp at hsplit
  omega

theorem collapsed_cycle (s : X → X) (f : X → V) (hf : Function.Surjective f)
    (horbit : ∀ x y : X, ∃ n : ℕ, s^[n] x = y)
    (hV : ∀ v : V, ∃ w : V, w ≠ v)
    (cost : V → V → ℕ) (h0 : ∀ v, cost v v = 0)
    (hpos : ∀ v w, v ≠ w → 1 ≤ cost v w)
    (hcost : ∑ x : X, cost (f x) (f (s x)) ≤ Fintype.card V) :
    ∃ h : V → V, (∀ v, cost v (h v) = 1) ∧
      (∀ v w, ∃ n : ℕ, h^[n] v = w) ∧ Function.Bijective h := by
  classical
  obtain ⟨hcard,hinj,hunit⟩ := exact_changes s f hf horbit hV cost h0 hpos hcost
  choose rep hm hv using outgoing_surj s f hf horbit hV
  let h : V → V := fun v => f (s (rep v))
  have hx (x : X) : f (s x) = f x ∨ f (s x) = h (f x) := by
    by_cases he : f (s x) = f x
    · exact Or.inl he
    · have hr : rep (f x) = x := hinj (hm _) ((change_mem s f x).mpr (Ne.symm he)) (hv _)
      exact Or.inr (by simp [h,hr])
  have htrans : ∀ v w, ∃ n : ℕ, h^[n] v = w := by
    intro v w
    obtain ⟨x,hxv⟩ := hf v
    obtain ⟨y,hyw⟩ := hf w
    have hi (n : ℕ) : ∃ m : ℕ, h^[m] v = f (s^[n] x) := by
      induction n with
      | zero => exact ⟨0,hxv.symm⟩
      | succ n ih =>
        obtain ⟨m,hm'⟩ := ih
        rw [Function.iterate_succ_apply']
        rcases hx (s^[n] x) with he | he
        · exact ⟨m,hm'.trans he.symm⟩
        · exact ⟨m+1,by rw [Function.iterate_succ_apply',hm',←he]⟩
    obtain ⟨n,hn⟩ := horbit x y
    obtain ⟨m,hm'⟩ := hi n
    exact ⟨m,hm'.trans ((congrArg f hn).trans hyw)⟩
  have hsur : Function.Surjective h := by
    intro w
    obtain ⟨v,hv'⟩ := hV w
    obtain ⟨n,hn⟩ := htrans v w
    cases n with
    | zero => exact False.elim (hv' hn)
    | succ n =>
      exact ⟨h^[n] v,by rw [Function.iterate_succ_apply'] at hn; exact hn⟩
  refine ⟨h,?_,htrans,⟨(Finite.injective_iff_surjective).mpr hsur,hsur⟩⟩
  intro v
  have hu := hunit (rep v) (hm v)
  simpa [h,hv v] using hu

end RunCollapse


open scoped BigOperators
set_option linter.unusedVariables false
set_option linter.unnecessarySeqFocus false
namespace CompassTour

abbrev Point := ℤ × ℤ

def det (p q : Point) : ℤ := p.1*q.2-p.2*q.1
def dot (p q : Point) : ℤ := p.1*q.1+p.2*q.2
def norm2 (p : Point) : ℤ := dot p p
def sqDist (p q : Point) : ℤ := (p.1-q.1)^2+(p.2-q.2)^2
def dNat (p q : Point) : ℕ := (sqDist p q).toNat

def rotate (p : Point) (c : Fin 4) : Point :=
  if c = 0 then p else if c = 1 then (-p.2,p.1)
  else if c = 2 then (-p.1,-p.2) else (p.2,-p.1)

def shifted (D : ℤ) (p : Point) : Point := (D+p.1,p.2)
def point (D : ℤ) (p : Point) (c : Fin 4) : Point := rotate (shifted D p) c

theorem sqDist_nonneg (p q : Point) : 0 ≤ sqDist p q := by unfold sqDist; positivity

theorem dNat_cast (p q : Point) : (dNat p q : ℤ) = sqDist p q :=
  Int.toNat_of_nonneg (sqDist_nonneg p q)

theorem dNat_self (p : Point) : dNat p p = 0 := by simp [dNat,sqDist]

theorem dNat_pos (p q : Point) (h : p ≠ q) : 1 ≤ dNat p q := by
  have hn : sqDist p q ≠ 0 := by
    intro hz
    have h1 : (p.1-q.1)^2 = 0 := by
      unfold sqDist at hz
      nlinarith [sq_nonneg (p.1-q.1),sq_nonneg (p.2-q.2)]
    have h2 : (p.2-q.2)^2 = 0 := by
      unfold sqDist at hz
      nlinarith [sq_nonneg (p.1-q.1),sq_nonneg (p.2-q.2)]
    exact h (Prod.ext (sub_eq_zero.mp (eq_zero_of_pow_eq_zero h1)) (sub_eq_zero.mp (eq_zero_of_pow_eq_zero h2)))
  have hn' := sqDist_nonneg p q
  have hcast := dNat_cast p q
  omega

theorem forward_det (p q : Point) (c : Fin 4) :
    det (rotate p c) (rotate q (c+1)) = dot p q := by
  fin_cases c <;> simp [rotate,det,dot] <;> ring

theorem dot_identity (D : ℤ) (p q : Point) :
    2*dot (shifted D p) (shifted D q) =
       norm2 (shifted D p)+norm2 (shifted D q)-sqDist p q := by
  simp [dot,norm2,shifted,sqDist]; ring

theorem rotate_add (p q : Point) (c : Fin 4) :
    rotate (p.1+q.1,p.2+q.2) c =
      ((rotate p c).1+(rotate q c).1,(rotate p c).2+(rotate q c).2) := by
  fin_cases c <;> simp [rotate] <;> ring_nf <;> tauto

def Bounded (p : Point) (M : ℤ) : Prop := |p.1| ≤ M ∧ |p.2| ≤ M

theorem rotate_bounded (p : Point) (c : Fin 4) (M : ℤ) (h : Bounded p M) :
    Bounded (rotate p c) M := by
  fin_cases c <;> simp [rotate,Bounded,abs_neg] at * <;> tauto

theorem det_bound (p q : Point) (M N : ℤ) (hM : 0 ≤ M) (hN : 0 ≤ N)
    (hp : Bounded p M) (hq : Bounded q N) : |det p q| ≤ 2*M*N := by
  calc
    |det p q| ≤ |p.1*q.2|+|p.2*q.1| := abs_sub _ _
    _ = |p.1| * |q.2| + |p.2| * |q.1| := by simp [abs_mul]
    _ ≤ M*N+M*N := add_le_add
      (mul_le_mul hp.1 hq.2 (abs_nonneg _) hM) (mul_le_mul hp.2 hq.1 (abs_nonneg _) hM)
    _ = 2*M*N := by ring

def base (D : ℤ) (c : Fin 4) : Point := rotate (D,0) c

theorem base_bound (D : ℤ) (hD : 0 ≤ D) (c : Fin 4) : Bounded (base D c) D := by
  apply rotate_bounded
  simp [Bounded,abs_of_nonneg hD,hD]

theorem base_forward (D : ℤ) (c : Fin 4) : det (base D c) (base D (c+1)) = D^2 := by
  rw [base,base,forward_det]
  simp [dot]; ring

theorem base_nonforward (D : ℤ) (c d : Fin 4) (h : d ≠ c+1) :
    det (base D c) (base D d) ≤ 0 := by
  fin_cases c <;> fin_cases d <;> simp [base,rotate,det] at * <;> nlinarith [sq_nonneg D]

theorem base_all (D : ℤ) (c d : Fin 4) : det (base D c) (base D d) ≤ D^2 := by
  by_cases h : d=c+1
  · rw [h,base_forward]
  · exact (base_nonforward D c d h).trans (sq_nonneg D)

theorem edge_error (D M : ℤ) (hD : 0 ≤ D) (hM : 0 ≤ M)
    (p q : Point) (hp : Bounded p M) (hq : Bounded q M) (c d : Fin 4) :
    |det (point D p c) (point D q d)-det (base D c) (base D d)| ≤ 4*D*M+4*M^2 := by
  have hpc := rotate_bounded p c M hp
  have hqd := rotate_bounded q d M hq
  have h1 := det_bound (base D c) (rotate q d) D M hD hM (base_bound D hD c) hqd
  have h2 := det_bound (rotate p c) (base D d) M D hM hD hpc (base_bound D hD d)
  have h3 := det_bound (rotate p c) (rotate q d) M M hM hM hpc hqd
  have he : det (point D p c) (point D q d)-det (base D c) (base D d) =
      det (base D c) (rotate q d)+det (rotate p c) (base D d)+det (rotate p c) (rotate q d) := by
    unfold point shifted
    rw [show (D+p.1,p.2) = (D+p.1,0+p.2) by simp,show (D+q.1,q.2) = (D+q.1,0+q.2) by simp]
    rw [rotate_add (D,0) p c,rotate_add (D,0) q d]
    unfold det base
    ring
  rw [he]
  calc
    |det (base D c) (rotate q d)+det (rotate p c) (base D d)+det (rotate p c) (rotate q d)| ≤
        |det (base D c) (rotate q d)|+|det (rotate p c) (base D d)|+|det (rotate p c) (rotate q d)| :=
      (abs_add_le _ _).trans (add_le_add_left (abs_add_le _ _) _)
    _ ≤ 4*D*M+4*M^2 := by nlinarith [sq_nonneg M]

variable {V : Type*} [Fintype V] [DecidableEq V]
abbrev X (V : Type*) := V × Fin 4

noncomputable def score (D : ℤ) (a : V → Point) (s : X V → X V) : ℤ :=
  ∑ x : X V, det (point D (a x.1) x.2) (point D (a (s x).1) (s x).2)

noncomputable def normSum (D : ℤ) (a : V → Point) : ℤ :=
  ∑ v : V, norm2 (shifted D (a v))

def totalCost (a : V → Point) (s : X V → X V) : ℕ :=
  ∑ x : X V, dNat (a x.1) (a (s x).1)

theorem forward_score (D : ℤ) (a : V → Point) (s : X V ≃ X V)
    (hforward : ∀ x, (s x).2=x.2+1) :
    2*score D a s = 8*normSum D a-(totalCost a s : ℤ) := by
  let g : X V → ℤ := fun x => norm2 (shifted D (a x.1))
  have hsum : ∑ x : X V, g (s x) = ∑ x : X V, g x := s.sum_comp g
  have hsum2 : ∑ x : X V, g x = 4*normSum D a := by
    unfold g normSum
    rw [Fintype.sum_prod_type]
    simp [Finset.mul_sum]
  unfold score totalCost
  rw [Finset.mul_sum]
  push_cast
  simp_rw [dNat_cast]
  have he : ∀ x : X V, 2*det (point D (a x.1) x.2) (point D (a (s x).1) (s x).2) =
      g x+g (s x)-sqDist (a x.1) (a (s x).1) := by
    intro x
    unfold point
    rw [hforward x,forward_det]
    exact dot_identity D _ _
  simp_rw [he, Finset.sum_sub_distrib, Finset.sum_add_distrib, hsum, hsum2]
  ring

theorem forward_collapse (D : ℤ) (a : V → Point) (ha : Function.Injective a)
    (s : X V ≃ X V) (horbit : ∀ x y : X V, ∃ k : ℕ, (s : X V → X V)^[k] x=y)
    (hV : ∀ v : V, ∃ w : V, w ≠ v)
    (hforward : ∀ x, (s x).2=x.2+1)
    (hscore : 8*normSum D a-(Fintype.card V : ℤ) ≤ 2*score D a s) :
    ∃ h : V → V, (∀ v, sqDist (a v) (a (h v)) = 1) ∧
      (∀ v w, ∃ n : ℕ, h^[n] v=w) ∧ Function.Bijective h := by
  have ht : totalCost a s ≤ Fintype.card V := by
    rw [forward_score D a s hforward] at hscore
    omega
  have hs : Function.Surjective (Prod.fst : X V → V) := fun v => ⟨(v,0),rfl⟩
  obtain ⟨h,hunit,horb,hbij⟩ :=
    RunCollapse.collapsed_cycle (s : X V → X V) Prod.fst hs horbit hV
      (fun v w => dNat (a v) (a w)) (fun v => dNat_self (a v))
      (fun v w h => dNat_pos _ _ (fun he => h (ha he))) ht
  refine ⟨h,?_,horb,hbij⟩
  intro v
  have hh := congrArg (fun z : ℕ => (z : ℤ)) (hunit v)
  simpa only [dNat_cast, Int.ofNat_one] using hh

theorem norm_lower (D M : ℤ) (hD : 0 ≤ D) (p : Point) (hp : Bounded p M) :
    D^2-2*D*M ≤ norm2 (shifted D p) := by
  have hpx := (abs_le.mp hp.1).1
  unfold norm2 dot shifted
  nlinarith [mul_nonneg hD (show 0 ≤ p.1+M by linarith),sq_nonneg p.1,sq_nonneg p.2]

theorem high_score_forward (a : V → Point) (M : ℤ) (hM : 1 ≤ M)
    (hn : 1 ≤ Fintype.card V) (ha : ∀ v, Bounded (a v) M)
    (s : X V → X V)
    (hscore : 8*normSum (100*(Fintype.card V : ℤ)*M) a-(Fintype.card V : ℤ) ≤
        2*score (100*(Fintype.card V : ℤ)*M) a s) :
    ∀ x, (s x).2=x.2+1 := by
  let n : ℤ := Fintype.card V
  let D : ℤ := 100*n*M
  let E : ℤ := 4*D*M+4*M^2
  have hn' : 1 ≤ n := by dsimp [n]; exact_mod_cast hn
  have hD : 0 ≤ D := by dsimp [D]; positivity
  have hM' : 0 ≤ M := by omega
  let w : X V → ℤ := fun x => det (point D (a x.1) x.2) (point D (a (s x).1) (s x).2)
  have hbound (x : X V) : w x ≤ D^2+E := by
    have he := edge_error D M hD hM' (a x.1) (a (s x).1) (ha _) (ha _) x.2 (s x).2
    have h := (abs_le.mp he).2
    have hb := base_all D x.2 (s x).2
    change w x-det (base D x.2) (base D (s x).2) ≤ E at h
    linarith
  intro x
  by_contra hx
  have hbad : w x ≤ E := by
    have he := edge_error D M hD hM' (a x.1) (a (s x).1) (ha _) (ha _) x.2 (s x).2
    have h := (abs_le.mp he).2
    have hb := base_nonforward D x.2 (s x).2 hx
    change w x-det (base D x.2) (base D (s x).2) ≤ E at h
    linarith
  have hsum : ∑ y : X V, w y ≤ 4*n*(D^2+E)-D^2 := by
    let F : Finset (X V) := Finset.univ.erase x
    have hxU : x ∈ (Finset.univ : Finset (X V)) := Finset.mem_univ _
    have hc : (F.card : ℤ)+1 = 4*n := by
      have hc' := Finset.card_erase_add_one hxU
      change F.card+1 = Fintype.card (X V) at hc'
      rw [Fintype.card_prod,Fintype.card_fin] at hc'
      dsimp [n]
      exact_mod_cast (show F.card+1=4*Fintype.card V by omega)
    have hle : ∑ y ∈ F, w y ≤ (F.card : ℤ)*(D^2+E) := by
      simpa using Finset.sum_le_sum (s := F) (fun y hy => hbound y)
    have heq : ∑ y ∈ F, w y + w x = ∑ y : X V, w y := Finset.sum_erase_add (s := Finset.univ) (f := w) hxU
    nlinarith [congrArg (fun z : ℤ => z*(D^2+E)) hc]
  have hnorm : n*(D^2-2*D*M) ≤ normSum D a := by
    have h := Finset.sum_le_sum (s := (Finset.univ : Finset V))
      (f := fun _ => D^2-2*D*M) (g := fun v => norm2 (shifted D (a v)))
      (fun v _ => norm_lower D M hD (a v) (ha v))
    simpa only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] using h
  change 8*normSum D a-n ≤ 2*(∑ y : X V, w y) at hscore
  have hcontr : 2*D^2-8*n*E-16*n*D*M-n ≤ 0 := by nlinarith
  dsimp [D,E] at hcontr
  have hnm : 1 ≤ n*M^2 := by
    have hm2 : 1 ≤ M^2 := by nlinarith
    nlinarith [mul_nonneg (show 0 ≤ n-1 by omega) (show 0 ≤ M^2 by positivity)]
  have hnM : 0 ≤ n*M^2 := by positivity
  nlinarith [mul_nonneg (show 0 ≤ n-1 by omega) hnM,
    mul_nonneg (show 0 ≤ n by omega) (show 0 ≤ n*M^2-1 by omega)]

theorem threshold_collapse (a : V → Point) (ha : Function.Injective a)
    (M : ℤ) (hM : 1 ≤ M) (hn : 1 ≤ Fintype.card V) (hb : ∀ v, Bounded (a v) M)
    (s : X V ≃ X V) (horbit : ∀ x y : X V, ∃ k : ℕ, (s : X V → X V)^[k] x=y)
    (hV : ∀ v : V, ∃ w : V, w ≠ v)
    (hscore : 8*normSum (100*(Fintype.card V : ℤ)*M) a-(Fintype.card V : ℤ) ≤
      2*score (100*(Fintype.card V : ℤ)*M) a s) :
    ∃ h : V → V, (∀ v, sqDist (a v) (a (h v)) = 1) ∧
      (∀ v w, ∃ n : ℕ, h^[n] v=w) ∧ Function.Bijective h :=
  forward_collapse _ a ha s horbit hV (high_score_forward a M hM hn hb s hscore) hscore


theorem compass_injective {V : Type*} (a : V → Point) (ha : Function.Injective a)
    (D M : ℤ) (hM : 0 ≤ M) (hD : 2*M < D) (hb : ∀ v, Bounded (a v) M) :
    Function.Injective (fun x : V × Fin 4 => point D (a x.1) x.2) := by
  rintro ⟨u,c⟩ ⟨v,d⟩ h
  have hu1 := abs_le.mp (hb u).1
  have hu2 := abs_le.mp (hb u).2
  have hv1 := abs_le.mp (hb v).1
  have hv2 := abs_le.mp (hb v).2
  have he : c = d := by
    fin_cases c <;> fin_cases d <;> simp [point,rotate,shifted] at h ⊢ <;> omega
  subst d
  have hcoords : a u = a v := by
    apply Prod.ext
    · fin_cases c <;> simp [point,rotate,shifted] at h <;> omega
    · fin_cases c <;> simp [point,rotate,shifted] at h <;> omega
  exact Prod.ext (ha hcoords) rfl


def expand (h : V → V) (x : X V) : X V :=
  (if x.2=3 then h x.1 else x.1, x.2+1)

theorem expand_injective (h : V → V) (hi : Function.Injective h) : Function.Injective (expand h) := by
  rintro ⟨v,c⟩ ⟨w,d⟩ he
  have hc : c=d := by
    have hx := congrArg Prod.snd he
    change c+1=d+1 at hx
    exact add_right_cancel hx
  subst d
  have hf := congrArg Prod.fst he
  change (if c=3 then h v else v) = (if c=3 then h w else w) at hf
  by_cases hh : c=3
  · simp [hh] at hf
    exact Prod.ext (hi hf) rfl
  · simp [hh] at hf
    exact Prod.ext hf rfl

theorem expand0 (h : V → V) (v : V) : expand h (v,0) = (v,1) := by
  unfold expand
  rw [if_neg (by decide : (0 : Fin 4) ≠ 3)]
  rfl

theorem expand1 (h : V → V) (v : V) : expand h (v,1) = (v,2) := by
  unfold expand
  rw [if_neg (by decide : (1 : Fin 4) ≠ 3)]
  rfl

theorem expand2 (h : V → V) (v : V) : expand h (v,2) = (v,3) := by
  unfold expand
  rw [if_neg (by decide : (2 : Fin 4) ≠ 3)]
  rfl

theorem expand3 (h : V → V) (v : V) : expand h (v,3) = (h v,0) := by
  unfold expand
  rw [if_pos (by decide : (3 : Fin 4) = 3)]
  rfl

theorem expand_four (h : V → V) (v : V) :
    (expand h)^[4] (v,0)=(h v,0) := by
  simp only [Function.iterate_succ_apply',Function.iterate_zero_apply,expand0,expand1,expand2,expand3]

theorem expand_iterate (h : V → V) (v : V) (k : ℕ) :
    (expand h)^[4*k] (v,0)=(h^[k] v,0) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Nat.mul_succ, Nat.add_comm  (4*k) 4, Function.iterate_add_apply, ih,
      expand_four, Function.iterate_succ_apply']

theorem expand_initial (h : V → V) (x : X V) :
    ∃ k : ℕ, ∃ v : V, (expand h)^[k] x=(v,0) := by
  rcases x with ⟨v,c⟩
  fin_cases c
  · exact ⟨0,v,rfl⟩
  · exact ⟨3,h v,by change (expand h)^[3] (v,1) = _; simp only [Function.iterate_succ_apply',Function.iterate_zero_apply,expand1,expand2,expand3]⟩
  · exact ⟨2,h v,by change (expand h)^[2] (v,2) = _; simp only [Function.iterate_succ_apply',Function.iterate_zero_apply,expand2,expand3]⟩
  · exact ⟨1,h v,by change (expand h)^[1] (v,3) = _; simp only [Function.iterate_one,expand3]⟩

theorem expand_final (h : V → V) (v : V) (c : Fin 4) :
    (expand h)^[c.val] (v,0)=(v,c) := by fin_cases c <;> rfl

theorem expand_orbit (h : V → V) (horbit : ∀ v w, ∃ n : ℕ, h^[n] v=w) :
    ∀ x y : X V, ∃ k : ℕ, (expand h)^[k] x=y := by
  intro x y
  obtain ⟨k,v,hk⟩ := expand_initial h x
  obtain ⟨m,hm⟩ := horbit v y.1
  refine ⟨y.2.val+(4*m+k),?_⟩
  rw [Function.iterate_add_apply,Function.iterate_add_apply,hk,expand_iterate,hm,expand_final]

theorem expand_cost (a : V → Point) (h : V → V)
    (hunit : ∀ v, sqDist (a v) (a (h v))=1) :
    totalCost a (expand h) = Fintype.card V := by
  unfold totalCost
  rw [Fintype.sum_prod_type]
  have he : ∀ v : V, ∑ c : Fin 4, dNat (a v) (a (expand h (v,c)).1) = 1 := by
    intro v
    rw [Fin.sum_univ_four]
    simp only [expand0,expand1,expand2,expand3,dNat_self,zero_add]
    simp [dNat,hunit]
  simp [he]

theorem threshold_from_hamilton (D : ℤ) (a : V → Point) (h : V → V)
    (hunit : ∀ v, sqDist (a v) (a (h v))=1)
    (hbij : Function.Bijective h)
    (horbit : ∀ v w, ∃ n : ℕ, h^[n] v=w) :
    ∃ s : X V ≃ X V,
      (∀ x y : X V, ∃ k : ℕ, (s : X V → X V)^[k] x=y) ∧
      2*score D a s=8*normSum D a-(Fintype.card V : ℤ) := by
  classical
  let s := Equiv.ofBijective (expand h)
    ⟨expand_injective h hbij.1,Finite.injective_iff_surjective.mp (expand_injective h hbij.1)⟩
  refine ⟨s,expand_orbit h horbit,?_⟩
  rw [forward_score D a s (fun x => rfl)]
  change 8*normSum D a-(totalCost a (expand h):ℤ)=_
  rw [expand_cost a h hunit]

theorem actual_threshold_iff (a : V → Point) (ha : Function.Injective a)
    (M : ℤ) (hM : 1 ≤ M) (hn : 1 ≤ Fintype.card V) (hb : ∀ v, Bounded (a v) M)
    (hV : ∀ v : V, ∃ w : V, w ≠ v) :
    (∃ s : X V ≃ X V,
      (∀ x y : X V, ∃ k : ℕ, (s : X V → X V)^[k] x=y) ∧
        8*normSum (100*(Fintype.card V : ℤ)*M) a-(Fintype.card V : ℤ) ≤
          2*score (100*(Fintype.card V : ℤ)*M) a s) ↔
    (∃ h : V → V, (∀ v, sqDist (a v) (a (h v)) = 1) ∧
      (∀ v w, ∃ n : ℕ, h^[n] v=w) ∧ Function.Bijective h) := by
  constructor
  · rintro ⟨s,ho,hs⟩
    exact threshold_collapse a ha M hM hn hb s ho hV hs
  · rintro ⟨h,hu,ho,hbij⟩
    obtain ⟨s,hs,he⟩ := threshold_from_hamilton _ a h hu hbij ho
    exact ⟨s,hs,he.ge⟩


end CompassTour

#print axioms RunCollapse.changes
#print axioms RunCollapse.change_mem
#print axioms RunCollapse.outgoing_surj
#print axioms RunCollapse.change_card_ge
#print axioms RunCollapse.exact_changes
#print axioms RunCollapse.collapsed_cycle
#print axioms CompassTour.Point
#print axioms CompassTour.det
#print axioms CompassTour.dot
#print axioms CompassTour.norm2
#print axioms CompassTour.sqDist
#print axioms CompassTour.dNat
#print axioms CompassTour.rotate
#print axioms CompassTour.shifted
#print axioms CompassTour.point
#print axioms CompassTour.sqDist_nonneg
#print axioms CompassTour.dNat_cast
#print axioms CompassTour.dNat_self
#print axioms CompassTour.dNat_pos
#print axioms CompassTour.forward_det
#print axioms CompassTour.dot_identity
#print axioms CompassTour.rotate_add
#print axioms CompassTour.Bounded
#print axioms CompassTour.rotate_bounded
#print axioms CompassTour.det_bound
#print axioms CompassTour.base
#print axioms CompassTour.base_bound
#print axioms CompassTour.base_forward
#print axioms CompassTour.base_nonforward
#print axioms CompassTour.base_all
#print axioms CompassTour.edge_error
#print axioms CompassTour.X
#print axioms CompassTour.score
#print axioms CompassTour.normSum
#print axioms CompassTour.totalCost
#print axioms CompassTour.forward_score
#print axioms CompassTour.forward_collapse
#print axioms CompassTour.norm_lower
#print axioms CompassTour.high_score_forward
#print axioms CompassTour.threshold_collapse
#print axioms CompassTour.compass_injective
#print axioms CompassTour.expand
#print axioms CompassTour.expand_injective
#print axioms CompassTour.expand0
#print axioms CompassTour.expand1
#print axioms CompassTour.expand2
#print axioms CompassTour.expand3
#print axioms CompassTour.expand_four
#print axioms CompassTour.expand_iterate
#print axioms CompassTour.expand_initial
#print axioms CompassTour.expand_final
#print axioms CompassTour.expand_orbit
#print axioms CompassTour.expand_cost
#print axioms CompassTour.threshold_from_hamilton
#print axioms CompassTour.actual_threshold_iff
