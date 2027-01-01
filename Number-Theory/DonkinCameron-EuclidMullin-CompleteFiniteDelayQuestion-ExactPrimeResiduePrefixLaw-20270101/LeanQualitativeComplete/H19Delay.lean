import H19Positive
import Mathlib.NumberTheory.PrimesCongruentOne
namespace DonkinCameron
open Finset
theorem choose_targets_one_mod (B L:ℕ) :
    ∃ q:ℕ→ℕ,(∀ i < L,Nat.Prime (q i) ∧ B < q i ∧ q i≡1 [MOD primorial B]) ∧
      ∀ i j,i < j→j < L→q i < q j := by
  induction L with
  | zero =>
    exact ⟨fun _=>0,fun i hi=>by omega,fun i j hij hj=>by omega⟩
  | succ L ih =>
    obtain ⟨q,hq,hinc⟩:=ih
    let N:=B+∑ i∈range L,q i
    obtain ⟨r,hr,hprime,hmod⟩:=Nat.forall_exists_prime_gt_and_modEq N (primorial_pos B).ne' (Nat.coprime_one_left _)
    let q' : ℕ→ℕ:=fun i=>if i < L then q i else r
    refine ⟨q',?_ ,?_⟩
    · intro i hi
      by_cases hil:i < L
      · simpa [q',hil] using hq i hil
      · have hB:B ≤ N:=by dsimp [N];omega
        simpa [q',hil] using (show r.Prime ∧ B < r ∧ r≡1 [MOD primorial B] from ⟨hprime,lt_of_le_of_lt hB hr,hmod⟩)
    · intro i j hij hj
      have hiL:i < L:=by omega
      by_cases hjL:j < L
      · simpa [q',hiL,hjL] using hinc i j hij hjL
      · have H : q i≤∑ k∈range L,q k:=Finset.single_le_sum (fun k hk=>Nat.zero_le _) (mem_range.mpr hiL)
        have H':q i ≤ N:=by dsimp [N];omega
        simpa [q',hiL,hjL] using lt_of_le_of_lt H' hr
theorem target_mod_one_small {B q ℓ:ℕ} (hℓ:ℓ.Prime) (hℓB:ℓ≤B)
    (h:q≡1 [MOD primorial B]) : (q:ZMod ℓ)=1 := by
  have hd:ℓ∣primorial B:=(prime_dvd_primorial_iff hℓ).mpr (mem_smallPrimes.mpr ⟨hℓ,hℓB⟩)
  simpa using (ZMod.natCast_eq_natCast_iff q 1 ℓ).mpr (h.of_dvd hd)
theorem finite_delay_integer_cutoff (B L N:ℕ) :
    ∃ P>max B N,P.Prime ∧ P≠2 ∧ ∀ i < L,B < selected P i := by
  let D:=max (max B 2) (L+1)
  have hD2:2 ≤ D:=le_trans (le_max_right B 2) (le_max_left _ _)
  have hDL:L+1 ≤ D:=le_max_right _ _
  have hBD:B ≤ D:=le_trans (le_max_left B 2) (le_max_left _ _)
  obtain ⟨q,hq,hinc⟩:=choose_targets_one_mod D L
  let T:=D+∑ i∈range L,q i
  have hDT:D ≤ T:=by dsimp [T];omega
  have hqT:∀ i < L,q i ≤ T:=by
    intro i hi
    have H:=Finset.single_le_sum (f:=q) (fun k hk=>Nat.zero_le _) (mem_range.mpr hi)
    dsimp [T];omega
  have hprev:∀ ℓ,ℓ.Prime→ℓ≤D→∀ i < L,(targetProduct q i:ZMod ℓ)=2 := by
    intro ℓ hp hℓ i hi
    apply targetProduct_cast_two
    intro j hj
    exact target_mod_one_small hp hℓ (hq j (lt_trans hj hi)).2.2
  have H:=increasing_prefix_admissible hD2 hDL (fun i hi=>(hq i hi).1) (fun i hi=>(hq i hi).2.1) hinc hprev
  obtain ⟨P,hPgt,hP,hprefix⟩:=crt_prime_start (T:=T) (fun i hi=>⟨(hq i hi).1,hqT i hi⟩) (fun ℓ hp _=>H ℓ hp) N
  have hP2:2 < P := lt_of_le_of_lt (hD2.trans hDT) (lt_of_le_of_lt (le_max_left _ _) hPgt)
  refine ⟨P,?_ ,hP,ne_of_gt hP2,?_⟩
  · apply lt_of_le_of_lt _ hPgt
    exact max_le_max_right N (hBD.trans hDT)
  · intro i hi
    rw [hprefix i hi]
    exact lt_of_le_of_lt hBD (hq i hi).2.1
theorem finite_delay_original (B L N:ℕ) :
    ∃ P>max B N,P.Prime ∧ originalTerm P 1=2 ∧
       (∀ i < L,B < originalTerm P (i+2)) := by
  obtain ⟨P,hPgt,hP,hP2,hsel⟩:=finite_delay_integer_cutoff B L N
  have hodd:=hP.odd_of_ne_two hP2
  exact ⟨P,hPgt,hP,original_second hodd hP.pos,fun i hi=>by rw [originalTerm_shift hodd hP.pos];exact hsel i hi⟩
theorem finite_delay_infinite (B L:ℕ) :
    {P:ℕ | P.Prime ∧ B < P ∧ originalTerm P 1=2 ∧ (∀ i < L,B < originalTerm P (i+2))}.Infinite := by
  rw [Set.infinite_iff_exists_gt]
  intro N
  obtain ⟨P,hPgt,hP,h2,hsel⟩:=finite_delay_original B L N
  exact ⟨P,⟨hP,lt_of_le_of_lt (le_max_left _ _) hPgt,h2,hsel⟩,lt_of_le_of_lt (le_max_right _ _) hPgt⟩
theorem finite_delay_any_forbidden (S:Finset ℕ) (hS:2∉S) (L:ℕ) :
    {P:ℕ | P.Prime ∧ ∀ i < L+2,originalTerm P i∉S}.Infinite := by
  classical
  let B := ∑ s∈S,s
  have hB : ∀ s∈S,s ≤ B:=fun s hs=>Finset.single_le_sum (f:=fun x:ℕ=>x) (fun x hx=>Nat.zero_le _) hs
  apply (finite_delay_infinite B L).mono
  intro P hP
  refine ⟨hP.1,?_⟩
  intro i hi
  by_contra hm
  have H:=hB _ hm
  by_cases h0:i=0
  · subst i;exact (not_le_of_gt hP.2.1) H
  · by_cases h1:i=1
    · subst i;exact hS (hP.2.2.1 ▸ hm)
    · have he:i=i-2+2:=by omega
      rw [he] at H
      exact (not_le_of_gt (hP.2.2.2 (i-2) (by omega))) H
end DonkinCameron

#print axioms DonkinCameron.choose_targets_one_mod
#print axioms DonkinCameron.target_mod_one_small
#print axioms DonkinCameron.finite_delay_integer_cutoff
#print axioms DonkinCameron.finite_delay_original
#print axioms DonkinCameron.finite_delay_infinite
#print axioms DonkinCameron.finite_delay_any_forbidden
