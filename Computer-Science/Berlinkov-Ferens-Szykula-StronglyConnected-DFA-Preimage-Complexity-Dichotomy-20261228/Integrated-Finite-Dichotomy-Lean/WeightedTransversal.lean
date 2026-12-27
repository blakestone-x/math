import DoubleStar
import Mathlib.GroupTheory.Perm.Finite
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic

noncomputable section
namespace WeightedTransversal
open DoubleStar
open scoped BigOperators
variable {Q Γ : Type*} [Fintype Q] [DecidableEq Q]

def Img (f : Q→Q) : Finset Q := Finset.univ.image f

theorem mem_img (f : Q→Q) (q : Q) : q∈Img f ↔ ∃ p, f p=q := by
  simp [Img]

def Minimum (δ : Γ→Q→Q) (u : List Γ) : Prop :=
  ∀ w : List Γ, (Img (Run δ u)).card≤(Img (Run δ w)).card

theorem image_append (δ : Γ→Q→Q) (u w : List Γ) :
    Img (Run δ (u++w))=(Img (Run δ u)).image (Run δ w) := by
  ext x
  rw [mem_img,Finset.mem_image]
  constructor
  · rintro ⟨q,hq⟩
    exact ⟨Run δ u q,(mem_img _ _).mpr ⟨q,rfl⟩,by simpa [run_append] using hq⟩
  · rintro ⟨p,hp,hq⟩
    obtain ⟨q,rfl⟩ := (mem_img _ _).mp hp
    exact ⟨q,by simpa [run_append] using hq⟩

theorem minimum_injOn (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u) (w : List Γ) :
    Set.InjOn (Run δ w) (↑(Img (Run δ u)) : Set Q) := by
  apply Finset.injOn_of_card_image_eq
  have hm := hu (u++w)
  rw [image_append] at hm
  exact le_antisymm Finset.card_image_le hm

theorem min_comp_image_inj (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u) (w : List Γ) :
    Set.InjOn (fun q=>Run δ u (Run δ w q)) (↑(Img (Run δ u)) : Set Q) := by
  have h := minimum_injOn δ u hu (w++u)
  intro a ha b hb he
  exact h ha hb (by simpa only [run_append] using he)

def repPerm (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u) :
    Equiv.Perm (↥(Img (Run δ u))) := by
  let f : ↥(Img (Run δ u))→↥(Img (Run δ u)) := fun x=>⟨Run δ u x.1,(mem_img _ _).mpr ⟨x.1,rfl⟩⟩
  have hi : Function.Injective f := by
    intro a b h
    exact Subtype.ext (minimum_injOn δ u hu u a.2 b.2 (congrArg Subtype.val h))
  exact Equiv.ofBijective f ⟨hi,Finite.surjective_of_injective hi⟩

theorem repPerm_apply (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u) (q : ↥(Img (Run δ u))) :
    ((repPerm δ u hu) q).1=Run δ u q.1 := rfl

def repeatWord {Γ : Type*} (u : List Γ) : ℕ→List Γ
  | 0 => []
  | n+1 => u++repeatWord u n

omit [Fintype Q] [DecidableEq Q] in
theorem repeat_run (δ : Γ→Q→Q) (u : List Γ) (n : ℕ) (q : Q) :
    Run δ (repeatWord u n) q=(Run δ u)^[n] q := by
  induction n generalizing q with
  | zero => rfl
  | succ n ih =>
    rw [repeatWord,run_append,ih,Function.iterate_succ_apply]

theorem repPerm_iterate (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u)
    (n : ℕ) (q : ↥(Img (Run δ u))) :
    (((repPerm δ u hu : _→_)^[n]) q).1=(Run δ u)^[n] q.1 := by
  induction n generalizing q with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply,Function.iterate_succ_apply,ih,repPerm_apply]

def idempotentWord (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u) : List Γ :=
  repeatWord u (orderOf (repPerm δ u hu))

theorem idempotentWord_fixes_image (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u)
    (q : Q) (hq : q∈Img (Run δ u)) :
    Run δ (idempotentWord δ u hu) q=q := by
  have h : ((repPerm δ u hu : _→_)^[orderOf (repPerm δ u hu)]) ⟨q,hq⟩=⟨q,hq⟩ := by
    rw [←Equiv.Perm.coe_pow,pow_orderOf_eq_one,Equiv.Perm.coe_one,id_eq]
  rw [idempotentWord,repeat_run,←repPerm_iterate δ u hu _ ⟨q,hq⟩,h]

theorem idempotentWord_image (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u) :
    Img (Run δ (idempotentWord δ u hu))=Img (Run δ u) := by
  ext q
  rw [mem_img,mem_img]
  constructor
  · rintro ⟨p,hp⟩
    have hpos : 0<orderOf (repPerm δ u hu) := orderOf_pos _
    obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : orderOf (repPerm δ u hu)≠0)
    rw [idempotentWord,hn,repeat_run,Function.iterate_succ_apply'] at hp
    exact ⟨(Run δ u)^[n] p,hp⟩
  · intro hq
    exact ⟨q,idempotentWord_fixes_image δ u hu q ((mem_img _ _).mpr hq)⟩

theorem idempotentWord_minimum (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u) :
    Minimum δ (idempotentWord δ u hu) := by
  intro w
  rw [idempotentWord_image]
  exact hu w

theorem idempotentWord_idempotent (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u) (q : Q) :
    Run δ (idempotentWord δ u hu) (Run δ (idempotentWord δ u hu) q)=Run δ (idempotentWord δ u hu) q := by
  apply idempotentWord_fixes_image δ u hu
  rw [←idempotentWord_image δ u hu]
  exact (mem_img _ _).mpr ⟨q,rfl⟩

def Unavoidable (δ : Γ→Q→Q) (x : Q) : Prop :=
  ∀ w : List Γ, x∈Img (Run δ w)

def SC (δ : Γ→Q→Q) : Prop := ∀ a b : Q, ∃ w : List Γ, Run δ w a=b

theorem unavoidable_uncompressible (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u) (hs : SC δ)
    (x y : Q) (hx : Unavoidable δ x) (w : List Γ) (hxy : Run δ w x=Run δ w y) : x=y := by
  obtain ⟨v,hv⟩ := hs x y
  have hx' := hx (u++v)
  have hy' : y∈Img (Run δ (u++v)) := by
    rw [image_append]
    exact Finset.mem_image.mpr ⟨x,hx u,hv⟩
  have hmin : Minimum δ (u++v) := by
    intro z
    rw [image_append]
    exact Finset.card_image_le.trans (hu z)
  exact minimum_injOn δ (u++v) hmin w hx' hy' hxy
def Pre (F : Finset Q) (f : Q→Q) : Finset Q := Finset.univ.filter (fun q=>f q∈F)

@[simp] theorem mem_pre (F : Finset Q) (f : Q→Q) (q : Q) : q∈Pre F f ↔ f q∈F := by
  simp [Pre]

theorem pre_append (δ : Γ→Q→Q) (F : Finset Q) (u w : List Γ) :
    Pre F (Run δ (u++w))=Pre (Pre F (Run δ w)) (Run δ u) := by
  ext q
  simp [run_append]

theorem pre_card_eq (F : Finset Q) (f : Q→Q) :
    (Pre F f).card=PreCount (fun q=>q∈F) f := by
  classical
  unfold PreCount
  rw [Nat.card_eq_fintype_card]
  exact (Fintype.card_ofFinset (Pre F f) (mem_pre F f)).symm

theorem prefix_empty (δ : Γ→Q→Q) (F : Finset Q) (u w : List Γ)
    (h : Pre F (Run δ w)=∅) : Pre F (Run δ (u++w))=∅ := by
  rw [pre_append,h]
  simp [Pre]

theorem prefix_reduction (δ : Γ→Q→Q) (e : List Γ) (he : Minimum δ e)
    (hid : ∀ q, Run δ e (Run δ e q)=Run δ e q) (hsc : SC δ) (F : Finset Q) :
    (∃ w, (Pre F (Run δ w)).card≤1) ↔
      (∃ w, (Pre F (Run δ (e++w))).card≤1) := by
  classical
  constructor
  · rintro ⟨w,hw⟩
    have hc : (Pre F (Run δ w)).card=0 ∨ (Pre F (Run δ w)).card=1 := by omega
    rcases hc with h0|h1
    · exact ⟨w,by rw [prefix_empty δ F e w (Finset.card_eq_zero.mp h0),Finset.card_empty]; omega⟩
    · obtain ⟨x,hx⟩ := Finset.card_eq_one.mp h1
      by_cases hu : Unavoidable δ x
      · have hxI := hu e
        obtain ⟨q,hq⟩ := (mem_img _ _).mp hxI
        have hfix : Run δ e x=x := by rw [←hq,hid]
        have hp : Pre ({x}:Finset Q) (Run δ e)={x} := by
          ext y
          simp only [mem_pre,Finset.mem_singleton]
          constructor
          · intro hy
            exact (unavoidable_uncompressible δ e he hsc x y hu e (hfix.trans hy.symm)).symm
          · rintro rfl
            exact hfix
        exact ⟨w,by rw [pre_append,hx,hp,Finset.card_singleton]⟩
      · unfold Unavoidable at hu
        push Not at hu
        obtain ⟨v,hv⟩ := hu
        have hempty : Pre F (Run δ (v++w))=∅ := by
          rw [pre_append,hx]
          ext y
          simp only [mem_pre,Finset.mem_singleton,Finset.notMem_empty,iff_false]
          intro hy
          exact hv ((mem_img _ _).mpr ⟨y,hy⟩)
        exact ⟨v++w,by rw [prefix_empty δ F e (v++w) hempty,Finset.card_empty]; omega⟩
  · rintro ⟨w,hw⟩
    exact ⟨e++w,hw⟩
def FiberSize (e : Q→Q) (q : Q) : ℕ := (Pre {q} e).card

def Flag (e : Q→Q) (q : Q) : Bool := decide (2≤FiberSize e q)

def FlagWeight (b : Bool) : ℕ := if b then 2 else 1

theorem fiber_positive (e : Q→Q) (q : Q) (hq : q∈Img e) : 0<FiberSize e q := by
  obtain ⟨a,ha⟩ := (mem_img e q).mp hq
  exact Finset.card_pos.mpr ⟨a,(mem_pre _ _ _).mpr (by simpa using ha)⟩

theorem flag_exact (e : Q→Q) (q : Q) (hq : q∈Img e) : FlagWeight (Flag e q)=min 2 (FiberSize e q) := by
  have h := fiber_positive e q hq
  unfold FlagWeight Flag
  by_cases hh : 2≤FiberSize e q
  · simp [hh]
  · have he : FiberSize e q=1 := by omega
    simp [he]

theorem class_image_all (δ : Γ→Q→Q) (e : List Γ) (he : Minimum δ e) (w : List Γ) :
    (Img (Run δ e)).image (fun q=>Run δ e (Run δ w q))=Img (Run δ e) := by
  apply Finset.eq_of_subset_of_card_le
  · intro q hq
    obtain ⟨a,_,rfl⟩ := Finset.mem_image.mp hq
    exact (mem_img _ _).mpr ⟨_,rfl⟩
  · rw [Finset.card_image_of_injOn (min_comp_image_inj δ e he w)]

def Relevant (δ : Γ→Q→Q) (e w : List Γ) (F : Finset Q) : Finset Q :=
  (Img (Run δ e)).filter (fun q => Run δ e (Run δ w q)∈F.image (Run δ e))

theorem relevant_class_image (δ : Γ→Q→Q) (e : List Γ) (he : Minimum δ e) (w : List Γ)
    (F : Finset Q) :
    (Relevant δ e w F).image (fun q=>Run δ e (Run δ w q))=F.image (Run δ e) := by
  unfold Relevant
  ext q
  constructor
  · rintro h
    obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp h
    exact (Finset.mem_filter.mp ha).2
  · intro h
    have hq : q∈Img (Run δ e) := by
      obtain ⟨a,_,ha⟩ := Finset.mem_image.mp h
      exact (mem_img _ _).mpr ⟨a,ha⟩
    rw [←class_image_all δ e he w] at hq
    obtain ⟨a,ha,heq⟩ := Finset.mem_image.mp hq
    exact Finset.mem_image.mpr ⟨a,Finset.mem_filter.mpr ⟨ha,heq ▸ h⟩,heq⟩

theorem relevant_card (δ : Γ→Q→Q) (e : List Γ) (he : Minimum δ e) (w : List Γ)
    (F : Finset Q) : (Relevant δ e w F).card=(F.image (Run δ e)).card := by
  have hi : Set.InjOn (fun q=>Run δ e (Run δ w q)) (↑(Relevant δ e w F) : Set Q) := by
    intro a ha b hb h
    exact min_comp_image_inj δ e he w (Finset.mem_filter.mp ha).1 (Finset.mem_filter.mp hb).1 h
  rw [←relevant_class_image δ e he w F,Finset.card_image_of_injOn hi]

def TupleState (Q : Type*) (z : ℕ) := (Fin z→Q) × (Fin z→Bool)

def TupleStep (δ : Γ→Q→Q) (z : ℕ) (a : Γ) (s : TupleState Q z) : TupleState Q z :=
  (fun i=>δ a (s.1 i),s.2)

omit [Fintype Q] [DecidableEq Q] in
theorem tuple_run (δ : Γ→Q→Q) (z : ℕ) (w : List Γ) (s : TupleState Q z) :
    Run (TupleStep δ z) w s=(fun i=>Run δ w (s.1 i),s.2) := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => exact ih (TupleStep δ z a s)

def Init (e : Q→Q) (z : ℕ) (s : TupleState Q z) : Prop :=
  Function.Injective s.1 ∧ (∀ i, s.1 i∈Img e) ∧ ∀ i, s.2 i=Flag e (s.1 i)

def Accept (e : Q→Q) (F : Finset Q) (z : ℕ) (s : TupleState Q z) : Prop :=
  Finset.univ.image (fun i=>e (s.1 i))=F.image e ∧
    (∑ i, if s.1 i∈F then FlagWeight (s.2 i) else 0)≤1

theorem pre_card_sum (δ : Γ→Q→Q) (e w : List Γ) (F : Finset Q) :
    (Pre F (Run δ (e++w))).card=
    ∑ q ∈ (Img (Run δ e)).filter (fun q=>Run δ w q∈F), FiberSize (Run δ e) q := by
  let Iw := (Img (Run δ e)).filter (fun q=>Run δ w q∈F)
  have h := Finset.sum_card_fiberwise_eq_card_filter Finset.univ Iw (Run δ e)
  have hset : (Finset.univ.filter (fun i=>Run δ e i∈Iw))=Pre F (Run δ (e++w)) := by
    ext q
    simp [Iw,run_append,mem_img]
  rw [hset] at h
  simpa [Iw,FiberSize,Pre] using h.symm

theorem sum_truncated_iff {ι : Type*} (s : Finset ι) (f : ι→ℕ) :
    (∑ i∈s, min 2 (f i))≤1 ↔ (∑ i∈s, f i)≤1 := by
  constructor
  · intro h
    have he (i : ι) (hi : i∈s) : min 2 (f i)=f i := by
      have hh : min 2 (f i)≤1 := (Finset.single_le_sum (f:=fun i=>min 2 (f i))
        (fun _ _=>Nat.zero_le _) hi).trans h
      omega
    have hh : (∑ i∈s,min 2 (f i))=∑ i∈s,f i := Finset.sum_congr rfl he
    exact hh ▸ h
  · intro h
    exact (Finset.sum_le_sum (fun i _=>min_le_right 2 (f i))).trans h

theorem cover_hit_reps (δ : Γ→Q→Q) (e : List Γ) (he : Minimum δ e) (w : List Γ)
    (F : Finset Q) (z : ℕ) (s : TupleState Q z) (hi : Init (Run δ e) z s)
    (hc : Finset.univ.image (fun i=>Run δ e (Run δ w (s.1 i)))=F.image (Run δ e)) :
    (Img (Run δ e)).filter (fun q=>Run δ w q∈F)=
      (Finset.univ.image s.1).filter (fun q=>Run δ w q∈F) := by
  ext q
  simp only [Finset.mem_filter]
  constructor
  · rintro ⟨hq,hF⟩
    have hclass : Run δ e (Run δ w q)∈F.image (Run δ e) :=
      Finset.mem_image.mpr ⟨_,hF,rfl⟩
    rw [←hc] at hclass
    obtain ⟨i,_,heq⟩ := Finset.mem_image.mp hclass
    have hh := min_comp_image_inj δ e he w (hi.2.1 i) hq heq
    exact ⟨Finset.mem_image.mpr ⟨i,Finset.mem_univ i,hh⟩,hF⟩
  · rintro ⟨hq,hF⟩
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hq
    exact ⟨hi.2.1 i,hF⟩

theorem exact_weighted_count (δ : Γ→Q→Q) (e : List Γ) (he : Minimum δ e) (w : List Γ)
    (F : Finset Q) (z : ℕ) (s : TupleState Q z) (hi : Init (Run δ e) z s)
    (hc : Finset.univ.image (fun i=>Run δ e (Run δ w (s.1 i)))=F.image (Run δ e)) :
    (Pre F (Run δ (e++w))).card =
      ∑ i : Fin z, if Run δ w (s.1 i)∈F then FiberSize (Run δ e) (s.1 i) else 0 := by
  rw [pre_card_sum,cover_hit_reps δ e he w F z s hi hc,Finset.sum_filter]
  exact Finset.sum_image hi.1.injOn

theorem accept_weighted_iff (δ : Γ→Q→Q) (e : List Γ) (he : Minimum δ e) (w : List Γ)
    (F : Finset Q) (z : ℕ) (s : TupleState Q z) (hi : Init (Run δ e) z s)
    (hc : Finset.univ.image (fun i=>Run δ e (Run δ w (s.1 i)))=F.image (Run δ e)) :
    Accept (Run δ e) F z (Run (TupleStep δ z) w s) ↔ (Pre F (Run δ (e++w))).card≤1 := by
  rw [tuple_run,Accept]
  simp only [hc,true_and]
  rw [exact_weighted_count δ e he w F z s hi hc]
  have hsum : (∑ i : Fin z, if Run δ w (s.1 i)∈F then FlagWeight (s.2 i) else 0) =
      ∑ i : Fin z, min 2 (if Run δ w (s.1 i)∈F then FiberSize (Run δ e) (s.1 i) else 0) := by
    apply Finset.sum_congr rfl
    intro i _
    by_cases h : Run δ w (s.1 i)∈F
    · simp [h,hi.2.2 i,flag_exact (Run δ e) (s.1 i) (hi.2.1 i)]
    · simp [h]
  rw [hsum]
  exact sum_truncated_iff _ _

def ClassCount (e : Q→Q) (F : Finset Q) : ℕ := (F.image e).card

theorem relevant_tuple_exists (δ : Γ→Q→Q) (e : List Γ) (he : Minimum δ e) (w : List Γ)
    (F : Finset Q) :
    ∃ s : TupleState Q (ClassCount (Run δ e) F), Init (Run δ e) _ s ∧
      Finset.univ.image (fun i=>Run δ e (Run δ w (s.1 i)))=F.image (Run δ e) := by
  let J := Relevant δ e w F
  let z := ClassCount (Run δ e) F
  have hj : J.card=z := relevant_card δ e he w F
  let b : Fin z ≃ ↥J := (finCongr hj.symm).trans (Finset.equivFin J).symm
  let t : Fin z→Q := fun i=>(b i).1
  let s : TupleState Q z := (t,fun i=>Flag (Run δ e) (t i))
  refine ⟨s,⟨?_,?_,fun _=>rfl⟩,?_⟩
  · intro i j hij
    exact b.injective (Subtype.ext hij)
  · intro i
    exact (Finset.mem_filter.mp (b i).2).1
  · have ht : Finset.univ.image t=J := by
      ext q
      constructor
      · rintro h
        obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp h
        exact (b i).2
      · intro hq
        obtain ⟨i,hi⟩ := b.surjective ⟨q,hq⟩
        exact Finset.mem_image.mpr ⟨i,Finset.mem_univ i,congrArg Subtype.val hi⟩
    change Finset.univ.image ((fun q=>Run δ e (Run δ w q)) ∘ t)=_
    rw [←Finset.image_image (g:=fun q=>Run δ e (Run δ w q)),ht]
    exact relevant_class_image δ e he w F

theorem weighted_reachable_iff_prefix (δ : Γ→Q→Q) (e : List Γ) (he : Minimum δ e) (F : Finset Q) :
    (∃ w, (Pre F (Run δ (e++w))).card≤1) ↔
    (∃ (s : TupleState Q (ClassCount (Run δ e) F)) (w : List Γ),
      Init (Run δ e) _ s ∧ Accept (Run δ e) F _ (Run (TupleStep δ _) w s)) := by
  constructor
  · rintro ⟨w,hw⟩
    obtain ⟨s,hi,hc⟩ := relevant_tuple_exists δ e he w F
    exact ⟨s,w,hi,(accept_weighted_iff δ e he w F _ s hi hc).mpr hw⟩
  · rintro ⟨s,w,hi,ha⟩
    have hc : Finset.univ.image (fun i=>Run δ e (Run δ w (s.1 i)))=F.image (Run δ e) := by
      rw [tuple_run] at ha
      exact ha.1
    exact ⟨w,(accept_weighted_iff δ e he w F _ s hi hc).mp ha⟩

theorem weighted_reachable_iff (δ : Γ→Q→Q) (e : List Γ) (he : Minimum δ e)
    (hid : ∀ q, Run δ e (Run δ e q)=Run δ e q) (hsc : SC δ) (F : Finset Q) :
    (∃ w, (Pre F (Run δ w)).card≤1) ↔
    (∃ (s : TupleState Q (ClassCount (Run δ e) F)) (w : List Γ),
      Init (Run δ e) _ s ∧ Accept (Run δ e) F _ (Run (TupleStep δ _) w s)) :=
  (prefix_reduction δ e he hid hsc F).trans (weighted_reachable_iff_prefix δ e he F)

theorem weighted_reachable_from_minimum (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u)
    (hsc : SC δ) (F : Finset Q) :
    (∃ w, (Pre F (Run δ w)).card≤1) ↔
    (∃ (s : TupleState Q (ClassCount (Run δ (idempotentWord δ u hu)) F)) (w : List Γ),
      Init (Run δ (idempotentWord δ u hu)) _ s ∧
        Accept (Run δ (idempotentWord δ u hu)) F _ (Run (TupleStep δ _) w s)) :=
  weighted_reachable_iff δ _ (idempotentWord_minimum δ u hu)
    (idempotentWord_idempotent δ u hu) hsc F

instance (z : ℕ) : Fintype (TupleState Q z) := inferInstanceAs (Fintype ((Fin z→Q)×(Fin z→Bool)))

omit [DecidableEq Q] in
theorem tuple_card (z : ℕ) : Fintype.card (TupleState Q z)=(Fintype.card Q)^z*2^z := by
  change Fintype.card ((Fin z→Q)×(Fin z→Bool))=_
  simp

theorem tuple_card_at_most_quadratic [Nonempty Q] (e : Q→Q) (F : Finset Q) (hf : F.card≤2) :
    Fintype.card (TupleState Q (ClassCount e F))≤4*(Fintype.card Q)^2 := by
  rw [tuple_card]
  have h : ClassCount e F≤2 := Finset.card_image_le.trans hf
  have hpos : 0<Fintype.card Q := Fintype.card_pos
  interval_cases hz : ClassCount e F <;> norm_num <;> nlinarith [sq_nonneg ((Fintype.card Q:ℕ)-1)]

section ShortWord
variable {X Y : Type*} [Fintype X]

theorem short_run_witness (δ : Y→X→X) (start finish : X)
    (h : ∃ w : List Y, Run δ w start=finish) :
    ∃ w : List Y, Run δ w start=finish ∧ w.length<Fintype.card X := by
  classical
  let P : ℕ→Prop := fun n=>∃ w : List Y, w.length=n ∧ Run δ w start=finish
  have hP : ∃ n, P n := by obtain ⟨w,hw⟩ := h; exact ⟨w.length,w,rfl,hw⟩
  let n := Nat.find hP
  obtain ⟨w,hlen,hw⟩ := Nat.find_spec hP
  let seq : Fin (n+1)→X := fun i=>Run δ (w.take i.val) start
  have hinj : Function.Injective seq := by
    intro i j hij
    by_contra hne
    have hshort (i j : Fin (n+1)) (hij : i.val<j.val) (he : seq i=seq j) : False := by
      let w' := w.take i.val++w.drop j.val
      have heq : Run δ w' start=finish := by
        have hh : Run δ (w.take j.val++w.drop j.val) start=finish := by
          rw [List.take_append_drop,hw]
        rw [run_append] at hh
        change Run δ (w.take i.val++w.drop j.val) start=finish
        rw [run_append]
        change Run δ (w.take i.val) start=Run δ (w.take j.val) start at he
        rw [he]
        exact hh
      have hlen' : w'.length<n := by
        have hi := i.isLt
        have hj := j.isLt
        simp [w',List.length_take,List.length_drop,hlen]
        omega
      exact (Nat.find_min hP hlen') ⟨w',rfl,heq⟩
    have hval : i.val≠j.val := fun hv=>hne (Fin.ext hv)
    rcases lt_or_gt_of_ne hval with hl|hl
    · exact hshort i j hl hij
    · exact hshort j i hl hij.symm
  have hcard := Fintype.card_le_of_injective seq hinj
  rw [Fintype.card_fin] at hcard
  exact ⟨w,hw,by omega⟩
end ShortWord

theorem weighted_short_path [Nonempty Q] (δ : Γ→Q→Q) (e : List Γ) (he : Minimum δ e)
    (hid : ∀ q, Run δ e (Run δ e q)=Run δ e q) (hsc : SC δ) (F : Finset Q) (hf : F.card≤2) :
    (∃ w, (Pre F (Run δ w)).card≤1) ↔
    (∃ (s : TupleState Q (ClassCount (Run δ e) F)) (w : List Γ),
      Init (Run δ e) _ s ∧ Accept (Run δ e) F _ (Run (TupleStep δ _) w s) ∧
        w.length<4*(Fintype.card Q)^2) := by
  constructor
  · intro h
    obtain ⟨s,w,hi,ha⟩ := (weighted_reachable_iff δ e he hid hsc F).mp h
    obtain ⟨v,hv,hlen⟩ := short_run_witness (TupleStep δ _) s (Run (TupleStep δ _) w s) ⟨w,rfl⟩
    exact ⟨s,v,hi,hv ▸ ha,hlen.trans_le (tuple_card_at_most_quadratic _ _ hf)⟩
  · rintro ⟨s,w,hi,ha,_⟩
    exact (weighted_reachable_iff δ e he hid hsc F).mpr ⟨s,w,hi,ha⟩
theorem unit_word_iterate {X : Type*} (f : X→X) (w : List Unit) (x : X) :
    Run (fun _ : Unit=>f) w x=f^[w.length] x := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih => rw [run_cons,ih,List.length_cons,Function.iterate_succ_apply]

theorem cycle_short (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u)
    (q : Q) (hq : q∈Img (Run δ u)) :
    ∃ l : ℕ, 0<l ∧ l≤Fintype.card Q ∧ Run δ (repeatWord u l) q=q := by
  let P := repPerm δ u hu
  let x : ↥(Img (Run δ u)) := ⟨q,hq⟩
  have hp : 0<orderOf P := orderOf_pos P
  have hp' : (P : _→_)^[orderOf P] x=x := by
    rw [←Equiv.Perm.coe_pow,pow_orderOf_eq_one,Equiv.Perm.coe_one,id_eq]
  have hreach : ∃ w : List Unit, Run (fun _ : Unit=>(P : _→_)) w (P x)=x := by
    refine ⟨List.replicate (orderOf P-1) (),?_⟩
    rw [unit_word_iterate,List.length_replicate,←Function.iterate_succ_apply]
    have he : (orderOf P-1).succ=orderOf P := by omega
    rw [he,hp']
  obtain ⟨w,hw,hlen⟩ := short_run_witness (fun _ : Unit=>(P : _→_)) (P x) x hreach
  refine ⟨w.length+1,by omega,?_,?_⟩
  · have hh : Fintype.card ↥(Img (Run δ u))≤Fintype.card Q :=
      Fintype.card_le_of_injective Subtype.val Subtype.val_injective
    omega
  · rw [repeat_run,←repPerm_iterate δ u hu _ x]
    have hw' : ((P : _→_)^[w.length+1]) x=x := by
      rw [unit_word_iterate] at hw
      exact hw
    exact congrArg Subtype.val hw'

omit [Fintype Q] [DecidableEq Q] in
theorem repeatWord_length (u : List Γ) (n : ℕ) : (repeatWord u n).length=n*u.length := by
  induction n with
  | zero => simp [repeatWord]
  | succ n ih => rw [repeatWord,List.length_append,ih,Nat.succ_mul,Nat.add_comm]

theorem repeat_in_image (δ : Γ→Q→Q) (u : List Γ) (l : ℕ) (hl : 0<l) (q : Q) :
    Run δ (repeatWord u l) q∈Img (Run δ u) := by
  rw [repeat_run]
  obtain ⟨n,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : l≠0)
  rw [Function.iterate_succ_apply']
  exact (mem_img _ _).mpr ⟨_,rfl⟩

omit [Fintype Q] [DecidableEq Q] in
theorem repeat_commute (δ : Γ→Q→Q) (u : List Γ) (a b : ℕ) (q : Q) :
    Run δ (repeatWord u a) (Run δ (repeatWord u b) q)=
    Run δ (repeatWord u b) (Run δ (repeatWord u a) q) := by
  simp only [repeat_run,←Function.iterate_add_apply,Nat.add_comm a b]

theorem short_prefix_replacement [Nonempty Q] (δ : Γ→Q→Q) (u : List Γ) (hu : Minimum δ u)
    (w : List Γ) (F : Finset Q)
    (hw : (Pre F (Run δ (idempotentWord δ u hu++w))).card≤1) :
    ∃ l : ℕ, 0<l ∧ l≤Fintype.card Q ∧ (Pre F (Run δ (repeatWord u l++w))).card≤1 := by
  classical
  let e := idempotentWord δ u hu
  have he : Img (Run δ e)=Img (Run δ u) := idempotentWord_image δ u hu
  have hfix (p : Q) (hp : p∈Img (Run δ u)) : Run δ e p=p := idempotentWord_fixes_image δ u hu p hp
  have heid (p : Q) : Run δ e (Run δ e p)=Run δ e p := idempotentWord_idempotent δ u hu p
  change (Pre F (Run δ (e++w))).card≤1 at hw
  have hc : (Pre F (Run δ (e++w))).card=0 ∨ (Pre F (Run δ (e++w))).card=1 := by omega
  rcases hc with h0|h1
  · refine ⟨1,by omega,by have h : 0<Fintype.card Q := Fintype.card_pos; omega,?_⟩
    have hempty := Finset.card_eq_zero.mp h0
    have hh : Pre F (Run δ (repeatWord u 1++w))=∅ := by
      ext p
      simp only [mem_pre,run_append,Finset.notMem_empty,iff_false]
      intro hp
      let q := Run δ (repeatWord u 1) p
      have hq : q∈Img (Run δ u) := repeat_in_image δ u 1 (by omega) p
      have hpre : q∈Pre F (Run δ (e++w)) := by
        rw [mem_pre,run_append,hfix q hq]
        exact hp
      rw [hempty] at hpre
      exact Finset.notMem_empty _ hpre
    rw [hh,Finset.card_empty]; omega
  · obtain ⟨x,hx⟩ := Finset.card_eq_one.mp h1
    have hxx : x∈Pre F (Run δ (e++w)) := by rw [hx]; simp
    have hxe : Run δ e x∈Pre F (Run δ (e++w)) := by
      simp only [mem_pre,run_append,heid] at hxx ⊢
      exact hxx
    have hxfix : Run δ e x=x := by simpa [hx] using hxe
    have hxI : x∈Img (Run δ u) := by rw [←he,mem_img]; exact ⟨x,hxfix⟩
    obtain ⟨l,hl,hlc,hlx⟩ := cycle_short δ u hu x hxI
    refine ⟨l,hl,hlc,?_⟩
    have hsub : Pre F (Run δ (repeatWord u l++w))⊆Pre F (Run δ (e++w)) := by
      intro p hp
      let y := Run δ (repeatWord u l) p
      have hyI : y∈Img (Run δ u) := repeat_in_image δ u l hl p
      have hypre : y∈Pre F (Run δ (e++w)) := by
        rw [mem_pre,run_append,hfix y hyI]
        simpa only [mem_pre,run_append] using hp
      have hyx : y=x := by simpa [hx] using hypre
      have hepI : Run δ e p∈Img (Run δ u) := by rw [←he,mem_img]; exact ⟨p,rfl⟩
      have hcomm : Run δ (repeatWord u l) (Run δ e p)=Run δ e y := repeat_commute δ u l _ p
      rw [hfix y hyI,hyx] at hcomm
      have hh := minimum_injOn δ u hu (repeatWord u l) hepI hxI (hcomm.trans hlx.symm)
      rw [mem_pre,run_append,hh]
      rw [mem_pre,run_append,hxfix] at hxx
      exact hxx
    exact (Finset.card_le_card hsub).trans hw
def PairStep (δ : Γ→Q→Q) (a : Γ) (p : Q×Q) : Q×Q := (δ a p.1,δ a p.2)

omit [Fintype Q] [DecidableEq Q] in
theorem pair_run (δ : Γ→Q→Q) (w : List Γ) (x y : Q) :
    Run (PairStep δ) w (x,y)=(Run δ w x,Run δ w y) := by
  induction w generalizing x y with
  | nil => rfl
  | cons a w ih => exact ih _ _

omit [DecidableEq Q] in
theorem short_pair_merge (δ : Γ→Q→Q) (x y : Q) (h : ∃ w, Run δ w x=Run δ w y) :
    ∃ v : List Γ, Run δ v x=Run δ v y ∧ v.length<Fintype.card Q ^2 := by
  obtain ⟨w,hw⟩ := h
  obtain ⟨v,hv,hlen⟩ := short_run_witness (PairStep δ) (x,y) (Run δ w x,Run δ w x)
    ⟨w,by rw [pair_run,hw]⟩
  rw [pair_run] at hv
  rw [Fintype.card_prod,←pow_two] at hlen
  exact ⟨v,(congrArg Prod.fst hv).trans (congrArg Prod.snd hv).symm,hlen⟩

theorem nonminimum_has_short_merge (δ : Γ→Q→Q) (u : List Γ) (hu : ¬Minimum δ u) :
    ∃ v : List Γ, (Img (Run δ (u++v))).card<(Img (Run δ u)).card ∧
      v.length<(Fintype.card Q)^2 := by
  unfold Minimum at hu
  push Not at hu
  obtain ⟨w,hw⟩ := hu
  have hsub : (Img (Run δ u)).image (Run δ w)⊆Img (Run δ w) := by
    intro q hq
    obtain ⟨p,_,rfl⟩ := Finset.mem_image.mp hq
    exact (mem_img _ _).mpr ⟨p,rfl⟩
  have hlt := (Finset.card_le_card hsub).trans_lt hw
  have hn : ¬Set.InjOn (Run δ w) (↑(Img (Run δ u)) : Set Q) := by
    intro h
    rw [Finset.card_image_of_injOn h] at hlt
    omega
  change ¬ (∀ ⦃a1⦄, a1∈(↑(Img (Run δ u)) : Set Q) →
      ∀ ⦃a2⦄, a2∈(↑(Img (Run δ u)) : Set Q) → Run δ w a1=Run δ w a2 → a1=a2) at hn
  push Not at hn
  obtain ⟨x,hx,y,hy,hxy,hne⟩ := hn
  obtain ⟨v,hv,hvl⟩ := short_pair_merge δ x y ⟨w,hxy⟩
  refine ⟨v,?_,hvl⟩
  rw [image_append]
  apply lt_of_le_of_ne Finset.card_image_le
  intro he
  exact hne ((Finset.card_image_iff.mp he) hx hy hv)

theorem minimum_extension_short (δ : Γ→Q→Q) (u : List Γ) :
    ∃ v : List Γ, Minimum δ (u++v) ∧
      v.length≤(Img (Run δ u)).card*(Fintype.card Q)^2 := by
  generalize hcard : (Img (Run δ u)).card=k
  induction k using Nat.strong_induction_on generalizing u with
  | h k ih =>
    by_cases he : Minimum δ u
    · exact ⟨[],by simpa using he,by simp⟩
    · obtain ⟨v,hv,hvl⟩ := nonminimum_has_short_merge δ u he
      obtain ⟨w,hw,hwl⟩ := ih (Img (Run δ (u++v))).card (by omega) (u++v) rfl
      refine ⟨v++w,by simpa [List.append_assoc] using hw,?_⟩
      rw [List.length_append]
      calc
        _ ≤ (Fintype.card Q)^2+(Img (Run δ (u++v))).card*(Fintype.card Q)^2 :=
          Nat.add_le_add hvl.le hwl
        _ = ((Img (Run δ (u++v))).card+1)*(Fintype.card Q)^2 := by ring
        _ ≤ k*(Fintype.card Q)^2 := Nat.mul_le_mul_right _ (by omega)

theorem short_minimum_word (δ : Γ→Q→Q) :
    ∃ u, Minimum δ u ∧ u.length≤(Fintype.card Q)^3 := by
  obtain ⟨u,hu,hlen⟩ := minimum_extension_short δ []
  have h : Img (Run δ [])=Finset.univ := by ext q; simp [mem_img]
  rw [h,Finset.card_univ] at hlen
  refine ⟨u,by simpa using hu,?_⟩
  calc
    _ ≤ Fintype.card Q*(Fintype.card Q)^2 := hlen
    _ = _ := by ring

theorem polynomial_witness [Nonempty Q] (δ : Γ→Q→Q) (hsc : SC δ)
    (F : Finset Q) (hf : F.card≤2) (h : ∃ w, (Pre F (Run δ w)).card≤1) :
    ∃ w, (Pre F (Run δ w)).card≤1 ∧
      w.length≤(Fintype.card Q)^4+4*(Fintype.card Q)^2 := by
  obtain ⟨u,hu,hlen⟩ := short_minimum_word δ
  let e := idempotentWord δ u hu
  have he : Minimum δ e := idempotentWord_minimum δ u hu
  obtain ⟨s,w,hi,ha,hwl⟩ := (weighted_short_path δ e he (idempotentWord_idempotent δ u hu) hsc F hf).mp h
  have hp := (weighted_reachable_iff_prefix δ e he F).mpr ⟨s,w,hi,ha⟩
  have hc : (Finset.univ.image (fun i=>Run δ e (Run δ w (s.1 i))))=F.image (Run δ e) := by
    rw [tuple_run] at ha
    exact ha.1
  have hw := (accept_weighted_iff δ e he w F _ s hi hc).mp ha
  obtain ⟨l,hl,hlc,hp'⟩ := short_prefix_replacement δ u hu w F hw
  refine ⟨repeatWord u l++w,hp',?_⟩
  rw [List.length_append,repeatWord_length]
  calc
    _ ≤ Fintype.card Q*(Fintype.card Q)^3+4*(Fintype.card Q)^2 :=
      Nat.add_le_add (Nat.mul_le_mul hlc hlen) hwl.le
    _ = _ := by ring
omit [Fintype Q] [DecidableEq Q] in
theorem mark_card_eq (F : Finset Q) : Nat.card {q : Q // q∈F}=F.card := by
  rw [Nat.card_eq_fintype_card,Fintype.card_coe]

theorem two_complement_extensible_iff (δ : Γ→Q→Q) (F : Finset Q) (hf : F.card=2) :
    (∃ w : List Γ, Nat.card {q : Q // q∉F}<PreCount (fun q=>q∉F) (Run δ w)) ↔
    (∃ w : List Γ, (Pre F (Run δ w)).card≤1) := by
  rw [←word_shrink_iff_extend δ (fun q=>q∈F),mark_card_eq,hf]
  constructor
  · rintro ⟨w,hw⟩
    rw [←pre_card_eq] at hw
    exact ⟨w,by omega⟩
  · rintro ⟨w,hw⟩
    refine ⟨w,?_⟩
    rw [←pre_card_eq]
    omega

theorem exact_two_complement_decision [Nonempty Q] (δ : Γ→Q→Q) (hsc : SC δ)
    (u : List Γ) (hu : Minimum δ u) (F : Finset Q) (hf : F.card=2) :
    (∃ w : List Γ, Nat.card {q : Q // q∉F}<PreCount (fun q=>q∉F) (Run δ w)) ↔
    (∃ (s : TupleState Q (ClassCount (Run δ (idempotentWord δ u hu)) F)) (w : List Γ),
      Init (Run δ (idempotentWord δ u hu)) _ s ∧
      Accept (Run δ (idempotentWord δ u hu)) F _ (Run (TupleStep δ _) w s) ∧
      w.length<4*(Fintype.card Q)^2) := by
  rw [two_complement_extensible_iff δ F hf]
  exact weighted_short_path δ _ (idempotentWord_minimum δ u hu)
    (idempotentWord_idempotent δ u hu) hsc F (by omega)

theorem exact_two_complement_polynomial_witness [Nonempty Q] (δ : Γ→Q→Q) (hsc : SC δ)
    (F : Finset Q) (hf : F.card=2)
    (h : ∃ w : List Γ, Nat.card {q : Q // q∉F}<PreCount (fun q=>q∉F) (Run δ w)) :
    ∃ w : List Γ, Nat.card {q : Q // q∉F}<PreCount (fun q=>q∉F) (Run δ w) ∧
      w.length≤(Fintype.card Q)^4+4*(Fintype.card Q)^2 := by
  obtain ⟨w,hw,hlen⟩ := polynomial_witness δ hsc F (by omega)
    ((two_complement_extensible_iff δ F hf).mp h)
  refine ⟨w,?_,hlen⟩
  rw [←shrink_iff_extend (fun q=>q∈F),←pre_card_eq,mark_card_eq,hf]
  omega
theorem singleton_avoidability_compressible (δ : Γ→Q→Q) (hsc : SC δ) (x : Q) :
    (∃ w, x∉Img (Run δ w)) ↔
      (∃ y : Q, y≠x ∧ ∃ w, Run δ w x=Run δ w y) := by
  classical
  obtain ⟨u,hu,_⟩ := short_minimum_word δ
  constructor
  · rintro ⟨v,hv⟩
    have hmin : Minimum δ (u++v) := by
      intro w
      rw [image_append]
      exact Finset.card_image_le.trans (hu w)
    let e := idempotentWord δ (u++v) hmin
    have hsub : Img (Run δ e)⊆Img (Run δ v) := by
      change Img (Run δ (idempotentWord δ (u++v) hmin))⊆_
      rw [idempotentWord_image,image_append]
      intro q hq
      obtain ⟨p,_,rfl⟩ := Finset.mem_image.mp hq
      exact (mem_img _ _).mpr ⟨p,rfl⟩
    let y := Run δ e x
    have hy : y≠x := by
      intro hh
      exact hv (hsub ((mem_img _ _).mpr ⟨x,hh⟩))
    exact ⟨y,hy,e,(idempotentWord_idempotent δ (u++v) hmin x).symm⟩
  · rintro ⟨y,hy,w,hw⟩
    by_contra hn
    push Not at hn
    exact hy ((unavoidable_uncompressible δ u hu hsc x y hn w hw).symm)

theorem singleton_decision (δ : Γ→Q→Q) (hsc : SC δ) (x : Q) :
    (∃ w : List Γ, (Pre ({x}:Finset Q) (Run δ w)).card=0) ↔
      (∃ y : Q, y≠x ∧ ∃ w : List Γ, Run δ w x=Run δ w y ∧ w.length<(Fintype.card Q)^2) := by
  constructor
  · rintro ⟨w,hw⟩
    have hx : x∉Img (Run δ w) := by
      intro h
      obtain ⟨q,hq⟩ := (mem_img _ _).mp h
      have hh : q∈Pre ({x}:Finset Q) (Run δ w) := by simp [hq]
      rw [Finset.card_eq_zero.mp hw] at hh
      exact Finset.notMem_empty _ hh
    obtain ⟨y,hy,hmerge⟩ := (singleton_avoidability_compressible δ hsc x).mp ⟨w,hx⟩
    exact ⟨y,hy,short_pair_merge δ x y hmerge⟩
  · rintro ⟨y,hy,w,hw,_⟩
    obtain ⟨v,hv⟩ := (singleton_avoidability_compressible δ hsc x).mpr ⟨y,hy,w,hw⟩
    refine ⟨v,Finset.card_eq_zero.mpr ?_⟩
    ext q
    simp only [mem_pre,Finset.mem_singleton,Finset.notMem_empty,iff_false]
    intro hq
    exact hv ((mem_img _ _).mpr ⟨q,hq⟩)
end WeightedTransversal

#print axioms WeightedTransversal.mem_img
#print axioms WeightedTransversal.image_append
#print axioms WeightedTransversal.minimum_injOn
#print axioms WeightedTransversal.min_comp_image_inj
#print axioms WeightedTransversal.repPerm_apply
#print axioms WeightedTransversal.repeat_run
#print axioms WeightedTransversal.repPerm_iterate
#print axioms WeightedTransversal.idempotentWord_fixes_image
#print axioms WeightedTransversal.idempotentWord_image
#print axioms WeightedTransversal.idempotentWord_minimum
#print axioms WeightedTransversal.idempotentWord_idempotent
#print axioms WeightedTransversal.unavoidable_uncompressible
#print axioms WeightedTransversal.mem_pre
#print axioms WeightedTransversal.pre_append
#print axioms WeightedTransversal.pre_card_eq
#print axioms WeightedTransversal.prefix_empty
#print axioms WeightedTransversal.prefix_reduction
#print axioms WeightedTransversal.fiber_positive
#print axioms WeightedTransversal.flag_exact
#print axioms WeightedTransversal.class_image_all
#print axioms WeightedTransversal.relevant_class_image
#print axioms WeightedTransversal.relevant_card
#print axioms WeightedTransversal.tuple_run
#print axioms WeightedTransversal.pre_card_sum
#print axioms WeightedTransversal.sum_truncated_iff
#print axioms WeightedTransversal.cover_hit_reps
#print axioms WeightedTransversal.exact_weighted_count
#print axioms WeightedTransversal.accept_weighted_iff
#print axioms WeightedTransversal.relevant_tuple_exists
#print axioms WeightedTransversal.weighted_reachable_iff_prefix
#print axioms WeightedTransversal.weighted_reachable_iff
#print axioms WeightedTransversal.weighted_reachable_from_minimum
#print axioms WeightedTransversal.tuple_card
#print axioms WeightedTransversal.tuple_card_at_most_quadratic
#print axioms WeightedTransversal.short_run_witness
#print axioms WeightedTransversal.weighted_short_path
#print axioms WeightedTransversal.unit_word_iterate
#print axioms WeightedTransversal.cycle_short
#print axioms WeightedTransversal.repeatWord_length
#print axioms WeightedTransversal.repeat_in_image
#print axioms WeightedTransversal.repeat_commute
#print axioms WeightedTransversal.short_prefix_replacement
#print axioms WeightedTransversal.pair_run
#print axioms WeightedTransversal.short_pair_merge
#print axioms WeightedTransversal.nonminimum_has_short_merge
#print axioms WeightedTransversal.minimum_extension_short
#print axioms WeightedTransversal.short_minimum_word
#print axioms WeightedTransversal.polynomial_witness
#print axioms WeightedTransversal.mark_card_eq
#print axioms WeightedTransversal.two_complement_extensible_iff
#print axioms WeightedTransversal.exact_two_complement_decision
#print axioms WeightedTransversal.exact_two_complement_polynomial_witness
#print axioms WeightedTransversal.singleton_avoidability_compressible
#print axioms WeightedTransversal.singleton_decision
