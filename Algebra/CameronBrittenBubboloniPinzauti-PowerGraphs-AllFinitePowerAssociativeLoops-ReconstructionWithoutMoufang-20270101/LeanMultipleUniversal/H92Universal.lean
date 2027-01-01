import H92Orient
namespace CameronH92
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V] (P:CyclicIncidence V)
def Complete:Prop:=∀ x y:V,Adj P x y
def SingleCyclic:Prop:=∃ x:V,P.C x=univ
def Primary (p:ℕ):Prop:=p.Prime∧∀ x:V,∃ r,ord P x=p^r
theorem complete_single_cyclic (h:Complete P):SingleCyclic P := by
  classical
  obtain ⟨x,_,hmax⟩:=Finset.exists_max_image (univ:Finset V) (ord P) ⟨P.e,mem_univ _⟩
  refine ⟨x,Finset.eq_univ_of_forall ?_⟩
  intro y
  exact (subset_of_adj_order P (h y x) (hmax y (mem_univ _))) (P.self_mem y)
theorem universal_all_primes {x y:V} (hu:Universal P x) (hx:x≠P.e)
    {q:ℕ} (hq:q.Prime) (hd:q∣ord P y):q∣ord P x := by
  obtain ⟨z,hz,ho⟩:=P.divisor_realized y q hq.pos hd
  change ord P z=q at ho
  rcases hu z with h|h
  · have H:ord P x∣q:=ho ▸ ord_dvd P h
    rcases (Nat.dvd_prime hq).mp H with H|H
    · exact (hx ((ord_one_iff P x).mp H)).elim
    · rw [H]
  · exact ho ▸ ord_dvd P h
theorem nonprimepower_universal_contains_primepowers {x z:V}
    (hu:Universal P x) (_hx:x≠P.e)
    (hn:¬∃ p r,p.Prime∧ord P x=p^r)
    (hz:∃ p r,p.Prime∧ord P z=p^r):
    P.C z⊆P.C x := by
  rcases hu z with h|h
  · obtain ⟨p,r,hp,hr⟩:=hz
    obtain ⟨j,_,hj⟩:=primepow_divisor hp (ord_pos P x) (hr ▸ ord_dvd P h)
    exact (hn ⟨p,j,hp,hj⟩).elim
  · exact h
theorem nonprimepower_universal_single_cyclic {x:V} (hu:Universal P x) (hx:x≠P.e)
    (hn:¬∃ p r,p.Prime∧ord P x=p^r):P.C x=univ := by
  apply Finset.eq_univ_of_forall
  intro y
  have hd:ord P y∣ord P x:=by
    apply (Nat.factorization_le_iff_dvd (ord_pos P y).ne' (ord_pos P x).ne').mp
    intro q
    by_cases hq:q.Prime
    · have hp:q^(ord P y).factorization q∣ord P y:=Nat.ordProj_dvd _ _
      obtain ⟨z,hz,ho⟩:=P.divisor_realized y (q^(ord P y).factorization q) (pow_pos hq.pos _) hp
      change ord P z=q^(ord P y).factorization q at ho
      have hs:=nonprimepower_universal_contains_primepowers P hu hx hn ⟨q,_,hq,ho⟩
      exact (hq.pow_dvd_iff_le_factorization (ord_pos P x).ne').mp (ho ▸ ord_dvd P hs)
    · rw [Nat.factorization_eq_zero_of_not_prime _ hq]
      exact Nat.zero_le _
  have hle:=Nat.le_of_dvd (ord_pos P x) hd
  exact (subset_of_adj_order P (adj_sym P (hu y)) hle) (P.self_mem y)
theorem primepower_universal_primary {x:V} (hu:Universal P x) (hx:x≠P.e)
    {p r:ℕ} (hp:p.Prime) (ho:ord P x=p^r):Primary P p := by
  refine ⟨hp,?_⟩
  intro y
  by_cases h1:ord P y=1
  · exact ⟨0,by simp [h1]⟩
  · have H:∀ q,q.Prime→q∣ord P y→q=p:=by
      intro q hq hd
      have H:=universal_all_primes P hu hx hq hd
      rw [ho] at H
      exact (Nat.prime_dvd_prime_iff_eq hq hp).mp (hq.dvd_of_dvd_pow H)
    obtain ⟨q,hq,hqd⟩:=Nat.exists_prime_and_dvd h1
    have hqp:=H q hq hqd
    subst q
    have hpPow:IsPrimePow (ord P y):=isPrimePow_iff_unique_prime_dvd.mpr
      ⟨p,⟨hq,hqd⟩,fun q h=>H q h.1 h.2⟩
    obtain ⟨q,t,hq',ht,hord⟩:=(isPrimePow_nat_iff _).mp hpPow
    have hqdiv:q∣ord P y:=by rw [←hord];exact dvd_pow_self _ ht.ne'
    have he:=H q hq' hqdiv
    subst q
    exact ⟨t,hord.symm⟩
theorem multiple_universal_dichotomy {x:V} (hu:Universal P x) (hx:x≠P.e):
    SingleCyclic P∨∃ p,Primary P p := by
  by_cases h:∃ p r,p.Prime∧ord P x=p^r
  · obtain ⟨p,r,hp,hr⟩:=h
    exact Or.inr ⟨p,primepower_universal_primary P hu hx hp hr⟩
  · exact Or.inl ⟨x,nonprimepower_universal_single_cyclic P hu hx h⟩
def Depth (p:ℕ) (x:V):ℕ:=(ord P x).factorization p
theorem primary_depth_order {p:ℕ} (hp:Primary P p) (x:V):
    ord P x=p^(Depth P p x) := by
  obtain ⟨r,hr⟩:=hp.2 x
  unfold Depth
  rw [hr,hp.1.factorization_pow]
  simp
theorem primary_depth_mono {p:ℕ} (hp:Primary P p) {x y:V} (hs:P.C x⊆P.C y):
    Depth P p x≤Depth P p y := by
  have H:=ord_le P hs
  rw [primary_depth_order P hp x,primary_depth_order P hp y] at H
  exact (pow_le_pow_iff_right₀ hp.1.one_lt).mp H
theorem primary_depth_zero_iff {p:ℕ} (hp:Primary P p) (x:V):Depth P p x=0↔x=P.e := by
  rw [←ord_one_iff P x,primary_depth_order P hp x]
  constructor
  · intro h;simp [h]
  · intro h
    by_contra hn
    have H:1<p^(Depth P p x):=by simpa using (pow_lt_pow_right₀ hp.1.one_lt (Nat.pos_of_ne_zero hn))
    omega
theorem primary_ancestor {p:ℕ} (hp:Primary P p) {x y z:V}
    (hy:y∈P.C x) (hz:z∈P.C x):
    P.C y⊆P.C z↔Depth P p y≤Depth P p z := by
  constructor
  · exact primary_depth_mono P hp
  · intro h
    apply (subset_inside_iff P hy hz).mpr
    rw [primary_depth_order P hp y,primary_depth_order P hp z]
    exact pow_dvd_pow p h
theorem primary_unique_subobject_at_depth {p:ℕ} (hp:Primary P p) (x:V) {r:ℕ}
    (hr:r≤Depth P p x):
    ∃! A:Finset V,(∃ y∈P.C x,A=P.C y)∧A.card=p^r := by
  have hd:p^r∣ord P x:=by rw [primary_depth_order P hp x];exact pow_dvd_pow p hr
  obtain ⟨y,hy,ho⟩:=P.divisor_realized x (p^r) (pow_pos hp.1.pos _) hd
  refine ⟨P.C y,⟨⟨y,hy,rfl⟩,ho⟩,?_⟩
  rintro A ⟨⟨z,hz,rfl⟩,hzcard⟩
  exact P.unique_order_inside x z y hz hy (hzcard.trans ho.symm)
end CameronH92

#print axioms CameronH92.Complete
#print axioms CameronH92.SingleCyclic
#print axioms CameronH92.Primary
#print axioms CameronH92.complete_single_cyclic
#print axioms CameronH92.universal_all_primes
#print axioms CameronH92.nonprimepower_universal_contains_primepowers
#print axioms CameronH92.nonprimepower_universal_single_cyclic
#print axioms CameronH92.primepower_universal_primary
#print axioms CameronH92.multiple_universal_dichotomy
#print axioms CameronH92.Depth
#print axioms CameronH92.primary_depth_order
#print axioms CameronH92.primary_depth_mono
#print axioms CameronH92.primary_depth_zero_iff
#print axioms CameronH92.primary_ancestor
#print axioms CameronH92.primary_unique_subobject_at_depth
