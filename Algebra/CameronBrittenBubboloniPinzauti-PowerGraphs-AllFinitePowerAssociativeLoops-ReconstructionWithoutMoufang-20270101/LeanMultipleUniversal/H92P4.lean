import H92Bundle
namespace CameronH92
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V] (P:CyclicIncidence V)
def InducedP4:Prop:=
  ∃ x y z w:V,Adj P x y∧Adj P y z∧Adj P z w∧¬Adj P x z∧¬Adj P x w∧¬Adj P y w
theorem primary_ancestors_comparable {p:ℕ} (hp:Primary P p) {x y z:V}
    (hy:P.C y⊆P.C x) (hz:P.C z⊆P.C x):Adj P y z := by
  have hym: y∈P.C x:=(P.mem_iff_subset x y).mpr hy
  have hzm: z∈P.C x:=(P.mem_iff_subset x z).mpr hz
  exact (le_total (Depth P p y) (Depth P p z)).elim
    (fun h=>Or.inl ((primary_ancestor P hp hym hzm).mpr h))
    (fun h=>Or.inr ((primary_ancestor P hp hzm hym).mpr h))
theorem primary_no_inducedP4 {p:ℕ} (hp:Primary P p):¬InducedP4 P := by
  rintro ⟨x,y,z,w,hxy,hyz,hzw,hxz,_,hyw⟩
  rcases hxy with hxy|hxy
  · rcases hyz with hyz|hyz
    · exact hxz (Or.inl (hxy.trans hyz))
    · exact hxz (primary_ancestors_comparable P hp hxy hyz)
  · rcases hyz with hyz|hyz
    · rcases hzw with hzw|hzw
      · exact hyw (Or.inl (hyz.trans hzw))
      · exact hyw (primary_ancestors_comparable P hp hyz hzw)
    · exact hxz (Or.inr (hyz.trans hxy))
def DivAdj (a b:ℕ):Prop:=a∣b∨b∣a
def DivP4 (n:ℕ):Prop:=
  ∃ a b c d:ℕ,(0<a∧0<b∧0<c∧0<d)∧(a∣n∧b∣n∧c∣n∧d∣n)∧
    DivAdj a b∧DivAdj b c∧DivAdj c d∧¬DivAdj a c∧¬DivAdj a d∧¬DivAdj b d
theorem divisor_P4_realized {x:V} (h:DivP4 (ord P x)):InducedP4 P := by
  obtain ⟨a,b,c,d,⟨ha,hb,hc,hd⟩,⟨ha',hb',hc',hd'⟩,hab,hbc,hcd,hac,had,hbd⟩:=h
  obtain ⟨u,hu,hoa⟩:=P.divisor_realized x a ha ha'
  obtain ⟨v,hv,hob⟩:=P.divisor_realized x b hb hb'
  obtain ⟨w,hw,hoc⟩:=P.divisor_realized x c hc hc'
  obtain ⟨t,ht,hod⟩:=P.divisor_realized x d hd hd'
  change ord P u=a at hoa
  change ord P v=b at hob
  change ord P w=c at hoc
  change ord P t=d at hod
  refine ⟨u,v,w,t,?_,?_,?_,?_,?_,?_⟩
  · rw [adj_inside_iff P hu hv,hoa,hob];exact hab
  · rw [adj_inside_iff P hv hw,hob,hoc];exact hbc
  · rw [adj_inside_iff P hw ht,hoc,hod];exact hcd
  · rw [adj_inside_iff P hu hw,hoa,hoc];exact hac
  · rw [adj_inside_iff P hu ht,hoa,hod];exact had
  · rw [adj_inside_iff P hv ht,hob,hod];exact hbd
theorem distinct_primes_incomparable {p q:ℕ} (hp:p.Prime) (hq:q.Prime) (hne:p≠q):
    ¬DivAdj p q := by
  rintro (h|h)
  · exact hne ((Nat.prime_dvd_prime_iff_eq hp hq).mp h)
  · exact hne ((Nat.prime_dvd_prime_iff_eq hq hp).mp h).symm
theorem prime_not_dvd_mul {p q r:ℕ} (hp:p.Prime) (hq:q.Prime) (hr:r.Prime)
    (hpq:p≠q) (hpr:p≠r):¬p∣q*r := by
  intro h
  rcases hp.dvd_mul.mp h with h|h
  · exact hpq ((Nat.prime_dvd_prime_iff_eq hp hq).mp h)
  · exact hpr ((Nat.prime_dvd_prime_iff_eq hp hr).mp h)
theorem three_prime_divisor_P4 {n p q r:ℕ} (hp:p.Prime) (hq:q.Prime) (hr:r.Prime)
    (hpq:p≠q) (hpr:p≠r) (hqr:q≠r) (hpN:p∣n) (hqN:q∣n) (hrN:r∣n):
    DivP4 n := by
  have hpqN:=((Nat.coprime_primes hp hq).mpr hpq).mul_dvd_of_dvd_of_dvd hpN hqN
  have hqrN:=((Nat.coprime_primes hq hr).mpr hqr).mul_dvd_of_dvd_of_dvd hqN hrN
  refine ⟨p,p*q,q,q*r,⟨hp.pos,Nat.mul_pos hp.pos hq.pos,hq.pos,Nat.mul_pos hq.pos hr.pos⟩,
    ⟨hpN,hpqN,hqN,hqrN⟩,Or.inl (dvd_mul_right _ _),Or.inr (dvd_mul_left _ _),
    Or.inl (dvd_mul_right _ _),distinct_primes_incomparable hp hq hpq,?_,?_⟩
  · rintro (h|h)
    · exact prime_not_dvd_mul hp hq hr hpq hpr h
    · exact distinct_primes_incomparable hp hq hpq (Or.inr ((dvd_mul_right q r).trans h))
  · rintro (h|h)
    · exact prime_not_dvd_mul hp hq hr hpq hpr ((dvd_mul_right p q).trans h)
    · exact prime_not_dvd_mul hr hp hq hpr.symm hqr.symm ((dvd_mul_left r q).trans h)
theorem squared_prime_divisor_P4 {n p q:ℕ} (hp:p.Prime) (hq:q.Prime) (hne:p≠q)
    (hpN:p^2∣n) (hqN:q∣n):DivP4 n := by
  have hpN':p∣n:=(dvd_pow_self p (by decide : 2≠0)).trans hpN
  have hpqN:=((Nat.coprime_primes hp hq).mpr hne).mul_dvd_of_dvd_of_dvd hpN' hqN
  refine ⟨p^2,p,p*q,q,⟨pow_pos hp.pos _,hp.pos,Nat.mul_pos hp.pos hq.pos,hq.pos⟩,
    ⟨hpN,hpN',hpqN,hqN⟩,Or.inr (dvd_pow_self _ (by decide)),
    Or.inl (dvd_mul_right _ _),Or.inr (dvd_mul_left _ _),?_,?_,distinct_primes_incomparable hp hq hne⟩
  · rintro (h|h)
    · rw [pow_two] at h
      exact hne ((Nat.prime_dvd_prime_iff_eq hp hq).mp ((Nat.mul_dvd_mul_iff_left hp.pos).mp h))
    · exact hne ((Nat.prime_dvd_prime_iff_eq hq hp).mp (hq.dvd_of_dvd_pow ((dvd_mul_left q p).trans h))).symm
  · rintro (h|h)
    · exact hne ((Nat.prime_dvd_prime_iff_eq hp hq).mp ((dvd_pow_self p (by decide : 2≠0)).trans h))
    · exact hne ((Nat.prime_dvd_prime_iff_eq hq hp).mp (hq.dvd_of_dvd_pow h)).symm
theorem nonprimepower_divisor_classification {n:ℕ} (hn:1<n) (hpow:¬IsPrimePow n):
    DivP4 n∨∃ p q,p.Prime∧q.Prime∧p≠q∧n=p*q := by
  obtain ⟨p,hpM,q,hqM,hne⟩:=(Nat.not_isPrimePow_iff_nontrivial_of_two_le (by omega)).mp hpow
  have hp:=Nat.prime_of_mem_primeFactors hpM
  have hq:=Nat.prime_of_mem_primeFactors hqM
  have hpN:=Nat.dvd_of_mem_primeFactors hpM
  have hqN:=Nat.dvd_of_mem_primeFactors hqM
  by_cases H:∃ r,r.Prime∧r∣n∧r≠p∧r≠q
  · obtain ⟨r,hr,hrN,hrp,hrq⟩:=H
    exact Or.inl (three_prime_divisor_P4 hp hq hr hne hrp.symm hrq.symm hpN hqN hrN)
  · by_cases H2:p^2∣n
    · exact Or.inl (squared_prime_divisor_P4 hp hq hne H2 hqN)
    · by_cases H3:q^2∣n
      · exact Or.inl (squared_prime_divisor_P4 hq hp hne.symm H3 hpN)
      · right
        refine ⟨p,q,hp,hq,hne,?_⟩
        have hnp:n.factorization p=1:=by
          have h1:=hp.factorization_pos_of_dvd (by omega : n≠0) hpN
          have h2:¬2≤n.factorization p:=fun h=>H2 ((hp.pow_dvd_iff_le_factorization (by omega)).mpr h)
          omega
        have hnq:n.factorization q=1:=by
          have h1:=hq.factorization_pos_of_dvd (by omega : n≠0) hqN
          have h2:¬2≤n.factorization q:=fun h=>H3 ((hq.pow_dvd_iff_le_factorization (by omega)).mpr h)
          omega
        apply Nat.eq_of_factorization_eq (by omega) (Nat.mul_ne_zero hp.ne_zero hq.ne_zero)
        intro r
        rw [Nat.factorization_mul hp.ne_zero hq.ne_zero,hp.factorization,hq.factorization,Finsupp.add_apply]
        by_cases hrp:r=p
        · subst r;simp [hnp,hne]
        · by_cases hrq:r=q
          · subst r;simp [hnq,hne.symm]
          · have hz:n.factorization r=0:=by
              by_cases hr:r.Prime
              · exact Nat.factorization_eq_zero_of_not_dvd (fun hd=>H ⟨r,hr,hd,hrp,hrq⟩)
              · exact Nat.factorization_eq_zero_of_not_prime _ hr
            simp [hz,hrp,hrq]
end CameronH92

#print axioms CameronH92.InducedP4
#print axioms CameronH92.primary_ancestors_comparable
#print axioms CameronH92.primary_no_inducedP4
#print axioms CameronH92.DivAdj
#print axioms CameronH92.DivP4
#print axioms CameronH92.divisor_P4_realized
#print axioms CameronH92.distinct_primes_incomparable
#print axioms CameronH92.prime_not_dvd_mul
#print axioms CameronH92.three_prime_divisor_P4
#print axioms CameronH92.squared_prime_divisor_P4
#print axioms CameronH92.nonprimepower_divisor_classification
