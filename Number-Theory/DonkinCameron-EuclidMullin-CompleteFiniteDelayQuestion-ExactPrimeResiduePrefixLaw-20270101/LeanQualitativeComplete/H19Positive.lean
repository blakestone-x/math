import H19CRT
import Mathlib.Algebra.BigOperators.Field
namespace DonkinCameron
open Finset
theorem targetProduct_cast_two {q:ℕ→ℕ} {i ℓ:ℕ} (h:∀ j < i,(q j:ZMod ℓ)=1) :
    (targetProduct q i:ZMod ℓ)=2 := by
  unfold targetProduct
  push_cast
  rw [Finset.prod_congr rfl (fun j hj=>h j (mem_range.mp hj))]
  simp
theorem targetProduct_dvd_two (q:ℕ→ℕ) (i:ℕ) : 2∣targetProduct q i := by unfold targetProduct; exact dvd_mul_right _ _
theorem target_dvd_of_earlier {q:ℕ→ℕ} {i j:ℕ} (h:j < i) : q j∣targetProduct q i := by
  unfold targetProduct
  exact dvd_mul_of_dvd_right (Finset.dvd_prod_of_mem q (mem_range.mpr h)) _
theorem targetProduct_nonzero_at_target {q:ℕ→ℕ} {L:ℕ}
    (hprime:∀ i < L,Nat.Prime (q i)) (hgt:∀ i < L,2 < q i)
    (hinc:∀ i j,i < j→j < L→q i < q j) {j:ℕ} (hj:j < L) :
    (targetProduct q j:ZMod (q j))≠0 := by
  intro H
  have hd: q j∣targetProduct q j := (ZMod.natCast_eq_zero_iff _ _).mp H
  unfold targetProduct at hd
  rcases (hprime j hj).dvd_mul.mp hd with hd|hd
  · exact (not_le_of_gt (hgt j hj)) (Nat.le_of_dvd (by decide) hd)
  · rw [(hprime j hj).prime.dvd_finset_prod_iff q] at hd
    obtain ⟨i,hi,hdiv⟩:=hd
    have hij:=mem_range.mp hi
    exact (not_le_of_gt (hinc i j hij hj)) (Nat.le_of_dvd (hprime i (lt_trans hij hj)).pos hdiv)
theorem target_has_allowed {q:ℕ→ℕ} {L:ℕ}
    (hprime:∀ i < L,Nat.Prime (q i)) (hgt:∀ i < L,2 < q i)
    (hinc:∀ i j,i < j→j < L→q i < q j) {j:ℕ} (hj:j < L) :
    ∃ r:ZMod (q j),LocalAllowed q L (q j) r := by
  letI : Fact (Nat.Prime (q j)) := ⟨hprime j hj⟩
  let a : ZMod (q j) := targetProduct q j
  have ha:a≠0:=targetProduct_nonzero_at_target hprime hgt hinc hj
  refine ⟨-a⁻¹,neg_ne_zero.mpr (inv_ne_zero ha),?_⟩
  intro i hi
  constructor
  · intro he
    have hij:i=j := by
      rcases lt_trichotomy i j with h|h|h
      · exact False.elim ((hinc i j h hj).ne he)
      · exact h
      · exact False.elim ((hinc j i h hi).ne he.symm)
    subst i
    change -a⁻¹*a+1=0
    rw [neg_mul,inv_mul_cancel₀ ha]
    ring
  · intro hlt
    have hij : j < i := by
      rcases lt_trichotomy j i with h|h|h
      · exact h
      · subst i; exact (lt_irrefl _ hlt).elim
      · exact (lt_asymm (hinc i j h hj) hlt).elim
    have hzero:(targetProduct q i:ZMod (q j))=0:=(ZMod.natCast_eq_zero_iff _ _).mpr (target_dvd_of_earlier hij)
    rw [hzero,mul_zero,zero_add]
    exact one_ne_zero
theorem small_prime_allowed {q:ℕ→ℕ} {L B ℓ:ℕ}
    (hℓ:Nat.Prime ℓ) (hℓB:ℓ≤B) (hgt:∀ i < L,B < q i)
    (hprev:∀ i < L,(targetProduct q i:ZMod ℓ)=2) :
    LocalAllowed q L ℓ (-1:ZMod ℓ) := by
  letI : Fact ℓ.Prime := ⟨hℓ⟩
  refine ⟨neg_ne_zero.mpr one_ne_zero,?_⟩
  intro i hi
  constructor
  · intro he; exact ((not_le_of_gt (hgt i hi)) (he ▸ hℓB)).elim
  · intro hlt
    rw [hprev i hi]
    have H : (-1:ZMod ℓ)*2+1=-1 := by ring
    rw [H]
    exact neg_ne_zero.mpr one_ne_zero
theorem large_nontarget_allowed {q:ℕ→ℕ} {L ℓ:ℕ} (hℓ:Nat.Prime ℓ)
    (hsize:L+1<ℓ) (hn:∀ i < L,q i≠ℓ) :
    ∃ r:ZMod ℓ,LocalAllowed q L ℓ r := by
  letI : Fact ℓ.Prime := ⟨hℓ⟩
  letI : NeZero ℓ := ⟨hℓ.ne_zero⟩
  classical
  let bad : Finset (ZMod ℓ) := insert 0 ((univ : Finset (Fin L)).image (fun i=>-((targetProduct q i.val:ZMod ℓ)⁻¹)))
  have hcard : bad.card ≤ L+1 := by
    unfold bad
    exact (card_insert_le _ _).trans (by
      have h:=card_image_le (s:=(univ : Finset (Fin L))) (f:=fun i=>-((targetProduct q i.val:ZMod ℓ)⁻¹))
      rw [card_univ,Fintype.card_fin] at h
      omega)
  have h : bad.card < (univ:Finset (ZMod ℓ)).card := by
    rw [card_univ,ZMod.card]
    omega
  obtain ⟨r,hr⟩ : ∃ r:ZMod ℓ,r∉bad := by
    by_contra! hn
    exact (not_le_of_gt h) (Finset.card_le_card (fun x hx=>hn x))
  have hr0:r≠0:=fun he=>hr (he ▸ Finset.mem_insert_self _ _)
  refine ⟨r,hr0,?_⟩
  intro i hi
  constructor
  · intro he; exact (hn i hi he).elim
  · intro hlt he
    let Q:ZMod ℓ:=targetProduct q i
    change r*Q+1=0 at he
    have hQ:Q≠0:=by intro H;rw [H,mul_zero,zero_add] at he;exact one_ne_zero he
    have hmul:r*Q=-1:=eq_neg_of_add_eq_zero_left he
    have heq:r= -Q⁻¹ := by
      calc
        r=r*Q*Q⁻¹:=by rw [mul_assoc,mul_inv_cancel₀ hQ,mul_one]
        _= -Q⁻¹:=by rw [hmul,neg_one_mul]
    apply hr
    apply Finset.mem_insert_of_mem
    apply Finset.mem_image.mpr
    exact ⟨⟨i,hi⟩,Finset.mem_univ _,heq.symm⟩
theorem increasing_prefix_admissible {q:ℕ→ℕ} {L B:ℕ}
    (hB:2 ≤ B) (hBL:L+1 ≤ B)
    (hprime:∀ i < L,Nat.Prime (q i)) (hgt:∀ i < L,B < q i)
    (hinc:∀ i j,i < j→j < L→q i < q j)
    (hprev:∀ ℓ, Nat.Prime ℓ→ℓ≤B→∀ i < L,(targetProduct q i:ZMod ℓ)=2) :
    ∀ ℓ,Nat.Prime ℓ→∃ r:ZMod ℓ,LocalAllowed q L ℓ r := by
  intro ℓ hp
  by_cases hℓ:ℓ≤B
  · exact ⟨-1,small_prime_allowed hp hℓ hgt (hprev ℓ hp hℓ)⟩
  · by_cases ht:∃ i < L,q i=ℓ
    · obtain ⟨i,hi,rfl⟩:=ht
      exact target_has_allowed hprime (fun i hi=>lt_of_le_of_lt hB (hgt i hi)) hinc hi
    · exact large_nontarget_allowed hp (by omega) (fun i hi he=>ht ⟨i,hi,he⟩)
end DonkinCameron

#print axioms DonkinCameron.targetProduct_cast_two
#print axioms DonkinCameron.targetProduct_dvd_two
#print axioms DonkinCameron.target_dvd_of_earlier
#print axioms DonkinCameron.targetProduct_nonzero_at_target
#print axioms DonkinCameron.target_has_allowed
#print axioms DonkinCameron.small_prime_allowed
#print axioms DonkinCameron.large_nontarget_allowed
#print axioms DonkinCameron.increasing_prefix_admissible
