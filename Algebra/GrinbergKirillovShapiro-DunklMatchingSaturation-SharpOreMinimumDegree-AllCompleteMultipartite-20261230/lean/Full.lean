import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Tactic

namespace DunklMatching
open Finset MvPolynomial
variable {V : Type*} [DecidableEq V]
variable {F : Type*} [Field F]

def ends (e : V × V) : Finset V := {e.1,e.2}

def valid (E : V → V → Prop) (M : Finset (V × V)) : Prop :=
  (∀ e ∈ M, e.1 ≠ e.2 ∧ E e.1 e.2) ∧
  (∀ e ∈ M, ∀ f ∈ M, e ≠ f → Disjoint (ends e) (ends f))

noncomputable def p (e : V × V) : MvPolynomial V F := X e.1 - X e.2

noncomputable def poly (M : Finset (V × V)) : MvPolynomial V F := ∏ e ∈ M, p e

noncomputable def span (E : V → V → Prop) (k : ℕ) : Submodule F (MvPolynomial V F) :=
  Submodule.span F {x | ∃ M : Finset (V × V), valid E M ∧ M.card=k ∧ x=poly M}

def addEdge (E : V → V → Prop) (a b : V) (x y : V) :=
  E x y ∨ (x=a ∧ y=b) ∨ (x=b ∧ y=a)

omit [DecidableEq V] in
theorem p_reverse (a b : V) : (p (b,a) : MvPolynomial V F) = -p (a,b) := by
  simp [p]

omit [DecidableEq V] in
theorem p_triangle (a b c : V) : (p (a,b) : MvPolynomial V F)=p (a,c)+p (c,b) := by
  simp [p]

omit [DecidableEq V] in
theorem p_four (a b c d : V) : (p (a,b) : MvPolynomial V F)*p (c,d)=
    p (a,c)*p (b,d)-p (a,d)*p (b,c) := by
  simp [p]; ring

theorem valid_mono {E H : V → V → Prop} (h : ∀ a b, E a b → H a b)
    {M : Finset (V×V)} (hm : valid E M) : valid H M := by
  exact ⟨fun e he => ⟨(hm.1 e he).1,h _ _ (hm.1 e he).2⟩,hm.2⟩

theorem valid_subset {E : V → V → Prop} {M N : Finset (V×V)}
    (hm : valid E M) (hn : N ⊆ M) : valid E N :=
  ⟨fun e he => hm.1 e (hn he),fun e he f hf h => hm.2 e (hn he) f (hn hf) h⟩

theorem span_mono {E H : V → V → Prop} (h : ∀ a b, E a b → H a b) (k : ℕ) :
    (span E k : Submodule F (MvPolynomial V F)) ≤ span H k := by
  apply Submodule.span_mono
  rintro x ⟨M,hm,hk,rfl⟩
  exact ⟨M,valid_mono h hm,hk,rfl⟩

theorem poly_mem {E : V → V → Prop} {M : Finset (V×V)} (hm : valid E M) :
    (poly M : MvPolynomial V F) ∈ span E M.card := by
  apply Submodule.subset_span
  exact ⟨M,hm,rfl,rfl⟩

theorem insert_valid {E : V → V → Prop} {M : Finset (V×V)}
    (hm : valid E M) (e : V×V) (hne : e.1 ≠ e.2) (he : E e.1 e.2)
    (hd : ∀ f ∈ M, Disjoint (ends e) (ends f)) : valid E (insert e M) := by
  constructor
  · intro f hf
    rcases mem_insert.mp hf with rfl|hf
    · exact ⟨hne,he⟩
    · exact hm.1 f hf
  · intro f hf g hg hfg
    rcases mem_insert.mp hf with hf'|hf'
    · subst f
      rcases mem_insert.mp hg with hg'|hg'
      · exact (hfg hg'.symm).elim
      · exact hd _ hg'
    · rcases mem_insert.mp hg with hg'|hg'
      · subst g
        exact (hd _ hf').symm
      · exact hm.2 _ hf' _ hg' hfg

theorem not_mem_of_disjoint {M : Finset (V×V)} (e : V×V)
    (hd : ∀ f ∈ M, Disjoint (ends e) (ends f)) : e ∉ M := by
  intro he
  have h1 : e.1∈ends e := by simp [ends]
  exact Finset.disjoint_left.mp (hd e he) h1 h1

theorem poly_insert {M : Finset (V×V)} {e : V×V} (he : e∉M) :
    (poly (insert e M) : MvPolynomial V F)=p e*poly M :=
  Finset.prod_insert he

theorem poly_erase {M : Finset (V×V)} {e : V×V} (he : e∈M) :
    (poly M : MvPolynomial V F)=p e*poly (M.erase e) :=
  (Finset.mul_prod_erase M p he).symm

theorem pigeonhole_matched (S : Finset V) (N : Finset (V×V)) (h : N.card<S.card) :
    (∃ c ∈ S, ∀ e ∈ N, c ∉ ends e) ∨
    (∃ e ∈ N, e.1 ∈ S ∧ e.2 ∈ S ∧ e.1 ≠ e.2) ∨
    (∃ e ∈ N, e.1=e.2) := by
  classical
  by_contra! hn
  rcases hn with ⟨hcover,hpair,hloop⟩
  have hSub : S ⊆ N.biUnion (fun e => S ∩ ends e) := by
    intro c hc
    obtain ⟨e,he,hce⟩ := hcover c hc
    exact mem_biUnion.mpr ⟨e,he,mem_inter.mpr ⟨hc,hce⟩⟩
  have hcard (e : V×V) (he : e∈N) : (S ∩ ends e).card≤1 := by
    apply card_le_one.mpr
    intro u hu v hv
    rcases mem_inter.mp hu with ⟨hu,hu'⟩
    rcases mem_inter.mp hv with ⟨hv,hv'⟩
    simp only [ends,mem_insert,mem_singleton] at hu' hv'
    rcases hu' with rfl|rfl <;> rcases hv' with rfl|rfl
    · rfl
    · exact hpair e he hu hv
    · exact (hpair e he hv hu).symm
    · rfl
  have hh : S.card≤N.card := calc
    S.card ≤ (N.biUnion fun e => S ∩ ends e).card := card_le_card hSub
    _ ≤ ∑ e ∈ N, (S ∩ ends e).card := card_biUnion_le
    _ ≤ ∑ _e ∈ N, 1 := sum_le_sum hcard
    _ = N.card := by simp
  exact (not_le_of_gt h hh).elim

theorem disjoint_pair {N : Finset (V×V)} (a b : V)
    (ha : ∀ e ∈ N, a∉ends e) (hb : ∀ e ∈ N, b∉ends e) :
    ∀ e ∈ N, Disjoint (ends (a,b)) (ends e) := by
  intro e he
  rw [Finset.disjoint_left]
  intro x hx hy
  simp only [ends,mem_insert,mem_singleton] at hx
  rcases hx with rfl|rfl
  · exact ha _ he hy
  · exact hb _ he hy

theorem poly_pair_mem {E : V → V → Prop} {N : Finset (V×V)}
    (hN : valid E N) (a b : V) (hab : a≠b) (he : E a b)
    (ha : ∀ e ∈ N, a∉ends e) (hb : ∀ e ∈ N, b∉ends e) :
    (p (a,b)*poly N : MvPolynomial V F) ∈ span E (N.card+1) := by
  have hd := disjoint_pair a b ha hb
  have hnot := not_mem_of_disjoint (a,b) hd
  have hmem := poly_mem (F:=F) (insert_valid hN (a,b) hab he hd)
  rw [card_insert_of_notMem hnot,poly_insert hnot] at hmem
  exact hmem

theorem poly_two_pair_mem {E : V → V → Prop} {N : Finset (V×V)}
    (hN : valid E N) (a b c d : V) (hab : a≠b) (hcd : c≠d)
    (hac : a≠c) (had : a≠d) (hbc : b≠c) (hbd : b≠d)
    (he : E a b) (hf : E c d)
    (ha : ∀ e ∈ N, a∉ends e) (hb : ∀ e ∈ N, b∉ends e)
    (hc : ∀ e ∈ N, c∉ends e) (hd : ∀ e ∈ N, d∉ends e) :
    (p (a,b)*p (c,d)*poly N : MvPolynomial V F) ∈ span E (N.card+2) := by
  have hDis := disjoint_pair c d hc hd
  have hnot := not_mem_of_disjoint (c,d) hDis
  have hN' := insert_valid hN (c,d) hcd hf hDis
  have ha' : ∀ e ∈ insert (c,d) N, a∉ends e := by
    intro e he'
    rcases mem_insert.mp he' with rfl|he'
    · simp [ends,hac,had]
    · exact ha _ he'
  have hb' : ∀ e ∈ insert (c,d) N, b∉ends e := by
    intro e he'
    rcases mem_insert.mp he' with rfl|he'
    · simp [ends,hbc,hbd]
    · exact hb _ he'
  have hmem := poly_pair_mem (F:=F) hN' a b hab he ha' hb'
  rw [card_insert_of_notMem hnot,poly_insert hnot,← mul_assoc] at hmem
  exact hmem

theorem add_edge_local {E : V → V → Prop} {N : Finset (V×V)}
    (hN : valid E N) (a b : V) (hab : a≠b)
    (ha : ∀ e ∈ N, a∉ends e) (hb : ∀ e ∈ N, b∉ends e)
    (S : Finset V) (hS : N.card<S.card)
    (hs : ∀ s∈S, s≠a ∧ s≠b ∧ E a s ∧ E s b ∧ E b s ∧ E s a) :
    (p (a,b)*poly N : MvPolynomial V F) ∈ span E (N.card+1) := by
  rcases pigeonhole_matched S N hS with ⟨c,hc,hc'⟩|⟨e,he,hc,hd,hcd⟩|⟨e,he,hloop⟩
  · have hsc := hs c hc
    have h1 := poly_pair_mem (F:=F) hN a c hsc.1.symm hsc.2.2.1 ha hc'
    have h2 := poly_pair_mem (F:=F) hN c b hsc.2.1 hsc.2.2.2.1 hc' hb
    rw [p_triangle a b c,add_mul]
    exact (span E (N.card+1)).add_mem h1 h2
  · let N' := N.erase e
    have hN' : valid E N' := valid_subset hN (erase_subset _ _)
    have hcard : N'.card+2=N.card+1 := by
      dsimp [N']; have h := card_erase_add_one he; omega
    have hce : ∀ f∈N', e.1∉ends f := by
      intro f hf
      have hh := mem_erase.mp hf
      exact fun hc => Finset.disjoint_left.mp (hN.2 e he f hh.2 hh.1.symm)
        (by simp [ends]) hc
    have hde : ∀ f∈N', e.2∉ends f := by
      intro f hf
      have hh := mem_erase.mp hf
      exact fun hc => Finset.disjoint_left.mp (hN.2 e he f hh.2 hh.1.symm)
        (by simp [ends]) hc
    have ha' : ∀ f∈N', a∉ends f := fun f hf => ha f (mem_erase.mp hf).2
    have hb' : ∀ f∈N', b∉ends f := fun f hf => hb f (mem_erase.mp hf).2
    have hc' := hs e.1 hc
    have hd' := hs e.2 hd
    have h1 := poly_two_pair_mem (F:=F) hN' a e.1 b e.2 hc'.1.symm hd'.2.1.symm
      hab hd'.1.symm hc'.2.1 hcd hc'.2.2.1 hd'.2.2.2.2.1 ha' hce hb' hde
    have h2 := poly_two_pair_mem (F:=F) hN' a e.2 b e.1 hd'.1.symm hc'.2.1.symm
      hab hc'.1.symm hd'.2.1 hcd.symm hd'.2.2.1 hc'.2.2.2.2.1 ha' hde hb' hce
    rw [hcard] at h1 h2
    have hmem := (span E (N.card+1)).sub_mem h1 h2
    rw [poly_erase he,← mul_assoc]
    change (p (a,b) * p (e.1,e.2) * poly N' : MvPolynomial V F) ∈ _
    rw [p_four a b e.1 e.2,sub_mul]
    exact hmem
  · exact ((hN.1 e he).1 hloop).elim

theorem addEdge_preserves_span (E : V → V → Prop) (a b : V) (_hab : a≠b)
    (k : ℕ) (S : Finset V) (hS : k≤S.card)
    (hs : ∀ s∈S, s≠a ∧ s≠b ∧ E a s ∧ E s b ∧ E b s ∧ E s a) :
    (span (addEdge E a b) k : Submodule F (MvPolynomial V F))=span E k := by
  classical
  apply le_antisymm _ (span_mono (fun x y h => Or.inl h) k)
  apply Submodule.span_le.mpr
  rintro x ⟨M,hm,hk,rfl⟩
  by_cases hall : ∀ e∈M, E e.1 e.2
  · have hvalid : valid E M := ⟨fun e he => ⟨(hm.1 e he).1,hall e he⟩,hm.2⟩
    simpa [hk] using poly_mem (F:=F) hvalid
  · push Not at hall
    obtain ⟨e,he,hebad⟩ := hall
    let N := M.erase e
    have hNcard : N.card+1=M.card := card_erase_add_one he
    have hS' : N.card<S.card := by omega
    have hN : valid E N := by
      constructor
      · intro f hf
        have hh := mem_erase.mp hf
        have hff := hm.1 f hh.2
        refine ⟨hff.1,?_⟩
        rcases hff.2 with hgood|⟨hfa,hfb⟩|⟨hfb,hfa⟩
        · exact hgood
        · exfalso
          have hD := hm.2 e he f hh.2 hh.1.symm
          have hde := (hm.1 e he).2
          rcases hde with heold|⟨hea,heb⟩|⟨heb,hea⟩
          · exact hebad heold
          · have h1 : a∈ends e := by simp [ends,hea]
            have h2 : a∈ends f := by simp [ends,hfa]
            exact Finset.disjoint_left.mp hD h1 h2
          · have h1 : a∈ends e := by simp [ends,hea]
            have h2 : a∈ends f := by simp [ends,hfa]
            exact Finset.disjoint_left.mp hD h1 h2
        · exfalso
          have hD := hm.2 e he f hh.2 hh.1.symm
          have hde := (hm.1 e he).2
          rcases hde with heold|⟨hea,heb⟩|⟨heb,hea⟩
          · exact hebad heold
          · have h1 : a∈ends e := by simp [ends,hea]
            have h2 : a∈ends f := by simp [ends,hfa]
            exact Finset.disjoint_left.mp hD h1 h2
          · have h1 : a∈ends e := by simp [ends,hea]
            have h2 : a∈ends f := by simp [ends,hfa]
            exact Finset.disjoint_left.mp hD h1 h2
      · exact (valid_subset hm (erase_subset _ _)).2
    have ha : ∀ f∈N, e.1∉ends f := by
      intro f hf
      have hh := mem_erase.mp hf
      apply Finset.disjoint_left.mp (hm.2 e he f hh.2 hh.1.symm)
      simp [ends]
    have hb : ∀ f∈N, e.2∉ends f := by
      intro f hf
      have hh := mem_erase.mp hf
      apply Finset.disjoint_left.mp (hm.2 e he f hh.2 hh.1.symm)
      simp [ends]
    have hs' : ∀ s∈S, s≠e.1 ∧ s≠e.2 ∧ E e.1 s ∧ E s e.2 ∧ E e.2 s ∧ E s e.1 := by
      intro s hsm
      have hsc := hs s hsm
      rcases (hm.1 e he).2 with hgood|⟨hea,heb⟩|⟨heb,hea⟩
      · exact (hebad hgood).elim
      · simpa [hea,heb] using hsc
      · rw [hea,heb]
        exact ⟨hsc.2.1,hsc.1,hsc.2.2.2.2.1,hsc.2.2.2.2.2,hsc.2.2.1,hsc.2.2.2.1⟩
    have hlocal := add_edge_local (F:=F) hN e.1 e.2 (hm.1 e he).1 ha hb S hS' hs'
    rw [hNcard,hk] at hlocal
    rw [poly_erase he]
    exact hlocal

section Finite
variable [Fintype V]

noncomputable def common (E : V → V → Prop) (a b : V) : Finset V := by
  classical
  exact univ.filter fun s => s≠a ∧ s≠b ∧ E a s ∧ E s b ∧ E b s ∧ E s a

noncomputable def missing (E : V → V → Prop) : Finset (V×V) := by
  classical
  exact univ.filter fun e => e.1≠e.2 ∧ ¬ E e.1 e.2

theorem mem_common {E : V → V → Prop} {a b s : V} :
    s∈common E a b ↔ s≠a ∧ s≠b ∧ E a s ∧ E s b ∧ E b s ∧ E s a := by
  classical
  simp [common]

theorem mem_missing {E : V → V → Prop} {e : V×V} :
    e∈missing E ↔ e.1≠e.2 ∧ ¬ E e.1 e.2 := by
  classical
  simp [missing]

theorem common_mono {E H : V → V → Prop} (h : ∀ a b, E a b → H a b) (a b : V) :
    common E a b ⊆ common H a b := by
  intro s hs
  rcases mem_common.mp hs with ⟨ha,hb,h1,h2,h3,h4⟩
  exact mem_common.mpr ⟨ha,hb,h _ _ h1,h _ _ h2,h _ _ h3,h _ _ h4⟩

theorem missing_addEdge_lt {E : V → V → Prop} {a b : V} (hab : a≠b) (he : ¬E a b) :
    (missing (addEdge E a b)).card < (missing E).card := by
  apply card_lt_card
  refine Finset.ssubset_iff_subset_ne.mpr ⟨?_,?_⟩
  · intro e he'
    rcases mem_missing.mp he' with ⟨hn,hm⟩
    exact mem_missing.mpr ⟨hn,fun h => hm (Or.inl h)⟩
  · intro h
    have hh : (a,b)∈missing E := mem_missing.mpr ⟨hab,he⟩
    rw [← h] at hh
    exact (mem_missing.mp hh).2 (Or.inr (Or.inl ⟨rfl,rfl⟩))

theorem saturation_common (E : V → V → Prop) (k : ℕ)
    (h : ∀ a b, a≠b → ¬E a b → k≤(common E a b).card) :
    (span E k : Submodule F (MvPolynomial V F))=span (fun a b => a≠b) k := by
  classical
  generalize hm : (missing E).card=m
  induction m using Nat.strong_induction_on generalizing E with
  | h m ih =>
    by_cases hall : ∀ a b, a≠b → E a b
    · apply le_antisymm _ (span_mono hall k)
      apply Submodule.span_le.mpr
      rintro x ⟨M,hM,hk,rfl⟩
      have hv : valid (fun a b => a≠b) M :=
        ⟨fun e he => ⟨(hM.1 e he).1,(hM.1 e he).1⟩,hM.2⟩
      simpa [hk] using poly_mem (F:=F) hv
    · push Not at hall
      obtain ⟨a,b,hab,he⟩ := hall
      let H := addEdge E a b
      have hH : ∀ x y, x≠y → ¬H x y → k≤(common H x y).card := by
        intro x y hxy hne
        have hne' : ¬E x y := fun ht => hne (Or.inl ht)
        exact (h x y hxy hne').trans (card_le_card (common_mono (fun _ _ ht => Or.inl ht) x y))
      have hlt : (missing H).card<m := by rw [← hm]; exact missing_addEdge_lt hab he
      have heq := addEdge_preserves_span (F:=F) E a b hab k (common E a b) (h a b hab he)
        (fun s hs => mem_common.mp hs)
      exact heq.symm.trans (ih _ hlt H hH rfl)

noncomputable def neighbors (E : V → V → Prop) (a : V) : Finset V := by
  classical
  exact univ.filter (E a)

omit [DecidableEq V] in
theorem mem_neighbors {E : V → V → Prop} {a s : V} :
    s∈neighbors E a ↔ E a s := by classical simp [neighbors]

theorem common_eq_inter {E : V → V → Prop} (hsym : ∀ a b, E a b → E b a)
    (hloop : ∀ a, ¬E a a) (a b : V) :
    common E a b = neighbors E a ∩ neighbors E b := by
  ext s
  rw [mem_common,mem_inter,mem_neighbors,mem_neighbors]
  constructor
  · rintro ⟨_,_,h1,_,h3,_⟩
    exact ⟨h1,h3⟩
  · rintro ⟨h1,h2⟩
    refine ⟨?_,?_,h1,hsym _ _ h2,h2,hsym _ _ h1⟩
    · rintro rfl; exact hloop _ h1
    · rintro rfl; exact hloop _ h2

theorem neighbor_union_bound {E : V → V → Prop} (hsym : ∀ a b, E a b → E b a)
    (hloop : ∀ a, ¬E a a) {a b : V} (hab : a≠b) (he : ¬E a b) :
    (neighbors E a ∪ neighbors E b).card+2≤Fintype.card V := by
  classical
  let N := neighbors E a ∪ neighbors E b
  have ha : a∉N := by
    simp only [N,mem_union,mem_neighbors,not_or]
    exact ⟨hloop a,fun h => he (hsym _ _ h)⟩
  have hb : b∉N := by
    simp only [N,mem_union,mem_neighbors,not_or]
    exact ⟨he,hloop b⟩
  have hba : b∉insert a N := by simp [hb,hab.symm]
  have hbound := card_le_univ (insert b (insert a N))
  rw [card_insert_of_notMem hba,card_insert_of_notMem ha] at hbound
  omega

theorem saturation_ore (E : V → V → Prop) (hsym : ∀ a b, E a b → E b a)
    (hloop : ∀ a, ¬E a a) (k : ℕ)
    (h : ∀ a b, a≠b → ¬E a b →
      Fintype.card V+k ≤ (neighbors E a).card+(neighbors E b).card+2) :
    (span E k : Submodule F (MvPolynomial V F))=span (fun a b => a≠b) k := by
  apply saturation_common
  intro a b hab he
  have hu := neighbor_union_bound hsym hloop hab he
  have hh := card_union_add_card_inter (neighbors E a) (neighbors E b)
  rw [common_eq_inter hsym hloop]
  have hc := h a b hab he
  omega

theorem saturation_minDegree (E : V → V → Prop) (hsym : ∀ a b, E a b → E b a)
    (hloop : ∀ a, ¬E a a) (k d : ℕ) (hd : ∀ a, d≤(neighbors E a).card)
    (h : Fintype.card V+k≤2*d+2) :
    (span E k : Submodule F (MvPolynomial V F))=span (fun a b => a≠b) k := by
  apply saturation_ore E hsym hloop k
  intro a b _ _
  have ha := hd a
  have hb := hd b
  omega

theorem saturation_multipartite_suff {C : Type*} [DecidableEq C] (part : V → C)
    (k : ℕ) (h : ∀ a, k+(univ.filter fun v : V => part v=part a).card≤Fintype.card V) :
    (span (fun a b => part a≠part b) k : Submodule F (MvPolynomial V F))=
      span (fun a b => a≠b) k := by
  classical
  apply saturation_common
  intro a b _ he
  have heq : part a=part b := not_ne_iff.mp he
  let S := univ.filter fun v : V => part v=part a
  have hS : (common (fun a b => part a≠part b) a b)= univ \ S := by
    ext s
    simp only [mem_common,mem_sdiff,mem_univ,true_and,S,mem_filter]
    constructor
    · rintro ⟨_,_,_,_,_,hs⟩
      exact fun h => hs h
    · intro hs
      have ht : part s≠part a := fun h => hs h
      have htb : part s≠part b := by rwa [← heq]
      exact ⟨fun h => ht (congrArg part h),fun h => htb (congrArg part h),
        ht.symm,htb,htb.symm,ht⟩
  rw [hS]
  rw [card_sdiff_of_subset (subset_univ S),card_univ]
  have hh : k+S.card≤Fintype.card V := h a
  omega

theorem matching_card_outside_part {C : Type*} [DecidableEq C] (part : V → C)
    (c : C) {M : Finset (V×V)} (hm : valid (fun a b => part a≠part b) M) :
    M.card≤(univ.filter fun v : V => part v≠c).card := by
  classical
  let f : V×V → V := fun e => if part e.1≠c then e.1 else e.2
  have hf : ∀ e, f e∈ends e := by intro e; by_cases h : part e.1≠c <;> simp [f,h,ends]
  apply card_le_card_of_injOn f
  · intro e he
    change e∈M at he
    simp only [coe_filter,Set.mem_setOf_eq]
    simp only [f]
    split
    · exact ⟨mem_univ _,by assumption⟩
    · rename_i h
      exact ⟨mem_univ _,fun h' => (hm.1 e he).2 ((not_ne_iff.mp h).trans h'.symm)⟩
  · intro e he e' he' h
    by_contra hn
    exact Finset.disjoint_left.mp (hm.2 e he e' he' hn) (hf e) (h ▸ hf e')

theorem complete_matching_exists (k : ℕ) (h : 2*k≤Fintype.card V) :
    ∃ M : Finset (V×V), valid (fun a b => a≠b) M ∧ M.card=k := by
  classical
  obtain ⟨g⟩ := Function.Embedding.nonempty_of_card_le (α:=Fin (2*k)) (β:=V) (by simpa using h)
  let l : Fin k → Fin (2*k) := fun i => ⟨i.val,by omega⟩
  let r : Fin k → Fin (2*k) := fun i => ⟨k+i.val,by omega⟩
  let f : Fin k → V×V := fun i => (g (l i),g (r i))
  have hf : Function.Injective f := by
    intro i j hh
    have h' := g.injective (congrArg Prod.fst hh)
    apply Fin.ext
    exact congrArg (fun x : Fin (2*k) => x.val) h'
  let M := univ.image f
  have hcard : M.card=k := by simp [M,card_image_of_injective _ hf]
  have hne (i : Fin k) : (f i).1≠(f i).2 := by
    intro he
    have hh := congrArg Fin.val (g.injective he)
    dsimp [l,r] at hh
    omega
  have hd (i j : Fin k) (hn : i≠j) : Disjoint (ends (f i)) (ends (f j)) := by
    rw [Finset.disjoint_left]
    intro x hx hy
    simp only [ends,mem_insert,mem_singleton] at hx hy
    rcases hx with hx|hx <;> rcases hy with hy|hy
    · exact hn (Fin.ext (congrArg (fun x : Fin (2*k) => x.val) (g.injective (hx.symm.trans hy))))
    · have hh := congrArg Fin.val (g.injective (hx.symm.trans hy))
      dsimp [l,r] at hh
      omega
    · have hh := congrArg Fin.val (g.injective (hx.symm.trans hy))
      dsimp [l,r] at hh
      omega
    · have hh := congrArg Fin.val (g.injective (hx.symm.trans hy))
      dsimp [r] at hh
      exact hn (Fin.ext (by omega))
  refine ⟨M,⟨?_,?_⟩,hcard⟩
  · intro e he
    obtain ⟨i,_,rfl⟩ := mem_image.mp he
    exact ⟨hne i,hne i⟩
  · intro e he e' he' hn
    obtain ⟨i,_,rfl⟩ := mem_image.mp he
    obtain ⟨j,_,rfl⟩ := mem_image.mp he'
    exact hd i j (fun h => hn (congrArg f h))

omit [Fintype V] in
theorem matching_poly_ne_zero {E : V → V → Prop} {M : Finset (V×V)} (h : valid E M) :
    (poly M : MvPolynomial V F)≠0 := by
  unfold poly
  apply Finset.prod_ne_zero_iff.mpr
  intro e he
  exact sub_ne_zero.mpr (fun h' => (h.1 e he).1 (MvPolynomial.X_injective h'))

theorem saturation_multipartite_iff {C : Type*} [DecidableEq C] (part : V → C)
    (k : ℕ) (hk : 2*k≤Fintype.card V) :
    (span (fun a b => part a≠part b) k : Submodule F (MvPolynomial V F))=
      span (fun a b => a≠b) k ↔
    ∀ a, k+(univ.filter fun v : V => part v=part a).card≤Fintype.card V := by
  constructor
  · intro heq a
    by_contra! h
    have hzero : (span (fun a b => part a≠part b) k : Submodule F (MvPolynomial V F))=⊥ := by
      apply Submodule.span_eq_bot.mpr
      rintro x ⟨M,hM,hcard,rfl⟩
      have hb := matching_card_outside_part part (part a) hM
      have hs := card_filter_add_card_filter_not (s:=(univ : Finset V)) (fun v => part v=part a)
      rw [card_univ] at hs
      have hs' : (univ.filter fun v : V => part v=part a).card +
          (univ.filter fun v : V => part v≠part a).card=Fintype.card V := by simpa only [ne_eq] using hs
      omega
    obtain ⟨M,hM,hcard⟩ := complete_matching_exists k hk
    have hm := poly_mem (F:=F) hM
    rw [hcard,← heq,hzero] at hm
    exact matching_poly_ne_zero (F:=F) hM (by simpa using hm)
  · exact saturation_multipartite_suff part k

def cutGraph (S : Finset V) (side : V → Bool) (a b : V) : Prop :=
  a≠b ∧ (a∈S ∨ b∈S ∨ side a=side b)

noncomputable def cutValue (S : Finset V) (side : V→Bool) (v : V) : Polynomial F :=
  if v∈S then Polynomial.X else Polynomial.C (if side v then 1 else 0)

omit [Fintype V] in
theorem cut_internal_edge_zero (S : Finset V) (side : V→Bool) (a b : V)
    (ha : a∉S) (hb : b∉S) (hs : side a=side b) :
    (MvPolynomial.aeval (R:=F) (cutValue (F:=F) S side)) (p (a,b))=0 := by
  simp [p,cutValue,ha,hb,hs]

omit [Fintype V] in
theorem cut_cross_edge_nonzero (S : Finset V) (side : V→Bool) (a b : V)
    (ha : a∉S) (hb : b∉S) (hs : side a≠side b) :
    (MvPolynomial.aeval (R:=F) (cutValue (F:=F) S side)) (p (a,b))≠0 := by
  cases h1 : side a <;> cases h2 : side b <;> simp_all [p,cutValue]

omit [Fintype V] in
theorem cut_separator_edge_nonzero (S : Finset V) (side : V→Bool) (a b : V)
    (ha : a∈S) (hb : b∉S) :
    (MvPolynomial.aeval (R:=F) (cutValue (F:=F) S side)) (p (a,b))≠0 := by
  simp only [p,map_sub,aeval_X,cutValue,if_pos ha,if_neg hb]
  exact Polynomial.X_sub_C_ne_zero _

omit [Fintype V] in
theorem cut_edge_exists_internal (S : Finset V) (side : V→Bool)
    {M : Finset (V×V)} (hM : valid (cutGraph S side) M) (hcard : S.card<M.card) :
    ∃ e∈M, e.1∉S ∧ e.2∉S ∧ side e.1=side e.2 := by
  classical
  by_contra! hn
  have hmeet (e : V×V) (he : e∈M) : e.1∈S ∨ e.2∈S := by
    by_contra! h
    rcases (hM.1 e he).2.2 with hh|hh|hh
    · exact h.1 hh
    · exact h.2 hh
    · exact hn e he h.1 h.2 hh
  let f (e : V×V) := if e.1∈S then e.1 else e.2
  have hf (e : V×V) : f e∈ends e := by by_cases he : e.1∈S <;> simp [f,he,ends]
  have hc : M.card≤S.card := by
    apply card_le_card_of_injOn f
    · intro e he
      change e∈M at he
      rcases hmeet e he with h|h
      · simp [f,h]
      · by_cases hh : e.1∈S <;> simp [f,hh,h]
    · intro e he e' he' h
      by_contra hn'
      exact Finset.disjoint_left.mp (hM.2 e he e' he' hn') (hf e) (h ▸ hf e')
  omega

omit [Fintype V] in
theorem cut_span_in_kernel (S : Finset V) (side : V→Bool) (k : ℕ) (hk : S.card<k) :
    (span (cutGraph S side) k : Submodule F (MvPolynomial V F)) ≤
      (MvPolynomial.aeval (R:=F) (cutValue (F:=F) S side)).toLinearMap.ker := by
  apply Submodule.span_le.mpr
  rintro x ⟨M,hM,hcard,rfl⟩
  obtain ⟨e,he,ha,hb,hs⟩ := cut_edge_exists_internal S side hM (by omega)
  apply LinearMap.mem_ker.mpr
  change (MvPolynomial.aeval (R:=F) (cutValue (F:=F) S side)) (poly M)=0
  rw [poly_erase he,map_mul,cut_internal_edge_zero S side e.1 e.2 ha hb hs,zero_mul]

theorem cut_not_saturated (S : Finset V) (side : V→Bool) (a b : V)
    (ha : a∉S) (hb : b∉S) (hs : side a≠side b)
    (hsize : 2*(S.card+1)≤Fintype.card V) :
    (span (cutGraph S side) (S.card+1) : Submodule F (MvPolynomial V F)) ≠
      span (fun a b => a≠b) (S.card+1) := by
  classical
  have hab : a≠b := fun h => hs (congrArg side h)
  let T := univ \ insert a (insert b S)
  have hT : S.card≤T.card := by
    dsimp [T]
    rw [card_sdiff_of_subset (subset_univ _),card_univ,card_insert_of_notMem (by simp [hab,ha]),
      card_insert_of_notMem hb]
    omega
  obtain ⟨g⟩ := Function.Embedding.nonempty_of_card_le (α:=↥S) (β:=↥T) (by simpa [Fintype.card_coe] using hT)
  let f (s : ↥S) : V×V := (s.val,(g s).val)
  have hf : Function.Injective f := by intro s t h; exact Subtype.ext (congrArg Prod.fst h)
  let N := S.attach.image f
  have hNcard : N.card=S.card := by simp [N,card_image_of_injective _ hf]
  have houtside (s : ↥S) : (g s).val∉S ∧ (g s).val≠a ∧ (g s).val≠b := by
    have hh := (g s).property
    simp only [T,mem_sdiff,mem_univ,true_and,mem_insert,not_or] at hh
    exact ⟨hh.2.2,hh.1,hh.2.1⟩
  have hN : valid (fun a b => a≠b) N := by
    constructor
    · intro e he
      obtain ⟨s,_,rfl⟩ := mem_image.mp he
      have hn : (f s).1≠(f s).2 := fun h => (houtside s).1 (by have he : s.val=(g s).val := h; rw [← he]; exact s.property)
      exact ⟨hn,hn⟩
    · intro e he e' he' hne
      obtain ⟨s,_,rfl⟩ := mem_image.mp he
      obtain ⟨t,_,rfl⟩ := mem_image.mp he'
      rw [Finset.disjoint_left]
      intro x hx hy
      simp only [ends,f,mem_insert,mem_singleton] at hx hy
      rcases hx with hx|hx <;> rcases hy with hy|hy
      · exact hne (congrArg f (Subtype.ext (hx.symm.trans hy)))
      · exact (houtside t).1 (hx.symm.trans hy ▸ s.property)
      · exact (houtside s).1 (hy.symm.trans hx ▸ t.property)
      · exact hne (congrArg f (g.injective (Subtype.ext (hx.symm.trans hy))))
  have hDa : ∀ e∈N, a∉ends e := by
    intro e he
    obtain ⟨s,_,rfl⟩ := mem_image.mp he
    simp only [ends,f,mem_insert,mem_singleton,not_or]
    exact ⟨fun h => ha (h.symm ▸ s.property),(houtside s).2.1.symm⟩
  have hDb : ∀ e∈N, b∉ends e := by
    intro e he
    obtain ⟨s,_,rfl⟩ := mem_image.mp he
    simp only [ends,f,mem_insert,mem_singleton,not_or]
    exact ⟨fun h => hb (h.symm ▸ s.property),(houtside s).2.2.symm⟩
  have hmem := poly_pair_mem (F:=F) hN a b hab hab hDa hDb
  rw [hNcard] at hmem
  intro heq
  rw [← heq] at hmem
  have hzero := (cut_span_in_kernel (F:=F) S side (S.card+1) (by omega)) hmem
  rw [LinearMap.mem_ker] at hzero
  change (MvPolynomial.aeval (R:=F) (cutValue (F:=F) S side)) (p (a,b)*poly N)=0 at hzero
  rw [map_mul] at hzero
  have hp := cut_cross_edge_nonzero (F:=F) S side a b ha hb hs
  have hpoly : (MvPolynomial.aeval (R:=F) (cutValue (F:=F) S side)) (poly N)≠0 := by
    rw [poly,map_prod]
    apply Finset.prod_ne_zero_iff.mpr
    intro e he
    obtain ⟨s,_,rfl⟩ := mem_image.mp he
    exact cut_separator_edge_nonzero (F:=F) S side _ _ s.property (houtside s).1
  exact (mul_ne_zero hp hpoly) hzero

theorem saturation_multipartite_matching_iff {C : Type*} [DecidableEq C] (part : V → C)
    (k : ℕ) (hk : 2*k≤Fintype.card V) :
    (span (fun a b => part a≠part b) k : Submodule F (MvPolynomial V F))=
      span (fun a b => a≠b) k ↔
    ∃ M : Finset (V×V), valid (fun a b => part a≠part b) M ∧ M.card=k := by
  classical
  constructor
  · intro heq
    by_contra! h
    have hzero : (span (fun a b => part a≠part b) k : Submodule F (MvPolynomial V F))=⊥ := by
      apply Submodule.span_eq_bot.mpr
      rintro x ⟨M,hM,hcard,rfl⟩
      exact (h M hM hcard).elim
    obtain ⟨M,hM,hcard⟩ := complete_matching_exists k hk
    have hm := poly_mem (F:=F) hM
    rw [hcard,← heq,hzero] at hm
    exact matching_poly_ne_zero (F:=F) hM (by simpa using hm)
  · rintro ⟨M,hM,hcard⟩
    apply saturation_multipartite_suff part k
    intro a
    have hb := matching_card_outside_part part (part a) hM
    have hs := card_filter_add_card_filter_not (s:=(univ : Finset V)) (fun v => part v=part a)
    rw [card_univ] at hs
    have hs' : (univ.filter fun v : V => part v=part a).card +
        (univ.filter fun v : V => part v≠part a).card=Fintype.card V := by simpa only [ne_eq] using hs
    omega

end Finite

abbrev CutV (t A B : ℕ) := Fin t ⊕ (Fin A ⊕ Fin B)

def sep (t A B : ℕ) : Finset (CutV t A B) :=
  univ.map Function.Embedding.inl

def lobeA (t A B : ℕ) : Finset (CutV t A B) :=
  univ.map (Function.Embedding.inl.trans Function.Embedding.inr)

def lobeB (t A B : ℕ) : Finset (CutV t A B) :=
  univ.map (Function.Embedding.inr.trans Function.Embedding.inr)

def cutSide {t A B : ℕ} : CutV t A B → Bool
  | .inl _ => false
  | .inr (.inl _) => true
  | .inr (.inr _) => false

def splitGraph (t A B : ℕ) := cutGraph (sep t A B) cutSide

theorem sep_card (t A B : ℕ) : (sep t A B).card=t := by simp [sep]
theorem lobeA_card (t A B : ℕ) : (lobeA t A B).card=A := by simp [lobeA]
theorem lobeB_card (t A B : ℕ) : (lobeB t A B).card=B := by simp [lobeB]

theorem split_sym (t A B : ℕ) (u v : CutV t A B) :
    splitGraph t A B u v → splitGraph t A B v u := by
  rintro ⟨hn,h|h|h⟩
  · exact ⟨hn.symm,Or.inr (Or.inl h)⟩
  · exact ⟨hn.symm,Or.inl h⟩
  · exact ⟨hn.symm,Or.inr (Or.inr h.symm)⟩

theorem split_loopless (t A B : ℕ) (u : CutV t A B) : ¬splitGraph t A B u u :=
  fun h => h.1 rfl

theorem split_degree_separator {t A B : ℕ} (u : Fin t) :
    (neighbors (splitGraph t A B) (Sum.inl u)).card=t+A+B-1 := by
  have he : neighbors (splitGraph t A B) (Sum.inl u) = univ.erase (Sum.inl u) := by
    ext v
    rw [mem_neighbors,mem_erase]
    simp [splitGraph,cutGraph,sep,ne_comm]
  rw [he,card_erase_of_mem (mem_univ _),card_univ]
  simp [Nat.add_assoc]

theorem split_degree_A {t A B : ℕ} (u : Fin A) :
    (neighbors (splitGraph t A B) (Sum.inr (Sum.inl u))).card=t+A-1 := by
  let C := sep t A B ∪ lobeA t A B
  have hu : Sum.inr (Sum.inl u)∈C := by simp [C,lobeA]
  have hd : Disjoint (sep t A B) (lobeA t A B) := by
    rw [Finset.disjoint_left]
    intro x hx hy
    obtain ⟨s,_,rfl⟩ := mem_map.mp hx
    simp [lobeA] at hy
  have hc : C.card=t+A := by dsimp [C]; rw [card_union_of_disjoint hd,sep_card,lobeA_card]
  have he : neighbors (splitGraph t A B) (Sum.inr (Sum.inl u)) = C.erase (Sum.inr (Sum.inl u)) := by
    ext v
    rw [mem_neighbors,mem_erase]
    rcases v with v|v
    · simp [splitGraph,cutGraph,sep,C,cutSide]
    · rcases v with v|v
      · simp [splitGraph,cutGraph,sep,C,lobeA,cutSide,ne_comm]
      · simp [splitGraph,cutGraph,sep,C,lobeA,cutSide]
  rw [he,card_erase_of_mem hu,hc]

theorem split_degree_B {t A B : ℕ} (u : Fin B) :
    (neighbors (splitGraph t A B) (Sum.inr (Sum.inr u))).card=t+B-1 := by
  let C := sep t A B ∪ lobeB t A B
  have hu : Sum.inr (Sum.inr u)∈C := by simp [C,lobeB]
  have hd : Disjoint (sep t A B) (lobeB t A B) := by
    rw [Finset.disjoint_left]
    intro x hx hy
    obtain ⟨s,_,rfl⟩ := mem_map.mp hx
    simp [lobeB] at hy
  have hc : C.card=t+B := by dsimp [C]; rw [card_union_of_disjoint hd,sep_card,lobeB_card]
  have he : neighbors (splitGraph t A B) (Sum.inr (Sum.inr u)) = C.erase (Sum.inr (Sum.inr u)) := by
    ext v
    rw [mem_neighbors,mem_erase]
    rcases v with v|v
    · simp [splitGraph,cutGraph,sep,C,cutSide]
    · rcases v with v|v
      · simp [splitGraph,cutGraph,sep,C,lobeB,cutSide]
      · simp [splitGraph,cutGraph,sep,C,lobeB,cutSide,ne_comm]
  rw [he,card_erase_of_mem hu,hc]

theorem split_nonedge_degree_sum {t A B : ℕ} (hA : 0<A) (hB : 0<B)
    (u v : CutV t A B) (hne : u≠v) (h : ¬ splitGraph t A B u v) :
    (neighbors (splitGraph t A B) u).card+(neighbors (splitGraph t A B) v).card =
      2*t+A+B-2 := by
  rcases u with u|u <;> rcases v with v|v
  · exact (h ⟨hne,Or.inl (by simp [sep])⟩).elim
  · exact (h ⟨hne,Or.inl (by simp [sep])⟩).elim
  · exact (h ⟨hne,Or.inr (Or.inl (by simp [sep]))⟩).elim
  · rcases u with u|u <;> rcases v with v|v
    · exact (h ⟨hne,Or.inr (Or.inr rfl)⟩).elim
    · rw [split_degree_A,split_degree_B]; omega
    · rw [split_degree_B,split_degree_A]; omega
    · exact (h ⟨hne,Or.inr (Or.inr rfl)⟩).elim

theorem split_min_degree {t A B : ℕ} (u : CutV t A B) :
    t+min A B-1≤(neighbors (splitGraph t A B) u).card := by
  rcases u with u|u
  · rw [split_degree_separator]; omega
  · rcases u with u|u
    · rw [split_degree_A]; omega
    · rw [split_degree_B]; omega

theorem split_nonsaturation (t A B : ℕ) (hA : 0<A) (hB : 0<B)
    (hsize : 2*(t+1)≤t+A+B) :
    (span (splitGraph t A B) (t+1) : Submodule F (MvPolynomial (CutV t A B) F)) ≠
      span (fun a b => a≠b) (t+1) := by
  let a : CutV t A B := Sum.inr (Sum.inl ⟨0,hA⟩)
  let b : CutV t A B := Sum.inr (Sum.inr ⟨0,hB⟩)
  have h := cut_not_saturated (F:=F) (sep t A B) cutSide a b
    (by simp [a,sep]) (by simp [b,sep]) (by simp [a,b,cutSide])
    (by simpa [sep_card,Nat.add_assoc] using hsize)
  simpa [splitGraph,sep_card] using h

theorem sharp_split_example (n k : ℕ) (hk : 1≤k) (hn : 2*k≤n) :
    ∃ t A B : ℕ, t=k-1 ∧ t+A+B=n ∧ 0<A ∧ 0<B ∧
      (span (splitGraph t A B) k : Submodule F (MvPolynomial (CutV t A B) F)) ≠
        span (fun a b => a≠b) k ∧
      (∀ u v : CutV t A B, u≠v → ¬splitGraph t A B u v →
        (neighbors (splitGraph t A B) u).card+(neighbors (splitGraph t A B) v).card=n+k-3) ∧
      (∀ u : CutV t A B, (n+k-3)/2≤(neighbors (splitGraph t A B) u).card) ∧
      (∃ u : CutV t A B, (neighbors (splitGraph t A B) u).card=(n+k-3)/2) := by
  let t := k-1
  let A := (n-t)/2
  let B := n-t-A
  have ht : t+1=k := by dsimp [t]; omega
  have hA : 0<A := by dsimp [A]; omega
  have hB : 0<B := by dsimp [A,B]; omega
  have hAB : A≤B := by dsimp [A,B]; omega
  have hn' : t+A+B=n := by dsimp [A,B]; omega
  have hs : 2*(t+1)≤t+A+B := by omega
  have hEq : t+A-1=(n+k-3)/2 := by dsimp [A]; omega
  refine ⟨t,A,B,rfl,hn',hA,hB,?_,?_,?_,?_⟩
  · simpa only [ht] using split_nonsaturation (F:=F) t A B hA hB hs
  · intro u v hne hbad
    rw [split_nonedge_degree_sum hA hB u v hne hbad]
    omega
  · intro u
    have hh := split_min_degree u
    rw [min_eq_left hAB,hEq] at hh
    exact hh
  · refine ⟨Sum.inr (Sum.inl ⟨0,hA⟩),?_⟩
    rw [split_degree_A,hEq]

theorem universal_min_degree_iff (n k d : ℕ) (hk : 1≤k) (hn : 2*k≤n) :
    (∀ (W : Type) [DecidableEq W] [Fintype W] (E : W→W→Prop),
      Fintype.card W=n →
      (∀ a b, E a b → E b a) → (∀ a, ¬E a a) →
      (∀ a, d≤(neighbors E a).card) →
      (span E k : Submodule F (MvPolynomial W F))=span (fun a b => a≠b) k)
      ↔ (n+k-1)/2≤d := by
  constructor
  · intro hall
    by_contra! hd
    obtain ⟨t,A,B,_,hn',hA,hB,hnot,_,hm,_⟩ := sharp_split_example (F:=F) n k hk hn
    have hcard : Fintype.card (CutV t A B)=n := by simpa [Nat.add_assoc] using hn'
    exact hnot (hall (CutV t A B) (splitGraph t A B) hcard
      (split_sym t A B) (split_loopless t A B) (fun a => (show d≤(n+k-3)/2 by omega).trans (hm a)))
  · intro hd W _ _ E hcard hsym hloop hmin
    exact saturation_minDegree E hsym hloop k d hmin (by omega)

theorem universal_ore_iff (n k d : ℕ) (hk : 1≤k) (hn : 2*k≤n) :
    (∀ (W : Type) [DecidableEq W] [Fintype W] (E : W→W→Prop),
      Fintype.card W=n →
      (∀ a b, E a b → E b a) → (∀ a, ¬E a a) →
      (∀ a b, a≠b → ¬ E a b → d≤(neighbors E a).card+(neighbors E b).card) →
      (span E k : Submodule F (MvPolynomial W F))=span (fun a b => a≠b) k)
      ↔ n+k-2≤d := by
  constructor
  · intro hall
    by_contra! hd
    obtain ⟨t,A,B,_,hn',hA,hB,hnot,hm,_,_⟩ := sharp_split_example (F:=F) n k hk hn
    have hcard : Fintype.card (CutV t A B)=n := by simpa [Nat.add_assoc] using hn'
    exact hnot (hall (CutV t A B) (splitGraph t A B) hcard
      (split_sym t A B) (split_loopless t A B) (fun a b hab he => by rw [hm a b hab he]; omega))
  · intro hd W _ _ E hcard hsym hloop hore
    apply saturation_ore E hsym hloop
    intro a b hab hbad
    have hh := hore a b hab hbad
    omega

end DunklMatching

#print axioms DunklMatching.p_reverse
#print axioms DunklMatching.p_triangle
#print axioms DunklMatching.p_four
#print axioms DunklMatching.valid_mono
#print axioms DunklMatching.valid_subset
#print axioms DunklMatching.span_mono
#print axioms DunklMatching.poly_mem
#print axioms DunklMatching.insert_valid
#print axioms DunklMatching.not_mem_of_disjoint
#print axioms DunklMatching.poly_insert
#print axioms DunklMatching.poly_erase
#print axioms DunklMatching.pigeonhole_matched
#print axioms DunklMatching.disjoint_pair
#print axioms DunklMatching.poly_pair_mem
#print axioms DunklMatching.poly_two_pair_mem
#print axioms DunklMatching.add_edge_local
#print axioms DunklMatching.addEdge_preserves_span
#print axioms DunklMatching.mem_common
#print axioms DunklMatching.mem_missing
#print axioms DunklMatching.common_mono
#print axioms DunklMatching.missing_addEdge_lt
#print axioms DunklMatching.saturation_common
#print axioms DunklMatching.mem_neighbors
#print axioms DunklMatching.common_eq_inter
#print axioms DunklMatching.neighbor_union_bound
#print axioms DunklMatching.saturation_ore
#print axioms DunklMatching.saturation_minDegree
#print axioms DunklMatching.saturation_multipartite_suff
#print axioms DunklMatching.matching_card_outside_part
#print axioms DunklMatching.complete_matching_exists
#print axioms DunklMatching.matching_poly_ne_zero
#print axioms DunklMatching.saturation_multipartite_iff
#print axioms DunklMatching.cut_internal_edge_zero
#print axioms DunklMatching.cut_cross_edge_nonzero
#print axioms DunklMatching.cut_separator_edge_nonzero
#print axioms DunklMatching.cut_edge_exists_internal
#print axioms DunklMatching.cut_span_in_kernel
#print axioms DunklMatching.cut_not_saturated
#print axioms DunklMatching.saturation_multipartite_matching_iff
#print axioms DunklMatching.sep_card
#print axioms DunklMatching.lobeA_card
#print axioms DunklMatching.lobeB_card
#print axioms DunklMatching.split_sym
#print axioms DunklMatching.split_loopless
#print axioms DunklMatching.split_degree_separator
#print axioms DunklMatching.split_degree_A
#print axioms DunklMatching.split_degree_B
#print axioms DunklMatching.split_nonedge_degree_sum
#print axioms DunklMatching.split_min_degree
#print axioms DunklMatching.split_nonsaturation
#print axioms DunklMatching.sharp_split_example
#print axioms DunklMatching.universal_min_degree_iff
#print axioms DunklMatching.universal_ore_iff
