import Mathlib.Tactic
namespace BFSMatch
set_option maxHeartbeats 0
structure Pattern (g : Nat) where
  Row : Fin g→Type
  Col : Fin g→Type
  test : Fin g→Fin g→Bool
  rowKey : ∀ i _j : Fin g,Row i→Nat
  colKey : ∀ _i j : Fin g,Col j→Nat
structure RowVertex {g : Nat} (P : Pattern g) (R : Nat) where
  group : Fin g
  level : Fin R
  label : P.Row group
structure ColVertex {g : Nat} (P : Pattern g) (R : Nat) where
  group : Fin g
  level : Fin R
  label : P.Col group
def adj {g R : Nat} (P : Pattern g) (a : RowVertex P R) (b : ColVertex P R) : Prop :=
  if a.group=b.group then b.level≤a.level
  else if b.group<a.group then True
  else P.test a.group b.group=true ∧ P.rowKey a.group b.group a.label≠P.colKey a.group b.group b.label
def Triangular {A B I : Type*} [LinearOrder I] (E : A→B→Prop) (a : I→A) (b : I→B) : Prop :=
  (∀ i,E (a i) (b i)) ∧ ∀ i j,i < j→¬E (a j) (b i)
theorem row_inj {A B I : Type*} [LinearOrder I] {E : A→B→Prop} {a : I→A} {b : I→B}
    (h : Triangular E a b) : Function.Injective a := by
  intro i j he
  rcases lt_trichotomy i j with hlt|rfl|hlt
  · exact False.elim (h.2 i j hlt (he ▸ h.1 i))
  · rfl
  · exact False.elim (h.2 j i hlt (he.symm ▸ h.1 j))
theorem col_inj {A B I : Type*} [LinearOrder I] {E : A→B→Prop} {a : I→A} {b : I→B}
    (h : Triangular E a b) : Function.Injective b := by
  intro i j he
  rcases lt_trichotomy i j with hlt|rfl|hlt
  · exact False.elim (h.2 i j hlt (he.symm ▸ h.1 j))
  · rfl
  · exact False.elim (h.2 j i hlt (he ▸ h.1 i))
def fiber {g R : Nat} {P : Pattern g} {I : Type*} [Fintype I] (a : I→RowVertex P R) (b : I→ColVertex P R)
    (i j : Fin g) : Finset I := Finset.univ.filter (fun k=>(a k).group=i∧(b k).group=j)
theorem mem_fiber {g R : Nat} {P : Pattern g} {I : Type*} [Fintype I] (a : I→RowVertex P R) (b : I→ColVertex P R)
    (i j : Fin g) (k : I) : k∈fiber a b i j↔(a k).group=i∧(b k).group=j := by simp [fiber]
theorem internal_level_strict {g R : Nat} {P : Pattern g} {I : Type*} [Fintype I] [LinearOrder I]
    {a : I→RowVertex P R} {b : I→ColVertex P R} (h : Triangular (adj P) a b)
    {i : Fin g} {u v : I} (hu : u∈fiber a b i i) (hv : v∈fiber a b i i) (huv : u<v) :
    (a v).level<(a u).level := by
  have hgu := (mem_fiber a b i i u).mp hu
  have hgv := (mem_fiber a b i i v).mp hv
  have hmatch := h.1 u
  have hno := h.2 u v huv
  have h1 : (b u).level≤(a u).level := by simpa [adj,hgu.1,hgu.2] using hmatch
  have h2 : (a v).level<(b u).level := by simpa [adj,hgv.1,hgu.2] using hno
  exact h2.trans_le h1
theorem internal_bound {g R : Nat} {P : Pattern g} {I : Type*} [Fintype I] [LinearOrder I]
    {a : I→RowVertex P R} {b : I→ColVertex P R} (h : Triangular (adj P) a b) (i : Fin g) :
    (fiber a b i i).card≤R := by
  have hcard := Finset.card_le_card_of_injOn (s:=fiber a b i i) (t:=(Finset.univ : Finset (Fin R))) (fun k=>(a k).level)
    (fun k hk=>Finset.mem_univ _) (by
      intro u hu v hv he
      rcases lt_trichotomy u v with hlt|rfl|hlt
      · exact False.elim ((ne_of_lt (internal_level_strict h hu hv hlt)) he.symm)
      · rfl
      · exact False.elim ((ne_of_lt (internal_level_strict h hv hu hlt)) he))
  simpa using hcard
theorem complete_bound {g R : Nat} {P : Pattern g} {I : Type*} [Fintype I] [LinearOrder I]
    {a : I→RowVertex P R} {b : I→ColVertex P R} (h : Triangular (adj P) a b)
    {i j : Fin g} (hji : j < i) : (fiber a b i j).card≤1 := by
  rw [Finset.card_le_one]
  intro u hu v hv
  obtain ⟨hau,hbu⟩ := (mem_fiber a b i j u).mp hu
  obtain ⟨hav,hbv⟩ := (mem_fiber a b i j v).mp hv
  rcases lt_trichotomy u v with hlt|rfl|hlt
  · exact False.elim (h.2 u v hlt (by simp [adj,hav,hbu,ne_of_gt hji,hji]))
  · rfl
  · exact False.elim (h.2 v u hlt (by simp [adj,hau,hbv,ne_of_gt hji,hji]))
theorem triple_from_card {I : Type*} [LinearOrder I] (F : Finset I) (h : 2<F.card) :
    ∃ u∈F,∃ v∈F,∃ w∈F,u<v∧v<w := by
  classical
  let e := F.orderEmbOfFin (rfl : F.card=F.card)
  let i : Fin F.card := ⟨0,by omega⟩
  let j : Fin F.card := ⟨1,by omega⟩
  let k : Fin F.card := ⟨2,by omega⟩
  exact ⟨e i,Finset.orderEmbOfFin_mem _ _ _,e j,Finset.orderEmbOfFin_mem _ _ _,e k,Finset.orderEmbOfFin_mem _ _ _,
    e.strictMono (by change 0<1; omega),e.strictMono (by change 1<2; omega)⟩
theorem upper_bound {g R : Nat} {P : Pattern g} {I : Type*} [Fintype I] [LinearOrder I]
    {a : I→RowVertex P R} {b : I→ColVertex P R} (h : Triangular (adj P) a b)
    {i j : Fin g} (hij : i < j) : (fiber a b i j).card≤2 := by
  by_contra hn
  obtain ⟨u,hu,v,hv,w,hw,huv,hvw⟩ := triple_from_card (fiber a b i j) (lt_of_not_ge hn)
  obtain ⟨hau,hbu⟩ := (mem_fiber a b i j u).mp hu
  obtain ⟨hav,hbv⟩ := (mem_fiber a b i j v).mp hv
  obtain ⟨haw,hbw⟩ := (mem_fiber a b i j w).mp hw
  have edge (k l : I) (ha : (a k).group=i) (hb : (b l).group=j) :
      adj P (a k) (b l)↔P.test i j=true ∧
      P.rowKey (a k).group (b l).group (a k).label≠P.colKey (a k).group (b l).group (b l).label := by
    have hne : (a k).group≠(b l).group := by rw [ha,hb]; exact ne_of_lt hij
    have hnot : ¬(b l).group<(a k).group := by rw [ha,hb]; exact not_lt_of_ge hij.le
    simp only [adj,if_neg hne,if_neg hnot]
    rw [show P.test (a k).group (b l).group=P.test i j by rw [ha,hb]]
  let A (k : I) := P.rowKey (a k).group j (a k).label
  let B (k : I) := P.colKey i (b k).group (b k).label
  have edge' (k l : I) (ha : (a k).group=i) (hb : (b l).group=j) :
      adj P (a k) (b l)↔P.test i j=true ∧ A k≠B l := by
    rw [edge k l ha hb]
    dsimp [A,B]
    rw [show P.rowKey (a k).group (b l).group (a k).label=P.rowKey (a k).group j (a k).label by rw [hb],
      show P.colKey (a k).group (b l).group (b l).label=P.colKey i (b l).group (b l).label by rw [ha]]
  have hvv := (edge' v v hav hbv).mp (h.1 v)
  have hn1 : A v=B u := by by_contra hh; exact h.2 u v huv ((edge' v u hav hbu).mpr ⟨hvv.1,hh⟩)
  have hn2 : A w=B u := by by_contra hh; exact h.2 u w (huv.trans hvw) ((edge' w u haw hbu).mpr ⟨hvv.1,hh⟩)
  have hn3 : A w=B v := by by_contra hh; exact h.2 v w hvw ((edge' w v haw hbv).mpr ⟨hvv.1,hh⟩)
  exact hvv.2 (hn1.trans (hn2.symm.trans hn3))
theorem offdiag_bound {g R : Nat} {P : Pattern g} {I : Type*} [Fintype I] [LinearOrder I]
    {a : I→RowVertex P R} {b : I→ColVertex P R} (h : Triangular (adj P) a b)
    {i j : Fin g} (hne : i≠j) : (fiber a b i j).card≤2 := by
  rcases lt_or_gt_of_ne hne with hlt|hlt
  · exact upper_bound h hlt
  · exact (complete_bound h hlt).trans (by norm_num)
theorem sum_fiber_card {g R : Nat} {P : Pattern g} {I : Type*} [Fintype I] [DecidableEq I]
    (a : I→RowVertex P R) (b : I→ColVertex P R) :
    (∑ ij:Fin g×Fin g,(fiber a b ij.1 ij.2).card)=Fintype.card I := by
  classical
  let F (ij : Fin g×Fin g) := fiber a b ij.1 ij.2
  have hU : (Finset.univ : Finset (Fin g×Fin g)).biUnion F=Finset.univ := by
    ext k
    simp [F,fiber]
  have hD : (↑(Finset.univ : Finset (Fin g×Fin g)) : Set (Fin g×Fin g)).PairwiseDisjoint F := by
    intro ij hij kl hkl hne
    apply Finset.disjoint_left.mpr
    intro x hx hy
    have h1 := (mem_fiber a b ij.1 ij.2 x).mp hx
    have h2 := (mem_fiber a b kl.1 kl.2 x).mp hy
    exact hne (Prod.ext (h1.1.symm.trans h2.1) (h1.2.symm.trans h2.2))
  change ∑ ij:Fin g×Fin g,(F ij).card=_
  rw [←Finset.card_biUnion hD,hU]
  simp
def levelCount (g : Nat) : Nat := 2*g*g+1
theorem diagonal_nonempty {g : Nat} {P : Pattern g} {I : Type*} [Fintype I] [LinearOrder I]
    {a : I→RowVertex P (levelCount g)} {b : I→ColVertex P (levelCount g)}
    (h : Triangular (adj P) a b) (hsize : levelCount g*g≤Fintype.card I) :
    ∀ i:Fin g,(fiber a b i i).Nonempty := by
  classical
  intro i
  by_contra hi
  let D : Finset (Fin g×Fin g) := Finset.univ.filter (fun ij=>ij.1=ij.2)
  let X := Finset.univ.filter (fun ij:Fin g×Fin g=>ij.1≠ij.2)
  let F (ij : Fin g×Fin g) := (fiber a b ij.1 ij.2).card
  have hU : D∪X=Finset.univ := by ext ij; simp [D,X]; tauto
  have hD : Disjoint D X := by
    apply Finset.disjoint_left.mpr
    intro ij hij hx
    simp [D,X] at hij hx
    exact hx hij
  have hF := sum_fiber_card a b
  change (∑ ij:Fin g×Fin g,F ij)=Fintype.card I at hF
  rw [←hU,Finset.sum_union hD] at hF
  have hDc : D.card=g := by
    have he : D=(Finset.univ : Finset (Fin g)).image (fun j=>(j,j)) := by
      ext ij
      rcases ij with ⟨j,k⟩
      simp [D]
    rw [he,Finset.card_image_of_injective _ (fun u v h=>congrArg Prod.fst h)]
    simp
  have hii : (i,i)∈D := by simp [D]
  have h0 : F (i,i)=0 := by
    dsimp [F]
    rw [Finset.not_nonempty_iff_eq_empty.mp hi,Finset.card_empty]
  have hDs : ∑ ij∈D,F ij≤(g-1)*levelCount g := by
    have hErase := Finset.sum_erase_add D F hii
    rw [h0,add_zero] at hErase
    rw [←hErase]
    calc
      ∑ ij∈D.erase (i,i),F ij≤∑ ij∈D.erase (i,i),levelCount g := by
        apply Finset.sum_le_sum
        intro ij hij
        have he : ij.1=ij.2 := by
          have hm := (Finset.mem_erase.mp hij).2
          simpa [D] using hm
        dsimp [F]
        rw [←he]
        exact internal_bound h ij.1
      _=(g-1)*levelCount g := by simp [Finset.card_erase_of_mem hii,hDc]
  have hXc : X.card≤g*g := by
    have hc := Finset.card_le_card (Finset.subset_univ X)
    simpa using hc
  have hXs : ∑ ij∈X,F ij≤2*(g*g) := by
    calc
      ∑ ij∈X,F ij≤∑ ij∈X,2 := Finset.sum_le_sum (fun ij hij=>offdiag_bound h (by simpa [X] using hij))
      _=2*X.card := by simp [Nat.mul_comm]
      _≤2*(g*g) := Nat.mul_le_mul_left _ hXc
  have hg : 0<g := i.isLt |> Nat.zero_lt_of_lt
  have hR : levelCount g=2*(g*g)+1 := by unfold levelCount; ring
  have hg' : g-1+1=g := by omega
  have he : (g-1)*levelCount g+levelCount g=g*levelCount g := by
    rw [←Nat.add_one_mul,hg']
  nlinarith
def Consistent {g : Nat} (P : Pattern g) : Prop :=
  ∃ a : ∀ i,P.Row i,∃ b : ∀ i,P.Col i,∀ i j,i < j→P.test i j=true→P.rowKey i j (a i)=P.colKey i j (b j)
theorem large_match_consistent {g : Nat} {P : Pattern g} {I : Type*} [Fintype I] [LinearOrder I]
    {a : I→RowVertex P (levelCount g)} {b : I→ColVertex P (levelCount g)}
    (h : Triangular (adj P) a b) (hsize : levelCount g*g≤Fintype.card I) : Consistent P := by
  classical
  have hall (i : Fin g) : ∃ k,(a k).group=i∧(b k).group=i := by
    obtain ⟨k,hk⟩ := diagonal_nonempty h hsize i
    exact ⟨k,(mem_fiber a b i i k).mp hk⟩
  choose k ha hb using hall
  let aa (i : Fin g) : P.Row i := ha i ▸ (a (k i)).label
  let bb (i : Fin g) : P.Col i := hb i ▸ (b (k i)).label
  refine ⟨aa,bb,?_⟩
  intro i j hij ht
  have hkne : k i≠k j := fun he=>(ne_of_lt hij) ((ha i).symm.trans ((congrArg (fun k=>(a k).group) he).trans (ha j)))
  have hj : k j<k i := by
    rcases lt_or_gt_of_ne hkne with he|he
    · exact False.elim (h.2 (k i) (k j) he (by simp [adj,ha,hb,ne_of_gt hij,hij]))
    · exact he
  have hbad := h.2 (k j) (k i) hj
  have hne : (a (k i)).group≠(b (k j)).group := by rw [ha,hb]; exact ne_of_lt hij
  have hnot : ¬(b (k j)).group<(a (k i)).group := by rw [ha,hb]; exact not_lt_of_ge hij.le
  simp only [adj,if_neg hne,if_neg hnot] at hbad
  have htest : P.test (a (k i)).group (b (k j)).group=true := by rwa [ha,hb]
  have heq : P.rowKey (a (k i)).group (b (k j)).group (a (k i)).label=
    P.colKey (a (k i)).group (b (k j)).group (b (k j)).label := by
    by_contra hn
    exact hbad ⟨htest,hn⟩
  dsimp [aa,bb]
  have transport (i' j' i j : Fin g) (ha' : i'=i) (hb' : j'=j)
      (aa : P.Row i') (bb : P.Col j')
      (h : P.rowKey i' j' aa=P.colKey i' j' bb) :
      P.rowKey i j (ha' ▸ aa)=P.colKey i j (hb' ▸ bb) := by
    subst i
    subst j
    exact h
  exact transport _ _ _ _ (ha i) (hb j) _ _ heq
abbrev MatchIndex (g R : Nat) := (Lex (Fin g×Fin R))ᵒᵈ
def indexPair {g R : Nat} (i : MatchIndex g R) : Fin g×Fin R := ofLex (OrderDual.ofDual i)
theorem index_card (g R : Nat) : Fintype.card (MatchIndex g R)=g*R := by simp [MatchIndex]
theorem consistent_large_match {g : Nat} {P : Pattern g} (h : Consistent P) :
    ∃ a : MatchIndex g (levelCount g)→RowVertex P (levelCount g),
    ∃ b : MatchIndex g (levelCount g)→ColVertex P (levelCount g),Triangular (adj P) a b := by
  obtain ⟨aa,bb,hcons⟩ := h
  let a (i : MatchIndex g (levelCount g)) : RowVertex P (levelCount g) :=
    ⟨(indexPair i).1,(indexPair i).2,aa (indexPair i).1⟩
  let b (i : MatchIndex g (levelCount g)) : ColVertex P (levelCount g) :=
    ⟨(indexPair i).1,(indexPair i).2,bb (indexPair i).1⟩
  refine ⟨a,b,?_,?_⟩
  · intro i
    simp [adj,a,b]
  · intro i j hij
    have he : (indexPair j).1<(indexPair i).1 ∨
        (indexPair j).1=(indexPair i).1 ∧ (indexPair j).2<(indexPair i).2 :=
      Prod.Lex.lt_iff.mp (OrderDual.ofDual_lt_ofDual.mpr hij)
    rcases he with he|⟨he,hl⟩
    · have hn : (indexPair j).1≠(indexPair i).1 := ne_of_lt he
      have hnot : ¬(indexPair i).1<(indexPair j).1 := not_lt_of_ge he.le
      simp only [adj,a,b,if_neg hn,if_neg hnot,not_and]
      exact fun ht hn=>hn (hcons _ _ he ht)
    · simp [adj,a,b,he,not_le_of_gt hl]
theorem pattern_iff {g : Nat} (P : Pattern g) :
    Consistent P ↔ ∃ a : MatchIndex g (levelCount g)→RowVertex P (levelCount g),
      ∃ b : MatchIndex g (levelCount g)→ColVertex P (levelCount g),Triangular (adj P) a b := by
  constructor
  · exact consistent_large_match
  · rintro ⟨a,b,h⟩
    apply large_match_consistent h
    rw [index_card,Nat.mul_comm]
structure MCData (q n M : Nat) where
  positive : 0<M
  allowed : Fin q→Fin M→Prop
  pair : Fin n→Fin q×Fin q
  edge : Fin n→Fin M→Fin M→Prop
  ordered : ∀ p,(pair p).1<(pair p).2
  cover : ∀ i j,i < j→∃ p,pair p=(i,j)
def MCValue {q n M : Nat} (D : MCData q n M) : Prop :=
  ∃ f : Fin q→Fin M,(∀ i,D.allowed i (f i))∧∀ p,D.edge p (f (D.pair p).1) (f (D.pair p).2)
def rowType {q n M : Nat} (D : MCData q n M) (i : Fin (q+n)) : Type :=
  {v : Fin M // (∀ k:Fin q,i=k.castAdd n→D.allowed k v) ∧
    (∀ p:Fin n,i=p.natAdd q→v.val=0)}
def colType {q n M : Nat} (D : MCData q n M) (i : Fin (q+n)) : Type :=
  {e : Fin M×Fin M // (∀ k:Fin q,i=k.castAdd n→e.1.val=0∧e.2.val=0) ∧
    (∀ p:Fin n,i=p.natAdd q→D.edge p e.1 e.2)}
def firstTest {q n M : Nat} (D : MCData q n M) (i j : Fin (q+n)) : Prop :=
  ∃ p:Fin n,j=p.natAdd q∧i=(D.pair p).1.castAdd n
def secondTest {q n M : Nat} (D : MCData q n M) (i j : Fin (q+n)) : Prop :=
  ∃ p:Fin n,j=p.natAdd q∧i=(D.pair p).2.castAdd n
open Classical in
noncomputable def mcPattern {q n M : Nat} (D : MCData q n M) : Pattern (q+n) where
  Row := rowType D
  Col := colType D
  test i j := decide (firstTest D i j∨secondTest D i j)
  rowKey _ _ v := v.val.val
  colKey i j e := if firstTest D i j then e.val.1.val else e.val.2.val
theorem vertex_before_pair {q n : Nat} (i : Fin q) (p : Fin n) : i.castAdd n < p.natAdd q := by
  change i.val<q+p.val
  omega
theorem vertex_ne_pair {q n : Nat} (i : Fin q) (p : Fin n) : i.castAdd n≠p.natAdd q :=
  ne_of_lt (vertex_before_pair i p)
theorem first_test_exact {q n M : Nat} (D : MCData q n M) (i : Fin q) (p : Fin n) :
    firstTest D (i.castAdd n) (p.natAdd q)↔i=(D.pair p).1 := by
  constructor
  · rintro ⟨r,hr,hi⟩
    have he := (Fin.natAdd_inj q).mp hr
    subst r
    exact Fin.castAdd_inj.mp hi
  · intro h
    exact ⟨p,rfl,congrArg (Fin.castAdd n) h⟩
theorem second_test_exact {q n M : Nat} (D : MCData q n M) (i : Fin q) (p : Fin n) :
    secondTest D (i.castAdd n) (p.natAdd q)↔i=(D.pair p).2 := by
  constructor
  · rintro ⟨r,hr,hi⟩
    have he := (Fin.natAdd_inj q).mp hr
    subst r
    exact Fin.castAdd_inj.mp hi
  · intro h
    exact ⟨p,rfl,congrArg (Fin.castAdd n) h⟩
theorem mc_consistent_forward {q n M : Nat} {D : MCData q n M} (h : MCValue D) :
    Consistent (mcPattern D) := by
  classical
  obtain ⟨f,hV,hE⟩ := h
  let zero : Fin M := ⟨0,D.positive⟩
  let a : ∀ i:Fin (q+n),rowType D i := Fin.addCases
    (fun k=>⟨f k,⟨by
      intro i hi
      have he := Fin.castAdd_inj.mp hi
      subst i
      exact hV k,
      by intro p hp; exact False.elim (vertex_ne_pair k p hp)⟩⟩)
    (fun p=>⟨zero,⟨by intro k hk; exact False.elim (vertex_ne_pair k p hk.symm),
      by intro k hk; rfl⟩⟩)
  let b : ∀ i:Fin (q+n),colType D i := Fin.addCases
    (fun k=>⟨(zero,zero),⟨by intro i hi; exact ⟨rfl,rfl⟩,
      by intro p hp; exact False.elim (vertex_ne_pair k p hp)⟩⟩)
    (fun p=>⟨(f (D.pair p).1,f (D.pair p).2),⟨by intro i hi; exact False.elim (vertex_ne_pair i p hi.symm),
      by
        intro k hk
        have he := (Fin.natAdd_inj q).mp hk
        subst k
        exact hE p⟩⟩)
  refine ⟨a,b,?_⟩
  intro i j hij ht
  have htest : firstTest D i j∨secondTest D i j := of_decide_eq_true ht
  rcases htest with h1|h2
  · obtain ⟨p,hp,hi⟩ := h1
    subst i
    subst j
    have hfirst : firstTest D ((D.pair p).1.castAdd n) (p.natAdd q) := (first_test_exact D _ _).mpr rfl
    simp [mcPattern,a,b,hfirst]
  · obtain ⟨p,hp,hi⟩ := h2
    subst i
    subst j
    have hfirst : ¬firstTest D ((D.pair p).2.castAdd n) (p.natAdd q) :=
      fun h=>(ne_of_gt (D.ordered p)) ((first_test_exact D _ _).mp h)
    simp [mcPattern,a,b,hfirst]
theorem mc_consistent_backward {q n M : Nat} {D : MCData q n M} (h : Consistent (mcPattern D)) :
    MCValue D := by
  classical
  obtain ⟨a,b,h⟩ := h
  let f (i : Fin q) : Fin M := (a (i.castAdd n)).val
  refine ⟨f,?_,?_⟩
  · intro i
    exact (a (i.castAdd n)).property.1 i rfl
  · intro p
    let i := (D.pair p).1
    let j := (D.pair p).2
    have h1 : firstTest D (i.castAdd n) (p.natAdd q) := (first_test_exact D i p).mpr rfl
    have h2 : secondTest D (j.castAdd n) (p.natAdd q) := (second_test_exact D j p).mpr rfl
    have hn1 : ¬firstTest D (j.castAdd n) (p.natAdd q) := fun he=>(ne_of_gt (D.ordered p)) ((first_test_exact D j p).mp he)
    have ht1 : (mcPattern D).test (i.castAdd n) (p.natAdd q)=true := decide_eq_true (Or.inl h1)
    have ht2 : (mcPattern D).test (j.castAdd n) (p.natAdd q)=true := decide_eq_true (Or.inr h2)
    have hE1 := h _ _ (vertex_before_pair i p) ht1
    have hE2 := h _ _ (vertex_before_pair j p) ht2
    have he1 : f i=(b (p.natAdd q)).val.1 := Fin.ext (by simpa [mcPattern,f,h1] using hE1)
    have he2 : f j=(b (p.natAdd q)).val.2 := Fin.ext (by simpa [mcPattern,f,hn1] using hE2)
    change D.edge p (f i) (f j)
    rw [he1,he2]
    exact (b (p.natAdd q)).property.2 p rfl
theorem mc_pattern_equiv {q n M : Nat} (D : MCData q n M) :
    MCValue D ↔ ∃ a : MatchIndex (q+n) (levelCount (q+n))→RowVertex (mcPattern D) (levelCount (q+n)),
      ∃ b : MatchIndex (q+n) (levelCount (q+n))→ColVertex (mcPattern D) (levelCount (q+n)),
      Triangular (adj (mcPattern D)) a b :=
  ⟨fun h=>consistent_large_match (mc_consistent_forward h),fun h=>mc_consistent_backward ((pattern_iff _).mpr h)⟩
instance {q n M : Nat} (D : MCData q n M) (i : Fin (q+n)) : Finite (rowType D i) := by
  unfold rowType
  infer_instance
instance {q n M : Nat} (D : MCData q n M) (i : Fin (q+n)) : Finite (colType D i) := by
  unfold colType
  infer_instance
instance mcRowFinite {q n M R : Nat} (D : MCData q n M) : Finite (RowVertex (mcPattern D) R) := by
  let f (a : RowVertex (mcPattern D) R) : Fin (q+n)×Fin R×Fin M := (a.group,a.level,a.label.val)
  apply Finite.of_injective f
  intro u v h
  cases u with | mk i l a =>
    cases v with | mk j m b =>
      change (i,l,a.val)=(j,m,b.val) at h
      simp only [Prod.mk.injEq] at h
      obtain ⟨rfl,rfl,he⟩ := h
      have hb : a=b := Subtype.ext he
      subst b
      rfl
instance mcColFinite {q n M R : Nat} (D : MCData q n M) : Finite (ColVertex (mcPattern D) R) := by
  let f (a : ColVertex (mcPattern D) R) : Fin (q+n)×Fin R×(Fin M×Fin M) := (a.group,a.level,a.label.val)
  apply Finite.of_injective f
  intro u v h
  cases u with | mk i l a =>
    cases v with | mk j m b =>
      change (i,l,a.val)=(j,m,b.val) at h
      simp only [Prod.mk.injEq] at h
      obtain ⟨rfl,rfl,he⟩ := h
      have hb : a=b := Subtype.ext he
      subst b
      rfl
theorem mc_larger_matching_iff {q n M : Nat} (D : MCData q n M) :
    MCValue D ↔ ∃ s:Nat,levelCount (q+n)*(q+n)≤s ∧
      ∃ a : Fin s→RowVertex (mcPattern D) (levelCount (q+n)),
      ∃ b : Fin s→ColVertex (mcPattern D) (levelCount (q+n)),Triangular (adj (mcPattern D)) a b := by
  classical
  constructor
  · intro h
    obtain ⟨a,b,ht⟩ := (mc_pattern_equiv D).mp h
    let I := MatchIndex (q+n) (levelCount (q+n))
    let s := Fintype.card I
    let e := (Finset.univ : Finset I).orderEmbOfFin rfl
    refine ⟨s,?_,a∘e,b∘e,?_,?_⟩
    · change levelCount (q+n)*(q+n)≤Fintype.card (MatchIndex (q+n) (levelCount (q+n))); rw [index_card,Nat.mul_comm]
    · exact fun i=>ht.1 (e i)
    · exact fun i j hij=>ht.2 (e i) (e j) (e.strictMono hij)
  · rintro ⟨s,hs,a,b,ht⟩
    exact mc_consistent_backward (large_match_consistent ht (by simpa using hs))
end BFSMatch

#print axioms BFSMatch.row_inj
#print axioms BFSMatch.col_inj
#print axioms BFSMatch.mem_fiber
#print axioms BFSMatch.internal_level_strict
#print axioms BFSMatch.internal_bound
#print axioms BFSMatch.complete_bound
#print axioms BFSMatch.triple_from_card
#print axioms BFSMatch.upper_bound
#print axioms BFSMatch.offdiag_bound
#print axioms BFSMatch.sum_fiber_card
#print axioms BFSMatch.diagonal_nonempty
#print axioms BFSMatch.large_match_consistent
#print axioms BFSMatch.index_card
#print axioms BFSMatch.consistent_large_match
#print axioms BFSMatch.pattern_iff
#print axioms BFSMatch.vertex_before_pair
#print axioms BFSMatch.vertex_ne_pair
#print axioms BFSMatch.first_test_exact
#print axioms BFSMatch.second_test_exact
#print axioms BFSMatch.mc_consistent_forward
#print axioms BFSMatch.mc_consistent_backward
#print axioms BFSMatch.mc_pattern_equiv
#print axioms BFSMatch.mc_larger_matching_iff
