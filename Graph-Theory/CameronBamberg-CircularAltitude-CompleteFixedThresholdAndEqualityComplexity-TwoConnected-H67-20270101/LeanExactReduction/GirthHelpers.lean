import NetworkIncidence
namespace H67
open SimpleGraph Classical
noncomputable section
variable {V W : Type*}
theorem closed_chain_append_head {G : SimpleGraph V} {a:V} {xs:List V} :
    ClosedChain G (a::xs) ↔ (a::xs++[a]).IsChain G.Adj := by
  unfold ClosedChain
  rw [List.isChain_append]
  constructor
  · rintro ⟨hc,b,c,hb,hc',hbc⟩
    have hb':a=b := by simpa using hb
    subst b
    exact ⟨hc,List.IsChain.singleton _,by intro z hz w hw; simp [hc'] at hz; simp at hw; subst z; subst w; exact hbc.symm⟩
  · intro ⟨hc,_,hr⟩
    let c := (a::xs).getLast (by simp)
    have hcl:(a::xs).getLast?=some c := List.getLast?_eq_some_getLast (by simp)
    have hca := hr c (by simp [hcl]) a (by simp)
    exact ⟨hc,⟨a,c,rfl,hcl,hca.symm⟩⟩

theorem closed_rotate {G : SimpleGraph V} {A B:List V}
    (h : ClosedChain G (A++B)) (hne:A++B≠[]) : ClosedChain G (B++A) := by
  have hcy : Cycle.Chain G.Adj (A++B : List V) := by
    cases e:A++B with
    | nil => contradiction
    | cons a xs =>
      rw [e] at h
      exact (Cycle.chain_coe_cons _ _ _).mpr (closed_chain_append_head.mp h)
  have eq : ((A++B : List V):Cycle V)=(B++A : List V) := by
    exact Quotient.sound (List.isRotated_append)
  rw [eq] at hcy
  cases e:B++A with
  | nil =>
    have hlen : (B++A).length=0 := by rw [e]; rfl
    have hlen' : (A++B).length=0 := by simp only [List.length_append] at *; omega
    exact False.elim (hne (List.length_eq_zero_iff.mp hlen'))
  | cons a xs =>
    rw [e] at hcy
    exact closed_chain_append_head.mpr ((Cycle.chain_coe_cons _ _ _).mp hcy)

theorem split_run {T S : Type*} (xs:List (S⊕T)) :
    ∃ ps:List T,∃ tail:List (S⊕T),xs=ps.map Sum.inr++tail ∧ (tail=[] ∨ ∃ a ys,tail=Sum.inl a::ys) := by
  induction xs with
  | nil=>exact ⟨[],[],rfl,Or.inl rfl⟩
  | cons z xs ih =>
    cases z with
    | inl a => exact ⟨[],Sum.inl a::xs,rfl,Or.inr ⟨a,xs,rfl⟩⟩
    | inr b =>
      obtain ⟨ps,tail,hxs,hshape⟩:=ih
      exact ⟨b::ps,tail,by simp [hxs],hshape⟩

theorem pure_private_shape {T S : Type*} (xs:List (S⊕T)) (h:∀ a:S,Sum.inl a∉xs) :
    ∃ ps:List T,xs=ps.map Sum.inr := by
  obtain ⟨ps,tail,heq,ht⟩ := split_run xs
  rcases ht with rfl|⟨a,ys,rfl⟩
  · exact ⟨ps,by simpa using heq⟩
  · exact False.elim (h a (by simp [heq]))

theorem private_labels_nodup {G : SimpleGraph V} {x : W}
    (e:DirectedEdge G) (ps:List (DirectedEdge G × {w:W // w≠x}))
    (h : ∀ z∈ps,z.1=e) (hn : ps.Nodup) :
    (ps.map (fun q=>q.2.val)).Nodup := by
  rw [List.nodup_map_iff_inj_on]
  · intro a ha b hb he
    apply Prod.ext
    · exact (h a ha).trans (h b hb).symm
    · exact Subtype.ext he
  · exact hn


theorem network_private_labels {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} {hxy:x≠y}
    (ps:List (DirectedEdge G × {w:W // w≠x})) (hne:ps≠[])
    (hchain : (ps.map Sum.inr).IsChain (terminalGraph G L x y hxy).Adj) (hn : (ps.map (Sum.inr : _ → NetworkVertex G x)).Nodup) :
    ∃ e:DirectedEdge G, (∀ z∈ps,z.1=e) ∧
      (ps.map (fun q=>q.2.val)).IsChain (removedEdge L x y).Adj ∧
      (ps.map (fun q=>q.2.val)).Nodup := by
  cases ps with
  | nil=>contradiction
  | cons p ps =>
    rcases p with ⟨e,a⟩
    obtain ⟨hE,hC⟩ := network_private_run e a ps hchain
    have hAll:∀ z∈(e,a)::ps,z.1=e := by
      intro z hz
      rcases List.mem_cons.mp hz with rfl|hz
      · rfl
      · exact hE z hz
    refine ⟨e,hAll,hC,private_labels_nodup e _ hAll ?_⟩
    exact List.Nodup.of_map _ hn
end
end H67

#print axioms H67.closed_chain_append_head
#print axioms H67.closed_rotate
#print axioms H67.split_run
#print axioms H67.pure_private_shape
#print axioms H67.private_labels_nodup
#print axioms H67.network_private_labels
