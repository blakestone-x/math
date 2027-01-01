import H19Core
import Mathlib.Data.Nat.ChineseRemainder
import Mathlib.Data.Nat.GCD.BigOperators
import Mathlib.Algebra.BigOperators.Associated
import Mathlib.NumberTheory.LSeries.PrimesInAP
namespace DonkinCameron
open Finset
def smallPrimes (T:ℕ) : Finset ℕ := (range (T+1)).filter Nat.Prime
theorem mem_smallPrimes {T p:ℕ} : p∈smallPrimes T ↔ Nat.Prime p∧p≤T := by
  simp [smallPrimes,and_comm]
def primorial (T:ℕ) : ℕ := ∏ ℓ∈smallPrimes T,ℓ
theorem primorial_pos (T:ℕ) : 0<primorial T := by
  unfold primorial
  exact Finset.prod_pos fun ℓ hℓ=>(mem_smallPrimes.mp hℓ).1.pos
theorem prime_dvd_primorial_iff {ℓ T:ℕ} (hℓ:Nat.Prime ℓ) :
    ℓ∣primorial T ↔ ℓ∈smallPrimes T := by
  unfold primorial
  rw [hℓ.prime.dvd_finset_prod_iff (fun x:ℕ=>x)]
  constructor
  · rintro ⟨q,hq,hd⟩
    rcases (Nat.dvd_prime (mem_smallPrimes.mp hq).1).mp hd with hh|hh
    · exact (hℓ.ne_one hh).elim
    · rwa [hh]
  · intro h
    exact ⟨ℓ,h,dvd_rfl⟩
theorem primes_pairwise_coprime (T:ℕ) : Set.Pairwise (smallPrimes T : Set ℕ) (fun x y=>Nat.Coprime x y) := by
  intro p hp q hq hne
  exact (mem_smallPrimes.mp hp).1.coprime_iff_not_dvd.mpr (fun hd=>by
    rcases (Nat.dvd_prime (mem_smallPrimes.mp hq).1).mp hd with H|H
    · exact (mem_smallPrimes.mp hp).1.ne_one H
    · exact hne H)
theorem crt_tuple_exists (T:ℕ) (r:∀ ℓ:{ℓ // ℓ∈smallPrimes T},ZMod ℓ.val) :
    ∃ a:ℕ,a<primorial T ∧ ∀ ℓ:{ℓ // ℓ∈smallPrimes T},(a:ZMod ℓ.val)=r ℓ := by
  classical
  let residues (ℓ:ℕ) : ℕ := if h:ℓ∈smallPrimes T then (r ⟨ℓ,h⟩).val else 0
  have hnon : ∀ ℓ∈smallPrimes T,id ℓ≠0 := fun ℓ hℓ=>(mem_smallPrimes.mp hℓ).1.ne_zero
  let a:=Nat.chineseRemainderOfFinset residues id (smallPrimes T) hnon (primes_pairwise_coprime T)
  refine ⟨a.val,Nat.chineseRemainderOfFinset_lt_prod residues id hnon (primes_pairwise_coprime T),?_⟩
  intro ℓ
  haveI:NeZero ℓ.val:=⟨(mem_smallPrimes.mp ℓ.property).1.ne_zero⟩
  have H := a.property ℓ.val ℓ.property
  rw [←ZMod.natCast_eq_natCast_iff] at H
  have he : residues ℓ.val=(r ℓ).val := by simp [residues,ℓ.property]
  rw [he] at H
  exact H.trans (ZMod.natCast_zmod_val (r ℓ))
theorem crt_modEq_finset {s:Finset ℕ} (hs: ∀ p∈s,Nat.Prime p) {a b:ℕ}
    (h:∀ p∈s,a≡b [MOD p]) : a≡b [MOD ∏ p∈s,p] := by
  induction s using Finset.induction_on with
  | empty => simpa using (Nat.modEq_one (a:=a) (b:=b))
  | @insert p s hps ih =>
    rw [Finset.prod_insert hps]
    have hc : Nat.Coprime p (∏ q∈s,q) := Nat.Coprime.prod_right (fun q hq=> (hs p (mem_insert_self _ _)).coprime_iff_not_dvd.mpr (by
      intro hd
      rcases (Nat.dvd_prime (hs q (mem_insert_of_mem hq))).mp hd with he|he
      · exact (hs p (mem_insert_self _ _)).ne_one he
      · exact hps (he ▸ hq)))
    exact (Nat.modEq_and_modEq_iff_modEq_mul hc).mp ⟨h p (mem_insert_self _ _),ih (fun q hq=>hs q (mem_insert_of_mem hq)) (fun q hq=>h q (mem_insert_of_mem hq))⟩
theorem crt_injective (T:ℕ) : Function.Injective (fun a:Fin (primorial T)=>fun ℓ:{ℓ // ℓ∈smallPrimes T}=>(a.val:ZMod ℓ.val)) := by
  intro a b h
  have H : a.val≡b.val [MOD primorial T] := crt_modEq_finset (fun p hp=>(mem_smallPrimes.mp hp).1) (fun p hp=>
    (ZMod.natCast_eq_natCast_iff _ _ _).mp (congrFun h ⟨p,hp⟩))
  apply Fin.ext
  change a.val%primorial T=b.val%primorial T at H
  rwa [Nat.mod_eq_of_lt a.isLt,Nat.mod_eq_of_lt b.isLt] at H
noncomputable def crtEquiv (T:ℕ) : Fin (primorial T) ≃ (∀ ℓ:{ℓ // ℓ∈smallPrimes T},ZMod ℓ.val) :=
  Equiv.ofBijective (fun a ℓ=>(a.val:ZMod ℓ.val)) ⟨crt_injective T,fun r=>by
    obtain ⟨a,ha,hr⟩:=crt_tuple_exists T r
    exact ⟨⟨a,ha⟩,funext hr⟩⟩
theorem crt_coprime {T a:ℕ}
    (h:∀ ℓ∈smallPrimes T,(a:ZMod ℓ)≠0) : Nat.Coprime a (primorial T) := by
  unfold primorial
  apply Nat.Coprime.prod_right
  intro ℓ hℓ
  rw [Nat.coprime_comm,(mem_smallPrimes.mp hℓ).1.coprime_iff_not_dvd]
  exact fun hd=>h ℓ hℓ ((ZMod.natCast_eq_zero_iff a ℓ).mpr hd)
theorem crt_prime_start {q:ℕ→ℕ} {L T:ℕ}
    (hq:∀ i<L,Nat.Prime (q i) ∧ q i≤T)
    (h:∀ ℓ, Nat.Prime ℓ→ℓ≤T→∃ r:ZMod ℓ,LocalAllowed q L ℓ r) (N:ℕ) :
    ∃ P>max T N,Nat.Prime P ∧ ∀ i<L,selected P i=q i := by
  classical
  choose r hr using fun ℓ:{ℓ // ℓ∈smallPrimes T}=>h ℓ.val (mem_smallPrimes.mp ℓ.property).1 (mem_smallPrimes.mp ℓ.property).2
  obtain ⟨a,ha,ha'⟩:=crt_tuple_exists T r
  have hcop:=crt_coprime (T:=T) (a:=a) (fun ℓ hℓ=>by
    rw [ha' ⟨ℓ,hℓ⟩]
    exact (hr ⟨ℓ,hℓ⟩).1)
  obtain ⟨P,hPgt,hP,hPmod⟩:=Nat.forall_exists_prime_gt_and_modEq (max T N) (primorial_pos T).ne' hcop
  refine ⟨P,hPgt,hP,(actual_prefix_iff hP (lt_of_le_of_lt (le_max_left _ _) hPgt) hq).mpr ?_⟩
  intro ℓ hp hℓ
  have hm:ℓ∈smallPrimes T:=mem_smallPrimes.mpr ⟨hp,hℓ⟩
  have Hmod:=hPmod.of_dvd ((prime_dvd_primorial_iff hp).mpr hm)
  rw [←ZMod.natCast_eq_natCast_iff,ha' ⟨ℓ,hm⟩] at Hmod
  rw [Hmod]
  exact hr ⟨ℓ,hm⟩
end DonkinCameron

#print axioms DonkinCameron.smallPrimes
#print axioms DonkinCameron.mem_smallPrimes
#print axioms DonkinCameron.primorial
#print axioms DonkinCameron.primorial_pos
#print axioms DonkinCameron.prime_dvd_primorial_iff
#print axioms DonkinCameron.primes_pairwise_coprime
#print axioms DonkinCameron.crt_tuple_exists
#print axioms DonkinCameron.crt_modEq_finset
#print axioms DonkinCameron.crt_injective
#print axioms DonkinCameron.crtEquiv
#print axioms DonkinCameron.crt_coprime
#print axioms DonkinCameron.crt_prime_start
