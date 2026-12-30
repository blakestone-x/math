import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

open scoped BigOperators
namespace BooleanNRD181
abbrev Quad (A B C D : Type*) := A × B × C × D
abbrev Triple (B C D : Type*) := B × C × D

def bit (b : Bool) : ℕ := if b then 1 else 0
def wt (a b c d : Bool) : ℕ := bit a+bit b+bit c+2*bit d

def P (a b c d : Bool) : Prop := wt a b c d = 0 ∨ wt a b c d = 2 ∨ wt a b c d=3
def Q (a b c d : Bool) : Prop := P a b c d ∨ wt a b c d=5

def R181 (a b c d : Bool) : Prop :=
   (a,b,c,d) ∈ ([(false,false,false,false),(false,false,false,true),(false,false,true,false),
   (false,true,false,false),(false,true,true,true),(true,false,false,false),
   (true,false,true,true),(true,true,false,true),(true,true,true,true)] : List (Quad Bool Bool Bool Bool))

instance (a b c d : Bool) : Decidable (P a b c d) := by unfold P; infer_instance
instance (a b c d : Bool) : Decidable (Q a b c d) := by unfold Q; infer_instance
instance (a b c d : Bool) : Decidable (R181 a b c d) := by unfold R181; infer_instance

theorem flip_R181 : ∀ a b c d : Bool, R181 a b c d ↔ P a b c (!d) := by decide

theorem P_subset_Q (a b c d : Bool) : P a b c d → Q a b c d := Or.inl

theorem conditional_violation : ∀ a b c d : Bool,
    Q a b c d ∧ ¬ P a b c d ↔ a=true ∧ b=true ∧ c=true ∧ d=true := by decide

def linkP (b c d : Bool) : Prop :=
  (b,c,d) ∈ ([(false,false,true),(false,true,true),(true,false,true),(true,true,false)] : List (Triple Bool Bool Bool))

def linkQ (b c d : Bool) : Prop := linkP b c d ∨ (b=false ∧ c=false ∧ d=false)

instance (b c d : Bool) : Decidable (linkP b c d) := by unfold linkP; infer_instance
instance (b c d : Bool) : Decidable (linkQ b c d) := by unfold linkQ; infer_instance

theorem link_truth : ∀ b c d : Bool, P true b c d ↔ linkP (!b) (!c) (!d) := by decide

theorem link_Q_truth : ∀ b c d : Bool, Q true b c d ↔ linkQ (!b) (!c) (!d) := by decide

theorem link_same_d : ∀ b c : Bool, P true b c true ↔ b=false ∧ c=false := by decide

theorem link_touch : ∀ b c d : Bool, P true b c d → (b=true ∨ c=true) → d=false := by decide

theorem link_zero_forbidden : ¬ P true false false false := by decide

theorem degree_two_zero : ∀ a b c d : Bool,
    (let w : ZMod 3 := bit a + bit b + bit c + 2*bit d
     w*(w-2)=0) ↔ Q a b c d := by decide

structure Assignment (A B C D : Type*) where
  a : A → Bool
  b : B → Bool
  c : C → Bool
  d : D → Bool

def eval {A B C D : Type*} (f : Assignment A B C D) (R : Bool → Bool → Bool → Bool → Prop)
    (e : Quad A B C D) : Prop := R (f.a e.1) (f.b e.2.1) (f.c e.2.2.1) (f.d e.2.2.2)

def NR {A B C D : Type*} (R : Bool → Bool → Bool → Bool → Prop)
    (E : Set (Quad A B C D)) : Prop :=
  ∀ e ∈ E, ∃ f : Assignment A B C D, ¬ eval f R e ∧ ∀ e' ∈ E, e' ≠ e → eval f R e'

def Cond {A B C D : Type*} (E : Set (Quad A B C D)) : Prop :=
  ∀ e ∈ E, ∃ f : Assignment A B C D,
    eval f Q e ∧ ¬ eval f P e ∧ ∀ e' ∈ E, e' ≠ e → eval f P e'

theorem flip_nonredundancy {A B C D : Type*} {E : Set (Quad A B C D)}
    (h : NR R181 E) : NR P E := by
  intro e he
  obtain ⟨f,hf,hother⟩ := h e he
  let g : Assignment A B C D := ⟨f.a,f.b,f.c,fun d => !(f.d d)⟩
  refine ⟨g,?_,?_⟩
  · exact fun hg => hf ((flip_R181 _ _ _ _).mpr hg)
  · intro e' he' hne
    exact (flip_R181 _ _ _ _).mp (hother e' he' hne)

theorem partition {A B C D : Type*} {E : Set (Quad A B C D)} (h : NR P E) :
    ∃ G H : Set (Quad A B C D), G ∪ H = E ∧ Disjoint G H ∧ Cond G ∧ NR Q H := by
  classical
  choose f hf using h
  let G : Set (Quad A B C D) := {e | ∃ he : e ∈ E, eval (f e he) Q e}
  let H := E \ G
  have hGE : G ⊆ E := fun e he => he.choose
  refine ⟨G,H,?_,?_,?_,?_⟩
  · exact Set.union_diff_cancel hGE
  · exact Set.disjoint_sdiff_right
  · intro e he
    obtain ⟨heE,hqe⟩ := he
    exact ⟨f e heE,hqe,(hf e heE).1,fun e' he' hne => (hf e heE).2 e' (hGE he') hne⟩
  · intro e he
    refine ⟨f e he.1,fun hqe => he.2 ⟨he.1,hqe⟩,?_⟩
    intro e' he' hne
    exact P_subset_Q _ _ _ _ ((hf e he.1).2 e' he'.1 hne)

def link {A B C D : Type*} (E : Set (Quad A B C D)) (a : A) : Set (Triple B C D) :=
  {e | (a,e) ∈ E}

def LinkCond {B C D : Type*} (L : Set (Triple B C D)) : Prop :=
  ∀ e ∈ L, ∃ (b : B → Bool) (c : C → Bool) (d : D → Bool),
    b e.1=true ∧ c e.2.1=true ∧ d e.2.2=true ∧
    ∀ e' ∈ L, e' ≠ e → P true (b e'.1) (c e'.2.1) (d e'.2.2)

def PrimedCond {B C D : Type*} (L : Set (Triple B C D)) : Prop :=
  ∀ e ∈ L, ∃ (b : B → Bool) (c : C → Bool) (d : D → Bool),
    linkQ (b e.1) (c e.2.1) (d e.2.2) ∧ ¬ linkP (b e.1) (c e.2.1) (d e.2.2) ∧
    ∀ e' ∈ L, e' ≠ e → linkP (b e'.1) (c e'.2.1) (d e'.2.2)

theorem fixed_a_link {A B C D : Type*} {E : Set (Quad A B C D)}
    (h : Cond E) (a : A) : LinkCond (link E a) := by
  intro e he
  obtain ⟨f,hq,hp,ho⟩ := h (a,e) he
  have hall := (conditional_violation (f.a a) (f.b e.1) (f.c e.2.1) (f.d e.2.2)).mp ⟨hq,hp⟩
  refine ⟨f.b,f.c,f.d,hall.2.1,hall.2.2.1,hall.2.2.2,?_⟩
  intro e' he' hn
  have hh := ho (a,e') he' (by simpa using hn)
  change P (f.a a) (f.b e'.1) (f.c e'.2.1) (f.d e'.2.2) at hh
  rwa [hall.1] at hh

theorem to_primed {B C D : Type*} {L : Set (Triple B C D)} (h : LinkCond L) :
    PrimedCond L := by
  intro e he
  obtain ⟨b,c,d,hb,hc,hd,ho⟩ := h e he
  refine ⟨fun v => !(b v),fun v => !(c v),fun v => !(d v),?_,?_,?_⟩
  · simp [hb,hc,hd,linkQ]
  · simp [hb,hc,hd,linkP]
  · intro e' he' hn
    exact (link_truth _ _ _).mp (ho e' he' hn)

theorem conditional_reduction {A B C D : Type*} {E : Set (Quad A B C D)} (h : NR R181 E) :
    ∃ G H : Set (Quad A B C D), G ∪ H = E ∧ Disjoint G H ∧
      (∀ a, PrimedCond (link G a)) ∧ NR Q H := by
  obtain ⟨G,H,hGH,hdis,hG,hH⟩ := partition (flip_nonredundancy h)
  exact ⟨G,H,hGH,hdis,fun a => to_primed (fixed_a_link hG a),hH⟩

theorem matching {B C D : Type*} {L : Set (Triple B C D)} (h : LinkCond L)
    {b b' : B} {c c' : C} {d : D}
    (he : (b,c,d) ∈ L) (he' : (b',c',d) ∈ L)
    (ht : b=b' ∨ c=c') : b=b' ∧ c=c' := by
  by_contra hn
  have hne : (b',c',d) ≠ (b,c,d) := by intro hh; exact hn ⟨(congrArg Prod.fst hh).symm,(congrArg (fun x => x.2.1) hh).symm⟩
  obtain ⟨fb,fc,fd,hb,hc,hd,ho⟩ := h (b,c,d) he
  have hs := ho (b',c',d) he' hne
  dsimp at hs
  rw [hd] at hs
  have hzero := (link_same_d _ _).mp hs
  rcases ht with rfl | rfl <;> simp_all

def overlap {B C D : Type*} (L : Set (Triple B C D)) (d d' : D) (bc : B × C) : Prop :=
  (bc.1,bc.2,d') ∈ L ∧ (∃ c, (bc.1,c,d) ∈ L) ∧ (∃ b, (b,bc.2,d) ∈ L)

theorem overlap_touch {B C D : Type*} {L : Set (Triple B C D)} (h : LinkCond L)
    {d d' : D} (hne : d ≠ d') {b : B} {c : C}
    (he : (b,c,d) ∈ L) {w : B × C} (hw : overlap L d d' w)
    (ht : w.1=b ∨ w.2=c) :
    ∀ v : B × C, overlap L d d' v → v.1=b ∨ v.2=c := by
  obtain ⟨fb,fc,fd,hb,hc,hd,ho⟩ := h (b,c,d) he
  have hwd : (w.1,w.2,d') ≠ (b,c,d) := by
    intro hh; exact hne (congrArg (fun x => x.2.2) hh).symm
  have hwP := ho _ hw.1 hwd
  have htouch : fb w.1=true ∨ fc w.2=true := by rcases ht with hh | hh; exact Or.inl (hh ▸ hb) ; exact Or.inr (hh ▸ hc)
  have hd' := link_touch _ _ _ hwP htouch
  intro v hv
  by_contra! hn
  obtain ⟨c₀,hc₀⟩ := hv.2.1
  obtain ⟨b₀,hb₀⟩ := hv.2.2
  have hn1 : (v.1,c₀,d) ≠ (b,c,d) := fun heq => hn.1 (congrArg Prod.fst heq)
  have hn2 : (b₀,v.2,d) ≠ (b,c,d) := fun heq => hn.2 (congrArg (fun x => x.2.1) heq)
  have hP1 := ho _ hc₀ hn1
  have hP2 := ho _ hb₀ hn2
  dsimp at hP1 hP2
  rw [hd] at hP1 hP2
  have hzero1 := (link_same_d _ _).mp hP1
  have hzero2 := (link_same_d _ _).mp hP2
  have hPv := ho (v.1,v.2,d') hv.1 (by intro heq; exact hne (congrArg (fun x=>x.2.2) heq).symm)
  dsimp at hPv
  rw [hzero1.1,hzero2.2,hd'] at hPv
  exact link_zero_forbidden hPv

noncomputable def overlapSet {B C D : Type*} [Fintype B] [Fintype C] (L : Set (Triple B C D)) (d d' : D) : Finset (B×C) := by
  classical
  exact Finset.univ.filter (overlap L d d')

theorem overlap_card {B C D : Type*} [Fintype B] [Fintype C] {L : Set (Triple B C D)}
    (h : LinkCond L) {d d' : D} (hne : d ≠ d') :
    (overlapSet L d d').card ≤ 2 := by
  classical
  let U : Finset (B×C) := Finset.univ.filter (overlap L d d')
  change U.card ≤ 2
  by_cases hU : U.Nonempty
  · obtain ⟨w,hw⟩ := hU
    have hw' : overlap L d d' w := (Finset.mem_filter.mp hw).2
    obtain ⟨c,hc⟩ := hw'.2.1
    have ht := overlap_touch h hne hc hw' (Or.inl rfl)
    let U₁ := U.filter (fun v => v.1=w.1)
    let U₂ := U.filter (fun v => v.2=c)
    have hsub : U ⊆ U₁ ∪ U₂ := by
      intro v hv
      have hv' := (Finset.mem_filter.mp hv).2
      rcases ht v hv' with hh | hh
      · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hv,hh⟩)
      · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hv,hh⟩)
    have h1 : U₁.card ≤ 1 := Finset.card_le_one.mpr (by
      intro x hx y hy
      have hx' := Finset.mem_filter.mp hx
      have hy' := Finset.mem_filter.mp hy
      have hh := matching h ((Finset.mem_filter.mp hx'.1).2).1 ((Finset.mem_filter.mp hy'.1).2).1
        (Or.inl (hx'.2.trans hy'.2.symm))
      exact Prod.ext hh.1 hh.2)
    have h2 : U₂.card ≤ 1 := Finset.card_le_one.mpr (by
      intro x hx y hy
      have hx' := Finset.mem_filter.mp hx
      have hy' := Finset.mem_filter.mp hy
      have hh := matching h ((Finset.mem_filter.mp hx'.1).2).1 ((Finset.mem_filter.mp hy'.1).2).1
        (Or.inr (hx'.2.trans hy'.2.symm))
      exact Prod.ext hh.1 hh.2)
    calc
      U.card ≤ (U₁ ∪ U₂).card := Finset.card_le_card hsub
      _ ≤ U₁.card+U₂.card := Finset.card_union_le _ _
      _ ≤ 2 := by omega
  · rw [Finset.not_nonempty_iff_eq_empty.mp hU]; simp

def evalShared {V : Type*} (f : V → Bool) (R : Bool → Bool → Bool → Bool → Prop)
    (e : Quad V V V V) : Prop := R (f e.1) (f e.2.1) (f e.2.2.1) (f e.2.2.2)

def NRShared {V : Type*} (R : Bool → Bool → Bool → Bool → Prop)
    (E : Set (Quad V V V V)) : Prop :=
  ∀ e ∈ E, ∃ f : V → Bool, ¬ evalShared f R e ∧
    ∀ e' ∈ E, e' ≠ e → evalShared f R e'

theorem partite_lift {V : Type*} {R : Bool → Bool → Bool → Bool → Prop}
    {E : Set (Quad V V V V)} (h : NRShared R E) : NR R E := by
  intro e he
  obtain ⟨f,hf,ho⟩ := h e he
  exact ⟨⟨f,f,f,f⟩,hf,ho⟩

def zbit (b : Bool) : ZMod 3 := bit b

theorem zbit_sq (b : Bool) : zbit b*zbit b=zbit b := by cases b <;> decide

noncomputable def wc {V : Type*} (e : Quad V V V V) (v : V) : ZMod 3 := by
  classical
  exact (if v=e.1 then 1 else 0)+(if v=e.2.1 then 1 else 0)+
    (if v=e.2.2.1 then 1 else 0)+(if v=e.2.2.2 then 2 else 0)

noncomputable def coefficient {V : Type*} (e : Quad V V V V) (i : V×V) : ZMod 3 := by
  classical
  exact wc e i.1*wc e i.2-(if i.1=i.2 then 2*wc e i.1 else 0)

noncomputable def evaluation {V : Type*} [Fintype V] (f : V → Bool) :
    (V×V → ZMod 3) →ₗ[ZMod 3] ZMod 3 where
  toFun c := ∑ i, c i * (zbit (f i.1)*zbit (f i.2))
  map_add' c d := by simp [add_mul,Finset.sum_add_distrib]
  map_smul' c d := by simp [mul_assoc,Finset.mul_sum]

theorem wc_eval {V : Type*} [Fintype V] (e : Quad V V V V) (f : V → Bool) :
    ∑ v, wc e v * zbit (f v) =
      zbit (f e.1)+zbit (f e.2.1)+zbit (f e.2.2.1)+2*zbit (f e.2.2.2) := by
  classical
  simp [wc, add_mul,Finset.sum_add_distrib,ite_mul]

theorem evaluation_coefficient {V : Type*} [Fintype V] (e : Quad V V V V) (f : V → Bool) :
    evaluation f (coefficient e) =
      let w := zbit (f e.1)+zbit (f e.2.1)+zbit (f e.2.2.1)+2*zbit (f e.2.2.2)
      w*(w-2) := by
  classical
  let x := fun v => zbit (f v)
  let W := ∑ v, wc e v * x v
  have hW : W = zbit (f e.1)+zbit (f e.2.1)+zbit (f e.2.2.1)+2*zbit (f e.2.2.2) := wc_eval e f
  change (∑ i : V×V, coefficient e i*(x i.1*x i.2)) = _
  rw [← hW]
  simp only [coefficient,sub_mul,Finset.sum_sub_distrib]
  have h1 : (∑ i : V×V, wc e i.1*wc e i.2*(x i.1*x i.2)) = W*W := by
    rw [Fintype.sum_prod_type]
    simp only [W,Finset.sum_mul,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro a ha
    apply Finset.sum_congr rfl
    intro b hb
    ring
  have h2 : (∑ i : V×V, (if i.1=i.2 then 2*wc e i.1 else 0)*(x i.1*x i.2)) = 2*W := by
    rw [Fintype.sum_prod_type]
    have hs (a : V) : (∑ b : V, (if a=b then 2*wc e a else 0)*(x a*x b)) = 2*wc e a*x a := by
      rw [Finset.sum_eq_single a (by intro b hb hn; rw [if_neg (Ne.symm hn),zero_mul]) (by simp)]
      rw [show x a*x a=x a from zbit_sq _]
      simp
    simp_rw [hs]
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro a ha
    ring
  rw [h1,h2]
  ring

theorem degree_two_equiv {V : Type*} [Fintype V] (e : Quad V V V V) (f : V → Bool) :
    evaluation f (coefficient e)=0 ↔ evalShared f Q e := by
  rw [evaluation_coefficient]
  exact degree_two_zero _ _ _ _

theorem degree_two_linear_independence {V : Type*} [Fintype V]
    (E : Finset (Quad V V V V)) (h : NRShared Q (↑E : Set (Quad V V V V))) :
    LinearIndependent (ZMod 3) (fun e : E => coefficient e.val) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro g hz i
  obtain ⟨f,hf,ho⟩ := h i.val i.prop
  have hdiag : evaluation f (coefficient i.val) ≠ 0 :=
    fun hz => hf ((degree_two_equiv i.val f).mp hz)
  have he := congrArg (evaluation f) hz
  simp only [map_sum,map_smul,map_zero,smul_eq_mul] at he
  rw [Finset.sum_eq_single i (by
    intro j hj hn
    have hne : j.val ≠ i.val := fun heq => hn (Subtype.ext heq)
    rw [(degree_two_equiv j.val f).mpr (ho j.val j.prop hne),mul_zero]) (by simp)] at he
  exact (mul_eq_zero.mp he).resolve_right hdiag

theorem degree_two_bound {V : Type*} [Fintype V]
    (E : Finset (Quad V V V V)) (h : NRShared Q (↑E : Set (Quad V V V V))) :
    E.card ≤ (Fintype.card V)^2 := by
  have hh := (degree_two_linear_independence E h).fintype_card_le_finrank
  simpa [Module.finrank_pi,Fintype.card_prod,pow_two] using hh

def liftedTuple {V : Type*} (e : Quad V V V V) : Quad (V×Fin 4) (V×Fin 4) (V×Fin 4) (V×Fin 4) :=
  ((e.1,0),(e.2.1,1),(e.2.2.1,2),(e.2.2.2,3))

theorem liftedTuple_injective {V : Type*} : Function.Injective (liftedTuple (V := V)) := by
  intro a b hh
  exact Prod.ext (congrArg (fun x => x.1.1) hh) (Prod.ext (congrArg (fun x => x.2.1.1) hh)
    (Prod.ext (congrArg (fun x => x.2.2.1.1) hh) (congrArg (fun x => x.2.2.2.1) hh)))

def liftedAssignment {V : Type*} (f : Assignment V V V V) (v : V×Fin 4) : Bool :=
  if v.2=0 then f.a v.1 else if v.2=1 then f.b v.1 else if v.2=2 then f.c v.1 else f.d v.1

theorem eval_lifted {V : Type*} (f : Assignment V V V V) (R : Bool → Bool → Bool → Bool → Prop)
    (e : Quad V V V V) : evalShared (liftedAssignment f) R (liftedTuple e) ↔ eval f R e := by
  rfl

theorem lift_NR {V : Type*} {E : Set (Quad V V V V)} {R : Bool → Bool → Bool → Bool → Prop}
    (h : NR R E) : NRShared R (liftedTuple '' E) := by
  intro e he
  obtain ⟨x,hx,rfl⟩ := he
  obtain ⟨f,hf,ho⟩ := h x hx
  refine ⟨liftedAssignment f,fun hh => hf ((eval_lifted f R x).mp hh),?_⟩
  intro e' he' hne
  obtain ⟨x',hx',rfl⟩ := he'
  exact (eval_lifted f R x').mpr (ho x' hx' (fun hh => hne (congrArg liftedTuple hh)))

theorem partite_degree_two_bound {V : Type*} [Fintype V] (E : Finset (Quad V V V V))
    (h : NR Q (↑E : Set (Quad V V V V))) :
    E.card ≤ 16*(Fintype.card V)^2 := by
  classical
  let G := E.image liftedTuple
  have hG : (↑G : Set _) = liftedTuple '' (↑E : Set (Quad V V V V)) := by ext; simp [G]
  have hh := degree_two_bound G (by rw [hG]; exact lift_NR h)
  rw [Finset.card_image_of_injective _ liftedTuple_injective,Fintype.card_prod,Fintype.card_fin] at hh
  nlinarith

noncomputable def finiteLink {V : Type*} [Fintype V] (E : Set (Quad V V V V)) (a : V) :
    Finset (Triple V V V) := by
  classical
  exact Finset.univ.filter fun e => (a,e) ∈ E

theorem finiteLink_coe {V : Type*} [Fintype V] (E : Set (Quad V V V V)) (a : V) :
    (↑(finiteLink E a) : Set (Triple V V V)) = link E a := by
  classical
  ext e
  simp [finiteLink,link]

theorem exact_link_count {V : Type*} [Fintype V] (E : Finset (Quad V V V V)) :
    E.card = ∑ a : V, (finiteLink (↑E : Set _) a).card := by
  classical
  rw [Finset.card_eq_sum_card_fiberwise (f := Prod.fst) (t := Finset.univ) (fun x _ => Finset.mem_univ _)]
  apply Finset.sum_congr rfl
  intro a ha
  apply Finset.card_bij (fun e _ => e.2)
  · intro e he
    have hh := Finset.mem_filter.mp he
    have hf : e.1=a := hh.2
    simp [finiteLink]
    exact hf ▸ hh.1
  · intro e he e' he' hh
    exact Prod.ext ((Finset.mem_filter.mp he).2.trans (Finset.mem_filter.mp he').2.symm) hh
  · intro e he
    have hh : (a,e) ∈ E := by simpa [finiteLink] using he
    exact ⟨(a,e),Finset.mem_filter.mpr ⟨hh,rfl⟩,rfl⟩

theorem finite_reduction_bound {V : Type*} [Fintype V] (E : Finset (Quad V V V V)) (M : ℕ)
    (h : NRShared R181 (↑E : Set (Quad V V V V)))
    (hExt : ∀ L : Finset (Triple V V V), PrimedCond (↑L : Set (Triple V V V)) → L.card ≤ M) :
    E.card ≤ 16*(Fintype.card V)^2 + Fintype.card V*M := by
  classical
  obtain ⟨G,H,hGH,hdis,hG,hH⟩ := conditional_reduction (partite_lift h)
  let g : Finset (Quad V V V V) := Finset.univ.filter fun e => e∈G
  let k : Finset (Quad V V V V) := Finset.univ.filter fun e => e∈H
  have hg : (↑g : Set _) = G := by ext; simp [g]
  have hk : (↑k : Set _) = H := by ext; simp [k]
  have he : g ∪ k = E := by
    ext e
    change e∈(↑(g∪k) : Set (Quad V V V V)) ↔ e∈(↑E : Set (Quad V V V V))
    rw [Finset.coe_union,hg,hk,hGH]
  have hd : Disjoint g k := Finset.disjoint_coe.mp (by rw [hg,hk]; exact hdis)
  have hkbound := partite_degree_two_bound k (by rw [hk]; exact hH)
  have hgbound : g.card ≤ Fintype.card V*M := by
    rw [exact_link_count g]
    have hh : ∀ a : V, (finiteLink (↑g : Set _) a).card ≤ M := by
      intro a
      apply hExt
      rw [finiteLink_coe,hg]
      exact hG a
    calc
      _ ≤ ∑ a : V, M := Finset.sum_le_sum (fun a _ => hh a)
      _ = _ := by simp
  rw [← he,Finset.card_union_of_disjoint hd]
  omega

theorem deletion_multiplicity_bound {I : Type*} (T : Finset I) (ell : I → ℝ)
    (n : ℝ) (hle : ∀ i ∈ T, 0 ≤ ell i)
    (hpairs : ∑ i ∈ T, (ell i^2-ell i) ≤ 2*n^2) :
    (∑ i ∈ T, ell i) ≤ T.card + Real.sqrt (2*n^2*T.card) := by
  let S := ∑ i ∈ T, ell i
  let r := (T.card:ℝ)
  have hr : 0 ≤ r := by positivity
  have hS : 0 ≤ S := Finset.sum_nonneg hle
  have hC : S^2 ≤ r*(∑ i ∈ T, ell i^2) := by
    simpa [S,r] using (Finset.sum_mul_sq_le_sq_mul_sq T (fun _ => (1:ℝ)) ell)
  rw [Finset.sum_sub_distrib] at hpairs
  have hsum : ∑ i ∈ T, ell i^2 ≤ S+2*n^2 := by linarith
  have hprod := mul_le_mul_of_nonneg_left hsum hr
  have hSq : S^2 ≤ r*(S+2*n^2) := hC.trans hprod
  have hx : 0 ≤ 2*n^2*r := by positivity
  have hroot := Real.sq_sqrt hx
  have hroot0 := Real.sqrt_nonneg (2*n^2*r)
  change S ≤ r+Real.sqrt (2*n^2*r)
  by_contra! hn
  have h1 : Real.sqrt (2*n^2*r) < S-r := by linarith
  have h2 := mul_pos (sub_pos.mpr h1) (show 0 < S-r+Real.sqrt (2*n^2*r) by linarith)
  have h3 := mul_nonneg hr (show 0 ≤ S-r by linarith)
  nlinarith only [h2,h3,hSq,hroot]

end BooleanNRD181

#print axioms BooleanNRD181.flip_R181
#print axioms BooleanNRD181.P_subset_Q
#print axioms BooleanNRD181.conditional_violation
#print axioms BooleanNRD181.link_truth
#print axioms BooleanNRD181.link_Q_truth
#print axioms BooleanNRD181.link_same_d
#print axioms BooleanNRD181.link_touch
#print axioms BooleanNRD181.link_zero_forbidden
#print axioms BooleanNRD181.degree_two_zero
#print axioms BooleanNRD181.flip_nonredundancy
#print axioms BooleanNRD181.partition
#print axioms BooleanNRD181.fixed_a_link
#print axioms BooleanNRD181.to_primed
#print axioms BooleanNRD181.conditional_reduction
#print axioms BooleanNRD181.matching
#print axioms BooleanNRD181.overlap_touch
#print axioms BooleanNRD181.overlap_card
#print axioms BooleanNRD181.partite_lift
#print axioms BooleanNRD181.zbit_sq
#print axioms BooleanNRD181.wc_eval
#print axioms BooleanNRD181.evaluation_coefficient
#print axioms BooleanNRD181.degree_two_equiv
#print axioms BooleanNRD181.degree_two_linear_independence
#print axioms BooleanNRD181.degree_two_bound
#print axioms BooleanNRD181.liftedTuple_injective
#print axioms BooleanNRD181.eval_lifted
#print axioms BooleanNRD181.lift_NR
#print axioms BooleanNRD181.partite_degree_two_bound
#print axioms BooleanNRD181.finiteLink_coe
#print axioms BooleanNRD181.exact_link_count
#print axioms BooleanNRD181.finite_reduction_bound
#print axioms BooleanNRD181.deletion_multiplicity_bound
