import H92P4
namespace CameronH92
open Finset Relation
variable {V:Type*} [Fintype V] [DecidableEq V] (P:CyclicIncidence V)
theorem pq_divisor_cases {p q d:ℕ} (hp:p.Prime) (hq:q.Prime) (hd:d∣p*q):
    d=1∨d=p∨d=q∨d=p*q := by
  obtain ⟨a,b,ha,hb,rfl⟩:=Nat.dvd_mul.mp hd
  rcases (Nat.dvd_prime hp).mp ha with rfl|rfl <;>
    rcases (Nat.dvd_prime hq).mp hb with rfl|rfl <;> simp
theorem single_cyclic_order_cases {x:V} (hx:P.C x=univ) {p q:ℕ}
    (hp:p.Prime) (hq:q.Prime) (ho:ord P x=p*q) (z:V):
    ord P z=1∨ord P z=p∨ord P z=q∨ord P z=p*q := by
  have hs:P.C z⊆P.C x:=by rw [hx];exact subset_univ _
  exact pq_divisor_cases hp hq (ho ▸ ord_dvd P hs)
theorem cyclic_pq_universal_iff {x:V} (hx:P.C x=univ) {p q:ℕ}
    (hp:p.Prime) (hq:q.Prime) (hne:p≠q) (ho:ord P x=p*q) (z:V):
    Universal P z↔ord P z=1∨ord P z=p*q := by
  constructor
  · intro hu
    rcases single_cyclic_order_cases P hx hp hq ho z with h|h|h|h
    · exact Or.inl h
    · obtain ⟨w,hw,hwq⟩:=P.divisor_realized x q hq.pos (by rw [←ord,ho];exact dvd_mul_left _ _)
      have ha:=hu w
      have H:DivAdj (ord P z) (ord P w):=ha.elim
        (fun H=>Or.inl (ord_dvd P H)) (fun H=>Or.inr (ord_dvd P H))
      change ord P w=q at hwq
      rw [h,hwq] at H
      exact (distinct_primes_incomparable hp hq hne H).elim
    · obtain ⟨w,hw,hwp⟩:=P.divisor_realized x p hp.pos (by rw [←ord,ho];exact dvd_mul_right _ _)
      have ha:=hu w
      have H:DivAdj (ord P z) (ord P w):=ha.elim
        (fun H=>Or.inl (ord_dvd P H)) (fun H=>Or.inr (ord_dvd P H))
      change ord P w=p at hwp
      rw [h,hwp] at H
      exact (distinct_primes_incomparable hq hp hne.symm H).elim
    · exact Or.inr h
  · rintro (h|h)
    · have he: z=P.e:=(ord_one_iff P z).mp h
      rw [he];exact identity_universal P
    · have hs:P.C z⊆P.C x:=by rw [hx];exact subset_univ _
      have he:P.C z=P.C x:=Finset.eq_of_subset_of_card_le hs (by change ord P x≤ord P z;rw [ho,h])
      intro w
      exact Or.inr (by rw [he,hx];exact subset_univ _)
theorem cyclic_pq_universal_size {x:V} (hx:P.C x=univ) {p q:ℕ}
    (hp:p.Prime) (hq:q.Prime) (hne:p≠q) (ho:ord P x=p*q):
    (UniversalVertices P).card=1+(p-1)*(q-1) := by
  have he:UniversalVertices P={P.e}∪GClass P x:=by
    ext z
    simp only [UniversalVertices,mem_filter,mem_univ,true_and,mem_union,mem_singleton,gclass_mem]
    rw [cyclic_pq_universal_iff P hx hp hq hne ho,ord_one_iff]
    constructor
    · rintro (h|h)
      · exact Or.inl h
      · right
        exact Finset.eq_of_subset_of_card_le (by rw [hx];exact subset_univ _)
          (by change ord P x≤ord P z;rw [ho,h])
    · rintro (h|h)
      · exact Or.inl h
      · right
        change (P.C z).card=p*q
        rw [h,←ord,ho]
  have hdis:Disjoint {P.e} (GClass P x):=Finset.disjoint_singleton_left.mpr (by
    rw [gclass_mem]
    intro he
    have H:ord P P.e=ord P x:=by unfold ord;rw [he]
    rw [ord_identity,ho] at H
    nlinarith [hp.two_le,hq.two_le])
  rw [he,Finset.card_union_of_disjoint hdis,Finset.card_singleton,gclass_card,ho,
    Nat.totient_mul ((Nat.coprime_primes hp hq).mpr hne),Nat.totient_prime hp,Nat.totient_prime hq]
def AfterUniversalEdge (x y:V):Prop:=¬Universal P x∧¬Universal P y∧Adj P x y
def AfterUniversalReach (x y:V):Prop:=ReflTransGen (AfterUniversalEdge P) x y
noncomputable def AfterUniversalComponent (x:V):Finset V:=
  open Classical in univ.filter (AfterUniversalReach P x)
def BadComponent:Prop:=∃ x,¬Universal P x∧¬(UniversalVertices P).card∣ (AfterUniversalComponent P x).card
theorem cyclic_pq_residual_order {x:V} (hx:P.C x=univ) {p q:ℕ}
    (hp:p.Prime) (hq:q.Prime) (hne:p≠q) (ho:ord P x=p*q) {z:V} (hz:¬Universal P z):
    ord P z=p∨ord P z=q := by
  have H:¬(ord P z=1∨ord P z=p*q):=fun h=>hz ((cyclic_pq_universal_iff P hx hp hq hne ho z).mpr h)
  rcases single_cyclic_order_cases P hx hp hq ho z with h|h|h|h
  · exact (H (Or.inl h)).elim
  · exact Or.inl h
  · exact Or.inr h
  · exact (H (Or.inr h)).elim
theorem cyclic_pq_component {x:V} (hx:P.C x=univ) {p q:ℕ}
    (hp:p.Prime) (hq:q.Prime) (hne:p≠q) (ho:ord P x=p*q) {z:V} (hz:¬Universal P z):
    AfterUniversalComponent P z=GClass P z := by
  ext w
  rw [gclass_mem]
  classical
  simp only [AfterUniversalComponent,mem_filter,mem_univ,true_and]
  constructor
  · intro hr
    have H:ord P z=ord P w:=by
      induction hr with
      | refl=>rfl
      | tail _ e ih=>
        obtain ⟨hu,hv,ha⟩:=e
        have H1:=cyclic_pq_residual_order P hx hp hq hne ho hu
        have H2:=cyclic_pq_residual_order P hx hp hq hne ho hv
        have HD:DivAdj _ _:=ha.elim (fun h=>Or.inl (ord_dvd P h)) (fun h=>Or.inr (ord_dvd P h))
        rcases H1 with H1|H1 <;> rcases H2 with H2|H2
        · exact ih.trans (H1.trans H2.symm)
        · rw [H1,H2] at HD
          exact (distinct_primes_incomparable hp hq hne HD).elim
        · rw [H1,H2] at HD
          exact (distinct_primes_incomparable hq hp hne.symm HD).elim
        · exact ih.trans (H1.trans H2.symm)
    exact P.unique_order_inside x w z (by rw [hx];simp) (by rw [hx];simp) H.symm
  · intro h
    have ht:=equal_C_twin P h
    have hw:¬Universal P w:=fun H=>hz (fun u=>(ht u).mp (H u))
    exact ReflTransGen.single ⟨hz,hw,Or.inl h.symm.subset⟩
theorem cyclic_pq_bad_component {x:V} (hx:P.C x=univ) {p q:ℕ}
    (hp:p.Prime) (hq:q.Prime) (hne:p≠q) (ho:ord P x=p*q):BadComponent P := by
  obtain ⟨z,hz,hord⟩:=P.divisor_realized x p hp.pos (by rw [←ord,ho];exact dvd_mul_right _ _)
  change ord P z=p at hord
  have hnu:¬Universal P z:=by
    rw [cyclic_pq_universal_iff P hx hp hq hne ho,hord]
    intro h
    rcases h with h|h
    · exact hp.ne_one h
    · nlinarith [hp.two_le,hq.two_le]
  refine ⟨z,hnu,?_⟩
  rw [cyclic_pq_universal_size P hx hp hq hne ho,cyclic_pq_component P hx hp hq hne ho hnu,gclass_card,hord,Nat.totient_prime hp]
  intro h
  have H:=Nat.le_of_dvd (show 0<p-1 by have:=hp.two_le;omega) h
  have H':1≤q-1:=by have:=hq.two_le;omega
  have H'':p-1≤(p-1)*(q-1):=by nth_rw 1 [←mul_one (p-1)];exact Nat.mul_le_mul_left _ H'
  omega
theorem primary_no_bad_component {p:ℕ} (hp:Primary P p):¬BadComponent P := by
  classical
  obtain ⟨hi,hhi,he,hcard⟩:=primary_universal_path P hp
  have H:∀ z,¬Universal P z↔StrictDesc P hi z := by
    intro z
    have H1:Universal P z↔z∈P.C hi:=by
      rw [←he]
      simp [UniversalVertices]
    rw [H1]
    constructor
    · intro hn
      have h:=hhi z
      rcases h with h|h
      · exact ⟨h,fun H=>hn (H ▸ P.self_mem z)⟩
      · exact (hn (h (P.self_mem z))).elim
    · intro h hz
      exact h.2 (Finset.Subset.antisymm h.1 ((P.mem_iff_subset hi z).mp hz))
  rintro ⟨z,hz,hbad⟩
  obtain ⟨child,hchild,hbranch⟩:=first_child_exists P hp ((H z).mp hz)
  have hR:AfterUniversalEdge P=ResidualEdge P hi:=by
    funext u v
    exact propext (by unfold AfterUniversalEdge ResidualEdge;rw [H,H])
  have heq:AfterUniversalComponent P z=BranchSet P child:=by
    ext y
    simp only [AfterUniversalComponent,BranchSet,mem_filter,mem_univ,true_and,AfterUniversalReach,hR]
    exact residual_reach_same_branch P hp hchild hbranch
  exact hbad (by rw [hcard,heq];exact component_size_multiple_parent P hp hchild)
theorem noncomplete_multiple_universal_detector {x:V}
    (hx:x≠P.e) (hu:Universal P x) (hn:¬Complete P):
    (InducedP4 P∨BadComponent P)↔(∃ y,P.C y=univ∧¬IsPrimePow (ord P y)) := by
  constructor
  · intro hg
    rcases multiple_universal_dichotomy P hu hx with ⟨y,hy⟩|⟨p,hp⟩
    · refine ⟨y,hy,?_⟩
      intro hPow
      obtain ⟨p,r,hp,hr,he⟩:=(isPrimePow_nat_iff _).mp hPow
      apply hn
      intro a b
      have ha:a∈P.C y:=by rw [hy];simp
      have hb:b∈P.C y:=by rw [hy];simp
      have hda:=ord_dvd P ((P.mem_iff_subset y a).mp ha)
      have hdb:=ord_dvd P ((P.mem_iff_subset y b).mp hb)
      rw [←he] at hda hdb
      obtain ⟨i,_,hi⟩:=primepow_divisor hp (ord_pos P a) hda
      obtain ⟨j,_,hj⟩:=primepow_divisor hp (ord_pos P b) hdb
      rw [adj_inside_iff P ha hb,hi,hj]
      exact (le_total i j).elim (fun h=>Or.inl (pow_dvd_pow p h)) (fun h=>Or.inr (pow_dvd_pow p h))
    · exact hg.elim (fun h=>(primary_no_inducedP4 P hp h).elim) (fun h=>(primary_no_bad_component P hp h).elim)
  · rintro ⟨y,hy,hpow⟩
    have h1:1<ord P y:=by
      have hp:=ord_pos P y
      by_contra! H
      have h:ord P y=1:=by omega
      have he:y=P.e:=(ord_one_iff P y).mp h
      subst y
      have Hx:x∈P.C P.e:=by rw [hy];simp
      rw [P.identity_singleton,mem_singleton] at Hx
      exact hx Hx
    rcases nonprimepower_divisor_classification h1 hpow with h|⟨p,q,hp,hq,hne,ho⟩
    · exact Or.inl (divisor_P4_realized P h)
    · exact Or.inr (cyclic_pq_bad_component P hy hp hq hne ho)
end CameronH92

#print axioms CameronH92.pq_divisor_cases
#print axioms CameronH92.single_cyclic_order_cases
#print axioms CameronH92.cyclic_pq_universal_iff
#print axioms CameronH92.cyclic_pq_universal_size
#print axioms CameronH92.AfterUniversalEdge
#print axioms CameronH92.AfterUniversalReach
#print axioms CameronH92.AfterUniversalComponent
#print axioms CameronH92.BadComponent
#print axioms CameronH92.cyclic_pq_residual_order
#print axioms CameronH92.cyclic_pq_component
#print axioms CameronH92.cyclic_pq_bad_component
#print axioms CameronH92.primary_no_bad_component
#print axioms CameronH92.noncomplete_multiple_universal_detector
