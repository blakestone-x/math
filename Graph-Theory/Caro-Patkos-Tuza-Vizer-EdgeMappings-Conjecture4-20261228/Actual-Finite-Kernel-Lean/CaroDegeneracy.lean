import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Tactic

open scoped BigOperators
namespace CaroDegeneracy
variable {V : Type*} [DecidableEq V]
variable (G : SimpleGraph V) [DecidableRel G.Adj]

def degIn (S : Finset V) (v : V) : ℕ :=
  (S.filter (G.Adj v)).card

def Degenerate (d : ℕ) : Prop :=
  ∀ S : Finset V, S.Nonempty → ∃ v ∈ S, degIn G S v ≤ d

def degreeSum (S : Finset V) : ℕ := ∑ v ∈ S, degIn G S v

omit [DecidableEq V] in
theorem degIn_mono {S T : Finset V} (h : S ⊆ T) (v : V) :
    degIn G S v ≤ degIn G T v := by
  apply Finset.card_le_card
  exact Finset.filter_subset_filter _ h

theorem degIn_insert (S : Finset V) (v u : V) (hv : v ∉ S) :
    degIn G (insert v S) u = degIn G S u + if G.Adj u v then 1 else 0 := by
  unfold degIn
  by_cases h : G.Adj u v <;> simp [Finset.filter_insert,h, hv]

omit [DecidableEq V] in
theorem sum_indicators (S : Finset V) (v : V) :
    (∑ u ∈ S, if G.Adj u v then (1:ℕ) else 0) = degIn G S v := by
  unfold degIn
  rw [Finset.card_filter]
  apply Finset.sum_congr rfl
  intro u hu
  by_cases h : G.Adj u v
  · simp [h,h.symm]
  · have hn : ¬G.Adj v u := fun hv => h hv.symm
    simp [h,hn]

theorem degreeSum_insert (S : Finset V) (v : V) (hv : v ∉ S) :
    degreeSum G (insert v S) = degreeSum G S + 2*degIn G S v := by
  unfold degreeSum
  rw [Finset.sum_insert hv, degIn_insert G S v v hv]
  simp_rw [degIn_insert G S v _ hv]
  simp
  rw [Finset.sum_add_distrib, sum_indicators]
  omega

theorem degreeSum_pair (a b : V) (hab : a ≠ b) :
    degreeSum G {a,b} ≤ 2 := by
  rw [degreeSum_insert G {b} a (by simpa using hab)]
  have h1 : degIn G {b} b = 0 := by simp [degIn]
  have h2 : degIn G {b} a ≤ 1 := by
    simpa [degIn] using Finset.card_filter_le (s := ({b}:Finset V)) (G.Adj a)
  simp [degreeSum,h1]
  omega

theorem degreeSum_two_degenerate (hd : Degenerate G 2) (S : Finset V)
    (hs : 2 ≤ S.card) : degreeSum G S ≤ 4*S.card-6 := by
  induction hn : S.card using Nat.strong_induction_on generalizing S with
  | h n ih =>
    by_cases h2 : S.card=2
    · obtain ⟨a,b,hab,hS⟩ := Finset.card_eq_two.mp h2
      subst S
      have hh := degreeSum_pair G a b hab
      omega
    · have hne : S.Nonempty := Finset.card_pos.mp (by omega)
      obtain ⟨v,hv,hdeg⟩ := hd S hne
      let T := S.erase v
      have hT : insert v T = S := Finset.insert_erase hv
      have hcard : T.card+1=S.card := Finset.card_erase_add_one hv
      have hTv : v ∉ T := Finset.notMem_erase _ _
      have hTd : degIn G T v ≤ 2 :=
        (degIn_mono G (Finset.erase_subset _ _) v).trans hdeg
      have hb := ih T.card (by omega) T (by omega) rfl
      rw [← hT, degreeSum_insert G T v hTv]
      omega


theorem relative_low_degree (hd : Degenerate G 2) (S : Finset V) (a b : V)
    (ha : a∈S) (hb : b∈S) (hab : G.Adj a b) (hout : (S \ {a,b}).Nonempty) :
    ∃ v∈S \ {a,b}, degIn G S v ≤ 3 := by
  let T := S \ {a,b}
  have habne := hab.ne
  have hTa : a ∉ T := by simp [T]
  have hTb : b ∉ T := by simp [T]
  have hTa' : a ∉ insert b T := by simp [habne,hTa]
  have hS : insert a (insert b T) = S := by
    ext x
    by_cases hxa : x=a
    · subst x; simp [ha]
    · by_cases hxb : x=b
      · subst x; simp [hb]
      · simp [T,hxa,hxb]
  have hc : S.card = T.card+2 := by
    rw [← hS, Finset.card_insert_of_notMem hTa',
      Finset.card_insert_of_notMem hTb]
  have hsum : degreeSum G S = degIn G S a + degIn G S b + ∑ v∈T, degIn G S v := by
    unfold degreeSum
    -- rewrite only the summation domain
    have he := Finset.sum_insert (f:=degIn G S) hTa'
    rw [Finset.sum_insert hTb,hS] at he
    omega
  have hda : degIn G S a = degIn G T a+1 := by
    rw [← hS,degIn_insert G _ _ _ hTa',degIn_insert G _ _ _ hTb]
    simp [hab]
  have hdb : degIn G S b = degIn G T b+1 := by
    rw [← hS,degIn_insert G _ _ _ hTa',degIn_insert G _ _ _ hTb]
    simp [hab.symm]
  by_contra! hn
  have hd4 : ∀ v∈T, 4 ≤ degIn G S v := by
    intro v hv
    have := hn v hv
    omega
  have hlow : 4*T.card ≤ ∑ v∈T, degIn G S v := by
    calc
      4*T.card = ∑ _v∈T, (4:ℕ) := by simp [mul_comm]
      _ ≤ _ := Finset.sum_le_sum hd4
  have hup := degreeSum_two_degenerate G hd S (by omega)
  have hz1 : degIn G T a=0 := by omega
  have hz2 : degIn G T b=0 := by omega
  obtain ⟨v,hv,hv2⟩ := hd T hout
  have hna : ¬G.Adj a v := by
    intro h
    have hm : v ∈ T.filter (G.Adj a) := Finset.mem_filter.mpr ⟨hv,h⟩
    have hp := Finset.card_pos.mpr ⟨v,hm⟩
    exact (Nat.ne_of_gt hp) hz1
  have hnb : ¬G.Adj b v := by
    intro h
    have hm : v ∈ T.filter (G.Adj b) := Finset.mem_filter.mpr ⟨hv,h⟩
    have hp := Finset.card_pos.mpr ⟨v,hm⟩
    exact (Nat.ne_of_gt hp) hz2
  have hna' : ¬G.Adj v a := fun h => hna h.symm
  have hnb' : ¬G.Adj v b := fun h => hnb h.symm
  have he : degIn G S v = degIn G T v := by
    rw [← hS,degIn_insert G _ _ _ hTa',degIn_insert G _ _ _ hTb]
    simp [hna',hnb']
  have := hd4 v hv
  omega


def DegOn (d : ℕ) (S : Finset V) : Prop :=
  ∀ T : Finset V, T⊆S → T.Nonempty → ∃ v∈T, degIn G T v ≤ d

def RelDegOn (d : ℕ) (S R : Finset V) : Prop :=
  ∀ T : Finset V, T⊆S → R⊆T → (T \ R).Nonempty →
    ∃ v∈T \ R, degIn G T v ≤ d

theorem degIn_sdiff_le (S R : Finset V) (v : V) :
    degIn G S v ≤ degIn G (S \ R) v + R.card := by
  have h : S.filter (G.Adj v) ⊆ ((S \ R).filter (G.Adj v)) ∪ R := by
    intro x hx
    obtain ⟨hs,ha⟩ := Finset.mem_filter.mp hx
    by_cases hr : x∈R
    · exact Finset.mem_union.mpr (Or.inr hr)
    · exact Finset.mem_union.mpr (Or.inl (Finset.mem_filter.mpr
        ⟨Finset.mem_sdiff.mpr ⟨hs,hr⟩,ha⟩))
  exact (Finset.card_le_card h).trans (Finset.card_union_le _ _)

theorem relative_from_small_root {d : ℕ} {S R : Finset V} (hd : DegOn G d S) :
    RelDegOn G (d+R.card) S R := by
  intro T hTS hRT hout
  obtain ⟨v,hv,hdeg⟩ := hd (T \ R) ((Finset.sdiff_subset).trans hTS) hout
  exact ⟨v,hv,(degIn_sdiff_le G T R v).trans (by omega)⟩

omit [DecidableEq V] in
theorem degOn_inherit {d : ℕ} {S T : Finset V} (h : T⊆S) (hd : DegOn G d S) :
    DegOn G d T := fun U hU => hd U (hU.trans h)

theorem relative_two_root_on {S : Finset V} (hd : DegOn G 2 S)
    {a b : V} (hab : G.Adj a b) : RelDegOn G 3 S {a,b} := by
  intro T hTS hRT hout
  -- use the graph with all edges outside the bag deleted, so global degeneracy
  let K : SimpleGraph V :=
    { Adj := fun x y => x ∈ S ∧ y ∈ S ∧ G.Adj x y
      symm := fun _ _ h => ⟨h.2.1,h.1,h.2.2.symm⟩
      loopless := ⟨fun x h => (G.ne_of_adj h.2.2) rfl⟩ }
  letI : DecidableRel K.Adj := fun x y =>
    inferInstanceAs (Decidable (x ∈ S ∧ y ∈ S ∧ G.Adj x y))
  have he : ∀ U⊆S, ∀ v∈S, degIn K U v = degIn G U v := by
    intro U hU v hv
    unfold degIn
    congr 1
    ext x
    simp only [Finset.mem_filter, K]
    exact ⟨fun h => ⟨h.1,h.2.2.2⟩,fun h => ⟨h.1,hv,hU h.1,h.2⟩⟩
  have hKD : Degenerate K 2 := by
    intro U hU
    by_cases hs : U⊆S
    · obtain ⟨v,hv,hdeg⟩ := hd U hs hU
      exact ⟨v,hv,by rw [he U hs v (hs hv)]; exact hdeg⟩
    · have hn : ∃ v∈U, v∉S := by simpa [Finset.not_subset] using hs
      obtain ⟨v,hv,hnv⟩ := hn
      exact ⟨v,hv,by simp [degIn,K,hnv]⟩
  have ha : a∈T := hRT (by simp)
  have hb : b∈T := hRT (by simp)
  obtain ⟨v,hv,hdeg⟩ := relative_low_degree K hKD T a b ha hb
    ⟨hTS ha,hTS hb,hab⟩ hout
  exact ⟨v,hv,by rw [← he T hTS v (hTS (Finset.mem_sdiff.mp hv).1)]; exact hdeg⟩

def bound (d : ℕ) : ℕ := if d=2 then 3 else d+2

theorem bag_relative {d : ℕ} (hd : 2≤d) {S R : Finset V}
    (hdeg : DegOn G d S) (hsmall : R.card≤2)
    (hpair : ∀ a b, R={a,b} → a≠b → G.Adj a b) :
    RelDegOn G (bound d) S R := by
  by_cases he : d=2
  · subst d
    simp [bound]
    by_cases hcard : R.card=2
    · obtain ⟨a,b,hab,hR⟩ := Finset.card_eq_two.mp hcard
      exact hR ▸ (relative_two_root_on G hdeg (hpair a b hR hab))
    · intro T hTS hRT hout
      obtain ⟨v,hv,hdeg⟩ := relative_from_small_root G hdeg T hTS hRT hout
      exact ⟨v,hv,by omega⟩
  · simp [bound,he]
    intro T hTS hRT hout
    obtain ⟨v,hv,hdeg⟩ := relative_from_small_root G hdeg T hTS hRT hout
    exact ⟨v,hv,by omega⟩

theorem glue_relative {d : ℕ} {A B : Finset V}
    (hA : DegOn G d A) (hB : RelDegOn G d B (A∩B))
    (hcross : ∀ x ∈ B \ A, ∀ y∈A, G.Adj x y → y∈B) :
    DegOn G d (A∪B) := by
  intro T hT hne
  by_cases hTA : T⊆A
  · exact hA T hTA hne
  · obtain ⟨x,hx,hxa⟩ : ∃ x∈T, x∉A := by simpa [Finset.not_subset] using hTA
    have hxb : x∈B := (Finset.mem_union.mp (hT hx)).resolve_left hxa
    let U := (T∩B)∪(A∩B)
    have hUB : U⊆B := by
      intro y hy
      rcases Finset.mem_union.mp hy with h|h
      · exact (Finset.mem_inter.mp h).2
      · exact (Finset.mem_inter.mp h).2
    have hRU : A∩B⊆U := Finset.subset_union_right
    have hUx : x∈U \ (A∩B) := by
      refine Finset.mem_sdiff.mpr ⟨Finset.mem_union.mpr (Or.inl (Finset.mem_inter.mpr ⟨hx,hxb⟩)),?_⟩
      exact fun h => hxa (Finset.mem_inter.mp h).1
    obtain ⟨v,hv,hdeg⟩ := hB U hUB hRU ⟨x,hUx⟩
    have hvU := (Finset.mem_sdiff.mp hv).1
    have hvR := (Finset.mem_sdiff.mp hv).2
    have hvT : v∈T := (Finset.mem_inter.mp ((Finset.mem_union.mp hvU).resolve_right hvR)).1
    have hvB : v∈B := hUB hvU
    have hvA : v∉A := fun h => hvR (Finset.mem_inter.mpr ⟨h,hvB⟩)
    have hle : degIn G T v ≤ degIn G U v := by
      apply Finset.card_le_card
      intro y hy
      obtain ⟨hyT,hyadj⟩ := Finset.mem_filter.mp hy
      have hyB : y∈B := by
        rcases Finset.mem_union.mp (hT hyT) with h|h
        · exact hcross v (Finset.mem_sdiff.mpr ⟨hvB,hvA⟩) y h hyadj
        · exact h
      exact Finset.mem_filter.mpr ⟨Finset.mem_union.mpr (Or.inl (Finset.mem_inter.mpr
        ⟨hyT,hyB⟩)),hyadj⟩
    exact ⟨v,hvT,hle.trans hdeg⟩


def Earlier (S : Finset V) (r : V→ℕ) (v : V) : Finset V :=
  S.filter (fun u => G.Adj v u ∧ r u < r v)

theorem order_exists (d : ℕ) (S : Finset V) (hd : DegOn G d S) :
    ∃ r : V→ℕ,
      (∀ v∈S, r v<S.card) ∧ Set.InjOn r (↑S : Set V) ∧
      ∀ v∈S, (Earlier G S r v).card≤d := by
  induction hn : S.card using Nat.strong_induction_on generalizing S with
  | h n ih =>
    by_cases hS : S.Nonempty
    · obtain ⟨v,hv,hvd⟩ := hd S (by rfl) hS
      let T := S.erase v
      have hTv : v∉T := Finset.notMem_erase _ _
      have hc : T.card+1=S.card := Finset.card_erase_add_one hv
      have hST : insert v T=S := Finset.insert_erase hv
      obtain ⟨r,hr,hinj,hdeg⟩ := ih T.card (by omega) T
        (degOn_inherit G (Finset.erase_subset _ _) hd) rfl
      let r' : V→ℕ := fun u => if u=v then T.card else r u
      have hTne : ∀ u∈T, u≠v := fun u hu => (Finset.mem_erase.mp hu).1
      have hT' : ∀ u∈T, r' u=r u := fun u hu => if_neg (hTne u hu)
      have hrv : r' v=T.card := if_pos rfl
      refine ⟨r',?_,?_,?_⟩
      · intro u hu
        by_cases he : u=v
        · subst u
          rw [hrv]
          omega
        · have hmu : u∈T := Finset.mem_erase.mpr ⟨he,hu⟩
          rw [hT' u hmu]
          exact (hr u hmu).trans (by omega)
      · intro x hx y hy he
        have hxS : x∈S := hx
        have hyS : y∈S := hy
        by_cases hxv : x=v
        · subst x
          by_contra hne
          have hyt : y∈T := Finset.mem_erase.mpr ⟨Ne.symm hne,hyS⟩
          rw [hrv,hT' y hyt] at he
          have := hr y hyt
          omega
        · by_cases hyv : y=v
          · subst y
            have hxt : x∈T := Finset.mem_erase.mpr ⟨hxv,hxS⟩
            rw [hT' x hxt,hrv] at he
            have := hr x hxt
            omega
          · have hxt : x∈T := Finset.mem_erase.mpr ⟨hxv,hxS⟩
            have hyt : y∈T := Finset.mem_erase.mpr ⟨hyv,hyS⟩
            rw [hT' x hxt,hT' y hyt] at he
            exact hinj hxt hyt he
      · intro u hu
        by_cases he : u=v
        · subst u
          have hsub : Earlier G S r' v ⊆ S.filter (G.Adj v) := by
            intro x hx
            exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hx).1,(Finset.mem_filter.mp hx).2.1⟩
          exact (Finset.card_le_card hsub).trans hvd
        · have hut : u∈T := Finset.mem_erase.mpr ⟨he,hu⟩
          have hE : Earlier G S r' u = Earlier G T r u := by
            ext x
            simp only [Earlier,Finset.mem_filter]
            by_cases hxv : x=v
            · subst x
              rw [hrv,hT' u hut]
              simp [hTv,not_lt_of_ge (by exact (hr u hut).le : r u≤T.card)]
            · constructor
              · rintro ⟨hx,hxa,hxr⟩
                have hxt : x∈T := Finset.mem_erase.mpr ⟨hxv,hx⟩
                rw [hT' x hxt,hT' u hut] at hxr
                exact ⟨hxt,hxa,hxr⟩
              · rintro ⟨hxt,hxa,hxr⟩
                rw [← hT' x hxt,← hT' u hut] at hxr
                exact ⟨(Finset.mem_erase.mp hxt).2,hxa,hxr⟩
          rw [hE]
          exact hdeg u hut
    · have he : S=∅ := Finset.not_nonempty_iff_eq_empty.mp hS
      subst S
      exact ⟨fun _=>0,by simp,by simp [Set.InjOn],by simp⟩


theorem bound_third {d : ℕ} (hd : 2≤d) : (bound d+2)/3 < d := by
  unfold bound
  split <;> omega

def stepNat (n i : ℕ) : ℕ :=
  if i%3=0 then (if i+1<n then i+1 else i)
  else if i%3=1 then (if i+1<n then i+1 else i-1)
  else i-2

theorem stepNat_lt (n i : ℕ) (hi : i<n) : stepNat n i<n := by
  unfold stepNat
  split_ifs <;> omega

def step (n : ℕ) (i : Fin n) : Fin n :=
  ⟨stepNat n i.val,stepNat_lt n i.val i.isLt⟩

theorem step_conflict (n : ℕ) (i j : Fin n) (hne : i≠j)
    (hblock : i.val/3=j.val/3) :
    step n i=j ∨ step n j=i := by
  have hi := i.isLt
  have hj := j.isLt
  have hne' : i.val≠j.val := fun he => hne (Fin.ext he)
  simp only [step,Fin.ext_iff]
  unfold stepNat
  split_ifs <;> omega

theorem step_block (n : ℕ) (i : Fin n) : (step n i).val/3=i.val/3 := by
  have hi := i.isLt
  simp only [step,stepNat]
  split_ifs <;> omega

section Triple
variable {E W : Type*} [Fintype E] [DecidableEq E] [DecidableEq W]

abbrev Fiber (owner : E→W) (v : W) := {e : E // owner e=v}

noncomputable def enum (owner : E→W) (v : W) :
    Fiber owner v ≃ Fin (Fintype.card (Fiber owner v)) := Fintype.equivFin _

noncomputable def index (owner : E→W) (e : E) : ℕ :=
  (enum owner (owner e) ⟨e,rfl⟩).val

noncomputable def localMap (owner : E→W) (e : E) : E :=
  let v := owner e
  let en := enum owner v
  (en.symm (step _ (en ⟨e,rfl⟩))).val

omit [DecidableEq E] in
theorem localMap_owner (owner : E→W) (e : E) : owner (localMap owner e)=owner e :=
  (enum owner (owner e)).symm (step _ ((enum owner (owner e)) ⟨e,rfl⟩)) |>.property

omit [DecidableEq E] in
theorem index_at (owner : E→W) (e : E) (v : W) (h : owner e=v) :
    index owner e=(enum owner v ⟨e,h⟩).val := by
  subst v
  rfl

omit [DecidableEq E] in
theorem localMap_at (owner : E→W) (e : E) (v : W) (h : owner e=v) :
    localMap owner e=((enum owner v).symm (step _ (enum owner v ⟨e,h⟩))).val := by
  subst v
  rfl

omit [DecidableEq E] in
theorem localMap_conflict (owner : E→W) (e f : E) (hne : e≠f)
    (hv : owner e=owner f) (hb : index owner e/3=index owner f/3) :
    localMap owner e=f ∨ localMap owner f=e := by
  let v := owner e
  let en := enum owner v
  let ie : Fiber owner v := ⟨e,rfl⟩
  let jf : Fiber owner v := ⟨f,hv.symm⟩
  have hne' : en ie≠en jf := fun he => hne (congrArg Subtype.val (en.injective he))
  have hidx : (en ie).val/3=(en jf).val/3 := by
    rw [index_at owner f (owner e) hv.symm] at hb
    exact hb
  rcases step_conflict _ (en ie) (en jf) hne' hidx with h|h
  · left
    have he := congrArg (fun i => (en.symm i).val) h
    simpa [localMap,en,ie,jf] using he
  · right
    have he := congrArg (fun i => (en.symm i).val) h
    have h1 : localMap owner f = (en.symm (step _ (en jf))).val := by
      exact localMap_at owner f v hv.symm
    rw [h1]
    simpa [ie] using he

noncomputable def other (hE : 2≤Fintype.card E) (e : E) : E :=
  Classical.choose (Fintype.exists_ne_of_one_lt_card (by omega : 1<Fintype.card E) e)

omit [DecidableEq E] in
theorem other_ne (hE : 2≤Fintype.card E) (e : E) : other hE e≠e :=
  Classical.choose_spec (Fintype.exists_ne_of_one_lt_card (by omega : 1<Fintype.card E) e)

noncomputable def tripleMap (owner : E→W) (hE : 2≤Fintype.card E) (e : E) : E :=
  if localMap owner e=e then other hE e else localMap owner e

theorem tripleMap_ne (owner : E→W) (hE : 2≤Fintype.card E) (e : E) :
    tripleMap owner hE e≠e := by
  unfold tripleMap
  split_ifs with h
  · exact other_ne hE e
  · exact h

theorem tripleMap_conflict (owner : E→W) (hE : 2≤Fintype.card E) (e f : E)
    (hne : e≠f) (hv : owner e=owner f)
    (hb : index owner e/3=index owner f/3) :
    tripleMap owner hE e=f ∨ tripleMap owner hE f=e := by
  rcases localMap_conflict owner e f hne hv hb with h|h
  · left
    simp [tripleMap,h,hne.symm]
  · right
    simp [tripleMap,h,hne]

def Free (f : E→E) (S : Finset E) : Prop := ∀ e∈S, f e∉S

theorem free_fiber_bound (owner : E→W) (hE : 2≤Fintype.card E)
    (S : Finset E) (hfree : Free (tripleMap owner hE) S) (v : W) :
    (S.filter (fun e => owner e=v)).card ≤ (Fintype.card (Fiber owner v)+2)/3 := by
  classical
  let T := S.filter (fun e => owner e=v)
  let k := Fintype.card (Fiber owner v)
  have hidx : ∀ e∈T, index owner e<k := by
    intro e he
    have hv : owner e=v := (Finset.mem_filter.mp he).2
    rw [index_at owner e v hv]
    exact (enum owner v ⟨e,hv⟩).isLt
  have hmap : ∀ e∈T, index owner e/3 <(k+2)/3 := by
    intro e he
    have := hidx e he
    omega
  let f : T → Fin ((k+2)/3) := fun e => ⟨index owner e.val/3,hmap e.val e.property⟩
  have hinj : Function.Injective f := by
    intro x y he
    apply Subtype.ext
    by_contra hn
    have hx := Finset.mem_filter.mp x.property
    have hy := Finset.mem_filter.mp y.property
    have hblock : index owner x.val/3=index owner y.val/3 := congrArg Fin.val he
    rcases tripleMap_conflict owner hE x.val y.val hn (hx.2.trans hy.2.symm) hblock with h|h
    · exact hfree x.val hx.1 (h.symm ▸ hy.1) -- replace
    · exact hfree y.val hy.1 (h.symm ▸ hx.1)
  have hcard := Fintype.card_le_of_injective f hinj
  rw [Fintype.card_coe, Fintype.card_fin] at hcard
  exact hcard

end Triple

section ActualGraph
variable [Fintype V]
abbrev OE (r : V→ℕ) := {e : V×V // G.Adj e.1 e.2 ∧ r e.1<r e.2}
def owner (r : V→ℕ) (e : OE G r) : V := e.val.2

omit [DecidableEq V] [DecidableRel G.Adj] [Fintype V] in
theorem oriented_edge_unique (r : V→ℕ) (hr : Function.Injective r)
    (u v : V) (h : G.Adj u v) :
    (r u<r v ∧ ∃ e : OE G r, e.val=(u,v)) ∨
    (r v<r u ∧ ∃ e : OE G r, e.val=(v,u)) := by
  rcases lt_or_gt_of_ne (fun he => h.ne (hr he)) with hlt|hlt
  · exact Or.inl ⟨hlt,⟨⟨(u,v),h,hlt⟩,rfl⟩⟩
  · exact Or.inr ⟨hlt,⟨⟨(v,u),h.symm,hlt⟩,rfl⟩⟩

noncomputable def fiberEarlierEquiv (r : V→ℕ) (v : V) :
    Fiber (owner G r) v ≃ ↥(Earlier G Finset.univ r v) where
  toFun e := ⟨e.val.val.1, by
    have he : e.val.val.2=v := e.property
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,by simpa only [he] using e.val.property.1.symm,by simpa only [he] using e.val.property.2⟩⟩
  invFun u := ⟨⟨(u.val,v),(Finset.mem_filter.mp u.property).2.1.symm,
    (Finset.mem_filter.mp u.property).2.2⟩,rfl⟩
  left_inv e := by
    apply Subtype.ext
    apply Subtype.ext
    exact Prod.ext rfl e.property.symm
  right_inv u := rfl

theorem fiberEarlier_card (r : V→ℕ) (v : V) :
    Fintype.card (Fiber (owner G r) v) = (Earlier G Finset.univ r v).card := by
  rw [Fintype.card_congr (fiberEarlierEquiv G r v),Fintype.card_coe]

def selectedEdges (r : V→ℕ) (K : SimpleGraph V) [DecidableRel K.Adj] :
    Finset (OE G r) :=
  Finset.univ.filter (fun e => K.Adj e.val.1 e.val.2)

theorem free_graph_degenerate (r : V→ℕ) (hr : Function.Injective r) (D : ℕ)
    (hD : ∀ v : V, (Earlier G Finset.univ r v).card≤D)
    (hE : 2≤Fintype.card (OE G r))
    (K : SimpleGraph V) [DecidableRel K.Adj] (hKG : K≤G)
    (hfree : Free (tripleMap (owner G r) hE) (selectedEdges G r K)) :
    Degenerate K ((D+2)/3) := by
  intro U hU
  obtain ⟨v,hv,hmax⟩ := U.exists_max_image r hU
  let P := U.filter (K.Adj v)
  let T := (selectedEdges G r K).filter (fun e=>owner G r e=v)
  have hlt : ∀ u∈P, r u<r v := by
    intro u hu
    have hm := Finset.mem_filter.mp hu
    exact lt_of_le_of_ne (hmax u hm.1) (fun he => hm.2.ne (hr he).symm)
  let f : P → T := fun u =>
    ⟨⟨(u.val,v),hKG (Finset.mem_filter.mp u.property).2.symm,hlt u.val u.property⟩,
     Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr
      ⟨Finset.mem_univ _,(Finset.mem_filter.mp u.property).2.symm⟩,rfl⟩⟩
  have hfi : Function.Injective f := by
    intro x y h
    exact Subtype.ext (congrArg (fun e : T => e.val.val.1) h)
  have hcard := Fintype.card_le_of_injective f hfi
  rw [Fintype.card_coe,Fintype.card_coe] at hcard
  have hfreeB := free_fiber_bound (owner G r) hE (selectedEdges G r K) hfree v
  rw [fiberEarlier_card G r v] at hfreeB
  refine ⟨v,hv,?_⟩
  change P.card ≤ (D+2)/3
  have hdv := hD v
  exact hcard.trans (hfreeB.trans (by omega : ((Earlier G Finset.univ r v).card+2)/3≤(D+2)/3))

theorem degree_reduction_map (D : ℕ) (hd : Degenerate G D)
    (hE : ∀ r : V→ℕ, Function.Injective r → 2≤Fintype.card (OE G r)) :
    ∃ r : V→ℕ, Function.Injective r ∧
    ∃ f : OE G r→OE G r, (∀ e, f e≠e) ∧
    ∀ (K : SimpleGraph V) [DecidableRel K.Adj], K≤G →
      Free f (selectedEdges G r K) → Degenerate K ((D+2)/3) := by
  have hd' : DegOn G D Finset.univ := fun S _ => hd S
  obtain ⟨r,hrb,hr,hdeg⟩ := order_exists G D Finset.univ hd'
  have hrinj : Function.Injective r := fun x y he => hr (by simp) (by simp) he
  let hf := hE r hrinj
  refine ⟨r,hrinj,tripleMap (owner G r) hf,tripleMap_ne _ _,?_⟩
  intro K inst hKG hfree
  exact free_graph_degenerate G r hrinj D (fun v=>hdeg v (by simp)) hf K hKG hfree


def TwoEdges : Prop := ∃ a b c d : V, G.Adj a b ∧ G.Adj c d ∧
  ¬((a=c ∧ b=d) ∨ (a=d ∧ b=c))

theorem twoEdges_card (h : TwoEdges G) (r : V→ℕ) (hr : Function.Injective r) :
    2≤Fintype.card (OE G r) := by
  obtain ⟨a,b,c,d,hab,hcd,hne⟩ := h
  rcases oriented_edge_unique G r hr a b hab with ⟨_,⟨e,he⟩⟩|⟨_,⟨e,he⟩⟩ <;>
    rcases oriented_edge_unique G r hr c d hcd with ⟨_,⟨f,hf⟩⟩|⟨_,⟨f,hf⟩⟩
  all_goals
    have hef : e≠f := by
      intro h
      have hh := congrArg Subtype.val h
      rw [he,hf] at hh
      simp only [Prod.mk.injEq] at hh
      exact hne (by tauto)
    exact Nat.succ_le_of_lt (Fintype.one_lt_card_iff.mpr ⟨e,f,hef⟩)

theorem nonforest_avoidance_map (d : ℕ) (hd : 2≤d)
    (hD : Degenerate G (bound d)) (hE : TwoEdges G) :
    ∃ r : V→ℕ, Function.Injective r ∧
    ∃ f : OE G r→OE G r, (∀ e, f e≠e) ∧
    ∀ (K : SimpleGraph V) [DecidableRel K.Adj], K≤G →
      Free f (selectedEdges G r K) → ∃ k<d, Degenerate K k := by
  obtain ⟨r,hr,f,hf,hred⟩ := degree_reduction_map G (bound d) hD (twoEdges_card G hE)
  refine ⟨r,hr,f,hf,?_⟩
  intro K inst hKG hfree
  have h := hred K hKG hfree
  exact ⟨(bound d+2)/3,bound_third hd,h⟩


def edgeToSym (r : V→ℕ) (e : OE G r) : G.edgeSet :=
  ⟨s(e.val.1,e.val.2),G.mem_edgeSet.mpr e.property.1⟩

omit [DecidableEq V] [DecidableRel G.Adj] [Fintype V] in
theorem edgeToSym_injective (r : V→ℕ) : Function.Injective (edgeToSym G r) := by
  intro e f he
  have h := congrArg Subtype.val he
  rcases Sym2.eq_iff.mp h with h|h
  · exact Subtype.ext (Prod.ext h.1 h.2)
  · have h1 := e.property.2
    have h2 := f.property.2
    rw [h.1,h.2] at h1
    exact False.elim ((not_lt_of_ge h2.le) h1)

omit [DecidableEq V] [DecidableRel G.Adj] [Fintype V] in
theorem edgeToSym_surjective (r : V→ℕ) (hr : Function.Injective r) :
    Function.Surjective (edgeToSym G r) := by
  rintro ⟨e,he⟩
  induction e using Sym2.inductionOn with
  | _ u v =>
    have hadj : G.Adj u v := G.mem_edgeSet.mp he
    rcases oriented_edge_unique G r hr u v hadj with ⟨_,⟨x,hx⟩⟩|⟨_,⟨x,hx⟩⟩
    · refine ⟨x,Subtype.ext ?_⟩
      simp [edgeToSym,hx]
    · refine ⟨x,Subtype.ext ?_⟩
      simp [edgeToSym,hx,Sym2.eq_swap]

noncomputable def orientEquiv (r : V→ℕ) (hr : Function.Injective r) :
    OE G r ≃ G.edgeSet :=
  Equiv.ofBijective (edgeToSym G r)
    ⟨edgeToSym_injective G r,edgeToSym_surjective G r hr⟩

end ActualGraph

section Conflict
variable {E : Type*} [DecidableEq E]
def conflict (f : E→E) : SimpleGraph E where
  Adj e g := e≠g ∧ (f e=g ∨ f g=e)
  symm := fun _ _ h => ⟨h.1.symm,h.2.symm⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

instance (f : E→E) : DecidableRel (conflict f).Adj := fun x y =>
  inferInstanceAs (Decidable (x≠y ∧ (f x=y ∨ f y=x)))

theorem conflict_degree_le (f : E→E) (S : Finset E) (v : E) :
    degIn (conflict f) S v ≤ 1 + (S.filter (fun u=>f u=v)).card := by
  have hsub : S.filter ((conflict f).Adj v) ⊆ {f v} ∪ S.filter (fun u=>f u=v) := by
    intro x hx
    obtain ⟨hm,_,ha⟩ := Finset.mem_filter.mp hx
    rcases ha with he|he
    · exact Finset.mem_union.mpr (Or.inl (by simp [← he]))
    · exact Finset.mem_union.mpr (Or.inr (Finset.mem_filter.mpr ⟨hm,he⟩))
  exact (Finset.card_le_card hsub).trans (by simpa using Finset.card_union_le ({f v}:Finset E) (S.filter (fun u=>f u=v)))

theorem conflict_sum_indeg (f : E→E) (S : Finset E) :
    (∑ v∈S, (S.filter (fun u=>f u=v)).card) ≤ S.card := by
  simp_rw [Finset.card_filter]
  rw [Finset.sum_comm]
  calc
    (∑ u∈S, ∑ v∈S, if f u=v then (1:ℕ) else 0) ≤ ∑ _u∈S, 1 := by
      apply Finset.sum_le_sum
      intro u hu
      by_cases h : f u∈S
      · simp [h]
      · simp [h]
    _ = S.card := by simp

theorem conflict_degenerate (f : E→E) : Degenerate (conflict f) 2 := by
  intro S hS
  have hsum : degreeSum (conflict f) S≤2*S.card := by
    unfold degreeSum
    calc
      _ ≤ ∑ v∈S, (1+(S.filter (fun u=>f u=v)).card) :=
        Finset.sum_le_sum (fun v _=>conflict_degree_le f S v)
      _ = S.card + (∑ v∈S, (S.filter (fun u=>f u=v)).card) := by simp [Finset.sum_add_distrib]
      _ ≤ _ := by have := conflict_sum_indeg f S; omega
  by_contra! hn
  have hlow : 3*S.card ≤ degreeSum (conflict f) S := by
    calc
      _ = ∑ _v∈S, (3:ℕ) := by simp [mul_comm]
      _ ≤ _ := Finset.sum_le_sum (fun v hv=>by have := hn v hv; omega)
  have hp := hS.card_pos
  omega

theorem degenerate_coloring {G' : SimpleGraph E} [DecidableRel G'.Adj]
    (d : ℕ) (hd : Degenerate G' d) (S : Finset E) :
    ∃ c : E→Fin (d+1), ∀ u∈S, ∀ v∈S, G'.Adj u v→c u≠c v := by
  induction hn : S.card using Nat.strong_induction_on generalizing S with
  | h n ih =>
    by_cases hS : S.Nonempty
    · obtain ⟨v,hv,hdeg⟩ := hd S hS
      let T := S.erase v
      have hc : T.card+1=S.card := Finset.card_erase_add_one hv
      obtain ⟨c,hc⟩ := ih T.card (by omega) T rfl
      let C := (T.filter (G'.Adj v)).image c
      have hC : C.card≤d := (Finset.card_image_le).trans
        ((degIn_mono G' (Finset.erase_subset _ _) v).trans hdeg)
      have hnall : C≠Finset.univ := by
        intro h
        rw [h,Finset.card_univ,Fintype.card_fin] at hC
        omega
      obtain ⟨a,ha⟩ : ∃ a : Fin (d+1), a∉C := by
        by_contra! h
        exact hnall (Finset.eq_univ_of_forall h)
      let c' : E→Fin (d+1) := fun u=>if u=v then a else c u
      refine ⟨c',?_⟩
      intro x hx y hy hadj
      by_cases hxe : x=v
      · subst x
        have hyne : y≠v := hadj.ne.symm
        have hyT : y∈T := Finset.mem_erase.mpr ⟨hyne,hy⟩
        have hcY : c y∈C := Finset.mem_image.mpr
          ⟨y,Finset.mem_filter.mpr ⟨hyT,hadj⟩,rfl⟩
        simpa [c',hyne] using (fun h => ha (h.symm ▸ hcY) : a≠c y)
      · by_cases hye : y=v
        · subst y
          have hxT : x∈T := Finset.mem_erase.mpr ⟨hxe,hx⟩
          have hcX : c x∈C := Finset.mem_image.mpr
            ⟨x,Finset.mem_filter.mpr ⟨hxT,hadj.symm⟩,rfl⟩
          simpa [c',hxe] using (fun h => ha (h ▸ hcX) : c x≠a)
        · have hxT : x∈T := Finset.mem_erase.mpr ⟨hxe,hx⟩
          have hyT : y∈T := Finset.mem_erase.mpr ⟨hye,hy⟩
          simpa [c',hxe,hye] using hc x hxT y hyT hadj
    · have he : S=∅ := Finset.not_nonempty_iff_eq_empty.mp hS
      subst S
      exact ⟨fun _=>0,by simp⟩

theorem conflict_coloring [Fintype E] (f : E→E) (hf : ∀ e,f e≠e) :
    ∃ c : E→Fin 3, ∀ e,c e≠c (f e) := by
  obtain ⟨c,hc⟩ := degenerate_coloring 2 (conflict_degenerate f) Finset.univ
  refine ⟨c,fun e=>hc e (by simp) (f e) (by simp) ?_⟩
  exact ⟨(hf e).symm,Or.inl rfl⟩

theorem ramsey_unavoidable [Fintype E] (f : E→E) (hf : ∀ e,f e≠e)
    (Copies : Finset E→Prop)
    (hRamsey : ∀ c:E→Fin 3, ∃ S:Finset E, Copies S ∧ ∃ i:Fin 3, ∀ e∈S,c e=i) :
    ∃ S:Finset E, Copies S ∧ Free f S := by
  obtain ⟨c,hc⟩ := conflict_coloring f hf
  obtain ⟨S,hcopy,i,hi⟩ := hRamsey c
  refine ⟨S,hcopy,fun e he hfe=>?_⟩
  exact hc e ((hi e he).trans (hi (f e) hfe).symm)

end Conflict


section FinalBridge
variable {X : Type*} [DecidableEq X] (F : SimpleGraph X) [DecidableRel F.Adj]

omit [DecidableEq X] in
theorem degenerate_of_embedding (d : ℕ) (hd : Degenerate G d)
    (φ : X→V) (hinj : Function.Injective φ)
    (hAdj : ∀ x y, F.Adj x y → G.Adj (φ x) (φ y)) :
    Degenerate F d := by
  intro S hS
  let T := S.image φ
  have hT : T.Nonempty := hS.image _
  obtain ⟨v,hv,hdeg⟩ := hd T hT
  obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hv
  have hsub : (S.filter (F.Adj x)).image φ ⊆ T.filter (G.Adj (φ x)) := by
    intro z hz
    obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨hyS,hyA⟩ := Finset.mem_filter.mp hy
    exact Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨y,hyS,rfl⟩,hAdj _ _ hyA⟩
  have he := Finset.card_image_of_injective (S.filter (F.Adj x)) hinj
  have hle := Finset.card_le_card hsub
  rw [he] at hle
  exact ⟨x,hx,hle.trans hdeg⟩

omit [DecidableEq V] in
theorem degenerate_mono_bound {d k : ℕ} (h : d≤k) (hd : Degenerate G d) :
    Degenerate G k := by
  intro S hS
  obtain ⟨v,hv,hdeg⟩ := hd S hS
  exact ⟨v,hv,hdeg.trans h⟩

/-- A finite bag chain with the exact overlap/edge constraints of a forest of copies:
each new bag has target degeneracy, meets the old union in at most one vertex or one
shared edge, and a new vertex is adjacent to the old union only inside its bag.
This explicitly excludes additional cross-bag edges. -/
inductive BagChain (d : ℕ) : Finset V→Prop
  | empty : BagChain d ∅
  | add {A B : Finset V} : BagChain d A → DegOn G d B →
      (A∩B).card≤2 →
      (∀ a b, A∩B={a,b} → a≠b → G.Adj a b) →
      (∀ x∈B \ A, ∀ y∈A, G.Adj x y → y∈B) →
      BagChain d (A∪B)

theorem bagChain_deg (d : ℕ) (hd : 2≤d) (S : Finset V) (h : BagChain G d S) :
    DegOn G (bound d) S := by
  induction h with
  | empty =>
    intro T hT hne
    have he : T=∅ := Finset.subset_empty.mp hT
    exact False.elim (hne.ne_empty he)
  | add ha hb hsmall hpair hcross ih =>
    exact glue_relative G ih (bag_relative G hd hb hsmall hpair) hcross

theorem bagChain_global [Fintype V] (d : ℕ) (hd : 2≤d)
    (h : BagChain G d Finset.univ) : Degenerate G (bound d) :=
  fun S hS => bagChain_deg G d hd Finset.univ h S (Finset.subset_univ S) hS

omit [DecidableEq X] in
/-- A literal graph admitting the bag chain cannot contain a free copy of any target
with degeneracy at least d. The Girth Ramsey existence assertion is not assumed here:
only its finite bag-chain output is required. -/
theorem bagChain_no_free_target [Fintype V] (d : ℕ) (hd : 2≤d)
    (h : BagChain G d Finset.univ) (hE : TwoEdges G)
    (hF : ¬Degenerate F (d-1)) :
    ∃ r : V→ℕ, Function.Injective r ∧ ∃ f : OE G r→OE G r,
      (∀ e,f e≠e) ∧
      ∀ (K : SimpleGraph V) [DecidableRel K.Adj], K≤G →
      Free f (selectedEdges G r K) →
      ¬(∃ φ:X→V, Function.Injective φ ∧ ∀ x y,F.Adj x y→K.Adj (φ x) (φ y)) := by
  obtain ⟨r,hr,f,hf,hred⟩ := nonforest_avoidance_map G d hd
    (bagChain_global G d hd h) hE
  refine ⟨r,hr,f,hf,?_⟩
  intro K inst hKG hfree hcopy
  obtain ⟨k,hkd,hk⟩ := hred K hKG hfree
  obtain ⟨φ,hφ,hAdj⟩ := hcopy
  have hFd := degenerate_of_embedding K F k hk φ hφ hAdj
  exact hF (degenerate_mono_bound F (by omega) hFd)


/-- Literal unordered-edge-set version of the source's fixed-point-free map. -/
def SymFree (K : SimpleGraph V) (f : G.edgeSet→G.edgeSet) : Prop :=
  ∀ e : G.edgeSet, e.val∈K.edgeSet → (f e).val∉K.edgeSet

omit [DecidableEq X] in
theorem bagChain_no_free_target_literal [Fintype V] (d : ℕ) (hd : 2≤d)
    (h : BagChain G d Finset.univ) (hE : TwoEdges G)
    (hF : ¬Degenerate F (d-1)) :
    ∃ f : G.edgeSet→G.edgeSet, (∀ e,f e≠e) ∧
      ∀ (K : SimpleGraph V) [DecidableRel K.Adj], K≤G →
        SymFree G K f →
        ¬(∃ φ:X→V, Function.Injective φ ∧ ∀ x y,F.Adj x y→K.Adj (φ x) (φ y)) := by
  obtain ⟨r,hr,f,hf,hred⟩ := bagChain_no_free_target G F d hd h hE hF
  let e := orientEquiv G r hr
  let f' : G.edgeSet→G.edgeSet := fun x=>e (f (e.symm x))
  refine ⟨f',?_ ,?_⟩
  · intro x he
    apply hf (e.symm x)
    apply e.injective
    change e (f (e.symm x)) = e (e.symm x)
    rw [Equiv.apply_symm_apply]
    exact he
  · intro K inst hKG hfree
    apply hred K hKG
    intro x hx hfx
    have hxK : (e x).val∈K.edgeSet := by
      change (edgeToSym G r x).val∈K.edgeSet
      exact K.mem_edgeSet.mpr (Finset.mem_filter.mp hx).2
    have hfxK : (e (f x)).val∈K.edgeSet := by
      change (edgeToSym G r (f x)).val∈K.edgeSet
      exact K.mem_edgeSet.mpr (Finset.mem_filter.mp hfx).2
    apply hfree (e x) hxK
    simpa [f'] using hfxK


def CopyEdges (φ : X→V) (e : G.edgeSet) : Prop :=
  ∃ x y : X, F.Adj x y ∧ e.val=s(φ x,φ y)

def RamseyThree : Prop :=
  ∀ c : G.edgeSet→Fin 3, ∃ φ : X→V, Function.Injective φ ∧
    (∀ x y,F.Adj x y→G.Adj (φ x) (φ y)) ∧
      ∃ i : Fin 3, ∀ e : G.edgeSet, CopyEdges G F φ e → c e=i

omit [DecidableEq V] [DecidableRel G.Adj] [DecidableEq X] [DecidableRel F.Adj] in
theorem ramsey_unavoidable_literal [Fintype G.edgeSet] [DecidableEq G.edgeSet]
    (hR : RamseyThree G F) (f : G.edgeSet→G.edgeSet) (hf : ∀ e,f e≠e) :
    ∃ φ:X→V, Function.Injective φ ∧
      (∀ x y,F.Adj x y→G.Adj (φ x) (φ y)) ∧
      ∀ e:G.edgeSet, CopyEdges G F φ e → ¬CopyEdges G F φ (f e) := by
  obtain ⟨c,hc⟩ := conflict_coloring f hf
  obtain ⟨φ,hφ,hAdj,i,hi⟩ := hR c
  exact ⟨φ,hφ,hAdj,fun e he hfe=>hc e ((hi e he).trans (hi (f e) hfe).symm)⟩

end FinalBridge


end CaroDegeneracy







#print axioms CaroDegeneracy.degIn_mono
#print axioms CaroDegeneracy.degIn_insert
#print axioms CaroDegeneracy.sum_indicators
#print axioms CaroDegeneracy.degreeSum_insert
#print axioms CaroDegeneracy.degreeSum_pair
#print axioms CaroDegeneracy.degreeSum_two_degenerate
#print axioms CaroDegeneracy.relative_low_degree
#print axioms CaroDegeneracy.degIn_sdiff_le
#print axioms CaroDegeneracy.relative_from_small_root
#print axioms CaroDegeneracy.degOn_inherit
#print axioms CaroDegeneracy.relative_two_root_on
#print axioms CaroDegeneracy.bag_relative
#print axioms CaroDegeneracy.glue_relative
#print axioms CaroDegeneracy.order_exists
#print axioms CaroDegeneracy.bound_third
#print axioms CaroDegeneracy.stepNat_lt
#print axioms CaroDegeneracy.step_conflict
#print axioms CaroDegeneracy.step_block
#print axioms CaroDegeneracy.localMap_owner
#print axioms CaroDegeneracy.index_at
#print axioms CaroDegeneracy.localMap_at
#print axioms CaroDegeneracy.localMap_conflict
#print axioms CaroDegeneracy.other_ne
#print axioms CaroDegeneracy.tripleMap_ne
#print axioms CaroDegeneracy.tripleMap_conflict
#print axioms CaroDegeneracy.free_fiber_bound
#print axioms CaroDegeneracy.oriented_edge_unique
#print axioms CaroDegeneracy.fiberEarlier_card
#print axioms CaroDegeneracy.free_graph_degenerate
#print axioms CaroDegeneracy.degree_reduction_map
#print axioms CaroDegeneracy.twoEdges_card
#print axioms CaroDegeneracy.nonforest_avoidance_map
#print axioms CaroDegeneracy.edgeToSym_injective
#print axioms CaroDegeneracy.edgeToSym_surjective
#print axioms CaroDegeneracy.conflict_degree_le
#print axioms CaroDegeneracy.conflict_sum_indeg
#print axioms CaroDegeneracy.conflict_degenerate
#print axioms CaroDegeneracy.degenerate_coloring
#print axioms CaroDegeneracy.conflict_coloring
#print axioms CaroDegeneracy.ramsey_unavoidable
#print axioms CaroDegeneracy.degenerate_of_embedding
#print axioms CaroDegeneracy.degenerate_mono_bound
#print axioms CaroDegeneracy.bagChain_deg
#print axioms CaroDegeneracy.bagChain_global
#print axioms CaroDegeneracy.bagChain_no_free_target
#print axioms CaroDegeneracy.bagChain_no_free_target_literal
#print axioms CaroDegeneracy.ramsey_unavoidable_literal
