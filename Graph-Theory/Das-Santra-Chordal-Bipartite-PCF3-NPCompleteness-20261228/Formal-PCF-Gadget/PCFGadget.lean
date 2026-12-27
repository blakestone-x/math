/- Actual nine-vertex proper-conflict-free gadget over arbitrary simple graphs.
Das–Santra arXiv:2611.08534v1 §8. Exact efficient domination equivalence on
nonisolated bipartite input, explicit four-coloring and two-palette obstruction.
Chordal preservation, complexity and isolate handling in mathematical manuscript. -/
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Tactic

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
namespace PCFGadget

inductive Role
| b | b' | x | a | y | z | lx | la | ly
deriving DecidableEq, Fintype

open Role

def external : Role → Prop
| b | b' | x => True
| _ => False

def localEdge : Role → Role → Prop
| b,y | y,b | b',y | y,b' | b,z | z,b | b',z | z,b' | x,z | z,x |
  a,y | y,a | a,z | z,a | x,lx | lx,x | a,la | la,a | y,ly | ly,y => True
| _,_ => False

theorem local_symmetric (r t : Role) : localEdge r t ↔ localEdge t r := by
  cases r <;> cases t <;> simp [localEdge]

variable {V : Type*} (H : SimpleGraph V)

def gadget : SimpleGraph (V × Role) where
  Adj u v := (u.1=v.1 ∧ localEdge u.2 v.2) ∨ (H.Adj u.1 v.1 ∧ external u.2 ∧ external v.2)
  symm := by
    intro u v h
    rcases h with h|h
    · exact Or.inl ⟨h.1.symm,(local_symmetric _ _).mp h.2⟩
    · exact Or.inr ⟨H.symm h.1,h.2.2,h.2.1⟩
  loopless := ⟨by
    rintro ⟨u,r⟩ h
    rcases h with h|h
    · cases r <;> simp [localEdge] at h
    · exact H.irrefl h.1⟩

def Proper {W C : Type*} (G : SimpleGraph W) (col : W → C) : Prop :=
  ∀ ⦃u v⦄, G.Adj u v → col u ≠ col v

def Witness {W C : Type*} (G : SimpleGraph W) (col : W → C) (v u : W) : Prop :=
  G.Adj v u ∧ ∀ w, G.Adj v w → col w = col u → w = u

def PCF {W C : Type*} (G : SimpleGraph W) (col : W → C) : Prop :=
  Proper G col ∧ ∀ v, (∃ w, G.Adj v w) → ∃ u, Witness G col v u

def ED (D : V → Prop) : Prop :=
  ∀ v, ∃ u, (u=v ∨ H.Adj v u) ∧ D u ∧
    ∀ w, (w=v ∨ H.Adj v w) → D w → w=u

theorem local_adj (v : V) {r t : Role} (h : localEdge r t) :
    (gadget H).Adj (v,r) (v,t) := Or.inl ⟨rfl,h⟩

theorem external_adj {v u : V} {r t : Role} (h : H.Adj v u)
    (hr : external r) (ht : external t) : (gadget H).Adj (v,r) (u,t) :=
  Or.inr ⟨h,hr,ht⟩

theorem baseline_neighborhood (v : V) (u : V × Role) :
    (gadget H).Adj (v,b) u ↔ (gadget H).Adj (v,b') u := by
  rcases u with ⟨u,r⟩
  cases r <;> simp [gadget,external,localEdge]

theorem third_unique (s t c d : Fin 3) (hst : s ≠ t)
    (hc : c ≠ s ∧ c ≠ t) (hd : d ≠ s ∧ d ≠ t) : c=d := by
  fin_cases s <;> fin_cases t <;> fin_cases c <;> fin_cases d <;> simp_all

theorem third_exists (s t : Fin 3) (hst : s ≠ t) :
    ∃ c : Fin 3, c ≠ s ∧ c ≠ t := by
  fin_cases s <;> fin_cases t <;> decide

theorem three_colors (s t c d : Fin 3)
    (hst : s ≠ t) (hcs : c ≠ s) (hct : c ≠ t) :
    d=s ∨ d=t ∨ d=c := by
  by_cases hs : d=s
  · exact Or.inl hs
  by_cases ht : d=t
  · exact Or.inr (Or.inl ht)
  exact Or.inr (Or.inr (third_unique s t d c hst ⟨hs,ht⟩ ⟨hcs,hct⟩))

theorem two_repeated_no_witness {W : Type*} (G : SimpleGraph W) (col : W → Fin 3)
    (hp : Proper G col) {v a a' d d' : W}
    (ha : G.Adj v a) (ha' : G.Adj v a') (hd : G.Adj v d) (hd' : G.Adj v d')
    (haa : a ≠ a') (hdd : d ≠ d')
    (hca : col a=col a') (hcd : col d=col d') (hne : col a≠col d) :
    ¬ ∃ u, Witness G col v u := by
  rintro ⟨u,hu,huniq⟩
  have hcolors := three_colors (col a) (col d) (col v) (col u)
    hne (hp ha) (hp hd)
  rcases hcolors with he|he|he
  · exact haa ((huniq a ha he.symm).trans (huniq a' ha' (hca.symm.trans he.symm)).symm)
  · exact hdd ((huniq d hd he.symm).trans (huniq d' hd' (hcd.symm.trans he.symm)).symm)
  · exact hp hu he.symm

theorem twin_same (col : V × Role → Fin 3) (hc : PCF (gadget H) col)
    (v : V) : col (v,b)=col (v,b') := by
  by_contra hne
  have hy : (gadget H).Adj (v,b) (v,y) := local_adj H v (by trivial)
  have hz : (gadget H).Adj (v,b) (v,z) := local_adj H v (by trivial)
  obtain ⟨u,hu,huniq⟩ := hc.2 (v,b) ⟨_,hy⟩
  have ht {w} (hw : (gadget H).Adj (v,b) w) : col w≠col (v,b) ∧ col w≠col (v,b') :=
    ⟨Ne.symm (hc.1 hw),Ne.symm (hc.1 ((baseline_neighborhood H v w).mp hw))⟩
  have h1 := third_unique _ _ _ _ hne (ht hy) (ht hu)
  have h2 := third_unique _ _ _ _ hne (ht hz) (ht hu)
  have he := (huniq (v,y) hy h1).trans (huniq (v,z) hz h2).symm
  exact (by decide : y≠z) (congrArg Prod.snd he)

theorem adjacent_baseline_ne (col : V × Role → Fin 3) (hc : PCF (gadget H) col)
    {v u : V} (h : H.Adj v u) : col (v,b)≠col (u,b) :=
  hc.1 (external_adj H h (by trivial) (by trivial))

theorem neighbor_baseline_equal (col : V × Role → Fin 3) (hc : PCF (gadget H) col)
    {v u w : V} (hu : H.Adj v u) (hw : H.Adj v w) :
    col (u,b)=col (w,b) := by
  by_contra hne
  have h1 : (gadget H).Adj (v,b) (u,b) := external_adj H hu (by trivial) (by trivial)
  have h2 : (gadget H).Adj (v,b) (u,b') := external_adj H hu (by trivial) (by trivial)
  have h3 : (gadget H).Adj (v,b) (w,b) := external_adj H hw (by trivial) (by trivial)
  have h4 : (gadget H).Adj (v,b) (w,b') := external_adj H hw (by trivial) (by trivial)
  exact two_repeated_no_witness (gadget H) col hc.1 h1 h2 h3 h4
    (by simp) (by simp) (twin_same H col hc u) (twin_same H col hc w) hne
    (hc.2 _ ⟨_,h1⟩)


theorem adj_b_iff (v u : V) (r : Role) :
    (gadget H).Adj (v,b) (u,r) ↔
      (v=u ∧ (r=y ∨ r=z)) ∨ (H.Adj v u ∧ (r=b ∨ r=b' ∨ r=x)) := by
  cases r <;> simp [gadget,localEdge,external]

theorem adj_z_iff (v u : V) (r : Role) :
    (gadget H).Adj (v,z) (u,r) ↔ v=u ∧ (r=b ∨ r=b' ∨ r=x ∨ r=a) := by
  cases r <;> simp [gadget,localEdge,external]

structure ColorContext (col : V × Role → Fin 3) (v : V) where
  own : Fin 3
  opp : Fin 3
  sig : Fin 3
  own_eq : own = col (v,b)
  twin_eq : own = col (v,b')
  own_ne_opp : own ≠ opp
  sig_ne_own : sig ≠ own
  sig_ne_opp : sig ≠ opp
  opp_eq : ∀ u, H.Adj v u → opp = col (u,b)
  x_type : col (v,x) = own ∨ col (v,x) = sig
  y_type : col (v,y) = opp ∨ col (v,y) = sig
  z_type : col (v,z) = opp ∨ col (v,z) = sig

noncomputable def context (col : V × Role → Fin 3) (hc : PCF (gadget H) col)
    (hno : ∀ v, ∃ u, H.Adj v u) (v : V) : ColorContext H col v := by
  classical
  let u := Classical.choose (hno v)
  have hu := Classical.choose_spec (hno v)
  let s := col (v,b)
  let t := col (u,b)
  have hst : s ≠ t := adjacent_baseline_ne H col hc hu
  let d := Classical.choose (third_exists s t hst)
  have hd := Classical.choose_spec (third_exists s t hst)
  refine ⟨s,t,d,rfl,twin_same H col hc v,hst,hd.1,hd.2,?_,?_,?_,?_⟩
  · intro w hw
    exact neighbor_baseline_equal H col hc hu hw
  · have hx : col (v,x) ≠ t := hc.1 (external_adj H hu (by trivial) (by trivial) :
        (gadget H).Adj (v,x) (u,b))
    rcases three_colors s t d (col (v,x)) hst hd.1 hd.2 with h|h|h
    · exact Or.inl h
    · contradiction
    · exact Or.inr h
  · have hy : col (v,y) ≠ s := hc.1 (local_adj H v (by trivial) :
        (gadget H).Adj (v,y) (v,b))
    rcases three_colors s t d (col (v,y)) hst hd.1 hd.2 with h|h|h
    · contradiction
    · exact Or.inl h
    · exact Or.inr h
  · have hz : col (v,z) ≠ s := hc.1 (local_adj H v (by trivial) :
        (gadget H).Adj (v,z) (v,b))
    rcases three_colors s t d (col (v,z)) hst hd.1 hd.2 with h|h|h
    · contradiction
    · exact Or.inl h
    · exact Or.inr h

theorem context_signal_edge (col : V × Role → Fin 3) {v u : V}
    (A : ColorContext H col v) (B : ColorContext H col u) (h : H.Adj v u) :
    A.sig = B.sig := by
  have he1 : A.own = B.opp := A.own_eq.trans (B.opp_eq v (H.symm h)).symm
  have he2 : A.opp = B.own := (A.opp_eq u h).trans B.own_eq.symm
  apply third_unique A.own A.opp A.sig B.sig A.own_ne_opp
    ⟨A.sig_ne_own,A.sig_ne_opp⟩
  exact ⟨fun hh => B.sig_ne_opp (hh.trans he1),fun hh => B.sig_ne_own (hh.trans he2)⟩

theorem baseline_sig_witness (col : V × Role → Fin 3) (hc : PCF (gadget H) col)
    (v : V) (A : ColorContext H col v) (hno : ∃ u, H.Adj v u) :
    ∃ w, Witness (gadget H) col (v,b) w ∧ col w=A.sig := by
  obtain ⟨u,hu⟩ := hno
  have hb : (gadget H).Adj (v,b) (u,b) := external_adj H hu (by trivial) (by trivial)
  have hbb : (gadget H).Adj (v,b) (u,b') := external_adj H hu (by trivial) (by trivial)
  obtain ⟨w,hw,huniq⟩ := hc.2 (v,b) ⟨_,hb⟩
  refine ⟨w,⟨hw,huniq⟩,?_⟩
  rcases three_colors A.own A.opp A.sig (col w) A.own_ne_opp A.sig_ne_own A.sig_ne_opp with h|h|h
  · exact (hc.1 hw (A.own_eq.symm.trans h.symm)).elim
  · have h1 := huniq (u,b) hb ((A.opp_eq u hu).symm.trans h.symm)
    have h2 := huniq (u,b') hbb ((twin_same H col hc u).symm.trans ((A.opp_eq u hu).symm.trans h.symm))
    exact (by decide : b≠b') (congrArg Prod.snd (h1.trans h2.symm)) |>.elim
  · exact h

theorem z_fixed (col : V × Role → Fin 3) (hc : PCF (gadget H) col)
    (v : V) (A : ColorContext H col v) (hno : ∃ u, H.Adj v u) :
    col (v,z)=A.opp := by
  rcases A.z_type with h|hz
  · exact h
  · obtain ⟨w,hw,hws⟩ := baseline_sig_witness H col hc v A hno
    have hy : col (v,y)=A.opp := by
      rcases A.y_type with h|h
      · exact h
      · have e1 := hw.2 (v,y) (local_adj H v (by trivial)) (h.trans hws.symm)
        have e2 := hw.2 (v,z) (local_adj H v (by trivial)) (hz.trans hws.symm)
        exact ((by decide : y≠z) (congrArg Prod.snd (e1.trans e2.symm))).elim
    have hx : col (v,x)=A.own := by
      rcases A.x_type with h|h
      · exact h
      · exact (hc.1 (local_adj H v (by trivial) : (gadget H).Adj (v,x) (v,z)) (h.trans hz.symm)).elim
    have ha : col (v,a)=A.own := by
      rcases three_colors A.own A.opp A.sig (col (v,a)) A.own_ne_opp A.sig_ne_own A.sig_ne_opp with h|h|h
      · exact h
      · exact (hc.1 (local_adj H v (by trivial) : (gadget H).Adj (v,a) (v,y)) (h.trans hy.symm)).elim
      · exact (hc.1 (local_adj H v (by trivial) : (gadget H).Adj (v,a) (v,z)) (h.trans hz.symm)).elim
    have hz_b : (gadget H).Adj (v,z) (v,b) := local_adj H v (by trivial)
    obtain ⟨⟨u,r⟩,hw,huniq⟩ := hc.2 (v,z) ⟨_,hz_b⟩
    obtain ⟨rfl,hr⟩ := (adj_z_iff H v u r).mp hw
    have hcol : col (v,r)=A.own := by
      rcases hr with rfl|rfl|rfl|rfl
      · exact A.own_eq.symm
      · exact A.twin_eq.symm
      · exact hx
      · exact ha
    have e1 := huniq (v,b) hz_b (A.own_eq.symm.trans hcol.symm)
    have e2 := huniq (v,b') (local_adj H v (by trivial)) (A.twin_eq.symm.trans hcol.symm)
    exact ((by decide : b≠b') (congrArg Prod.snd (e1.trans e2.symm))).elim

theorem y_sig_iff_x_sig (col : V × Role → Fin 3) (hc : PCF (gadget H) col)
    (hno : ∀ v, ∃ u,H.Adj v u) (v : V) (A : ColorContext H col v) :
    col (v,y)=A.sig ↔ col (v,x)=A.sig := by
  have hz := z_fixed H col hc v A (hno v)
  constructor
  · intro hy
    rcases A.x_type with hx|hx
    · have ha : col (v,a)=A.own := by
        rcases three_colors A.own A.opp A.sig (col (v,a)) A.own_ne_opp A.sig_ne_own A.sig_ne_opp with h|h|h
        · exact h
        · exact (hc.1 (local_adj H v (by trivial) : (gadget H).Adj (v,a) (v,z)) (h.trans hz.symm)).elim
        · exact (hc.1 (local_adj H v (by trivial) : (gadget H).Adj (v,a) (v,y)) (h.trans hy.symm)).elim
      have hz_b : (gadget H).Adj (v,z) (v,b) := local_adj H v (by trivial)
      obtain ⟨⟨u,r⟩,hw,huniq⟩ := hc.2 (v,z) ⟨_,hz_b⟩
      obtain ⟨rfl,hr⟩ := (adj_z_iff H v u r).mp hw
      have hcol : col (v,r)=A.own := by
        rcases hr with rfl|rfl|rfl|rfl
        · exact A.own_eq.symm
        · exact A.twin_eq.symm
        · exact hx
        · exact ha
      have e1 := huniq (v,b) hz_b (A.own_eq.symm.trans hcol.symm)
      have e2 := huniq (v,b') (local_adj H v (by trivial)) (A.twin_eq.symm.trans hcol.symm)
      exact ((by decide : b≠b') (congrArg Prod.snd (e1.trans e2.symm))).elim
    · exact hx
  · intro hx
    obtain ⟨⟨u,r⟩,hw,hws⟩ := baseline_sig_witness H col hc v A (hno v)
    rcases (adj_b_iff H v u r).mp hw.1 with ⟨rfl,hr⟩|⟨hu,hr⟩
    · rcases hr with rfl|rfl
      · exact hws
      · exact (A.sig_ne_opp (hws.symm.trans hz)).elim
    · rcases hr with rfl|rfl|rfl
      · exact (A.sig_ne_opp (hws.symm.trans (A.opp_eq u hu).symm)).elim
      · exact (A.sig_ne_opp (hws.symm.trans ((twin_same H col hc u).symm.trans (A.opp_eq u hu).symm))).elim
      · exact (hc.1 (external_adj H hu (by trivial) (by trivial) : (gadget H).Adj (v,x) (u,x))
          (hx.trans hws.symm)).elim


theorem pcf_implies_ed (col : V × Role → Fin 3) (hc : PCF (gadget H) col)
    (hno : ∀ v, ∃ u,H.Adj v u) : ∃ D : V → Prop, ED H D := by
  classical
  let A := context H col hc hno
  let D : V → Prop := fun u => col (u,x) = (A u).sig
  refine ⟨D,?_⟩
  intro v
  obtain ⟨⟨u,r⟩,hw,hws⟩ := baseline_sig_witness H col hc v (A v) (hno v)
  have hmap : ∀ w, (w=v ∨ H.Adj v w) → D w →
      ∃ k : Role, (gadget H).Adj (v,b) (w,k) ∧ col (w,k) = (A v).sig := by
    intro w hw hd
    rcases hw with he|he
    · subst w
      exact ⟨y,local_adj H v (by trivial),(y_sig_iff_x_sig H col hc hno v (A v)).mpr hd⟩
    · exact ⟨x,external_adj H he (by trivial) (by trivial),
        hd.trans (context_signal_edge H col (A v) (A w) he).symm⟩
  have hsel : (u=v ∨ H.Adj v u) ∧ D u := by
    rcases (adj_b_iff H v u r).mp hw.1 with ⟨rfl,hr⟩|⟨hu,hr⟩
    · rcases hr with rfl|rfl
      · exact ⟨Or.inl rfl,(y_sig_iff_x_sig H col hc hno v (A v)).mp hws⟩
      · exact ((A v).sig_ne_opp (hws.symm.trans (z_fixed H col hc v (A v) (hno v)))).elim
    · rcases hr with rfl|rfl|rfl
      · exact ((A v).sig_ne_opp (hws.symm.trans ((A v).opp_eq u hu).symm)).elim
      · exact ((A v).sig_ne_opp (hws.symm.trans ((twin_same H col hc u).symm.trans ((A v).opp_eq u hu).symm))).elim
      · exact ⟨Or.inr hu,hws.trans (context_signal_edge H col (A v) (A u) hu)⟩
  refine ⟨u,hsel.1,hsel.2,?_⟩
  intro w he hd
  obtain ⟨k,hk,hks⟩ := hmap w he hd
  exact congrArg Prod.fst (hw.2 (w,k) hk (hks.trans hws.symm))


def ownColor (s : Bool) : Fin 3 := if s then 1 else 0
def oppColor (s : Bool) : Fin 3 := ownColor (!s)

def table (s d : Bool) : Role → Fin 3
| b | b' => ownColor s
| x => if d then 2 else ownColor s
| a => if d then ownColor s else 2
| y => if d then 2 else oppColor s
| z => oppColor s
| lx => if d then ownColor s else oppColor s
| la => if d then oppColor s else ownColor s
| ly => if d then oppColor s else ownColor s

def edColor (side : V → Bool) (D : V → Prop) [DecidablePred D] (v : V × Role) : Fin 3 :=
  table (side v.1) (decide (D v.1)) v.2

theorem table_local_proper (s d : Bool) (r k : Role) (he : localEdge r k) :
    table s d r ≠ table s d k := by
  cases s <;> cases d <;> cases r <;> cases k <;> simp [localEdge,table,ownColor,oppColor] at he ⊢

theorem table_external_proper (s t d e : Bool) (hst : s≠t)
    (hde : d = false ∨ e=false) (r k : Role) (hr : external r) (hk : external k) :
    table s d r ≠ table t e k := by
  have hr' : r=b ∨ r=b' ∨ r=x := by cases r <;> simp_all [external]
  have hk' : k=b ∨ k=b' ∨ k=x := by cases k <;> simp_all [external]
  rcases hr' with rfl|rfl|rfl <;> rcases hk' with rfl|rfl|rfl <;>
    cases s <;> cases t <;> cases d <;> cases e <;> simp_all [table,ownColor]

theorem ed_independent (D : V → Prop) (hD : ED H D) {v u : V}
    (h : H.Adj v u) (hv : D v) : ¬ D u := by
  intro hu
  obtain ⟨w,_,_,huniq⟩ := hD v
  exact H.ne_of_adj h ((huniq v (Or.inl rfl) hv).trans (huniq u (Or.inr h) hu).symm)

theorem edColor_proper (D : V → Prop) [DecidablePred D] (hD : ED H D)
    (side : V → Bool) (hside : ∀ ⦃v u⦄, H.Adj v u → side v ≠ side u) :
    Proper (gadget H) (edColor side D) := by
  rintro ⟨v,r⟩ ⟨u,k⟩ he
  rcases he with ⟨rfl,he⟩|⟨hu,hr,hk⟩
  · exact table_local_proper _ _ _ _ he
  · have hde : decide (D v) = false ∨ decide (D u) = false := by
      by_cases hv : D v
      · exact Or.inr (by simp [ed_independent H D hD hu hv])
      · exact Or.inl (by simp [hv])
    exact table_external_proper _ _ _ _ (hside hu) hde r k hr hk

theorem table_external_signal (s d : Bool) (r : Role) (hr : external r) :
    table s d r = 2 ↔ r=x ∧ d=true := by
  cases s <;> cases d <;> cases r <;> simp_all [external,table,ownColor]

theorem table_signal_at_baseline_local (s d : Bool) (r : Role) (hr : r=y ∨ r=z) :
    table s d r=2 ↔ r=y ∧ d=true := by
  cases s <;> cases d <;> rcases hr with rfl|rfl <;> simp [table,oppColor,ownColor]

theorem edColor_signal_baseline_adj (D : V → Prop) [DecidablePred D]
    (side : V → Bool) (v u : V) (r : Role)
    (h : (gadget H).Adj (v,b) (u,r)) (hc : edColor side D (u,r) = 2) :
    ((u=v ∧ r=y) ∨ (H.Adj v u ∧ r=x)) ∧ D u := by
  rcases (adj_b_iff H v u r).mp h with ⟨he,hr⟩|⟨hu,hr⟩
  · have hh := (table_signal_at_baseline_local (side u) (decide (D u)) r hr).mp hc
    exact ⟨Or.inl ⟨he.symm,hh.1⟩,of_decide_eq_true hh.2⟩
  · have hx : external r := by rcases hr with rfl|rfl|rfl <;> trivial
    have hh := (table_external_signal (side u) (decide (D u)) r hx).mp hc
    exact ⟨Or.inr ⟨hu,hh.1⟩,of_decide_eq_true hh.2⟩

theorem edColor_baseline_witness (D : V → Prop) [DecidablePred D] (hD : ED H D)
    (side : V → Bool) (v : V) : ∃ u, Witness (gadget H) (edColor side D) (v,b) u := by
  obtain ⟨u,hu,hd,huniq⟩ := hD v
  by_cases he : u=v
  · subst u
    have hy : edColor side D (v,y)=2 := by simp [edColor,table,hd]
    refine ⟨(v,y),local_adj H v (by trivial),?_⟩
    rintro ⟨w,r⟩ hw hcol
    obtain ⟨hwr,hwd⟩ := edColor_signal_baseline_adj H D side v w r hw (hcol.trans hy)
    rcases hwr with ⟨rfl,rfl⟩|⟨hwv,rfl⟩
    · rfl
    · exact (H.ne_of_adj hwv (huniq w (Or.inr hwv) hwd).symm).elim
  · have huv : H.Adj v u := hu.resolve_left he
    have hx : edColor side D (u,x)=2 := by simp [edColor,table,hd]
    refine ⟨(u,x),external_adj H huv (by trivial) (by trivial),?_⟩
    rintro ⟨w,r⟩ hw hcol
    obtain ⟨hwr,hwd⟩ := edColor_signal_baseline_adj H D side v w r hw (hcol.trans hx)
    rcases hwr with ⟨hwEq,rfl⟩|⟨hwv,rfl⟩
    · subst w
      exact (he (huniq v (Or.inl rfl) hwd).symm).elim
    · exact Prod.ext (huniq w (Or.inr hwv) hwd) rfl

theorem edColor_baseline'_witness (D : V → Prop) [DecidablePred D] (hD : ED H D)
    (side : V → Bool) (v : V) : ∃ u, Witness (gadget H) (edColor side D) (v,b') u := by
  obtain ⟨u,hu,huniq⟩ := edColor_baseline_witness H D hD side v
  exact ⟨u,(baseline_neighborhood H v u).mp hu,
    fun w hw hcol => huniq w ((baseline_neighborhood H v w).mpr hw) hcol⟩


def localPick (d : Bool) : Role → Role
| z => if d then x else a
| a => if d then y else la
| y => if d then ly else a
| lx => x
| la => a
| ly => y
| x => lx
| _ => z

theorem localPick_correct (s d : Bool) (r : Role)
    (hr : ¬ external r ∨ (r=x ∧ d=true)) :
    localEdge r (localPick d r) ∧
      ∀ k, localEdge r k → table s d k = table s d (localPick d r) → k=localPick d r := by
  cases s <;> cases d <;> cases r <;> simp_all [external,localPick,localEdge,table,ownColor,oppColor]
  all_goals intro k hk hc <;> cases k <;> simp_all [localEdge,table,ownColor,oppColor,localPick]

theorem nonexternal_local_witness (D : V → Prop) [DecidablePred D]
    (side : V → Bool) (v : V) (r : Role) (hr : ¬ external r) :
    ∃ w, Witness (gadget H) (edColor side D) (v,r) w := by
  obtain ⟨hp,hu⟩ := localPick_correct (side v) (decide (D v)) r (Or.inl hr)
  refine ⟨(v,localPick (decide (D v)) r),local_adj H v hp,?_⟩
  rintro ⟨u,k⟩ he hc
  rcases he with ⟨rfl,hk⟩|⟨_,hr',_⟩
  · exact Prod.ext rfl (hu k hk hc)
  · exact (hr hr').elim

theorem adj_x_iff (v u : V) (r : Role) :
    (gadget H).Adj (v,x) (u,r) ↔
      (v=u ∧ (r=z ∨ r=lx)) ∨ (H.Adj v u ∧ (r=b ∨ r=b' ∨ r=x)) := by
  cases r <;> simp [gadget,localEdge,external]

theorem table_external_not_own (s t d : Bool) (hst : s≠t) (k : Role) (hk : external k) :
    table t d k ≠ ownColor s := by
  cases s <;> cases t <;> cases d <;> cases k <;> simp_all [external,table,ownColor] <;> decide

theorem edColor_x_witness (D : V → Prop) [DecidablePred D] (hD : ED H D)
    (side : V → Bool) (hside : ∀ ⦃v u⦄, H.Adj v u → side v ≠ side u) (v : V) :
    ∃ w, Witness (gadget H) (edColor side D) (v,x) w := by
  by_cases hd : D v
  · have hcol : edColor side D (v,lx)=ownColor (side v) := by simp [edColor,table,hd]
    obtain ⟨hp,hu⟩ := localPick_correct (side v) true x (Or.inr ⟨rfl,rfl⟩)
    refine ⟨(v,lx),local_adj H v (by trivial),?_⟩
    rintro ⟨u,k⟩ he hc
    rcases he with ⟨rfl,hk⟩|⟨huv,_,hk⟩
    · exact Prod.ext rfl (hu k hk (by simpa [edColor,hd,localPick] using hc))
    · exact (table_external_not_own (side v) (side u) (decide (D u)) (hside huv) k hk
        (hc.trans hcol)).elim
  · obtain ⟨u,hu,hdu,huniq⟩ := hD v
    have huv : H.Adj v u := by
      rcases hu with rfl|h
      · contradiction
      · exact h
    have hcol : edColor side D (u,x)=2 := by simp [edColor,table,hdu]
    refine ⟨(u,x),external_adj H huv (by trivial) (by trivial),?_⟩
    rintro ⟨w,k⟩ he hc
    rcases (adj_x_iff H v w k).mp he with ⟨rfl,hk⟩|⟨hwv,hk⟩
    · have hh := hc.trans hcol
      rcases hk with rfl|rfl
      · simp [edColor,table,oppColor,ownColor,hd] at hh
        split at hh <;> contradiction
      · simp [edColor,table,oppColor,ownColor,hd] at hh
        split at hh <;> contradiction
    · have hke : external k := by rcases hk with rfl|rfl|rfl <;> trivial
      obtain ⟨rfl,hwD⟩ := (table_external_signal (side w) (decide (D w)) k hke).mp (hc.trans hcol)
      exact Prod.ext (huniq w (Or.inr hwv) (of_decide_eq_true hwD)) rfl

theorem ed_implies_pcf (D : V → Prop) [DecidablePred D] (hD : ED H D)
    (side : V → Bool) (hside : ∀ ⦃v u⦄, H.Adj v u → side v ≠ side u) :
    PCF (gadget H) (edColor side D) := by
  refine ⟨edColor_proper H D hD side hside,?_⟩
  rintro ⟨v,r⟩ _
  cases r with
  | b => exact edColor_baseline_witness H D hD side v
  | b' => exact edColor_baseline'_witness H D hD side v
  | x => exact edColor_x_witness H D hD side hside v
  | a | y | z | lx | la | ly => exact nonexternal_local_witness H D side v _ (by simp [external])

theorem pcf_three_iff_ed (hno : ∀ v,∃ u,H.Adj v u)
    (side : V → Bool) (hside : ∀ ⦃v u⦄, H.Adj v u → side v ≠ side u) :
    (∃ col : V × Role → Fin 3, PCF (gadget H) col) ↔ ∃ D : V → Prop, ED H D := by
  classical
  constructor
  · rintro ⟨col,hc⟩
    exact pcf_implies_ed H col hc hno
  · rintro ⟨D,hD⟩
    exact ⟨edColor side D,ed_implies_pcf H D hD side hside⟩


def shore4 (s : Bool) : Fin 4 := if s then 1 else 0
def other4 (s : Bool) : Fin 4 := shore4 (!s)

def table4 (s : Bool) : Role → Fin 4
| b | b' | x => shore4 s
| z => other4 s
| y | lx => 2
| a => 3
| la | ly => shore4 s

def color4 (side : V → Bool) (v : V × Role) : Fin 4 := table4 (side v.1) v.2

def pick4 : Role → Role
| b | b' => y
| x => lx
| a => y
| y | z => a
| lx => x
| la => a
| ly => y

theorem table4_local_proper (s : Bool) (r k : Role) (h : localEdge r k) :
    table4 s r ≠ table4 s k := by
  cases s <;> cases r <;> cases k <;> simp_all [table4,shore4,other4,localEdge]

theorem table4_external (s : Bool) (r : Role) (h : external r) :
    table4 s r = shore4 s := by cases r <;> simp_all [table4,external]

theorem pick4_correct (s : Bool) (r : Role) :
    localEdge r (pick4 r) ∧ ∀ k, localEdge r k → table4 s k = table4 s (pick4 r) → k=pick4 r := by
  cases s <;> cases r <;> simp [pick4,localEdge]
  all_goals intro k hk he <;> cases k <;> simp_all [table4,shore4,other4,localEdge]

theorem pick4_external_ne (s t : Bool) (r k : Role) (hr : external r) (hk : external k) :
    table4 t k ≠ table4 s (pick4 r) := by
  rw [table4_external t k hk]
  cases r <;> cases s <;> cases t <;> simp_all [external,table4,pick4,shore4]

theorem universal_pcf4 (side : V → Bool)
    (hside : ∀ ⦃v u⦄, H.Adj v u → side v ≠ side u) :
    PCF (gadget H) (color4 side) := by
  constructor
  · rintro ⟨v,r⟩ ⟨u,k⟩ he
    rcases he with ⟨rfl,hr⟩|⟨hu,hr,hk⟩
    · exact table4_local_proper _ _ _ hr
    · have h := hside hu
      change table4 (side v) r ≠ table4 (side u) k
      rw [table4_external _ _ hr, table4_external _ _ hk]
      cases hs : side v <;> cases ht : side u <;> simp_all [shore4]
  · rintro ⟨v,r⟩ _
    obtain ⟨he,huniq⟩ := pick4_correct (side v) r
    refine ⟨(v,pick4 r),local_adj H v he,?_⟩
    rintro ⟨u,k⟩ hu hc
    rcases hu with ⟨rfl,hk⟩|⟨hu,hr,hk⟩
    · exact Prod.ext rfl (huniq k hk hc)
    · exact (pick4_external_ne (side v) (side u) r k hr hk hc).elim

theorem other_color_unique (c d e : Fin 2) (hd : c≠d) (he : c≠e) : d=e := by
  fin_cases c <;> fin_cases d <;> fin_cases e <;> simp_all

theorem no_pcf_two [Nonempty V] (col : V × Role → Fin 2) :
    ¬ PCF (gadget H) col := by
  intro hc
  let v : V := Classical.choice ‹Nonempty V›
  have hy : (gadget H).Adj (v,b) (v,y) := local_adj H v (by trivial)
  have hz : (gadget H).Adj (v,b) (v,z) := local_adj H v (by trivial)
  obtain ⟨u,hu,huniq⟩ := hc.2 (v,b) ⟨_,hy⟩
  have he (w : V × Role) (hw : (gadget H).Adj (v,b) w) : col w=col u := by
    exact other_color_unique _ _ _ (hc.1 hw) (hc.1 hu)
  exact (by decide : y≠z) (congrArg Prod.snd ((huniq (v,y) hy (he _ hy)).trans (huniq (v,z) hz (he _ hz)).symm))

def localSide : Role → Bool
| b | b' | x | a | ly => false
| _ => true

theorem localSide_edge (r k : Role) (h : localEdge r k) : localSide r ≠ localSide k := by
  cases r <;> cases k <;> simp_all [localEdge,localSide]

theorem localSide_external (r : Role) (h : external r) : localSide r=false := by
  cases r <;> simp_all [localSide,external]

theorem side_flip (s a b : Bool) (h : a≠b) :
    (if a then !s else s) ≠ (if b then !s else s) := by
  cases s <;> cases a <;> cases b <;> simp_all

theorem gadget_bipartite (side : V → Bool)
    (hside : ∀ ⦃v u⦄, H.Adj v u → side v ≠ side u) :
    ∃ bside : V × Role → Bool, ∀ ⦃v u⦄, (gadget H).Adj v u → bside v ≠ bside u := by
  refine ⟨fun v => if localSide v.2 then !(side v.1) else side v.1,?_⟩
  rintro ⟨v,r⟩ ⟨u,k⟩ he
  rcases he with ⟨rfl,he⟩|⟨hu,hr,hk⟩
  · exact side_flip _ _ _ (localSide_edge r k he)
  · simp only [localSide_external r hr,localSide_external k hk,Bool.false_eq_true,if_false]
    exact hside hu

end PCFGadget

#print axioms PCFGadget.Role
#print axioms PCFGadget.external
#print axioms PCFGadget.localEdge
#print axioms PCFGadget.local_symmetric
#print axioms PCFGadget.gadget
#print axioms PCFGadget.Proper
#print axioms PCFGadget.Witness
#print axioms PCFGadget.PCF
#print axioms PCFGadget.ED
#print axioms PCFGadget.local_adj
#print axioms PCFGadget.external_adj
#print axioms PCFGadget.baseline_neighborhood
#print axioms PCFGadget.third_unique
#print axioms PCFGadget.third_exists
#print axioms PCFGadget.three_colors
#print axioms PCFGadget.two_repeated_no_witness
#print axioms PCFGadget.twin_same
#print axioms PCFGadget.adjacent_baseline_ne
#print axioms PCFGadget.neighbor_baseline_equal
#print axioms PCFGadget.adj_b_iff
#print axioms PCFGadget.adj_z_iff
#print axioms PCFGadget.ColorContext
#print axioms PCFGadget.context
#print axioms PCFGadget.context_signal_edge
#print axioms PCFGadget.baseline_sig_witness
#print axioms PCFGadget.z_fixed
#print axioms PCFGadget.y_sig_iff_x_sig
#print axioms PCFGadget.pcf_implies_ed
#print axioms PCFGadget.ownColor
#print axioms PCFGadget.oppColor
#print axioms PCFGadget.table
#print axioms PCFGadget.edColor
#print axioms PCFGadget.table_local_proper
#print axioms PCFGadget.table_external_proper
#print axioms PCFGadget.ed_independent
#print axioms PCFGadget.edColor_proper
#print axioms PCFGadget.table_external_signal
#print axioms PCFGadget.table_signal_at_baseline_local
#print axioms PCFGadget.edColor_signal_baseline_adj
#print axioms PCFGadget.edColor_baseline_witness
#print axioms PCFGadget.edColor_baseline'_witness
#print axioms PCFGadget.localPick
#print axioms PCFGadget.localPick_correct
#print axioms PCFGadget.nonexternal_local_witness
#print axioms PCFGadget.adj_x_iff
#print axioms PCFGadget.table_external_not_own
#print axioms PCFGadget.edColor_x_witness
#print axioms PCFGadget.ed_implies_pcf
#print axioms PCFGadget.pcf_three_iff_ed
#print axioms PCFGadget.shore4
#print axioms PCFGadget.other4
#print axioms PCFGadget.table4
#print axioms PCFGadget.color4
#print axioms PCFGadget.pick4
#print axioms PCFGadget.table4_local_proper
#print axioms PCFGadget.table4_external
#print axioms PCFGadget.pick4_correct
#print axioms PCFGadget.pick4_external_ne
#print axioms PCFGadget.universal_pcf4
#print axioms PCFGadget.other_color_unique
#print axioms PCFGadget.no_pcf_two
#print axioms PCFGadget.localSide
#print axioms PCFGadget.localSide_edge
#print axioms PCFGadget.localSide_external
#print axioms PCFGadget.side_flip
#print axioms PCFGadget.gadget_bipartite
