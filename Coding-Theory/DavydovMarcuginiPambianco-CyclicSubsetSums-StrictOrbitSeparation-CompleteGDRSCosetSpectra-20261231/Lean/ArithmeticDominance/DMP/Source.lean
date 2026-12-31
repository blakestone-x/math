import DMP.Separation
namespace DMP
open Finset

def sign (k d:ℕ):ℚ := (-1:ℚ)^(k+k/d)
theorem sign_abs (k d:ℕ) : |sign k d|=1 := by simp [sign,abs_pow]

theorem gcd_parameters (N k:ℕ) (hk:0<k) (hkn:k<N) :
    let g:=N.gcd k
    0<g ∧ 1≤k/g ∧ k/g<N/g ∧ g<N := by
  dsimp
  let g:=N.gcd k
  change 0<g ∧ 1≤k/g ∧ k/g<N/g ∧ g<N
  have hg:0<g:=Nat.gcd_pos_of_pos_left k (by omega)
  have hN:g∣N:=Nat.gcd_dvd_left _ _
  have hK:g∣k:=Nat.gcd_dvd_right _ _
  have hN': N/g*g=N:=Nat.div_mul_cancel hN
  have hK': k/g*g=k:=Nat.div_mul_cancel hK
  have hk':1≤k/g:=div_pos_of_dvd k g hk hg hK
  have hg':g≤k:=Nat.le_of_dvd hk hK
  refine ⟨hg,hk',?_,by omega⟩
  by_contra h
  have hh:=Nat.mul_le_mul_right g (show N/g≤k/g by omega)
  omega

theorem divisor_quotient (n g d:ℕ) (_hg:0<g) (hd:0<d) (hgN:g∣n) (hdg:d∣g) :
    n/d=(n/g)*(g/d) := by
  apply Nat.div_eq_of_eq_mul_left hd
  calc
    n = (n/g)*g := (Nat.div_mul_cancel hgN).symm
    _ = (n/g)*((g/d)*d) := by rw [Nat.div_mul_cancel hdg]
    _ = ((n/g)*(g/d))*d := by ring

def classicalSum (N k a:ℕ):ℚ :=
  ∑ d∈divs (N.gcd k),ram d a*sign k d*((N/d).choose (k/d):ℚ)

theorem classicalSum_eq_spectrum (N k a:ℕ) (hk:0<k) (hkn:k<N) :
    classicalSum N k a = spectrum (N.gcd k) (binomW (N/(N.gcd k)) (k/(N.gcd k))) (sign k) a := by
  have hg:0<N.gcd k:=(gcd_parameters N k hk hkn).1
  unfold classicalSum spectrum
  apply Finset.sum_congr rfl
  intro d hd
  have hm:=(mem_divs _ _ hg).1 hd
  rw [divisor_quotient N (N.gcd k) d hg hm.1 (Nat.gcd_dvd_left _ _) hm.2,
      divisor_quotient k (N.gcd k) d hg hm.1 (Nat.gcd_dvd_right _ _) hm.2]
  rfl

theorem classicalSum_iff (N k a b:ℕ) (hk:0<k) (hkn:k<N) :
    classicalSum N k a=classicalSum N k b ↔ a.gcd (N.gcd k)=b.gcd (N.gcd k) := by
  have h:=gcd_parameters N k hk hkn
  rw [classicalSum_eq_spectrum N k a hk hkn,classicalSum_eq_spectrum N k b hk hkn]
  apply spectrum_iff _ h.1
  · intro j _
    exact binomW_pos _ _ j h.2.2.1.le
  · intro j hj
    exact binomW_growth _ _ j h.2.1 h.2.2.1 hj
  · exact sign_abs k

theorem classicalSum_order (N k a b d0:ℕ) (hk:0<k) (hkn:k<N)
    (hd:Diff (N.gcd k) a b d0) (hmin:∀ e<d0,¬Diff (N.gcd k) a b e) :
    let v:=sign k d0*(bit d0 a-bit d0 b)
    (v=1 ∧ classicalSum N k b<classicalSum N k a) ∨
    (v= -1 ∧ classicalSum N k a<classicalSum N k b) := by
  have h:=gcd_parameters N k hk hkn
  rw [classicalSum_eq_spectrum N k a hk hkn,classicalSum_eq_spectrum N k b hk hkn]
  exact spectrum_order _ _ _ _ h.1 hd hmin _ _
    (fun j _=>binomW_pos _ _ j h.2.2.1.le)
    (fun j hj=>binomW_growth _ _ j h.2.1 h.2.2.1 hj) (sign_abs k)

/-- Literal cyclic subset count on representatives 0,…,N−1. -/
def subsetCount (N k a:ℕ):ℕ :=
  (((Finset.univ : Finset (Fin N)).powersetCard k).filter
    (fun s => (∑ x∈s, x.val)%N=a%N)).card

/-- Classical Ramanathan/Li-Wan identity, explicit named external input.
    The novel ordering and separation are proved without assuming any injectivity. -/
def ClassicalIdentity (N k:ℕ):Prop :=
  ∀ a:ℕ, (N:ℚ)*(subsetCount N k a:ℚ)=classicalSum N k a

theorem source_subset_separation (N k a b:ℕ) (hk:0<k) (hkn:k<N)
    (hclassical:ClassicalIdentity N k) :
    subsetCount N k a=subsetCount N k b ↔ a.gcd (N.gcd k)=b.gcd (N.gcd k) := by
  rw [←classicalSum_iff N k a b hk hkn,←hclassical a,←hclassical b]
  constructor
  · intro h; rw [h]
  · intro h
    have hpos:(0:ℚ)<N:=by exact_mod_cast (by omega:0<N)
    exact_mod_cast (mul_left_cancel₀ hpos.ne' h)

theorem source_subset_order (N k a b d0:ℕ) (hk:0<k) (hkn:k<N)
    (hclassical:ClassicalIdentity N k)
    (hd:Diff (N.gcd k) a b d0) (hmin:∀ e<d0,¬Diff (N.gcd k) a b e) :
    let v:=sign k d0*(bit d0 a-bit d0 b)
    (v=1 ∧ subsetCount N k b<subsetCount N k a) ∨
    (v= -1 ∧ subsetCount N k a<subsetCount N k b) := by
  have hpos:(0:ℚ)<N := by exact_mod_cast (by omega:0<N)
  have h:=classicalSum_order N k a b d0 hk hkn hd hmin
  dsimp at h ⊢
  rcases h with h|h
  · left; refine ⟨h.1,?_⟩
    have hh:=h.2
    rw [←hclassical a,←hclassical b] at hh
    exact_mod_cast (lt_of_mul_lt_mul_left hh hpos.le)
  · right; refine ⟨h.1,?_⟩
    have hh:=h.2
    rw [←hclassical a,←hclassical b] at hh
    exact_mod_cast (lt_of_mul_lt_mul_left hh hpos.le)

theorem source_number_of_values (N k:ℕ) (hk:0<k) (hkn:k<N)
    (hclassical:ClassicalIdentity N k) :
    ((range N).image (subsetCount N k)).card = (divs (N.gcd k)).card := by
  let g:=N.gcd k
  have hg:0<g:=(gcd_parameters N k hk hkn).1
  have hgN:g<N:=(gcd_parameters N k hk hkn).2.2.2
  have he : (range N).image (subsetCount N k)=(divs g).image (subsetCount N k) := by
    ext z
    constructor
    · intro hz
      obtain ⟨a,ha,rfl⟩:=Finset.mem_image.mp hz
      have ht:a.gcd g∈divs g:= (mem_divs _ _ hg).mpr ⟨Nat.gcd_pos_of_pos_right a hg,Nat.gcd_dvd_right _ _⟩
      refine Finset.mem_image.mpr ⟨a.gcd g,ht,?_⟩
      apply (source_subset_separation N k _ _ hk hkn hclassical).2
      change (a.gcd g).gcd g=a.gcd g
      exact Nat.gcd_eq_left (Nat.gcd_dvd_right _ _)
    · intro hz
      obtain ⟨t,ht,rfl⟩:=Finset.mem_image.mp hz
      exact Finset.mem_image.mpr ⟨t,Finset.mem_range.mpr (lt_of_le_of_lt
        (Nat.le_of_dvd hg ((mem_divs _ _ hg).1 ht).2) hgN),rfl⟩
  rw [he]
  apply Finset.card_image_of_injOn
  intro a ha b hb hab
  have h: a.gcd g=b.gcd g:=(source_subset_separation N k _ _ hk hkn hclassical).1 hab
  rw [Nat.gcd_eq_left ((mem_divs _ _ hg).1 ha).2,Nat.gcd_eq_left ((mem_divs _ _ hg).1 hb).2] at h
  exact h

end DMP

#print axioms DMP.sign_abs
#print axioms DMP.gcd_parameters
#print axioms DMP.divisor_quotient
#print axioms DMP.classicalSum_eq_spectrum
#print axioms DMP.classicalSum_iff
#print axioms DMP.classicalSum_order
#print axioms DMP.source_subset_separation
#print axioms DMP.source_subset_order
#print axioms DMP.source_number_of_values
