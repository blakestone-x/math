import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

namespace MooreGrayClock

/-- Binary-reflected Gray encoding, high physical bit first. -/
def gray : (k : ℕ) → ℕ → (Fin k → Bool)
  | 0, _ => Fin.elim0
  | k+1, x => if x < 2^k then Fin.cons false (gray k x)
              else Fin.cons true (gray k (2*2^k-1-x))

def OneFlip {k : ℕ} (x y : Fin k → Bool) : Prop :=
  ∃ j, x j ≠ y j ∧ ∀ i, i ≠ j → x i = y i

theorem oneFlip_symm {k : ℕ} {x y : Fin k → Bool} (h : OneFlip x y) : OneFlip y x := by
  rcases h with ⟨j,hj,hi⟩
  exact ⟨j,Ne.symm hj,fun i hn => (hi i hn).symm⟩

theorem oneFlip_cons {k : ℕ} {x y : Fin k → Bool} (b : Bool)
    (h : OneFlip x y) : OneFlip (Fin.cons b x) (Fin.cons b y) := by
  rcases h with ⟨j,hj,hi⟩
  refine ⟨j.succ,by simpa using hj,?_⟩
  intro i
  refine Fin.cases ?_ (fun l => ?_) i
  · simp
  · intro hl
    exact hi l (fun he => hl (congrArg Fin.succ he))

theorem oneFlip_head {k : ℕ} (x : Fin k → Bool) :
    OneFlip (Fin.cons false x) (Fin.cons true x) := by
  refine ⟨0,by simp,?_⟩
  intro i
  refine Fin.cases ?_ (fun l => ?_) i <;> simp

theorem gray_injective_bounded (k x y : ℕ) (hx : x<2^k) (hy : y<2^k)
    (h : gray k x = gray k y) : x=y := by
  induction k generalizing x y with
  | zero => simp at hx hy; omega
  | succ k ih =>
    rw [pow_succ] at hx hy
    by_cases h1 : x < 2^k <;> by_cases h2 : y < 2^k
    · simp only [gray,h1,h2,if_true] at h
      have htail : gray k x = gray k y := by
        funext i
        exact congrFun h i.succ
      exact ih x y h1 h2 htail
    · have hh := congrFun h (0 : Fin (k+1))
      simp [gray,h1,h2] at hh
    · have hh := congrFun h (0 : Fin (k+1))
      simp [gray,h1,h2] at hh
    · simp only [gray,h1,h2,if_false] at h
      have htail : gray k (2*2^k-1-x) = gray k (2*2^k-1-y) := by
        funext i
        exact congrFun h i.succ
      have he := ih _ _ (by omega) (by omega) htail
      omega

theorem gray_bijective (k : ℕ) :
    Function.Bijective (fun x : Fin (2^k) => gray k x.val) := by
  apply (Fintype.bijective_iff_injective_and_card _).2
  constructor
  · intro x y h
    exact Fin.ext (gray_injective_bounded k _ _ x.isLt y.isLt h)
  · simp

theorem gray_successor (k x : ℕ) (hx : x+1<2^k) :
    OneFlip (gray k x) (gray k (x+1)) := by
  induction k generalizing x with
  | zero => simp at hx
  | succ k ih =>
    rw [pow_succ] at hx
    by_cases h1 : x+1<2^k
    · have h0 : x<2^k := by omega
      simpa only [gray,h0,h1,if_true] using oneFlip_cons false (ih x h1)
    · by_cases h0 : x<2^k
      · have he : 2*2^k-1-(x+1)=x := by omega
        simp only [gray,h0,h1,if_true,if_false,he]
        exact oneFlip_head _
      · have h2 : 2*2^k-1-(x+1)+1<2^k := by omega
        have he : 2*2^k-1-(x+1)+1=2*2^k-1-x := by omega
        have hh := ih _ h2
        rw [he] at hh
        simpa only [gray,h0,h1,if_false] using oneFlip_cons true (oneFlip_symm hh)

theorem gray_reflection (k x : ℕ) (hx : x<2^(k+1)) :
    OneFlip (gray (k+1) x) (gray (k+1) (2^(k+1)-1-x)) := by
  rw [pow_succ] at hx ⊢
  by_cases h : x<2^k
  · have h' : ¬2^k*2-1-x<2^k := by omega
    have he : 2*2^k-1-(2^k*2-1-x)=x := by omega
    simp only [gray,h,h',if_true,if_false,he]
    exact oneFlip_head _
  · have h' : 2^k*2-1-x<2^k := by omega
    have he : 2*2^k-1-x=2^k*2-1-x := by omega
    simp only [gray,h,h',if_true,if_false,he]
    exact oneFlip_symm (oneFlip_head _)

theorem gray_cyclic_advance (k : ℕ) (x : Fin (2^(k+1))) :
    OneFlip (gray (k+1) x.val) (gray (k+1) ((x.val+1) % 2^(k+1))) := by
  by_cases h : x.val+1<2^(k+1)
  · rw [Nat.mod_eq_of_lt h]
    exact gray_successor _ _ h
  · have hx := x.isLt
    have he : x.val+1=2^(k+1) := by omega
    have hlast : x.val=2^(k+1)-1 := by omega
    rw [he,Nat.mod_self,hlast]
    exact oneFlip_symm (by simpa using gray_reflection k 0 (by positivity))

/-- Decoded pointer on the cyclic group of even order. -/
def advance {M : ℕ} (x : ZMod M) : ZMod M := x+1
def reflect {M : ℕ} (x : ZMod M) : ZMod M := -1-x

theorem advance_iterate (M n : ℕ) (x : ZMod M) :
    (advance^[n]) x = x+n := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih]
    unfold advance
    push_cast
    ring

theorem exactly_one_reflect (M : ℕ) (x : ZMod M) (u : ℕ) (hu : 1≤u) (hu' : u≤M) :
    (advance^[M-u]) (reflect ((advance^[u-1]) x)) = -2*(u : ZMod M)-x := by
  rw [advance_iterate,advance_iterate]
  unfold reflect
  rw [Nat.cast_sub hu',Nat.cast_sub hu]
  simp
  ring

/-- Every fiber of the single-reflection map is a residue class modulo the half-order. -/
theorem reflected_fiber_iff (m u v : ℕ) (x : ZMod (2*m)) :
    -2*(u : ZMod (2*m))-x = -2*(v : ZMod (2*m))-x ↔ u%m=v%m := by
  have h0 : (-2 : ZMod (2*m))*u-x = -2*v-x ↔ (2 : ZMod (2*m))*u=2*v := by
    constructor <;> intro h <;> linear_combination -h
  rw [h0]
  change ((2 : ZMod (2*m)) * ↑u = (2 : ZMod (2*m)) * ↑v) ↔ _
  have hcast : (2 : ZMod (2*m)) = ((2 : ℕ) : ZMod (2*m)) := by norm_num
  rw [hcast,← Nat.cast_mul,← Nat.cast_mul,ZMod.natCast_eq_natCast_iff',
    Nat.mul_mod_mul_left,Nat.mul_mod_mul_left]
  omega

theorem reflected_fiber_exact (m : ℕ) (x : ZMod (2*m)) (r : ℕ) (hr : r<m)
    (u : Fin (2*m)) :
    -2*(u.val : ZMod (2*m))-x = -2*(r : ZMod (2*m))-x ↔ u.val=r ∨ u.val=r+m := by
  rw [reflected_fiber_iff,Nat.mod_eq_of_lt hr]
  have hu := u.isLt
  by_cases h : u.val<m
  · rw [Nat.mod_eq_of_lt h]
    omega
  · have he : u.val-m<m := by omega
    have hh : u.val%m=(u.val-m)%m := by
      rw [← Nat.add_sub_of_le (Nat.le_of_not_gt h)]
      simp
    rw [hh,Nat.mod_eq_of_lt he]
    omega

theorem reflected_fiber_card (m : ℕ) (x : ZMod (2*m)) (r : ℕ) (hr : r<m) :
    (Finset.univ.filter (fun u : Fin (2*m) =>
      -2*(u.val : ZMod (2*m))-x = -2*(r : ZMod (2*m))-x)).card = 2 := by
  classical
  let a : Fin (2*m) := ⟨r,by omega⟩
  let b : Fin (2*m) := ⟨r+m,by omega⟩
  have hset : Finset.univ.filter (fun u : Fin (2*m) =>
      -2*(u.val : ZMod (2*m))-x = -2*(r : ZMod (2*m))-x) = {a,b} := by
    ext u
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_insert,Finset.mem_singleton,
      reflected_fiber_exact m x r hr]
    exact ⟨fun h => h.elim (fun h => Or.inl (Fin.ext h)) (fun h => Or.inr (Fin.ext h)),
      fun h => h.elim (fun h => Or.inl (congrArg Fin.val h)) (fun h => Or.inr (congrArg Fin.val h))⟩
  have hab : a ≠ b := by
    intro h
    have hv := congrArg Fin.val h
    dsimp [a,b] at hv
    omega
  rw [hset,Finset.card_pair hab]

theorem reflected_parity (m : ℕ) (hm : 0<m) (u : ℕ) (x : ZMod (2*m)) :
    (-2*(u : ZMod (2*m))-x).val % 2 = x.val % 2 := by
  letI : NeZero (2*m) := ⟨by omega⟩
  let f : ZMod (2*m) →+* ZMod 2 := ZMod.castHom (dvd_mul_right 2 m) (ZMod 2)
  have h : f (-2*(u : ZMod (2*m))-x) = f x := by
    simp only [map_sub,map_mul,map_neg,map_ofNat]
    have h2 : (2 : ZMod 2) = 0 := by decide
    rw [h2,neg_zero,zero_mul,zero_sub]
    exact (show ∀ z : ZMod 2, -z=z by decide) (f x) 
  have hh := congrArg ZMod.val h
  simpa only [f,ZMod.castHom_apply,← ZMod.natCast_val,ZMod.val_natCast] using hh


theorem reflected_surjective_on_parity (m : ℕ) (hm : 0<m) (x y : ZMod (2*m))
    (h : y.val%2=x.val%2) : ∃ u : Fin (2*m),
    -2*(u.val : ZMod (2*m))-x = y := by
  letI : NeZero (2*m) := ⟨by omega⟩
  let a : ℕ := (x.val+y.val)/2
  have ha : 2*a=x.val+y.val := by dsimp [a]; omega
  have hs : (2 : ZMod (2*m))*(a : ZMod (2*m)) = x+y := by
    have hc := congrArg (fun j : ℕ => (j : ZMod (2*m))) ha
    simpa using hc
  let u : Fin (2*m) := ⟨(-(a : ZMod (2*m))).val,ZMod.val_lt _⟩
  refine ⟨u,?_⟩
  have hu : (u.val : ZMod (2*m)) = -(a : ZMod (2*m)) := by
    dsimp [u]
    exact ZMod.natCast_zmod_val _
  rw [hu]
  linear_combination hs

/-- The reflection position produces precisely two preimages for every output
    in the same parity class, and no preimages outside it. -/
theorem reflected_uniform_parity (m : ℕ) (hm : 0<m) (x y : ZMod (2*m)) :
    (Finset.univ.filter (fun u : Fin (2*m) =>
      -2*(u.val : ZMod (2*m))-x = y)).card = if y.val%2=x.val%2 then 2 else 0 := by
  classical
  by_cases h : y.val%2=x.val%2
  · rw [if_pos h]
    obtain ⟨u,hu⟩ := reflected_surjective_on_parity m hm x y h
    let r := u.val%m
    have hr : r<m := Nat.mod_lt _ hm
    have he : -2*(u.val : ZMod (2*m))-x = -2*(r : ZMod (2*m))-x := by
      apply (reflected_fiber_iff m _ _ x).2
      exact (Nat.mod_eq_of_lt hr).symm
    rw [← hu,he]
    exact reflected_fiber_card m x r hr
  · rw [if_neg h]
    apply Finset.card_eq_zero.mpr
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro u hu
    have he := (Finset.mem_filter.mp hu).2
    have hp := reflected_parity m hm u.val x
    rw [he] at hp
    exact h hp

/-- Decoded parity stores the auxiliary bit exactly, rather than using a hidden bit. -/
def phase (k d : ℕ) (clock : Fin k → ZMod 2) (data : Fin d → ZMod 2) (aux : ZMod 2) :=
  aux + (∑ i, clock i) + (∑ i, data i)

def auxiliary (k d : ℕ) (clock : Fin k → ZMod 2) (data : Fin d → ZMod 2) (r : ZMod 2) :=
  r - (∑ i, clock i) - (∑ i, data i)

theorem phase_auxiliary (k d : ℕ) (clock : Fin k → ZMod 2) (data : Fin d → ZMod 2)
    (r : ZMod 2) : phase k d clock data (auxiliary k d clock data r)=r := by
  unfold phase auxiliary
  ring

theorem auxiliary_phase (k d : ℕ) (clock : Fin k → ZMod 2) (data : Fin d → ZMod 2)
    (a : ZMod 2) : auxiliary k d clock data (phase k d clock data a)=a := by
  unfold phase auxiliary
  ring

def parityEquiv (k d : ℕ) :
    ((Fin k → ZMod 2) × (Fin d → ZMod 2) × ZMod 2) ≃
    ((Fin k → ZMod 2) × (Fin d → ZMod 2) × ZMod 2) where
  toFun x := (x.1,x.2.1,phase k d x.1 x.2.1 x.2.2)
  invFun x := (x.1,x.2.1,auxiliary k d x.1 x.2.1 x.2.2)
  left_inv x := by rcases x with ⟨c,w,a⟩; simp [auxiliary_phase]
  right_inv x := by rcases x with ⟨c,w,r⟩; simp [phase_auxiliary]


/-- Every data residue is visited during one complete unreflected clock sweep. -/
theorem sweep_visits (M d x i : ℕ) (hx : x<M) (hi : i<d) (hd : d≤M) :
    ∃ j : ℕ, j<M ∧ ((x+j)%M)%d=i := by
  have hiM : i < M := by omega
  by_cases h : x ≤ i
  · refine ⟨i-x,by omega,?_⟩
    rw [show x+(i-x)=i by omega,Nat.mod_eq_of_lt hiM,Nat.mod_eq_of_lt hi]
  · refine ⟨M+i-x,by omega,?_⟩
    rw [show x+(M+i-x)=M+i by omega,Nat.add_mod_left,Nat.mod_eq_of_lt hiM,
      Nat.mod_eq_of_lt hi]

/-- Deterministic coordinate projection of independent fair replacement coins.
    Distinct last refresh times yield equal fibers, hence exact uniformity. -/
def coinProjection {d M : ℕ} (last : Fin d → Fin M) (c : Fin M → ZMod 2) :
    Fin d → ZMod 2 := c ∘ last

theorem coinProjection_surjective {d M : ℕ} (last : Fin d → Fin M)
    (h : Function.Injective last) : Function.Surjective (coinProjection last) := by
  intro w
  refine ⟨Function.extend last w (fun _ => 0),?_⟩
  funext i
  exact h.extend_apply w (fun _ => 0) i

noncomputable def coinFiberEquiv {d M : ℕ} (last : Fin d → Fin M)
    (h : Function.Injective last) (w w' : Fin d → ZMod 2) :
    {c : Fin M → ZMod 2 // coinProjection last c=w} ≃
      {c : Fin M → ZMod 2 // coinProjection last c=w'} where
  toFun c := ⟨fun j => c.val j + Function.extend last (fun i => w' i-w i) (fun _ => 0) j,
    by
      funext i
      have hc := congrFun c.property i
      unfold coinProjection at hc ⊢
      dsimp at *
      rw [h.extend_apply,hc]
      ring⟩
  invFun c := ⟨fun j => c.val j - Function.extend last (fun i => w' i-w i) (fun _ => 0) j,
    by
      funext i
      have hc := congrFun c.property i
      unfold coinProjection at hc ⊢
      dsimp at *
      rw [h.extend_apply,hc]
      ring⟩
  left_inv c := by ext j; dsimp; ring
  right_inv c := by ext j; dsimp; ring

theorem coinProjection_equal_fibers {d M : ℕ} (last : Fin d → Fin M)
    (h : Function.Injective last) (w w' : Fin d → ZMod 2) :
    Fintype.card {c : Fin M → ZMod 2 // coinProjection last c=w} =
      Fintype.card {c : Fin M → ZMod 2 // coinProjection last c=w'} := by
  classical
  exact Fintype.card_congr (coinFiberEquiv last h w w')

/-- A last occurrence can be selected for every covered coordinate; these
    chosen actual schedule times are distinct since one time has one label. -/
theorem exists_last_refresh {d M : ℕ} (schedule : Fin M → Fin d)
    (h : Function.Surjective schedule) :
    ∃ last : Fin d → Fin M, Function.Injective last ∧
      (∀ i, schedule (last i)=i) ∧
      (∀ i j, schedule j=i → j≤last i) := by
  classical
  let occ : Fin d → Finset (Fin M) := fun i => Finset.univ.filter (fun j => schedule j=i)
  have hn (i : Fin d) : (occ i).Nonempty := by
    obtain ⟨j,hj⟩ := h i
    exact ⟨j,by simp [occ,hj]⟩
  let last : Fin d → Fin M := fun i => (occ i).max' (hn i)
  have hl (i : Fin d) : schedule (last i)=i := by
    have hm := Finset.max'_mem (occ i) (hn i)
    exact (Finset.mem_filter.mp hm).2
  refine ⟨last,?_,hl,?_⟩
  · intro i j he
    rw [← hl i,← hl j,he]
  · intro i j hj
    exact Finset.le_max' _ _ (by simp [occ,hj])


end MooreGrayClock
#print axioms MooreGrayClock.gray_bijective
#print axioms MooreGrayClock.gray_successor
#print axioms MooreGrayClock.gray_reflection
#print axioms MooreGrayClock.gray_cyclic_advance
#print axioms MooreGrayClock.exactly_one_reflect
#print axioms MooreGrayClock.reflected_fiber_iff
#print axioms MooreGrayClock.reflected_fiber_exact
#print axioms MooreGrayClock.reflected_fiber_card
#print axioms MooreGrayClock.reflected_parity
#print axioms MooreGrayClock.reflected_surjective_on_parity
#print axioms MooreGrayClock.reflected_uniform_parity
#print axioms MooreGrayClock.phase_auxiliary
#print axioms MooreGrayClock.auxiliary_phase
#print axioms MooreGrayClock.parityEquiv
#print axioms MooreGrayClock.sweep_visits
#print axioms MooreGrayClock.coinProjection_surjective
#print axioms MooreGrayClock.coinProjection_equal_fibers
#print axioms MooreGrayClock.exists_last_refresh
