import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max
import Mathlib.Logic.Relation
import Mathlib.Data.Fintype.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

namespace BroadcastBalance
open Finset
open scoped BigOperators
noncomputable section
variable {V : Type*} [DecidableEq V]

structure Protocol (adj : V→V→Prop) (s : V) (D : V→ℕ) where
  time : V→ℕ
  parent : V→V
  root : time s=0
  legal : ∀ x,x≠s→adj (parent x) x
  earlier : ∀ x,x≠s→time (parent x)<time x
  activated : ∀ x,time x≤D x
  callsBefore : ∀ x,x≠s→time x≤D (parent x)
  capacity : ∀ x y,x≠s→y≠s→parent x=parent y→time x=time y→x=y

def replace {A : Type*} (f : V→A) (v : V) (a : A) (x : V) :=
  if x=v then a else f x

theorem replace_same {A : Type*} (f : V→A) (v : V) (a : A) : replace f v a v=a := by simp [replace]

theorem replace_other {A : Type*} (f : V→A) (v x : V) (a : A) (h : x≠v) :
    replace f v a x=f x := by simp [replace,h]

def widen {adj : V→V→Prop} {s : V} {D E : V→ℕ} (P : Protocol adj s D) (h : ∀ x,D x≤E x) :
    Protocol adj s E :=
  ⟨P.time,P.parent,P.root,P.legal,P.earlier,fun x=>(P.activated x).trans (h x),
    fun x hx=>(P.callsBefore x hx).trans (h _),P.capacity⟩

def advance {adj : V→V→Prop} {s : V} {D : V→ℕ} (P : Protocol adj s D)
    (z u : V) (h : ℕ) (hz : z≠s) (he : adj u z)
    (ht : P.time u<h) (hnew : h≤P.time z) (hd : h≤D u)
    (hfree : ∀ x,x≠s→x≠z→P.parent x=u→P.time x≠h) :
    Protocol adj s D := by
  have huz : u≠z := by intro heq; rw [heq] at ht; omega
  let t' := replace P.time z h
  let p' := replace P.parent z u
  have htL (x : V) : t' x≤P.time x := by
    by_cases hx:x=z
    · subst x; simpa [t',replace] using hnew
    · simp [t',replace,hx]
  refine ⟨t',p',?_,?_,?_,?_,?_,?_⟩
  · simp [t',replace,hz.symm,P.root]
  · intro x hx
    by_cases hxe : x=z
    · subst x; simpa [p',replace] using he
    · simpa [p',replace,hxe] using P.legal x hx
  · intro x hx
    by_cases hxe : x=z
    · subst x; simpa [t',p',replace,huz] using ht
    · have hh := (htL (P.parent x)).trans_lt (P.earlier x hx)
      simpa [t',p',replace,hxe] using hh
  · exact fun x=>(htL x).trans (P.activated x)
  · intro x hx
    by_cases hxe : x=z
    · subst x; simpa [t',p',replace] using hd
    · simpa [p',replace,hxe] using (htL x).trans (P.callsBefore x hx)
  · intro x y hx hy hp hh
    by_cases hxe : x=z
    · subst x
      by_cases hye : y=z
      · exact hye.symm
      · simp [p',replace,hye] at hp
        simp [t',replace,hye] at hh
        exact False.elim (hfree y hy hye hp.symm hh.symm)
    · by_cases hye : y=z
      · subst y
        simp [p',replace,hxe] at hp
        simp [t',replace,hxe] at hh
        exact False.elim (hfree x hx hxe hp hh)
      · simp [p',replace,hxe,hye] at hp
        simp [t',replace,hxe,hye] at hh
        exact P.capacity x y hx hy hp hh

theorem advance_time {adj : V→V→Prop} {s : V} {D : V→ℕ} (P : Protocol adj s D)
    (z u : V) (h : ℕ) (hz : z≠s) (he : adj u z)
    (ht : P.time u<h) (hnew : h≤P.time z) (hd : h≤D u) (hfree) :
    (advance P z u h hz he ht hnew hd hfree).time=replace P.time z h := rfl

theorem advance_parent {adj : V→V→Prop} {s : V} {D : V→ℕ} (P : Protocol adj s D)
    (z u : V) (h : ℕ) (hz : z≠s) (he : adj u z)
    (ht : P.time u<h) (hnew : h≤P.time z) (hd : h≤D u) (hfree) :
    (advance P z u h hz he ht hnew hd hfree).parent=replace P.parent z u := rfl

def decrease {adj : V→V→Prop} {s : V} {D : V→ℕ} (P : Protocol adj s D)
    (v : V) (ha : P.time v<D v)
    (hc : ∀ x,x≠s→P.parent x=v→P.time x<D v) :
    Protocol adj s (replace D v (D v-1)) := by
  refine ⟨P.time,P.parent,P.root,P.legal,P.earlier,?_,?_,P.capacity⟩
  · intro x
    by_cases h : x=v
    · subst x; rw [replace_same]; omega
    · rw [replace_other _ _ _ _ h]; exact P.activated x
  · intro x hx
    by_cases h : P.parent x=v
    · rw [h,replace_same]; have hh := hc x hx h; omega
    · rw [replace_other _ _ _ _ h]; exact P.callsBefore x hx

def balanced (D : V→ℕ) (u v : V) := replace (replace D u (D u+1)) v (D v-1)

theorem balance (adj : V→V→Prop) (s : V) (D : V→ℕ)
    (P : Protocol adj s D) (u v : V) (huv : u≠v) (gap : D u+2≤D v)
    (hU : ∀ z,z≠s→z≠u→adj u z) :
    Nonempty (Protocol adj s (balanced D u v)) := by
  classical
  let h := D u+1
  let D' := replace D u h
  have hD (x : V) : D x≤D' x := by
    by_cases hx:x=u
    · subst x; simp [D',replace,h]
    · simp [D',replace,hx]
  let P' := widen P hD
  have hP't : P'.time=P.time := rfl
  have hP'p : P'.parent=P.parent := rfl
  have hD'u : D' u=h := replace_same _ _ _
  have hD'v : D' v=D v := replace_other _ _ _ _ huv.symm
  have hh : P'.time u<h := by rw [hP't]; have := P.activated u; omega
  have hfree : ∀ x,x≠s→P'.parent x=u→P'.time x≠h := by
    intro x hx hp ht
    have hhx := P.callsBefore x hx
    rw [hP'p] at hp; rw [hP't] at ht
    rw [hp,ht] at hhx
    omega
  have hbal : replace D' v (D' v-1)=balanced D u v := by rw [hD'v]; rfl
  -- If v has no final-slot call, an early activation already suffices.
  by_cases hvEarly : P.time v≤h
  · by_cases hvLast : ∃ z,z≠s ∧ P.parent z=v ∧ P.time z=D v
    · obtain ⟨z,hz,hpz,htz⟩ := hvLast
      have hzu : z≠u := by intro he; rw [he] at htz; have := P.activated u; omega
      have hzv : z≠v := by
        intro he; subst z
        have hh := P.earlier v hz
        rw [hpz] at hh
        omega
      have hnew : h≤P'.time z := by rw [hP't,htz]; omega
      let P'' := advance P' z u h hz (hU z hz hzu) hh hnew hD'u.ge
        (fun x hx _ hp=>hfree x hx hp)
      have hact : P''.time v<D' v := by
        change replace P.time z h v<D' v
        rw [replace_other _ _ _ _ hzv.symm,hD'v]
        omega
      have hcalls : ∀ x,x≠s→P''.parent x=v→P''.time x<D' v := by
        intro x hx hp
        change replace P.parent z u x=v at hp
        change replace P.time z h x<D' v
        have hxz : x≠z := by intro he; subst x; rw [replace_same] at hp; exact huv hp
        rw [replace_other _ _ _ _ hxz] at hp
        rw [replace_other _ _ _ _ hxz,hD'v]
        have h1 := P.callsBefore x hx
        rw [hp] at h1
        by_contra! h2
        exact hxz (P.capacity x z hx hz (hp.trans hpz.symm) (by omega))
      rw [←hbal]
      exact ⟨decrease P'' v hact hcalls⟩
    · have hact : P'.time v<D' v := by rw [hP't,hD'v]; omega
      have hcalls : ∀ x,x≠s→P'.parent x=v→P'.time x<D' v := by
        intro x hx hp
        rw [hP'p] at hp
        rw [hP't,hD'v]
        have hhx := P.callsBefore x hx
        rw [hp] at hhx
        by_contra! h2
        exact hvLast ⟨x,hx,hp,by omega⟩
      rw [←hbal]
      exact ⟨decrease P' v hact hcalls⟩
  · have hvs : v≠s := by intro he; rw [he,P.root] at hvEarly; omega
    have hvh : h≤P'.time v := by rw [hP't]; omega
    let P'' := advance P' v u h hvs (hU v hvs huv.symm) hh hvh hD'u.ge
      (fun x hx _ hp=>hfree x hx hp)
    have hvt : P''.time v=h := replace_same _ _ _
    have hvp : P''.parent v=u := replace_same _ _ _
    have hotherT (x : V) (hx : x≠v) : P''.time x=P.time x := replace_other _ _ _ _ hx
    have hotherP (x : V) (hx : x≠v) : P''.parent x=P.parent x := replace_other _ _ _ _ hx
    by_cases hvLast : ∃ z,z≠s ∧ P.parent z=v ∧ P.time z=D v
    · obtain ⟨z,hz,hpz,htz⟩ := hvLast
      have hzv : z≠v := by intro he; subst z; have hh := P.earlier v hz; rw [hpz] at hh; omega
      have htv : P.time v<D v := by have hh := P.earlier z hz; rw [hpz,htz] at hh; exact hh
      have hfreeV : ∀ x,x≠s→x≠z→P''.parent x=v→P''.time x≠P.time v := by
        intro x hx _ hp ht
        have hxv : x≠v := by intro he; subst x; rw [hvp] at hp; exact huv hp
        rw [hotherP x hxv] at hp
        rw [hotherT x hxv] at ht
        have hh := P.earlier x hx
        rw [hp,ht] at hh
        omega
      let P''' := advance P'' z v (P.time v) hz (hpz ▸ P.legal z hz)
        (by rw [hvt]; omega) (by rw [hotherT z hzv,htz]; omega)
        (by rw [hD'v]; omega) hfreeV
      have hact : P'''.time v<D' v := by
        change replace P''.time z (P.time v) v<D' v
        rw [replace_other _ _ _ _ hzv.symm,hvt,hD'v]
        omega
      have hcalls : ∀ x,x≠s→P'''.parent x=v→P'''.time x<D' v := by
        intro x hx hp
        change replace P''.parent z v x=v at hp
        change replace P''.time z (P.time v) x<D' v
        by_cases hxz : x=z
        · subst x; rw [replace_same,hD'v]; exact htv
        · rw [replace_other _ _ _ _ hxz] at hp
          rw [replace_other _ _ _ _ hxz,hD'v]
          have hxv : x≠v := by intro he; subst x; rw [hvp] at hp; exact huv hp
          rw [hotherP x hxv] at hp
          rw [hotherT x hxv]
          have hh := P.callsBefore x hx
          rw [hp] at hh
          by_contra! h2
          exact hxz (P.capacity x z hx hz (hp.trans hpz.symm) (by omega))
      rw [←hbal]
      exact ⟨decrease P''' v hact hcalls⟩
    · have hact : P''.time v<D' v := by rw [hvt,hD'v]; omega
      have hcalls : ∀ x,x≠s→P''.parent x=v→P''.time x<D' v := by
        intro x hx hp
        have hxv : x≠v := by intro he; subst x; rw [hvp] at hp; exact huv hp
        rw [hotherP x hxv] at hp
        rw [hotherT x hxv,hD'v]
        have hh := P.callsBefore x hx
        rw [hp] at hh
        by_contra! h2
        exact hvLast ⟨x,hx,hp,by omega⟩
      rw [←hbal]
      exact ⟨decrease P'' v hact hcalls⟩


section Assignment
variable {L : Type*} [Fintype L] [DecidableEq L]

def reassign (a : L→V) (v : ℕ→V) (leaf : ℕ→L) (n : ℕ) (w : L) : V := by
  classical
  exact if h:∃ i<n,leaf i=w then v (h.choose+1) else a w

omit [DecidableEq V] [Fintype L] in
theorem reassign_on (a : L→V) (v : ℕ→V) (leaf : ℕ→L) (n i : ℕ)
    (hi : i<n) (hinj : Set.InjOn leaf (Set.Iio n)) :
    reassign a v leaf n (leaf i)=v (i+1) := by
  classical
  unfold reassign
  have h : ∃ j<n,leaf j=leaf i := ⟨i,hi,rfl⟩
  rw [dif_pos h]
  have he := hinj h.choose_spec.1 hi h.choose_spec.2
  rw [he]

omit [DecidableEq V] [Fintype L] in
theorem reassign_off (a : L→V) (v : ℕ→V) (leaf : ℕ→L) (n : ℕ) (w : L)
    (h : ¬∃ i<n,leaf i=w) : reassign a v leaf n w=a w := by
  classical
  unfold reassign
  rw [dif_neg h]

omit [DecidableEq V] [Fintype L] [DecidableEq L] in
theorem leaf_path_inj (a : L→V) (v : ℕ→V) (leaf : ℕ→L) (n : ℕ)
    (hv : Set.InjOn v (Set.Iio n)) (ha : ∀ i<n,a (leaf i)=v i) :
    Set.InjOn leaf (Set.Iio n) := by
  intro i hi j hj he
  apply hv hi hj
  rw [←ha i hi,←ha j hj,he]

omit [DecidableEq V] [Fintype L] in
theorem reassign_admissible (a : L→V) (v : ℕ→V) (leaf : ℕ→L) (n : ℕ)
    (allowed : L→V→Prop) (ha : ∀ w,allowed w (a w))
    (hpath : ∀ i<n,allowed (leaf i) (v (i+1))) :
    ∀ w,allowed w (reassign a v leaf n w) := by
  classical
  intro w
  unfold reassign
  split
  · rename_i h
    exact Eq.mp (congrArg (fun q=>allowed q (v (h.choose+1))) h.choose_spec.2) (hpath h.choose h.choose_spec.1)
  · exact ha w

def load (a : L→V) (x : V) : ℤ := ∑ w:L, if a w=x then (1:ℤ) else 0

def indicator (v x : V) : ℤ := if v=x then 1 else 0

theorem telescope_indicator (v : ℕ→V) (x : V) (n : ℕ) :
    (∑ i∈range n, (indicator (v (i+1)) x-indicator (v i) x))=
      indicator (v n) x-indicator (v 0) x := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ,ih]; ring

theorem exchange_load (a : L→V) (v : ℕ→V) (leaf : ℕ→L) (n : ℕ) (x : V)
    (hv : Set.InjOn v (Set.Iio n)) (ha : ∀ i<n,a (leaf i)=v i) :
    load (reassign a v leaf n) x-load a x=indicator (v n) x-indicator (v 0) x := by
  classical
  have hl := leaf_path_inj a v leaf n hv ha
  let f : L→ℤ := fun w=>indicator (reassign a v leaf n w) x-indicator (a w) x
  have hsum : load (reassign a v leaf n) x-load a x=∑ w:L,f w := by
    unfold load f indicator
    rw [sum_sub_distrib]
  have hsubset : (range n).image leaf⊆(univ : Finset L) := subset_univ _
  have hrestrict : ∑ w∈(range n).image leaf,f w=∑ w:L,f w := by
    apply sum_subset hsubset
    intro w hw hnot
    have h : ¬∃ i<n,leaf i=w := by
      rintro ⟨i,hi,he⟩
      exact hnot (mem_image.mpr ⟨i,mem_range.mpr hi,he⟩)
    simp [f,reassign_off a v leaf n w h]
  have hImage : ∑ w∈(range n).image leaf,f w=∑ i∈range n,f (leaf i) := by
    exact sum_image (fun i hi j hj he=>hl (mem_range.mp hi) (mem_range.mp hj) he)
  rw [hsum,←hrestrict,hImage,←telescope_indicator]
  apply sum_congr rfl
  intro i hi
  dsimp [f]
  rw [reassign_on a v leaf n i (mem_range.mp hi) hl,ha i (mem_range.mp hi)]

theorem exchange_endpoint_loads (a : L→V) (v : ℕ→V) (leaf : ℕ→L) (n : ℕ)
    (hv : Set.InjOn v (Set.Iio n)) (ha : ∀ i<n,a (leaf i)=v i) (hend : v 0≠v n) :
    load (reassign a v leaf n) (v 0)=load a (v 0)-1 ∧
      load (reassign a v leaf n) (v n)=load a (v n)+1 ∧
      ∀ x,x≠v 0→x≠v n→load (reassign a v leaf n) x=load a x := by
  have h0 := exchange_load a v leaf n (v 0) hv ha
  have h1 := exchange_load a v leaf n (v n) hv ha
  simp [indicator,hend,hend.symm] at h0 h1
  refine ⟨by omega,by omega,?_⟩
  intro x hx0 hxn
  have hh := exchange_load a v leaf n x hv ha
  simp [indicator,hx0.symm,hxn.symm] at hh
  exact sub_eq_zero.mp hh


section Objective
variable [Fintype V]

def squareCost (a : L→V) : ℤ := ∑ x:V,(load a x)^2

theorem exchange_square_change (a : L→V) (v : ℕ→V) (leaf : ℕ→L) (n : ℕ)
    (hv : Set.InjOn v (Set.Iio n)) (ha : ∀ i<n,a (leaf i)=v i) (hend : v 0≠v n) :
    squareCost (reassign a v leaf n)-squareCost a=
      2*(load a (v n)-load a (v 0)+1) := by
  obtain ⟨h0,h1,hother⟩ := exchange_endpoint_loads a v leaf n hv ha hend
  let f : V→ℤ := fun x=>(load (reassign a v leaf n) x)^2-(load a x)^2
  have he : squareCost (reassign a v leaf n)-squareCost a=∑ x:V,f x := by
    unfold squareCost f
    rw [sum_sub_distrib]
  have hsum : ∑ x∈({v 0,v n} : Finset V),f x=∑ x:V,f x := by
    apply sum_subset (subset_univ _)
    intro x hx hnot
    have hx0 : x≠v 0 := by intro hh; exact hnot (by simp [hh])
    have hxn : x≠v n := by intro hh; exact hnot (by simp [hh])
    simp [f,hother x hx0 hxn]
  rw [he,←hsum,sum_insert (by simp [hend]),sum_singleton]
  dsimp [f]
  rw [h0,h1]
  ring

theorem exchange_square_improves (a : L→V) (v : ℕ→V) (leaf : ℕ→L) (n : ℕ)
    (hv : Set.InjOn v (Set.Iio n)) (ha : ∀ i<n,a (leaf i)=v i) (hend : v 0≠v n)
    (hgap : load a (v n)+2≤load a (v 0)) :
    squareCost (reassign a v leaf n)≤squareCost a-2 := by
  have hh := exchange_square_change a v leaf n hv ha hend
  omega


def exchangeArc (a : L→V) (allowed : L→V→Prop) (u v : V) : Prop :=
  ∃ w,a w=u ∧ allowed w v

def reaches (a : L→V) (allowed : L→V→Prop) : V→V→Prop :=
  Relation.ReflTransGen (exchangeArc a allowed)

def predecessors (a : L→V) (allowed : L→V→Prop) (v : V) : Finset V := by
  classical
  exact univ.filter (fun u=>reaches a allowed u v)

omit [DecidableEq V] [Fintype L] [DecidableEq L] in
theorem mem_predecessors (a : L→V) (allowed : L→V→Prop) (u v : V) :
    u∈predecessors a allowed v ↔ reaches a allowed u v := by
  classical
  simp [predecessors]

omit [DecidableEq V] [Fintype L] [DecidableEq L] in
theorem predecessors_nonempty (a : L→V) (allowed : L→V→Prop) (v : V) :
    (predecessors a allowed v).Nonempty :=
  ⟨v,(mem_predecessors a allowed v v).mpr Relation.ReflTransGen.refl⟩

def marginalValues (a : L→V) (allowed : L→V→Prop) (v : V) :=
  (predecessors a allowed v).image (fun u=>2*load a u-1)

omit [DecidableEq L] in
theorem marginalValues_nonempty (a : L→V) (allowed : L→V→Prop) (v : V) :
    (marginalValues a allowed v).Nonempty :=
  (predecessors_nonempty a allowed v).image _

def potential (a : L→V) (allowed : L→V→Prop) (v : V) :=
  (marginalValues a allowed v).max' (marginalValues_nonempty a allowed v)

omit [DecidableEq L] in
theorem potential_lower (a : L→V) (allowed : L→V→Prop) (v : V) :
    2*load a v-1≤potential a allowed v := by
  apply le_max'
  exact mem_image.mpr ⟨v,(mem_predecessors a allowed v v).mpr Relation.ReflTransGen.refl,rfl⟩

omit [DecidableEq L] in
theorem potential_upper (a : L→V) (allowed : L→V→Prop) (v : V)
    (h : ∀ u,reaches a allowed u v→load a u≤load a v+1) :
    potential a allowed v≤2*load a v+1 := by
  obtain ⟨u,hu,he⟩ := mem_image.mp (max'_mem _ (marginalValues_nonempty a allowed v))
  have hh := h u ((mem_predecessors a allowed u v).mp hu)
  change 2*load a u-1=potential a allowed v at he
  omega

omit [DecidableEq L] in
theorem potential_monotone (a : L→V) (allowed : L→V→Prop) (u v : V)
    (h : reaches a allowed u v) : potential a allowed u≤potential a allowed v := by
  obtain ⟨w,hw,he⟩ := mem_image.mp (max'_mem _ (marginalValues_nonempty a allowed u))
  have hh := ((mem_predecessors a allowed w u).mp hw).trans h
  have hz : 2*load a w-1∈marginalValues a allowed v :=
    mem_image.mpr ⟨w,(mem_predecessors a allowed w v).mpr hh,rfl⟩
  change 2*load a w-1=potential a allowed u at he
  rw [←he]
  exact le_max' _ _ hz

theorem square_supporting (x y p : ℤ) (hp1 : 2*x-1≤p) (hp2 : p≤2*x+1) :
    p*(y-x)≤y^2-x^2 := by
  by_cases h : x≤y
  · by_cases he : x=y
    · subst y; simp
    · have hd : 1≤y-x := by omega
      have hh := mul_nonneg (sub_nonneg.mpr hp2) (sub_nonneg.mpr h)
      have hh' := mul_nonneg (sub_nonneg.mpr hd) (show 0≤y-x by omega)
      nlinarith
  · have hd : 1≤x-y := by omega
    have hh := mul_nonneg (sub_nonneg.mpr hp1) (show 0≤x-y by omega)
    have hh' := mul_nonneg (sub_nonneg.mpr hd) (show 0≤x-y by omega)
    nlinarith

omit [DecidableEq L] in
theorem potential_load_sum (a : L→V) (p : V→ℤ) :
    (∑ v:V,p v*load a v)=∑ w:L,p (a w) := by
  classical
  simp only [load,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro w hw
  simp only [mul_ite,mul_one,mul_zero]
  simp [eq_comm]

omit [DecidableEq L] in
theorem no_improving_reach_optimal (a : L→V) (allowed : L→V→Prop)
    (h : ∀ u v,reaches a allowed u v→load a u≤load a v+1)
    (b : L→V) (hb : ∀ w,allowed w (b w)) :
    squareCost a≤squareCost b := by
  let p := potential a allowed
  have hpoint (v : V) : p v*(load b v-load a v)≤(load b v)^2-(load a v)^2 :=
    square_supporting _ _ _ (potential_lower a allowed v) (potential_upper a allowed v (fun u hu=>h u v hu))
  have hsum := sum_le_sum (fun v (_ : v∈(univ : Finset V))=>hpoint v)
  simp only [mul_sub,sum_sub_distrib] at hsum
  rw [potential_load_sum b p,potential_load_sum a p] at hsum
  have hp (w : L) : p (a w)≤p (b w) :=
    potential_monotone a allowed (a w) (b w) (Relation.ReflTransGen.single ⟨w,rfl,hb w⟩)
  have htotal := sum_le_sum (fun w (_ : w∈(univ : Finset L))=>hp w)
  unfold squareCost
  omega

omit [DecidableEq L] in
theorem nonoptimal_has_reach_gap (a : L→V) (allowed : L→V→Prop)
    (b : L→V) (hb : ∀ w,allowed w (b w)) (hlt : squareCost b<squareCost a) :
    ∃ u v,reaches a allowed u v ∧ load a v+2≤load a u := by
  by_contra! hn
  have h : ∀ u v,reaches a allowed u v→load a u≤load a v+1 := by
    intro u v huv
    have hh := hn u v huv
    omega
  exact (not_le_of_gt hlt) (no_improving_reach_optimal a allowed h b hb)


section Paths
variable {A : Type*}

theorem reach_walk (rel : A→A→Prop) (u w : A) (h : Relation.ReflTransGen rel u w) :
    ∃ n : ℕ, ∃ p : ℕ→A, p 0=u ∧ p n=w ∧ ∀ i<n,rel (p i) (p (i+1)) := by
  induction h with
  | refl => exact ⟨0,fun _=>u,rfl,rfl,fun i hi=>by omega⟩
  | @tail v w h hw ih =>
    obtain ⟨n,p,h0,hn,hp⟩ := ih
    let q : ℕ→A := fun i=>if i=n+1 then w else p i
    refine ⟨n+1,q,by simp [q,h0],by simp [q],?_⟩
    intro i hi
    by_cases he : i=n
    · subst i; simpa [q,hn] using hw
    · have hi1 : i≠n+1 := by omega
      have hi2 : i+1≠n+1 := by omega
      simpa [q,he,hi1,hi2] using hp i (by omega)

theorem walk_shorten (rel : A→A→Prop) (n : ℕ) (p : ℕ→A) (hp : ∀ k<n,rel (p k) (p (k+1)))
    (i j : ℕ) (hij : i<j) (hjn : j≤n) (he : p i=p j) :
    ∃ q : ℕ→A,q 0=p 0 ∧ q (n-(j-i))=p n ∧ ∀ k<n-(j-i),rel (q k) (q (k+1)) := by
  let d := j-i
  let q : ℕ→A := fun k=>if k<i then p k else p (k+d)
  have hd : i+d=j := by dsimp [d]; omega
  have hn : n-d+d=n := by dsimp [d]; omega
  have hni : i≤n-d := by dsimp [d]; omega
  refine ⟨q,?_,?_,?_⟩
  · by_cases hi : 0<i
    · simp [q,hi]
    · have h0 : i=0 := by omega
      rw [h0,zero_add] at hd
      simp [q,h0,hd,←he]
  · rw [show q (n-d)=p (n-d+d) by simp [q,not_lt.mpr hni],hn]
  · intro k hk
    by_cases hki : k<i
    · by_cases hk1 : k+1<i
      · simpa [q,hki,hk1] using hp k (by omega)
      · have hke : k+1=i := by omega
        have h1 : q k=p k := by simp [q,hki]
        have h2 : q (k+1)=p (k+1) := by
          rw [hke]; simp [q,hd,←he]
        rw [h1,h2]
        exact hp k (by omega)
    · have hk1 : ¬k+1<i := by omega
      simp only [q,if_neg hki,if_neg hk1]
      have he' : k+1+d=k+d+1 := by omega
      rw [he']
      exact hp (k+d) (by omega)

theorem simple_reach_walk (rel : A→A→Prop) (u w : A) (h : Relation.ReflTransGen rel u w) :
    ∃ n : ℕ, ∃ p : ℕ→A, p 0=u ∧ p n=w ∧ (∀ i<n,rel (p i) (p (i+1))) ∧
      Set.InjOn p (Set.Iic n) := by
  classical
  let pred : ℕ→Prop := fun n=>∃ p : ℕ→A,p 0=u ∧ p n=w ∧ ∀ i<n,rel (p i) (p (i+1))
  have he : ∃ n,pred n := reach_walk rel u w h
  obtain ⟨p,h0,hn,hp⟩ := (Nat.find_spec he : pred (Nat.find he))
  refine ⟨Nat.find he,p,h0,hn,hp,?_⟩
  have noRepeat (i j : ℕ) (hij : i<j) (hj : j≤Nat.find he) : p i≠p j := by
    intro hrep
    obtain ⟨q,hq0,hqn,hqp⟩ := walk_shorten rel (Nat.find he) p hp i j hij hj hrep
    have hmin := Nat.find_min' he (show pred (Nat.find he-(j-i)) from ⟨q,hq0.trans h0,hqn.trans hn,hqp⟩)
    omega
  intro i hi j hj hEq
  by_contra! hne
  rcases lt_or_gt_of_ne hne with hlt|hlt
  · exact noRepeat i j hlt hj hEq
  · exact noRepeat j i hlt hi hEq.symm

end Paths

omit [DecidableEq V] [Fintype L] [DecidableEq L] [Fintype V] in
theorem exchange_gap_path (a : L→V) (allowed : L→V→Prop) (u w : V)
    (hr : reaches a allowed u w) (hne : u≠w) :
    ∃ n : ℕ,∃ p : ℕ→V,∃ leaf : ℕ→L,
      p 0=u ∧ p n=w ∧ Set.InjOn p (Set.Iio n) ∧
      (∀ i<n,a (leaf i)=p i) ∧ (∀ i<n,allowed (leaf i) (p (i+1))) := by
  classical
  obtain ⟨n,p,h0,hn,hp,hinj⟩ := simple_reach_walk (exchangeArc a allowed) u w hr
  have hpos : 0<n := by
    by_contra! hh
    have hn0 : n=0 := by omega
    rw [hn0] at hn
    exact hne (h0.symm.trans hn)
  obtain ⟨w0,hw0⟩ := hp 0 hpos
  let leaf : ℕ→L := fun i=>if hi:i<n then (hp i hi).choose else w0
  refine ⟨n,p,leaf,h0,hn,fun i hi j hj h=>hinj (show i≤n from Nat.le_of_lt hi) (show j≤n from Nat.le_of_lt hj) h,?_,?_⟩
  · intro i hi
    simpa [leaf,hi] using (hp i hi).choose_spec.1
  · intro i hi
    simpa [leaf,hi] using (hp i hi).choose_spec.2

theorem nonoptimal_exchange (a : L→V) (allowed : L→V→Prop)
    (b : L→V) (hb : ∀ w,allowed w (b w)) (hlt : squareCost b<squareCost a)
    (ha : ∀ w,allowed w (a w)) :
    ∃ a' : L→V,∃ u v : V,u≠v ∧ load a v+2≤load a u ∧
      (∀ w,allowed w (a' w)) ∧ load a' u=load a u-1 ∧ load a' v=load a v+1 ∧
      (∀ x,x≠u→x≠v→load a' x=load a x) ∧ squareCost a'≤squareCost a-2 := by
  obtain ⟨u,w,hr,hgap⟩ := nonoptimal_has_reach_gap a allowed b hb hlt
  have hne : u≠w := by intro he; rw [he] at hgap; omega
  obtain ⟨n,p,leaf,h0,hn,hpi,hpa,hpb⟩ := exchange_gap_path a allowed u w hr hne
  have hend : p 0≠p n := by rw [h0,hn]; exact hne
  let a' := reassign a p leaf n
  obtain ⟨hu,hv,ho⟩ := exchange_endpoint_loads a p leaf n hpi hpa hend
  have hh := exchange_square_improves a p leaf n hpi hpa hend (by rw [h0,hn]; exact hgap)
  rw [h0] at hu
  rw [hn] at hv
  rw [h0,hn] at ho
  exact ⟨a',u,w,hne,hgap,reassign_admissible a p leaf n allowed ha hpb,hu,hv,ho,hh⟩


omit [DecidableEq L] [Fintype V] in
theorem load_nonneg (a : L→V) (v : V) : 0≤load a v := by
  unfold load
  exact sum_nonneg (fun w _=>by split <;> omega)

omit [DecidableEq L] [Fintype V] in
theorem load_positive_parent (a : L→V) (v : V) (h : 0<load a v) : ∃ w,a w=v := by
  by_contra! hn
  simp [load,hn] at h

omit [DecidableEq L] in
theorem squareCost_nonneg (a : L→V) : 0≤squareCost a :=
  sum_nonneg (fun _ _=>sq_nonneg _)

def deadline (a : L→V) (T : ℕ) (v : V) : ℕ := T-(load a v).toNat

def feasible (adj : V→V→Prop) (s : V) (allowed : L→V→Prop) (T : ℕ) (a : L→V) : Prop :=
  (∀ w,allowed w (a w)) ∧ (∀ v,load a v≤(T:ℤ)) ∧ Nonempty (Protocol adj s (deadline a T))

omit [DecidableEq L] [Fintype V] in
theorem deadline_gap (a : L→V) (T : ℕ) (u v : V) (hfit : ∀ x,load a x≤(T:ℤ))
    (hgap : load a v+2≤load a u) :
    deadline a T u+2≤deadline a T v := by
  have hu := Int.toNat_of_nonneg (load_nonneg a u)
  have hv := Int.toNat_of_nonneg (load_nonneg a v)
  have h1 := hfit u
  have h2 := hfit v
  unfold deadline
  omega

omit [DecidableEq L] [Fintype V] in
theorem transfer_deadline (a a' : L→V) (T : ℕ) (u v : V) (huv : u≠v)
    (hfit : ∀ x,load a x≤(T:ℤ)) (hgap : load a v+2≤load a u)
    (hu : load a' u=load a u-1) (hv : load a' v=load a v+1)
    (ho : ∀ x,x≠u→x≠v→load a' x=load a x) :
    (∀ x,load a' x≤(T:ℤ)) ∧ deadline a' T=balanced (deadline a T) u v := by
  have hu0 := load_nonneg a u
  have hv0 := load_nonneg a v
  have hfit' (x : V) : load a' x≤(T:ℤ) := by
    by_cases hxu : x=u
    · subst x; rw [hu]; have := hfit u; omega
    · by_cases hxv : x=v
      · subst x; rw [hv]; have := hfit u; omega
      · rw [ho x hxu hxv]; exact hfit x
  refine ⟨hfit',?_⟩
  funext x
  by_cases hxu : x=u
  · subst x
    have h1 := Int.toNat_of_nonneg hu0
    have h2 := Int.toNat_of_nonneg (load_nonneg a' u)
    have h3 := hfit u
    unfold balanced deadline
    rw [replace_other _ _ _ _ huv,replace_same]
    omega
  · by_cases hxv : x=v
    · subst x
      have h1 := Int.toNat_of_nonneg hv0
      have h2 := Int.toNat_of_nonneg (load_nonneg a' v)
      have h3 := hfit' v
      unfold balanced deadline
      rw [replace_same]
      omega
    · unfold balanced deadline
      rw [replace_other _ _ _ _ hxv,replace_other _ _ _ _ hxu,ho x hxu hxv]

theorem feasible_improvement (adj : V→V→Prop) (s : V) (C : V→Prop) (allowed : L→V→Prop)
    (hclique : ∀ x y,C x→C y→x≠y→adj x y) (hcover : ∀ x,x≠s→C x)
    (hall : ∀ w v,allowed w v→C v) (T : ℕ)
    (a b : L→V) (ha : feasible adj s allowed T a) (hb : ∀ w,allowed w (b w))
    (hlt : squareCost b<squareCost a) :
    ∃ a',feasible adj s allowed T a' ∧ squareCost a'≤squareCost a-2 := by
  obtain ⟨had,hfit,⟨P⟩⟩ := ha
  obtain ⟨a',u,v,huv,hgap,ha',hu,hv,ho,hcost⟩ := nonoptimal_exchange a allowed b hb hlt had
  have huPos : 0<load a u := by have hh := load_nonneg a v; omega
  obtain ⟨w,hw⟩ := load_positive_parent a u huPos
  have huC : C u := hw ▸ hall w (a w) (had w)
  have hU : ∀ z,z≠s→z≠u→adj u z := fun z hz hzu=>hclique u z huC (hcover z hz) hzu.symm
  have hDgap := deadline_gap a T u v hfit hgap
  obtain ⟨Q⟩ := balance adj s (deadline a T) P u v huv hDgap hU
  obtain ⟨hfit',hD⟩ := transfer_deadline a a' T u v huv hfit hgap hu hv ho
  exact ⟨a',⟨ha',hfit',⟨hD.symm ▸ Q⟩⟩,hcost⟩

theorem feasible_global_minimum (adj : V→V→Prop) (s : V) (C : V→Prop) (allowed : L→V→Prop)
    (hclique : ∀ x y,C x→C y→x≠y→adj x y) (hcover : ∀ x,x≠s→C x)
    (hall : ∀ w v,allowed w v→C v) (T : ℕ)
    (h : ∃ a : L→V,feasible adj s allowed T a) :
    ∃ a : L→V,feasible adj s allowed T a ∧
      ∀ b : L→V,(∀ w,allowed w (b w))→squareCost a≤squareCost b := by
  classical
  obtain ⟨a0,ha0⟩ := h
  let pred : ℕ→Prop := fun n=>∃ a : L→V,feasible adj s allowed T a ∧ (squareCost a).toNat=n
  have he : ∃ n,pred n := ⟨_,a0,ha0,rfl⟩
  obtain ⟨a,ha,hcost⟩ := (Nat.find_spec he : pred (Nat.find he))
  refine ⟨a,ha,?_⟩
  intro b hb
  by_contra! hlt
  obtain ⟨a',ha',hcost'⟩ := feasible_improvement adj s C allowed hclique hcover hall T a b ha hb hlt
  have hmin := Nat.find_min' he (show pred (squareCost a').toNat from ⟨a',ha',rfl⟩)
  have hh := Int.toNat_of_nonneg (squareCost_nonneg a)
  have hh' := Int.toNat_of_nonneg (squareCost_nonneg a')
  omega

end Objective
end Assignment
end
end BroadcastBalance
#print axioms BroadcastBalance.replace_same
#print axioms BroadcastBalance.replace_other
#print axioms BroadcastBalance.advance_time
#print axioms BroadcastBalance.advance_parent
#print axioms BroadcastBalance.balance
#print axioms BroadcastBalance.reassign_on
#print axioms BroadcastBalance.reassign_off
#print axioms BroadcastBalance.leaf_path_inj
#print axioms BroadcastBalance.reassign_admissible
#print axioms BroadcastBalance.telescope_indicator
#print axioms BroadcastBalance.exchange_load
#print axioms BroadcastBalance.exchange_endpoint_loads
#print axioms BroadcastBalance.exchange_square_change
#print axioms BroadcastBalance.exchange_square_improves
#print axioms BroadcastBalance.mem_predecessors
#print axioms BroadcastBalance.predecessors_nonempty
#print axioms BroadcastBalance.marginalValues_nonempty
#print axioms BroadcastBalance.potential_lower
#print axioms BroadcastBalance.potential_upper
#print axioms BroadcastBalance.potential_monotone
#print axioms BroadcastBalance.square_supporting
#print axioms BroadcastBalance.potential_load_sum
#print axioms BroadcastBalance.no_improving_reach_optimal
#print axioms BroadcastBalance.nonoptimal_has_reach_gap
#print axioms BroadcastBalance.reach_walk
#print axioms BroadcastBalance.walk_shorten
#print axioms BroadcastBalance.simple_reach_walk
#print axioms BroadcastBalance.exchange_gap_path
#print axioms BroadcastBalance.nonoptimal_exchange
#print axioms BroadcastBalance.load_nonneg
#print axioms BroadcastBalance.load_positive_parent
#print axioms BroadcastBalance.squareCost_nonneg
#print axioms BroadcastBalance.deadline_gap
#print axioms BroadcastBalance.transfer_deadline
#print axioms BroadcastBalance.feasible_improvement
#print axioms BroadcastBalance.feasible_global_minimum
