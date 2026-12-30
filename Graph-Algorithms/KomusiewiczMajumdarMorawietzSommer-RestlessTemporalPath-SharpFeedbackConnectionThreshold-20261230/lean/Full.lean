import Mathlib.Tactic

namespace RTPGrid
open Finset

structure CellState where
  a : Bool
  p : Bool
  q : Bool
deriving DecidableEq, Fintype

def Domain {n m : ℕ} (hit : Fin n→Fin m→Bool→Bool) (i : Fin n) (j : Fin m) (v : CellState) : Prop :=
  v.q=(v.p || hit i j v.a) ∧ (i.val=0→v.p=false) ∧ (i.val+1=n→v.q=true)

instance {n m : ℕ} (hit : Fin n→Fin m→Bool→Bool) (i : Fin n) (j : Fin m) (v : CellState) : Decidable (Domain hit i j v) := by unfold Domain; infer_instance

def CSP {n m : ℕ} (hit : Fin n→Fin m→Bool→Bool) (v : Fin n→Fin m→CellState) : Prop :=
  (∀ i j, Domain hit i j (v i j)) ∧
  (∀ i j j', j'.val=j.val+1 → (v i j).a=(v i j').a) ∧
  (∀ i i' j, i'.val=i.val+1 → (v i j).q=(v i' j).p)

def ClauseSatisfied {n m : ℕ} (hit : Fin n→Fin m→Bool→Bool) (a : Fin n→Bool) : Prop :=
  ∀ j, ∃ i, hit i j (a i)=true

def PrefixHit {n m : ℕ} (hit : Fin n→Fin m→Bool→Bool) (a : Fin n→Bool) (j : Fin m) (k : ℕ) : Prop :=
  ∃ i, i.val<k ∧ hit i j (a i)=true

theorem domain_card_le_four {n m : ℕ} (hit : Fin n→Fin m→Bool→Bool) (i : Fin n) (j : Fin m) :
    ((univ : Finset CellState).filter (Domain hit i j)).card≤4 := by
  classical
  have h : ((univ : Finset CellState).filter (Domain hit i j)).card ≤
      (univ : Finset (Bool×Bool)).card := by
    apply card_le_card_of_injOn (fun v => (v.a,v.p))
    · exact fun _ _ => mem_univ _
    · intro u hu v hv he
      have huq := (mem_filter.mp hu).2.1
      have hvq := (mem_filter.mp hv).2.1
      have ha : u.a=v.a := congrArg Prod.fst he
      have hp : u.p=v.p := congrArg Prod.snd he
      have hq : u.q=v.q := by rw [huq,hvq,ha,hp]
      cases u; cases v; simp_all
  simpa [Fintype.card_prod] using h

theorem adjacent_row_constant {m : ℕ} (hm : 0<m) (f : Fin m→Bool)
    (h : ∀ j j', j'.val=j.val+1 → f j=f j') (j : Fin m) :
    f j=f ⟨0,hm⟩ := by
  generalize hj : j.val=k
  induction k using Nat.strong_induction_on generalizing j with
  | h k ih =>
    by_cases h0 : k=0
    · exact congrArg f (Fin.ext (hj.trans h0))
    · let j' : Fin m := ⟨k-1,by have hh:=j.isLt; omega⟩
      have hstep : j.val=j'.val+1 := by dsimp [j']; omega
      have hprev := ih (k-1) (by omega) j' rfl
      exact (h j' j hstep).symm.trans hprev

theorem prefix_zero {n m : ℕ} (hit : Fin n→Fin m→Bool→Bool) (a : Fin n→Bool) (j : Fin m) :
    ¬PrefixHit hit a j 0 := by rintro ⟨i,hi,_⟩; omega

theorem prefix_step {n m : ℕ} (hit : Fin n→Fin m→Bool→Bool) (a : Fin n→Bool)
    (j : Fin m) (i : Fin n) :
    PrefixHit hit a j (i.val+1) ↔ PrefixHit hit a j i.val ∨ hit i j (a i)=true := by
  constructor
  · rintro ⟨l,hl,hhit⟩
    by_cases hh : l.val=i.val
    · exact Or.inr (by simpa [Fin.ext hh] using hhit)
    · exact Or.inl ⟨l,by omega,hhit⟩
  · rintro (⟨l,hl,hhit⟩|hh)
    · exact ⟨l,by omega,hhit⟩
    · exact ⟨i,by omega,hh⟩

theorem csp_prefix_invariant {n m : ℕ} (hm : 0<m) (hit : Fin n→Fin m→Bool→Bool)
    (v : Fin n→Fin m→CellState) (h : CSP hit v) (i : Fin n) (j : Fin m) :
    ((v i j).p=true ↔ PrefixHit hit (fun r => (v r ⟨0,hm⟩).a) j i.val) ∧
    ((v i j).q=true ↔ PrefixHit hit (fun r => (v r ⟨0,hm⟩).a) j (i.val+1)) := by
  let a : Fin n→Bool := fun r => (v r ⟨0,hm⟩).a
  generalize hi : i.val=k
  induction k using Nat.strong_induction_on generalizing i with
  | h k ih =>
    have hrow : (v i j).a=a i := adjacent_row_constant hm (fun j => (v i j).a) (h.2.1 i) j
    have hd := h.1 i j
    have hp : (v i j).p=true ↔ PrefixHit hit a j k := by
      by_cases h0 : k=0
      · have hpf := hd.2.1 (hi.trans h0)
        rw [hpf,h0]
        simp [prefix_zero]
      · let i' : Fin n := ⟨k-1,by have hh:=i.isLt; omega⟩
        have hstep : i.val=i'.val+1 := by dsimp [i']; omega
        have hprev := ih (k-1) (by omega) i' rfl
        have hvert := h.2.2 i' i j hstep
        rw [← hvert,hprev.2]
        have he : i'.val+1=k := by dsimp [i']; omega
        rw [he]
    refine ⟨hp,?_⟩
    rw [hd.1,hrow,Bool.or_eq_true,hp,← hi,prefix_step]

theorem csp_implies_sat {n m : ℕ} (hn : 0<n) (hm : 0<m)
    (hit : Fin n→Fin m→Bool→Bool) (v : Fin n→Fin m→CellState) (h : CSP hit v) :
    ClauseSatisfied hit (fun i => (v i ⟨0,hm⟩).a) := by
  intro j
  let i : Fin n := ⟨n-1,by omega⟩
  have hi : i.val+1=n := by dsimp [i]; omega
  have hq := (h.1 i j).2.2 hi
  obtain ⟨r,_,hr⟩ := (csp_prefix_invariant hm hit v h i j).2.mp hq
  exact ⟨r,hr⟩

noncomputable def satGrid {n m : ℕ} (hit : Fin n→Fin m→Bool→Bool)
    (a : Fin n→Bool) (i : Fin n) (j : Fin m) : CellState := by
  classical
  exact ⟨a i,decide (PrefixHit hit a j i.val),decide (PrefixHit hit a j (i.val+1))⟩

theorem sat_implies_csp {n m : ℕ} (hit : Fin n→Fin m→Bool→Bool)
    (a : Fin n→Bool) (h : ClauseSatisfied hit a) : CSP hit (satGrid hit a) := by
  classical
  refine ⟨?_,?_,?_⟩
  · intro i j
    unfold Domain satGrid
    simp only
    refine ⟨?_,?_,?_⟩
    · apply Bool.eq_iff_iff.mpr
      simp only [decide_eq_true_eq,Bool.or_eq_true]
      exact prefix_step hit a j i
    · intro hi
      simp [hi,prefix_zero]
    · intro hi
      apply decide_eq_true
      obtain ⟨r,hr⟩ := h j
      exact ⟨r,by rw [hi]; exact r.isLt,hr⟩
  · intro i j j' _
    simp [satGrid]
  · intro i i' j hstep
    simp [satGrid,hstep]

theorem grid_csp_iff_sat {n m : ℕ} (hn : 0<n) (hm : 0<m)
    (hit : Fin n→Fin m→Bool→Bool) :
    (∃ v, CSP hit v) ↔ ∃ a, ClauseSatisfied hit a := by
  constructor
  · rintro ⟨v,hv⟩
    exact ⟨_,csp_implies_sat hn hm hit v hv⟩
  · rintro ⟨a,ha⟩
    exact ⟨satGrid hit a,sat_implies_csp hit a ha⟩

end RTPGrid

namespace RTPDiagonal
abbrev Cell := ℕ×ℕ

def level (c : Cell) : ℕ := c.1+c.2

def phase (c : Cell) : ℕ := level c%3

def LowerNeighbor (a b : Cell) : Prop :=
  (b.1=a.1+1 ∧ b.2=a.2) ∨ (b.1=a.1 ∧ b.2=a.2+1)

def CellBefore (a b : Cell) : Prop :=
  level a<level b ∨ (level a=level b ∧ a.1<b.1)

theorem neighbor_level {a b : Cell} (h : LowerNeighbor a b) :
    level b=level a+1 := by unfold level; rcases h with ⟨h1,h2⟩|⟨h1,h2⟩ <;> omega

theorem neighbor_rows {a b : Cell} (h : LowerNeighbor a b) :
    a.1≤b.1 ∧ b.1≤a.1+1 := by rcases h with ⟨h1,h2⟩|⟨h1,h2⟩ <;> omega

theorem neighbor_phase {a b : Cell} (h : LowerNeighbor a b) :
    phase b=(phase a+1)%3 := by
  unfold phase
  rw [neighbor_level h,← Nat.mod_add_mod]

theorem neighbor_phase_ne {a b : Cell} (h : LowerNeighbor a b) : phase a≠phase b := by
  rw [neighbor_phase h]
  have hphase : phase a<3 := Nat.mod_lt _ (by decide)
  omega

theorem forward_switch_level {a b : Cell} (h : LowerNeighbor a b ∨ LowerNeighbor b a)
    (hp : phase b=(phase a+1)%3) : level b=level a+1 := by
  rcases h with h|h
  · exact neighbor_level h
  · have hrev := neighbor_phase h
    have ha : phase a<3 := Nat.mod_lt _ (by decide)
    have hb : phase b<3 := Nat.mod_lt _ (by decide)
    omega

structure Collision (D : Type*) where
  lo : Cell
  hi : Cell
  dlo : D
  dhi : D

def validCollision {D : Type*} (compatible : Cell→Cell→D→D→Prop) (c : Collision D) : Prop :=
  LowerNeighbor c.lo c.hi ∧ ¬compatible c.lo c.hi c.dlo c.dhi

def used {D : Type*} (choice : Cell→D) (p : ℕ) (c : Collision D) : Prop :=
  (phase c.lo=p ∧ c.dlo=choice c.lo) ∨ (phase c.hi=p ∧ c.dhi=choice c.hi)

theorem used_lower_iff {D : Type*} (choice : Cell→D) (c : Collision D) (h : LowerNeighbor c.lo c.hi) :
    used choice (phase c.lo) c ↔ c.dlo=choice c.lo := by
  unfold used
  simp [(neighbor_phase_ne h).symm]

theorem used_upper_iff {D : Type*} (choice : Cell→D) (c : Collision D) (h : LowerNeighbor c.lo c.hi) :
    used choice (phase c.hi) c ↔ c.dhi=choice c.hi := by
  unfold used
  simp [neighbor_phase_ne h]

theorem collision_compatibility_iff {D : Type*} (compatible : Cell→Cell→D→D→Prop) (choice : Cell→D) :
    (∀ a b, LowerNeighbor a b → compatible a b (choice a) (choice b)) ↔
      (∀ c : Collision D, validCollision compatible c →
        ¬(used choice (phase c.lo) c ∧ used choice (phase c.hi) c)) := by
  constructor
  · intro h c hc hu
    obtain ⟨hn,hbad⟩ := hc
    rw [used_lower_iff choice c hn,used_upper_iff choice c hn] at hu
    exact hbad (by rw [hu.1,hu.2]; exact h _ _ hn)
  · intro h a b hn
    by_contra hn'
    let c : Collision D := ⟨a,b,choice a,choice b⟩
    have hc : validCollision compatible c := ⟨hn,hn'⟩
    exact h c hc ⟨Or.inl ⟨rfl,rfl⟩,Or.inr ⟨rfl,rfl⟩⟩

def keyBefore (a b : Collision ℕ) : Prop :=
  level a.lo<level b.lo ∨
  (level a.lo=level b.lo ∧
    (a.lo.1<b.lo.1 ∨ (a.lo.1=b.lo.1 ∧
      (a.hi.1<b.hi.1 ∨ (a.hi.1=b.hi.1 ∧
        (a.dlo<b.dlo ∨ (a.dlo=b.dlo ∧ a.dhi<b.dhi)))))))

theorem keyBefore_asymm {a b : Collision ℕ} (h : keyBefore a b) : ¬keyBefore b a := by
  unfold keyBefore at *
  omega

theorem keyBefore_trans {a b c : Collision ℕ} (h1 : keyBefore a b) (h2 : keyBefore b c) :
    keyBefore a c := by unfold keyBefore at *; omega

theorem lower_cell_key_order (a b : Collision ℕ) (h : CellBefore a.lo b.lo) :
    keyBefore a b := by unfold CellBefore at h; unfold keyBefore; omega

theorem upper_cell_key_order (a b : Collision ℕ)
    (ha : LowerNeighbor a.lo a.hi) (hb : LowerNeighbor b.lo b.hi)
    (h : CellBefore a.hi b.hi) : keyBefore a b := by
  have hLa := neighbor_level ha
  have hLb := neighbor_level hb
  have hRa := neighbor_rows ha
  have hRb := neighbor_rows hb
  unfold CellBefore at h
  unfold keyBefore
  omega

abbrev Block := Cell × List (Collision ℕ)

theorem flatten_pairwise (blocks : List Block)
    (horder : List.Pairwise (fun a b : Block => CellBefore a.1 b.1) blocks)
    (hlocal : ∀ b∈blocks, List.Pairwise keyBefore b.2)
    (hCross : ∀ a∈blocks, ∀ b∈blocks, CellBefore a.1 b.1 →
      ∀ u∈a.2, ∀ v∈b.2, keyBefore u v) :
    List.Pairwise keyBefore (blocks.flatMap Prod.snd) := by
  induction blocks with
  | nil => simp
  | cons a blocks ih =>
    rw [List.flatMap_cons,List.pairwise_append]
    have ho := List.pairwise_cons.mp horder
    refine ⟨hlocal a (by simp),ih ho.2 (fun b hb => hlocal b (by simp [hb]))
      (fun b hb c hc h => hCross b (by simp [hb]) c (by simp [hc]) h),?_⟩
    intro u hu v hv
    obtain ⟨b,hb,hvb⟩ := List.mem_flatMap.mp hv
    exact hCross a (by simp) b (by simp [hb]) (ho.1 b hb) u hu v hvb

theorem lower_phase_collision_order (blocks : List Block)
    (horder : List.Pairwise (fun a b : Block => CellBefore a.1 b.1) blocks)
    (hlocal : ∀ b∈blocks, List.Pairwise keyBefore b.2)
    (hcell : ∀ b∈blocks, ∀ c∈b.2, c.lo=b.1) :
    List.Pairwise keyBefore (blocks.flatMap Prod.snd) := by
  apply flatten_pairwise blocks horder hlocal
  intro a ha b hb he u hu v hv
  apply lower_cell_key_order u v
  simpa only [hcell a ha u hu,hcell b hb v hv] using he

theorem upper_phase_collision_order (blocks : List Block)
    (horder : List.Pairwise (fun a b : Block => CellBefore a.1 b.1) blocks)
    (hlocal : ∀ b∈blocks, List.Pairwise keyBefore b.2)
    (hcell : ∀ b∈blocks, ∀ c∈b.2, c.hi=b.1 ∧ LowerNeighbor c.lo c.hi) :
    List.Pairwise keyBefore (blocks.flatMap Prod.snd) := by
  apply flatten_pairwise blocks horder hlocal
  intro a ha b hb he u hu v hv
  obtain ⟨hua,hun⟩ := hcell a ha u hu
  obtain ⟨hvb,hvn⟩ := hcell b hb v hv
  apply upper_cell_key_order u v hun hvn
  simpa only [hua,hvb] using he

theorem pair_order_no_return (p q : List (Collision ℕ)) (x y : Collision ℕ)
    (hp : List.Pairwise keyBefore (x::p++[y]))
    (hq : List.Pairwise keyBefore (y::q++[x])) : False := by
  have h1 := (List.pairwise_cons.mp hp).1 y (by simp)
  have h2 := (List.pairwise_cons.mp hq).1 x (by simp)
  exact keyBefore_asymm h1 h2

end RTPDiagonal

namespace RTPMacro
variable {V : Type*}

structure Arc (V : Type*) where
  p : Fin 3
  src : V
  dst : V

def phaseFilter (p : Fin 3) (l : List (Arc V)) : List (Arc V) :=
  l.filter fun e => decide (e.p=p)

theorem phaseFilter_cons (p : Fin 3) (e : Arc V) (l : List (Arc V)) :
    phaseFilter p (e::l)=if e.p=p then e::phaseFilter p l else phaseFilter p l := by
  unfold phaseFilter
  rw [List.filter_cons]
  simp

theorem phaseFilter_mem {p : Fin 3} {l : List (Arc V)} {e : Arc V} :
    e∈phaseFilter p l ↔ e∈l ∧ e.p=p := by simp [phaseFilter]

theorem phase_sorted_split (l : List (Arc V))
    (h : List.Pairwise (fun a b => a.p≤b.p) l) :
    l=phaseFilter 0 l++phaseFilter 1 l++phaseFilter 2 l := by
  induction l with
  | nil => rfl
  | cons e l ih =>
    have hh := List.pairwise_cons.mp h
    have hs := ih hh.2
    have hp : e.p=0 ∨ e.p=1 ∨ e.p=2 := by
      have hd : e.p.val=0 ∨ e.p.val=1 ∨ e.p.val=2 := by omega
      rcases hd with hd|hd|hd
      · exact Or.inl (Fin.ext hd)
      · exact Or.inr (Or.inl (Fin.ext hd))
      · exact Or.inr (Or.inr (Fin.ext hd))
    rcases hp with he|he|he
    · calc
        e::l = e::(phaseFilter 0 l++phaseFilter 1 l++phaseFilter 2 l) := congrArg (List.cons e) hs
        _ = _ := by simp [phaseFilter_cons,he]
    · have h0 : phaseFilter 0 l=[] := by
        apply List.filter_eq_nil_iff.mpr
        intro a ha hb
        have hpa : a.p=0 := of_decide_eq_true hb
        have hh' := hh.1 a ha
        rw [he,hpa] at hh'
        exact (by decide : ¬(1:Fin 3)≤0) hh'
      calc
        e::l = e::(phaseFilter 0 l++phaseFilter 1 l++phaseFilter 2 l) := congrArg (List.cons e) hs
        _ = _ := by simp [phaseFilter_cons,he,h0]
    · have hzero (p : Fin 3) (hp : p<2) : phaseFilter p l=[] := by
        apply List.filter_eq_nil_iff.mpr
        intro a ha hb
        have hpa : a.p=p := of_decide_eq_true hb
        have hh' := hh.1 a ha
        rw [he,hpa] at hh'
        exact (not_le_of_gt hp) hh'
      calc
        e::l = e::(phaseFilter 0 l++phaseFilter 1 l++phaseFilter 2 l) := congrArg (List.cons e) hs
        _ = _ := by simp [phaseFilter_cons,he,hzero 0 (by decide),hzero 1 (by decide)]

def Walk (E : Fin 3→V→V→Prop) (x y : V) : List (Arc V)→Prop
  | [] => x=y
  | e::l => x=e.src ∧ E e.p e.src e.dst ∧ Walk E e.dst y l

theorem walk_append (E : Fin 3→V→V→Prop) (a b : List (Arc V)) (x y : V) :
    Walk E x y (a++b) ↔ ∃ z, Walk E x z a ∧ Walk E z y b := by
  induction a generalizing x with
  | nil => simp [Walk]
  | cons e a ih =>
    simp only [List.cons_append,Walk,ih]
    constructor
    · rintro ⟨hx,he,z,ha,hb⟩
      exact ⟨z,⟨hx,he,ha⟩,hb⟩
    · rintro ⟨z,⟨hx,he,ha⟩,hb⟩
      exact ⟨hx,he,z,ha,hb⟩

theorem phase_block_walk {E : Fin 3→V→V→Prop} {p : Fin 3} {l : List (Arc V)}
    {x y : V} (h : Walk E x y l) (hp : ∀ e∈l, e.p=p) :
    (l=[] ∧ x=y) ∨ Relation.TransGen (E p) x y := by
  induction l generalizing x with
  | nil => exact Or.inl ⟨rfl,h⟩
  | cons e l ih =>
    obtain ⟨hx,he,hw⟩ := h
    have hep := hp e (by simp)
    have hei : E p x e.dst := by rw [hx,← hep]; exact he
    rcases ih hw (fun a ha => hp a (by simp [ha])) with ⟨_,heq⟩|hpath
    · exact Or.inr (Relation.TransGen.single (by rw [← heq]; exact hei))
    · exact Or.inr (Relation.TransGen.head hei hpath)

def Incident (E : Fin 3→V→V→Prop) (p : Fin 3) (x : V) : Prop :=
  ∃ y, E p x y ∨ E p y x

theorem path_incident {E : Fin 3→V→V→Prop} {p : Fin 3} {x y : V}
    (h : Relation.TransGen (E p) x y) : Incident E p x ∧ Incident E p y := by
  induction h with
  | single h => exact ⟨⟨_,Or.inl h⟩,⟨_,Or.inr h⟩⟩
  | tail _ h ih => exact ⟨ih.1,⟨_,Or.inr h⟩⟩

theorem path_rank_increases {E : Fin 3→V→V→Prop} (rank : Fin 3→V→ℕ)
    (hr : ∀ p x y, E p x y → rank p x<rank p y) {p : Fin 3} {x y : V}
    (h : Relation.TransGen (E p) x y) : rank p x<rank p y := by
  induction h with
  | single he => exact hr _ _ _ he
  | tail _ he ih => exact ih.trans (hr _ _ _ he)

theorem path_level_nondec {E : Fin 3→V→V→Prop} (level : Fin 3→V→ℕ)
    (hl : ∀ p x y, E p x y → level p x≤level p y) {p : Fin 3} {x y : V}
    (h : Relation.TransGen (E p) x y) : level p x≤level p y := by
  induction h with
  | single he => exact hl _ _ _ he
  | tail _ he ih => exact ih.trans (hl _ _ _ he)

def nextPhase (p : Fin 3) : Fin 3 := ⟨(p.val+1)%3,by omega⟩

def PairKeyCertificate (E : Fin 3→V→V→Prop) (key : Fin 3→Fin 3→V→ℕ) : Prop :=
  (∀ p q x, key p q x=key q p x) ∧
  (∀ p q, p≠q → ∀ x y, Incident E p x → Incident E q x →
    Incident E p y → Incident E q y → Relation.TransGen (E p) x y → key p q x<key p q y)

theorem two_phase_no_return {E : Fin 3→V→V→Prop} {key : Fin 3→Fin 3→V→ℕ}
    (hkey : PairKeyCertificate E key) {p q : Fin 3} (hne : p≠q) {x y : V}
    (hp : Relation.TransGen (E p) x y) (hq : Relation.TransGen (E q) y x) : False := by
  have hpi := path_incident hp
  have hqi := path_incident hq
  have h1 := hkey.2 p q hne x y hpi.1 hqi.2 hpi.2 hqi.1 hp
  have h2 := hkey.2 q p hne.symm y x hqi.1 hpi.2 hqi.2 hpi.1 hq
  rw [hkey.1 q p y,hkey.1 q p x] at h2
  omega

theorem three_phase_no_return {E : Fin 3→V→V→Prop} (level : Fin 3→V→ℕ)
    (hl : ∀ p x y, E p x y → level p x≤level p y)
    (hswitch : ∀ p x, Incident E p x → Incident E (nextPhase p) x →
      level (nextPhase p) x=level p x+1)
    {x y z : V} (h0 : Relation.TransGen (E 0) x y) (h1 : Relation.TransGen (E 1) y z)
    (h2 : Relation.TransGen (E 2) z x) : False := by
  have h0i := path_incident h0
  have h1i := path_incident h1
  have h2i := path_incident h2
  have h0l := path_level_nondec level hl h0
  have h1l := path_level_nondec level hl h1
  have h2l := path_level_nondec level hl h2
  have h01 : level 1 y=level 0 y+1 := hswitch 0 y h0i.2 h1i.1
  have h12 : level 2 z=level 1 z+1 := hswitch 1 z h1i.2 h2i.1
  have h20 : level 0 x=level 2 x+1 := hswitch 2 x h2i.2 h0i.1
  omega

theorem chronological_macrocycle_excluded {E : Fin 3→V→V→Prop}
    (rank level : Fin 3→V→ℕ) (key : Fin 3→Fin 3→V→ℕ)
    (hr : ∀ p x y, E p x y → rank p x<rank p y)
    (hl : ∀ p x y, E p x y → level p x≤level p y)
    (hswitch : ∀ p x, Incident E p x → Incident E (nextPhase p) x →
      level (nextPhase p) x=level p x+1)
    (hkey : PairKeyCertificate E key)
    (x : V) (l : List (Arc V)) (hne : l≠[])
    (hsorted : List.Pairwise (fun a b => a.p≤b.p) l) :
    ¬Walk E x x l := by
  intro hw
  have hsplit := phase_sorted_split l hsorted
  rw [hsplit] at hw
  obtain ⟨z,h01,h2⟩ := (walk_append E (phaseFilter 0 l++phaseFilter 1 l) (phaseFilter 2 l) x x).mp hw
  obtain ⟨y,h0,h1⟩ := (walk_append E (phaseFilter 0 l) (phaseFilter 1 l) x z).mp h01
  have p0 := phase_block_walk h0 (fun e he => (phaseFilter_mem.mp he).2)
  have p1 := phase_block_walk h1 (fun e he => (phaseFilter_mem.mp he).2)
  have p2 := phase_block_walk h2 (fun e he => (phaseFilter_mem.mp he).2)
  rcases p0 with ⟨hn0,hxy⟩|h0' <;> rcases p1 with ⟨hn1,hyz⟩|h1' <;> rcases p2 with ⟨hn2,hzx⟩|h2'
  · exact hne (by simpa [hn0,hn1,hn2] using hsplit)
  · rw [← hyz,← hxy] at h2'
    exact (lt_irrefl _) (path_rank_increases rank hr h2')
  · rw [← hxy,hzx] at h1'
    exact (lt_irrefl _) (path_rank_increases rank hr h1')
  · rw [← hxy] at h1'
    exact two_phase_no_return hkey (by decide) h1' h2'
  · rw [hyz,hzx] at h0'
    exact (lt_irrefl _) (path_rank_increases rank hr h0')
  · rw [hyz] at h0'
    exact two_phase_no_return hkey (by decide) h0' h2'
  · rw [hzx] at h1'
    exact two_phase_no_return hkey (by decide) h0' h1'
  · exact three_phase_no_return level hl hswitch h0' h1' h2'

theorem ascending_descending_length_le_one (l : List ℤ)
    (ha : List.Pairwise (·≤·) l) (hd : List.Pairwise (·>·) l) : l.length≤1 := by
  cases l with
  | nil => simp
  | cons x l =>
    cases l with
    | nil => simp
    | cons y l =>
      have h1 := (List.pairwise_cons.mp ha).1 y (by simp)
      have h2 := (List.pairwise_cons.mp hd).1 y (by simp)
      omega

theorem reversed_macro_arc_split_impossible (a b : List ℤ)
    (hdesc : List.Pairwise (·>·) (a++b)) (hsize : 3≤(a++b).length)
    (ha : List.Pairwise (·≤·) a) (hb : List.Pairwise (·≤·) b) : False := by
  have h1 := ascending_descending_length_le_one a ha (hdesc.sublist (List.sublist_append_left a b))
  have h2 := ascending_descending_length_le_one b hb (hdesc.sublist (List.sublist_append_right a b))
  simp only [List.length_append] at hsize
  omega

theorem collision_time_switch_impossible (B s t : ℤ) (hs : s≤B-3) (ht : B+5≤t) :
    ¬(s≤t ∧ t-s≤1) ∧ ¬(t≤s ∧ s-t≤1) := by omega

end RTPMacro

#print axioms RTPGrid.domain_card_le_four
#print axioms RTPGrid.adjacent_row_constant
#print axioms RTPGrid.prefix_zero
#print axioms RTPGrid.prefix_step
#print axioms RTPGrid.csp_prefix_invariant
#print axioms RTPGrid.csp_implies_sat
#print axioms RTPGrid.sat_implies_csp
#print axioms RTPGrid.grid_csp_iff_sat
#print axioms RTPDiagonal.neighbor_level
#print axioms RTPDiagonal.neighbor_rows
#print axioms RTPDiagonal.neighbor_phase
#print axioms RTPDiagonal.neighbor_phase_ne
#print axioms RTPDiagonal.forward_switch_level
#print axioms RTPDiagonal.used_lower_iff
#print axioms RTPDiagonal.used_upper_iff
#print axioms RTPDiagonal.collision_compatibility_iff
#print axioms RTPDiagonal.keyBefore_asymm
#print axioms RTPDiagonal.keyBefore_trans
#print axioms RTPDiagonal.lower_cell_key_order
#print axioms RTPDiagonal.upper_cell_key_order
#print axioms RTPDiagonal.flatten_pairwise
#print axioms RTPDiagonal.lower_phase_collision_order
#print axioms RTPDiagonal.upper_phase_collision_order
#print axioms RTPDiagonal.pair_order_no_return
#print axioms RTPMacro.phaseFilter_cons
#print axioms RTPMacro.phaseFilter_mem
#print axioms RTPMacro.phase_sorted_split
#print axioms RTPMacro.walk_append
#print axioms RTPMacro.phase_block_walk
#print axioms RTPMacro.path_incident
#print axioms RTPMacro.path_rank_increases
#print axioms RTPMacro.path_level_nondec
#print axioms RTPMacro.two_phase_no_return
#print axioms RTPMacro.three_phase_no_return
#print axioms RTPMacro.chronological_macrocycle_excluded
#print axioms RTPMacro.ascending_descending_length_le_one
#print axioms RTPMacro.reversed_macro_arc_split_impossible
#print axioms RTPMacro.collision_time_switch_impossible
