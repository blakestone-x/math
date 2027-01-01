import H110SCC
namespace CameronH110
open Relation Finset
variable {α:Type*}
instance sccOrder (R:α→α→Prop):PartialOrder (SCC R) where
  le p q:=Reach R p.out q.out
  le_refl _:=ReflTransGen.refl
  le_trans _ _ _ h1 h2:=h1.trans h2
  le_antisymm p q h1 h2:=by
    have H:compOf R p.out=compOf R q.out:=compOf_eq.mpr ⟨h1,h2⟩
    exact (Quotient.out_eq p).symm.trans (H.trans (Quotient.out_eq q))
theorem compOf_out (R:α→α→Prop) (p:SCC R):compOf R p.out=p:=Quotient.out_eq _
theorem compOf_le {R:α→α→Prop} {u v:α} :
    compOf R u≤compOf R v ↔ Reach R u v := by
  have hu:=compOf_eq.mp (compOf_out R (compOf R u))
  have hv:=compOf_eq.mp (compOf_out R (compOf R v))
  constructor
  · intro h
    change Reach R (compOf R u).out (compOf R v).out at h
    exact hu.2.trans (h.trans hv.1)
  · intro h
    exact hu.1.trans (h.trans hv.2)
theorem source_sink_distinct [Finite α] {R:α→α→Prop} (hn:¬Strong R) :
    ∃ a b:SCC R,a≠b∧(∀ p,p≤a→p=a)∧(∀ p,b≤p→p=b) := by
  classical
  letI:Fintype (SCC R):=Fintype.ofFinite _
  have H:∃ u v,¬Reach R u v:=by simpa [Strong] using hn
  obtain ⟨u,v,h⟩:=H
  have h':¬compOf R u≤compOf R v:=fun hle=>h (compOf_le.mp hle)
  obtain ⟨a,ha,hmin⟩:=Finset.exists_le_minimal (univ:Finset (SCC R)) (mem_univ (compOf R v))
  obtain ⟨b,hb,hmax⟩:=Finset.exists_le_maximal (univ:Finset (SCC R)) (mem_univ (compOf R u))
  refine ⟨a,b,?_,?_,?_⟩
  · intro he
    exact h' (hb.trans (he ▸ ha))
  · intro p hp
    exact le_antisymm hp (hmin.2 (mem_univ p) hp)
  · intro p hp
    exact le_antisymm (hmax.2 (mem_univ p) hp) hp
theorem initial_scc_bound [Fintype α] {R:α→α→Prop}
    (hn:¬Strong R) (hloop:∀u,¬R u u)
    (hdeg:∀ u,(∃ v,R u v)∧(∃ v,R v u)):
    sccCount R+2≤Fintype.card α∧∃ u v,u≠v∧Reach R u v∧Reach R v u := by
  classical
  obtain ⟨a,b,hab,hmin,hmax⟩:=source_sink_distinct hn
  obtain ⟨u,hu⟩:=(hdeg a.out).2
  obtain ⟨v,hv⟩:=(hdeg b.out).1
  have hua:u≠a.out:=fun he=>hloop a.out (he ▸ hu)
  have hvb:v≠b.out:=fun he=>hloop b.out (he ▸ hv)
  have huc:compOf R u=a:=hmin _ (by rw [←compOf_out R a];exact compOf_le.mpr (ReflTransGen.single hu))
  have hvc:compOf R v=b:=hmax _ (by rw [←compOf_out R b];exact compOf_le.mpr (ReflTransGen.single hv))
  have huv:u≠v:=fun he=>hab (huc.symm.trans (he ▸ hvc))
  let f:SCC R⊕Bool→α:=Sum.elim (fun p=>p.out) (fun c=>if c then u else v)
  have hf:Function.Injective f:=by
    intro x y he
    cases x with
    | inl p =>
      cases y with
      | inl q =>
        change p.out=q.out at he
        have H:p=q:=by rw [←compOf_out R p,←compOf_out R q,he]
        rw [H]
      | inr c =>
        cases c
        · change p.out=v at he
          have H:p=b:=by rw [←compOf_out R p,he,hvc]
          subst p
          exact (hvb he.symm).elim
        · change p.out=u at he
          have H:p=a:=by rw [←compOf_out R p,he,huc]
          subst p
          exact (hua he.symm).elim
    | inr c =>
      cases y with
      | inl q =>
        cases c
        · change v=q.out at he
          have H:q=b:=by rw [←compOf_out R q,←he,hvc]
          subst q
          exact (hvb he).elim
        · change u=q.out at he
          have H:q=a:=by rw [←compOf_out R q,←he,huc]
          subst q
          exact (hua he).elim
      | inr d =>
        cases c <;> cases d
        · rfl
        · exact (huv he.symm).elim
        · exact (huv he).elim
        · rfl
  have hc:=Nat.card_le_card_of_injective f hf
  have hbcard:Nat.card Bool=2:=by rw [Nat.card_eq_fintype_card];decide
  rw [Nat.card_sum,hbcard,Nat.card_eq_fintype_card] at hc
  have hs:compOf R u=compOf R a.out:=huc.trans (compOf_out R a).symm
  exact ⟨by simpa [sccCount,Nat.card_eq_fintype_card] using hc,u,a.out,hua,compOf_eq.mp hs⟩
theorem corrected_linear_bound [Fintype α] {S:Set (Equiv.Perm α)} (hp:PrimitiveGenerators S)
    {x y:α} (hxy:x≠y) (hn:4≤Fintype.card α):
    Strong (Edge S x y (2*Fintype.card α-4)) := by
  let n:=Fintype.card α
  let l:=n-1
  by_cases h:Strong (Edge S x y l)
  · exact strong_persists (by dsimp [l,n];omega) h
  · obtain ⟨hc,hnon⟩:=initial_scc_bound h (edge_no_loop hxy _) (degree_positive hp.1 x y)
    have H:=count_drop_iteration hp x y l hnon (n-3) (by dsimp [n] at *;omega)
    have he:l+(n-3)=2*n-4:=by dsimp [l];omega
    rwa [he] at H
theorem small_degree_bound [Fintype α] {S:Set (Equiv.Perm α)} (ht:TransitiveGenerators S)
    {x y:α} (hxy:x≠y) (hn:Fintype.card α≤3):
    Strong (Edge S x y (Fintype.card α-1)) := by
  by_contra h
  obtain ⟨hc,hnon⟩:=initial_scc_bound h (edge_no_loop hxy _) (degree_positive ht x y)
  have H:sccCount (Edge S x y (Fintype.card α-1))≤1:=by omega
  exact h (strong_of_count_le_one H)
end CameronH110

#print axioms CameronH110.sccOrder
#print axioms CameronH110.compOf_out
#print axioms CameronH110.compOf_le
#print axioms CameronH110.source_sink_distinct
#print axioms CameronH110.initial_scc_bound
#print axioms CameronH110.corrected_linear_bound
#print axioms CameronH110.small_degree_bound
