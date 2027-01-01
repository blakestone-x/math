import ColorCap
namespace H67
open SimpleGraph Classical
noncomputable section
variable {V : Type*}
def edgeAmalgam (G : SimpleGraph V) (u v : V) (t : ℕ) : SimpleGraph (V ⊕ Fin t) where
  Adj a b := match a,b with
    | Sum.inl a, Sum.inl b => G.Adj a b
    | Sum.inr i, Sum.inr j => i≠j
    | Sum.inl a, Sum.inr _ => a=u ∨ a=v
    | Sum.inr _, Sum.inl b => b=u ∨ b=v
  symm := by intro a b h; cases a <;> cases b <;> first | exact h.symm | exact h
  loopless := ⟨by intro a h; cases a with
    | inl a => exact h.ne rfl
    | inr i => exact h rfl⟩
def appendRank [Fintype V] (r : V↪ℕ) (t : ℕ) : V ⊕ Fin t ↪ ℕ := by
  let M := Finset.univ.sup r + 1
  refine ⟨fun w=>match w with | Sum.inl a=>r a | Sum.inr i=>M+i.val,?_⟩
  intro a b h
  cases a with
  | inl a =>
    cases b with
    | inl b => exact congrArg Sum.inl (r.injective h)
    | inr j =>
      have H:r a≤Finset.univ.sup r := Finset.le_sup (f:=r) (Finset.mem_univ a)
      change r a=M+j.val at h
      dsimp [M] at h
      omega
  | inr i =>
    cases b with
    | inl b =>
      have H:r b≤Finset.univ.sup r := Finset.le_sup (f:=r) (Finset.mem_univ b)
      change M+i.val=r b at h
      dsimp [M] at h
      omega
    | inr j =>
      change M+i.val=M+j.val at h
      exact congrArg Sum.inr (Fin.ext (by omega))
theorem appendRank_left [Fintype V] (r : V↪ℕ) (t : ℕ) (a : V) :
    appendRank r t (Sum.inl a)=r a := rfl
theorem appendRank_right_gt [Fintype V] (r : V↪ℕ) (t : ℕ) (a : V) (i : Fin t) :
    appendRank r t (Sum.inl a)<appendRank r t (Sum.inr i) := by
  have H:r a≤Finset.univ.sup r := Finset.le_sup (f:=r) (Finset.mem_univ a)
  change r a<Finset.univ.sup r+1+i.val
  omega

theorem ordered_split [Fintype V] (r : V↪ℕ) (t : ℕ) (xs : List (V ⊕ Fin t))
    (hs : xs.Pairwise (fun a b=>appendRank r t a<appendRank r t b)) :
    ∃ as : List V,∃ bs : List (Fin t),xs=as.map Sum.inl ++ bs.map Sum.inr := by
  induction xs with
  | nil => exact ⟨[],[],rfl⟩
  | cons z xs ih =>
    rw [List.pairwise_cons] at hs
    obtain ⟨as,bs,hxs⟩ := ih hs.2
    cases z with
    | inl a =>
      refine ⟨a::as,bs,?_⟩
      simp [hxs]
    | inr i =>
      cases as with
      | nil =>
        refine ⟨[],i::bs,?_⟩
        simp [hxs]
      | cons a as =>
        have he:Sum.inl a∈xs := by simp [hxs]
        exact False.elim ((not_lt_of_ge (appendRank_right_gt r t a i).le) (hs.1 _ he))

theorem split_old_order [Fintype V] (r : V↪ℕ) (t : ℕ) (as : List V) (bs : List (Fin t))
    (h : (as.map Sum.inl ++ bs.map Sum.inr).Pairwise (fun a b=>appendRank r t a<appendRank r t b)) :
    as.Pairwise (fun a b=>r a<r b) := by
  have hp := (List.pairwise_append.mp h).1
  rwa [List.pairwise_map] at hp
theorem split_new_length [Fintype V] (r : V↪ℕ) (t : ℕ) (as : List V) (bs : List (Fin t))
    (h : (as.map Sum.inl ++ bs.map Sum.inr).Pairwise (fun a b=>appendRank r t a<appendRank r t b)) :
    bs.length≤t := by
  have hp := (List.pairwise_append.mp h).2.1
  rw [List.pairwise_map] at hp
  have hn : bs.Nodup := by
    show bs.Pairwise (·≠·)
    apply hp.imp
    intro a b hab he
    subst b
    exact (lt_irrefl _) hab
  simpa using hn.length_le_card

theorem old_chain {G : SimpleGraph V} {u v : V} {t : ℕ} {as : List V}
    (h : (as.map (Sum.inl : V→V⊕Fin t)).IsChain (edgeAmalgam G u v t).Adj) :
    as.IsChain G.Adj := by
  rwa [List.isChain_map] at h

theorem endpoints_ne_of_order {r : V↪ℕ} {as : List V} (h : as.Pairwise (fun a b=>r a<r b))
    (hl:2≤as.length) {a b:V} (ha:as.head?=some a) (hb:as.getLast?=some b) : a≠b := by
  cases as with
  | nil => simp at hl
  | cons x xs =>
    have hx:x=a := by simpa using ha
    subst x
    have hxs:xs≠[] := by intro hn; simp [hn] at hl
    have hmem:b∈xs := by
      have hlast : xs.getLast?=some b := by rwa [List.getLast?_cons_of_ne_nil hxs] at hb
      exact List.mem_of_getLast? hlast
    have H := (List.pairwise_cons.mp h).1 b hmem
    exact fun eq => (lt_irrefl _) (eq ▸ H)

theorem amalgam_alt_upper [Fintype V] {G : SimpleGraph V} {u v : V} (he : G.Adj u v)
    (hG:AltLE G 2) (t:ℕ) : AltLE (edgeAmalgam G u v t) (t+2) := by
  obtain ⟨r,hr⟩ := hG
  refine ⟨appendRank r t,?_⟩
  intro xs hxs
  obtain ⟨as,bs,rfl⟩ := ordered_split r t xs hxs.1
  have ho := split_old_order r t as bs hxs.1
  have hn := split_new_length r t as bs hxs.1
  have hc := old_chain ((List.isChain_append.mp hxs.2.1).1)
  have hlen : as.length≤2 := by
    by_contra hlong
    have hl:2≤as.length := by omega
    have haN:as≠[] := by intro h; simp [h] at hl
    obtain ⟨a,b,ha,hb,hab⟩ := hxs.2.2
    by_cases hbs:bs=[]
    · subst bs
      simp only [List.map_nil,List.append_nil,List.head?_map,List.getLast?_map] at ha hb
      obtain ⟨a',ha',rfl⟩ := Option.map_eq_some_iff.mp ha
      obtain ⟨b',hb',rfl⟩ := Option.map_eq_some_iff.mp hb
      exact hlong (hr as ⟨ho,hc,⟨a',b',ha',hb',hab⟩⟩)
    · let a' := as.head haN
      let b' := as.getLast haN
      let i := bs.head hbs
      let j := bs.getLast hbs
      have hhead : a=Sum.inl a' := by
        rw [List.head?_append_of_ne_nil _ (by simpa using haN),List.head?_map,List.head?_eq_some_head haN] at ha
        simpa [a'] using ha.symm
      have hlast : b=Sum.inr j := by
        rw [List.getLast?_append_of_ne_nil _ (by simpa using hbs),List.getLast?_map,List.getLast?_eq_some_getLast hbs] at hb
        simpa [j] using hb.symm
      have hboundary := (List.isChain_append.mp hxs.2.1).2.2
      have hp : (edgeAmalgam G u v t).Adj (Sum.inl b') (Sum.inr i) :=
        hboundary _ (by simp [b',List.getLast?_eq_some_getLast haN]) _ (by simp [i,List.head?_eq_some_head hbs])
      rw [hhead,hlast] at hab
      have ha':a'=u∨a'=v := hab
      have hb':b'=u∨b'=v := hp
      have habne : a'≠b' := endpoints_ne_of_order ho hl (List.head?_eq_some_head haN) (List.getLast?_eq_some_getLast haN)
      have hedge : G.Adj a' b' := by
        rcases ha' with ha'|ha' <;> rcases hb' with hb'|hb'
        · exact False.elim (habne (ha'.trans hb'.symm))
        · rw [ha',hb']; exact he
        · rw [ha',hb']; exact he.symm
        · exact False.elim (habne (ha'.trans hb'.symm))
      exact hlong (hr as ⟨ho,hc,⟨a',b',List.head?_eq_some_head haN,List.getLast?_eq_some_getLast haN,hedge⟩⟩)
  simp only [List.length_append,List.length_map]
  omega
end
end H67

#print axioms H67.edgeAmalgam
#print axioms H67.appendRank
#print axioms H67.appendRank_left
#print axioms H67.appendRank_right_gt
#print axioms H67.ordered_split
#print axioms H67.split_old_order
#print axioms H67.split_new_length
#print axioms H67.old_chain
#print axioms H67.endpoints_ne_of_order
#print axioms H67.amalgam_alt_upper
