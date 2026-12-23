import AllDegrees

/-! A finite certificate for a strict asymptotic improvement.
The forward implication realizes every sufficiently large degree.
For the converse, a subsequence of odd degrees suffices. -/
namespace Transfer
open Finset Lewis

def Certificate (a b : ℕ) : Prop :=
  ∃ (n d r : ℕ) (_ : NeZero n) (S E : Finset (ZMod n)),
    n%2 = 0 ∧ 0 < r ∧ S.card ≤ d ∧ E.card + 3*d + 1 ≤ r^2 ∧
    (∀ x ∈ S, -x ∈ S) ∧
    (∀ z : ZMod n, z ∉ E → ∃ x ∈ S, ∃ y ∈ S, x+y=z) ∧
    a*(d+4*r)^2 < b*n

def OftenOdd (a b : ℕ) : Prop :=
  ∃ u v : ℕ, 0 < v ∧ a*v < b*u ∧
    ∀ D₀ : ℕ, ∃ D N : ℕ, D₀ ≤ D ∧ D%2 = 1 ∧ u*D^2 < v*N ∧ ExactTwo N D

def Uniform (a b : ℕ) : Prop :=
  ∃ u v : ℕ, 0 < v ∧ a*v < b*u ∧
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, u*D^2 < v*N ∧ ExactTwo N D

-- Pair the elements of a set disjoint from the fixed points of inversion.
private theorem free_even {n : ℕ} (R : Finset (ZMod n))
    (hsymm : ∀ x ∈ R, -x ∈ R) (hfree : ∀ x ∈ R, -x ≠ x) : R.card % 2 = 0 := by
  induction R using Finset.strongInductionOn with
  | _ R ih =>
    rcases R.eq_empty_or_nonempty with h | ⟨x,hx⟩
    · simp [h]
    have hy := hsymm x hx
    have hne := hfree x hx
    have hy' : -x ∈ R.erase x := mem_erase.mpr ⟨hne, hy⟩
    let U := (R.erase x).erase (-x)
    have hU : U ⊂ R := by
      exact ⟨fun _ h => (mem_erase.mp (mem_erase.mp h).2).2,
        fun h => (mem_erase.mp (h hy)).1 rfl⟩
    have hm (z : ZMod n) : z ∈ U ↔ z ≠ -x ∧ z ≠ x ∧ z ∈ R := by
      simp only [U, mem_erase]
    have hp : U.card % 2 = 0 := by
      apply ih U hU
      · intro z hz
        obtain ⟨a,b,c⟩ := (hm z).mp hz
        exact (hm (-z)).mpr ⟨fun h => b (neg_injective h),
          fun h => a (by rw [← h, neg_neg]), hsymm z c⟩
      · exact fun z hz => hfree z ((hm z).mp hz).2.2
    have hc : U.card = R.card - 1 - 1 := by
      unfold U; rw [card_erase_of_mem hy', card_erase_of_mem hx]
    have ht : 0 < (R.erase x).card := card_pos.mpr ⟨_,hy'⟩
    rw [card_erase_of_mem hx] at ht
    omega

private theorem gap (A B D : ℕ) (h : A < B)
    (hd : (10*(35*A+1)+10)*(35*A+1) ≤ D) :
    ∃ r : ℕ, 0 < r ∧ 3*(D+1)+1 ≤ r^2 ∧ A*(D+1+4*r)^2 < B*D^2 := by
  let K := 35*A+1
  have hk : 0 < K := by unfold K; omega
  let r := D/K
  have large : 10*K+10 ≤ r := (Nat.le_div_iff_mul_le hk).mpr hd
  have low : r*K ≤ D := Nat.div_mul_le_self _ _
  have high : D < K*(r+1) := Nat.lt_mul_div_succ _ hk
  have hr : 0 < r := by omega
  have rd : r ≤ D := (Nat.le_mul_of_pos_right r hk).trans low
  refine ⟨r,hr,?_,?_⟩
  · nlinarith [Nat.mul_le_mul_right r large,Nat.mul_le_mul_left K (show 1 ≤ r by omega)]
  · have hrD : 35*A*r < D := by unfold K at low; nlinarith
    have hp : 0 < D := by omega
    calc
      A*(D+1+4*r)^2 ≤ A*(D^2 + 35*r*D) := by
        apply Nat.mul_le_mul_left
        calc
          (D+1+4*r)^2 ≤ (D+5*r)^2 := Nat.pow_le_pow_left (by omega) _
          _ ≤ _ := by nlinarith [Nat.mul_le_mul_left r rd]
      _ = A*D^2 + (35*A*r)*D := by ring
      _ < A*D^2+D*D := Nat.add_lt_add_left (Nat.mul_lt_mul_of_pos_right hrD hp) _
      _ = (A+1)*D^2 := by ring
      _ ≤ B*D^2 := Nat.mul_le_mul_right _ h

theorem certificate_of_odd {a b : ℕ} (ho : OftenOdd a b) : Certificate a b := by
  obtain ⟨u,v,hv,hgap,h⟩ := ho
  let K := 35*(a*v)+1
  obtain ⟨D,N,hD,hod,hsz,T,hz,hs,hc,ha,_⟩ := h ((10*K+10)*K)
  have hp : 0 < N := by by_contra! h; rw [show N = 0 by omega,mul_zero] at hsz;omega
  have : NeZero N := ⟨hp.ne'⟩
  have he : N%2=0 := by
    by_contra hN
    have free : ∀ x ∈ T, -x ≠ x := by
      intro x hx eq
      have x0 : x ≠ 0 := by rintro rfl;exact hz hx
      have : NeZero x := ⟨x0⟩
      have e := ZMod.val_neg_of_ne_zero x
      rw [eq] at e
      have := x.val_lt
      omega
    have even := free_even T hs free
    omega
  obtain ⟨r,hr,hb,hq⟩ := gap (a*v) (b*u) D hgap hD
  refine ⟨N,D+1,r,inferInstance,insert 0 T,∅,he,hr,?_,?_,?_,fun z _ => ha z,?_⟩
  · rw [card_insert_of_notMem hz,hc]
  · simpa using hb
  · intro x hx
    rcases mem_insert.mp hx with rfl|h'
    · simp
    · exact mem_insert_of_mem (hs _ h')
  · apply Nat.lt_of_mul_lt_mul_left (a:=v)
    calc
      v*(a*(D+1+4*r)^2) = a*v*(D+1+4*r)^2 := by ring
      _ < b*u*D^2 := hq
      _ ≤ b*(v*N) := by rw [mul_assoc];exact Nat.mul_le_mul_left _ hsz.le
      _ = v*(b*N) := by ring

theorem uniform_of_certificate {a b : ℕ} (hb : 0 < b)
    (h : Certificate a b) : Uniform a b := by
  obtain ⟨n,d,r,nz,S,E,hn,hr,hsz,hb',hs,hc,ratio⟩ := h
  let t := (d+4*r)^2
  change a*t < b*n at ratio
  refine ⟨a+n,b+t,by omega,by nlinarith,?_⟩
  exact from_finite hn d r _ _ hr S E hsz hb' hs hc
    (show (a+n)*t < (b+t)*n by nlinarith)

theorem odd_of_uniform {a b : ℕ} (h : Uniform a b) : OftenOdd a b := by
  obtain ⟨u,v,hv,hg,D₀,h⟩ := h
  refine ⟨u,v,hv,hg,?_⟩
  intro d
  obtain ⟨N,hn,hN⟩ := h (2*(D₀+d)+1) (by omega)
  exact ⟨_,N,by omega,by omega,hn,hN⟩

theorem finite_criterion (a b : ℕ) (hb : 0 < b) :
    (Certificate a b ↔ Uniform a b) ∧ (Uniform a b ↔ OftenOdd a b) := by
  exact ⟨⟨uniform_of_certificate hb,certificate_of_odd ∘ odd_of_uniform⟩,
    ⟨odd_of_uniform,uniform_of_certificate hb ∘ certificate_of_odd⟩⟩

#print axioms finite_criterion
end Transfer
