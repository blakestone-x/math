import Packet
import Mathlib.Data.Int.Basic
import Mathlib.Algebra.Order.Group.Unbundled.Abs
import Mathlib.Tactic.Linarith

open scoped BigOperators
namespace RankBalance

structure Balanced (A P M : Finset ℕ) : Prop where
  disj : Disjoint P M
  cover : P∪M=A
  equal : P.card=M.card

def residual (P M : Finset ℕ) : ℤ :=
  (∑ a∈P,(a:ℤ))-(∑ a∈M,(a:ℤ))

theorem balanced_subset_left {A P M : Finset ℕ} (h : Balanced A P M) : P⊆A := by
  rw [← h.cover]
  exact Finset.subset_union_left

theorem balanced_subset_right {A P M : Finset ℕ} (h : Balanced A P M) : M⊆A := by
  rw [← h.cover]
  exact Finset.subset_union_right

theorem balanced_extend (A P M : Finset ℕ) (u v : ℕ)
    (hu : u∈A) (hv : v∈A) (hne : u≠v)
    (h : Balanced ((A.erase u).erase v) P M) :
    Balanced A (insert u P) (insert v M) := by
  classical
  have huP : u∉P := fun hm => (by simpa using balanced_subset_left h hm)
  have huM : u∉M := fun hm => (by simpa using balanced_subset_right h hm)
  have hvP : v∉P := fun hm => (by simpa using balanced_subset_left h hm)
  have hvM : v∉M := fun hm => (by simpa using balanced_subset_right h hm)
  refine ⟨?_,?_,?_⟩
  · exact Finset.disjoint_left.mpr (by
      intro a ha hb
      rcases Finset.mem_insert.mp ha with he | he
      · subst a
        rcases Finset.mem_insert.mp hb with he' | he'
        · exact hne he'
        · exact huM he'
      · rcases Finset.mem_insert.mp hb with he' | he'
        · subst a; exact hvP he
        · exact Finset.disjoint_left.mp h.disj he he')
  · ext a
    simp only [Finset.mem_union,Finset.mem_insert]
    constructor
    · rintro ((h1|h1)|(h1|h1))
      · simpa [h1] using hu
      · exact Finset.mem_of_mem_erase (Finset.mem_of_mem_erase (balanced_subset_left h h1))
      · simpa [h1] using hv
      · exact Finset.mem_of_mem_erase (Finset.mem_of_mem_erase (balanced_subset_right h h1))
    · intro ha
      by_cases hau : a=u
      · exact Or.inl (Or.inl hau)
      · by_cases hav : a=v
        · exact Or.inr (Or.inl hav)
        · have hrem : a∈(A.erase u).erase v :=
            Finset.mem_erase.mpr ⟨hav,Finset.mem_erase.mpr ⟨hau,ha⟩⟩
          rw [← h.cover] at hrem
          rcases Finset.mem_union.mp hrem with hP | hM
          · exact Or.inl (Or.inr hP)
          · exact Or.inr (Or.inr hM)
  · rw [Finset.card_insert_of_notMem huP,Finset.card_insert_of_notMem hvM,h.equal]

theorem residual_extend (A P M : Finset ℕ) (u v : ℕ)
    (h : Balanced ((A.erase u).erase v) P M) :
    residual (insert u P) (insert v M)=residual P M+(u:ℤ)-(v:ℤ) := by
  have huP : u∉P := fun hm => (by simpa using balanced_subset_left h hm)
  have hvM : v∉M := fun hm => (by simpa using balanced_subset_right h hm)
  simp [residual,Finset.sum_insert huP,Finset.sum_insert hvM]
  ring

theorem cancel_positive (z : ℤ) (d T : ℕ)
    (hz : 0≤z) (hbound : |z|≤(T:ℤ)+(d:ℤ)) (hd : d≤T) :
    |z-(d:ℤ)|≤(T:ℤ) := by
  have h := abs_le.mp hbound
  apply abs_le.mpr
  constructor <;> omega

theorem cancel_negative (z : ℤ) (d T : ℕ)
    (hz : z≤0) (hbound : |z|≤(T:ℤ)+(d:ℤ)) (hd : d≤T) :
    |z+(d:ℤ)|≤(T:ℤ) := by
  have h := abs_le.mp hbound
  apply abs_le.mpr
  constructor <;> omega

theorem reverse_extend (A P M : Finset ℕ) (u v T : ℕ)
    (hu : u∈A) (hv : v∈A) (huv : u<v) (hd : v-u≤T)
    (h : Balanced ((A.erase u).erase v) P M)
    (hbound : |residual P M|≤((T+(v-u):ℕ):ℤ)) :
    ∃ P' M', Balanced A P' M' ∧ |residual P' M'|≤(T:ℤ) := by
  have hbound' : |residual P M|≤(T:ℤ)+((v-u:ℕ):ℤ) := by exact_mod_cast hbound
  by_cases hz : 0≤residual P M
  · refine ⟨insert u P,insert v M,balanced_extend A P M u v hu hv huv.ne h,?_⟩
    rw [residual_extend A P M u v h]
    have he : residual P M+(u:ℤ)-(v:ℤ)=residual P M-((v-u:ℕ):ℤ) := by
      omega
    rw [he]
    exact cancel_positive _ _ _ hz hbound' hd
  · have hswap : Balanced ((A.erase v).erase u) P M := by
      rw [Finset.erase_right_comm]
      exact h
    refine ⟨insert v P,insert u M,balanced_extend A P M v u hv hu huv.ne' hswap,?_⟩
    rw [residual_extend A P M v u hswap]
    have he : residual P M+(v:ℤ)-(u:ℤ)=residual P M+((v-u:ℕ):ℤ) := by omega
    rw [he]
    exact cancel_negative _ _ _ (by omega) hbound' hd

theorem arbitrary_leftover_sign (A : Finset ℕ) (m n : ℕ)
    (hA : Bounded A m) (hcard : A.card=2*n) :
    ∃ P M, Balanced A P M ∧ |residual P M|≤(m:ℤ) := by
  induction n generalizing A with
  | zero =>
    have he : A=∅ := Finset.card_eq_zero.mp (by omega)
    subst A
    exact ⟨∅,∅,⟨by simp,by simp,by simp⟩,by simp [residual]⟩
  | succ n ih =>
    have hne : A.Nonempty := Finset.card_pos.mp (by omega)
    let u := A.min' hne
    let v := A.max' hne
    have hu : u∈A := Finset.min'_mem _ _
    have hv : v∈A := Finset.max'_mem _ _
    have hs := card_le_span A hne
    change A.card≤v-u+1 at hs
    have huv : u<v := by omega
    have hv' : v∈A.erase u := Finset.mem_erase.mpr ⟨huv.ne',hv⟩
    let C := (A.erase u).erase v
    have hc : C.card=2*n := by
      dsimp [C]
      rw [Finset.card_erase_of_mem hv',Finset.card_erase_of_mem hu]
      omega
    have hC : Bounded C m := fun a ha =>
      hA a (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase ha))
    obtain ⟨P,M,hP,hsmall⟩ := ih C hC hc
    have hvm := (hA v hv).2
    have hd : v-u≤m := by omega
    exact reverse_extend A P M u v m hu hv huv hd hP (by push_cast; omega)

theorem reverse_packet {A B L T Pack} (h : Packet A L B T Pack)
    (P M : Finset ℕ) (hP : Balanced B P M) (hR : |residual P M|≤(T:ℤ)) :
    ∃ P' M', Balanced A P' M' ∧ |residual P' M'|≤(L:ℤ) := by
  induction h generalizing P M with
  | nil => exact ⟨P,M,hP,hR⟩
  | @step B T Pack u v h hu hv huv hd ih =>
    obtain ⟨P',M',hP',hR'⟩ := reverse_extend B P M u v T hu hv huv hd hP hR
    exact ih P' M' hP' hR'

theorem adaptive_balanced_integer (k K L q : ℕ) (A : Finset ℕ)
    (hk : 0<k) (hK : 0<K) (hL : 16*k≤L) (hA : Bounded A (k*K))
    (hAc : A.card=K) (heven : ∃ n,K=2*n)
    (hbudget : 64*k*q≤K) (hgoal : k*K≤2^q*L) :
    ∃ P M, Balanced A P M ∧ |residual P M|≤(L:ℤ) := by
  obtain ⟨B,T,Pack,hPack,hT⟩ := packet_reaches k K L q A hk hK hL hA hAc hbudget hgoal
  obtain ⟨n,hn⟩ := heven
  have hcard := packet_card hPack
  rw [hAc,hn] at hcard
  have hc : B.card=2*(n-Pack.length) := by omega
  have hb : Bounded B (k*K) := fun a ha => hA a (packet_subset hPack ha)
  obtain ⟨P,M,hP,hR⟩ := arbitrary_leftover_sign B (k*K) (n-Pack.length) hb hc
  exact reverse_packet hPack P M hP (hR.trans (by exact_mod_cast hT))

theorem adaptive_dyadic_sign (k q : ℕ) (A : Finset ℕ) (hk : 0<k)
    (hq : 4*k≤2^q) (hAc : A.card=256*k*q)
    (hA : Bounded A (k*(256*k*q))) :
    ∃ P M, Balanced A P M ∧ P.card=128*k*q ∧ M.card=128*k*q ∧
      |residual P M|≤(64*k*q:ℕ) := by
  have hqpos : 0<q := by
    by_contra hn
    have h0 : q=0 := by omega
    rw [h0,pow_zero] at hq
    omega
  have hK : 0<256*k*q := by positivity
  have hL : 16*k≤64*k*q := by
    have hh := Nat.le_mul_of_pos_right (64*k) hqpos
    omega
  have hbudget : 64*k*q≤256*k*q := Nat.mul_le_mul_right q (by omega)
  have hgoal : k*(256*k*q)≤2^q*(64*k*q) := by
    rw [show k*(256*k*q)=(4*k)*(64*k*q) by ring]
    exact Nat.mul_le_mul_right (64*k*q) hq
  have heven : ∃ n, 256*k*q=2*n := by
    refine ⟨128*k*q,?_⟩
    ring
  have hExists := adaptive_balanced_integer k (256*k*q) (64*k*q) q A hk hK hL hA hAc heven hbudget hgoal
  rcases hExists with ⟨P,M,hP,hR⟩
  have hcard := Finset.card_union_of_disjoint hP.disj
  rw [hP.cover,hAc,hP.equal] at hcard
  have he : M.card=128*k*q := by
    have hh : 256*k*q=2*(128*k*q) := by ring
    omega
  exact ⟨P,M,hP,hP.equal.trans he,he,hR⟩

end RankBalance

#print axioms RankBalance.Balanced
#print axioms RankBalance.residual
#print axioms RankBalance.balanced_subset_left
#print axioms RankBalance.balanced_subset_right
#print axioms RankBalance.balanced_extend
#print axioms RankBalance.residual_extend
#print axioms RankBalance.cancel_positive
#print axioms RankBalance.cancel_negative
#print axioms RankBalance.reverse_extend
#print axioms RankBalance.arbitrary_leftover_sign
#print axioms RankBalance.reverse_packet
#print axioms RankBalance.adaptive_balanced_integer
#print axioms RankBalance.adaptive_dyadic_sign
#print axioms RankBalance.Balanced.mk
#print axioms RankBalance.Balanced.disj
#print axioms RankBalance.Balanced.cover
#print axioms RankBalance.Balanced.equal
