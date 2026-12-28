import RationalLengths

open scoped BigOperators
namespace RankBalance

def prefixPosition {K : ℕ} (f : Fin K → ℚ) (n : ℕ) : ℚ :=
  ∑ j : Fin K, if j.val<n then f j else 0

theorem prefix_zero {K : ℕ} (f : Fin K → ℚ) : prefixPosition f 0=0 := by simp [prefixPosition]

theorem prefix_full {K : ℕ} (f : Fin K → ℚ) : prefixPosition f K=∑ j,f j := by
  simp [prefixPosition]

theorem prefix_step {K : ℕ} (f : Fin K → ℚ) (i : Fin K) :
    prefixPosition f (i.val+1)-prefixPosition f i.val=f i := by
  unfold prefixPosition
  rw [← Finset.sum_sub_distrib]
  have he (j : Fin K) :
      (if j.val<i.val+1 then f j else 0)-(if j.val<i.val then f j else 0)=
        (if j=i then f j else 0) := by
    by_cases hji : j=i
    · subst j
      simp
    · have hne : j.val≠i.val := fun h => hji (Fin.ext h)
      by_cases hlt : j.val<i.val
      · simp [hlt,show j.val<i.val+1 by omega,hji]
      · simp [hlt,show ¬j.val<i.val+1 by omega,hji]
  simp_rw [he]
  simp

theorem prefix_absolute_step {K : ℕ} (ε ℓ : Fin K → ℚ) (i : Fin K)
    (hs : ε i=1 ∨ ε i= -1) (hl : 0≤ℓ i) :
    |prefixPosition (fun j=>ε j*ℓ j) (i.val+1)-prefixPosition (fun j=>ε j*ℓ j) i.val|=ℓ i := by
  rw [prefix_step]
  rcases hs with hs | hs <;> simp [hs,abs_of_nonneg hl]

-- Actual preliminary rational line positions of every subdivided path:
-- endpoints equal zero; all edge distances exact; global order gap retained.
theorem simultaneous_line_paths (k q : ℕ) (r : Fin k → Fin (256*k*q) → ℕ)
    (hk : 0<k) (hq : 4*k≤2^q)
    (hinj : ∀ i,Function.Injective (r i))
    (hb : ∀ i a,1≤r i a ∧ r i a≤k*(256*k*q)) :
    ∃ (ℓ : Fin k → Fin (256*k*q) → ℚ) (pos : Fin k → ℕ → ℚ),
      (∀ i,pos i 0=0 ∧ pos i (256*k*q)=0) ∧
      (∀ i a,0<ℓ i a ∧ |pos i (a.val+1)-pos i a.val|=ℓ i a) ∧
      (∀ i j a b,r i a<r j b→1/2≤ℓ j b-ℓ i a) := by
  let A : Fin k→Finset ℕ := fun i=>Finset.univ.image (r i)
  have hcard : ∀ i,(A i).card=256*k*q := by
    intro i
    unfold A
    rw [Finset.card_image_of_injective _ (hinj i)]
    simp
  have hbound : ∀ i,Bounded (A i) (k*(256*k*q)) := by
    intro i a ha
    obtain ⟨b,_,rfl⟩ := Finset.mem_image.mp ha
    exact hb i b
  obtain ⟨ε,ell,hsgn,hbal,hzero,herr,hpos,hgap⟩ := simultaneous_rational_lengths k q A hk hq hcard hbound
  let f : Fin k→Fin (256*k*q)→ℚ := fun i a => ε i (r i a)*ell i (r i a)
  let ℓ : Fin k→Fin (256*k*q)→ℚ := fun i a=>ell i (r i a)
  let pos : Fin k→ℕ→ℚ := fun i n=>prefixPosition (f i) n
  have hfzero (i : Fin k) : ∑ a,f i a=0 := by
    have hz := hzero i
    change (∑ a∈Finset.univ.image (r i),ε i a*ell i a)=0 at hz
    rw [Finset.sum_image (fun a _ b _ h => hinj i h)] at hz
    exact hz
  refine ⟨ℓ,pos,?_,?_,?_⟩
  · intro i
    exact ⟨prefix_zero _,(prefix_full _).trans (hfzero i)⟩
  · intro i a
    have ha : r i a∈A i := Finset.mem_image.mpr ⟨a,Finset.mem_univ _,rfl⟩
    have hp := hpos i (r i a) ha
    exact ⟨hp,prefix_absolute_step (fun b=>ε i (r i b)) (ℓ i) a (hsgn i (r i a)) hp.le⟩
  · intro i j a b hab
    exact hgap i j (r i a) (r j b) hab

end RankBalance

#print axioms RankBalance.prefixPosition
#print axioms RankBalance.prefix_zero
#print axioms RankBalance.prefix_full
#print axioms RankBalance.prefix_step
#print axioms RankBalance.prefix_absolute_step
#print axioms RankBalance.simultaneous_line_paths
