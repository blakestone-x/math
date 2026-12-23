import Blocks
import Cluster
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Data.Nat.GCD.BigOperators

/-! Each prime exceeds half of every p_j - 1 and is odd. Consequently the
nineteen prime coordinates and the horizontal coordinate are coprime. -/
namespace Twin

theorem large_prime (p q : ℕ) (hp : Nat.Prime p) (hq : Nat.Prime q) (pp : 2 < p)
    (pq : 2 < q) (h : q ≤ 2*p) : Nat.Coprime (q-1) p := by
  apply Nat.coprime_comm.mpr
  apply hp.coprime_iff_not_dvd.mpr
  intro hd
  have he := Nat.eq_of_dvd_of_lt_two_mul (by omega : q-1 ≠ 0) hd (by omega)
  have op := hp.eq_two_or_odd
  have oq := hq.eq_two_or_odd
  omega

private theorem split_coprime {ι : Type} [Fintype ι] (p : ι → ℕ)
    (hinj : Function.Injective p) (hp : ∀ i, Nat.Prime (p i))
    (hl : ∀ i, 198 < p i) (hu : ∀ i j, p j ≤ 2*p i) :
    IsAddCyclic (ZMod (198 * ∏ i, (p i - 1)) × ((i : ι) → ZMod (p i))) := by
  have hdist : Pairwise (Function.onFun Nat.Coprime p) := by
    intro i j hij
    exact (Nat.coprime_primes (hp i) (hp j)).mpr (fun e => hij (hinj e))
  have hprod : Nat.Coprime (198 * ∏ i, (p i - 1)) (∏ i, p i) := by
    refine Nat.coprime_prod_right_iff.mpr ?_
    intro i _
    refine Nat.coprime_mul_iff_left.mpr ⟨?_, Nat.coprime_prod_left_iff.mpr ?_⟩
    · exact Nat.coprime_comm.mpr ((hp i).coprime_iff_not_dvd.mpr (fun hd =>
        (hl i).not_ge (Nat.le_of_dvd (by decide : 0 < 198) hd)))
    · exact fun j _ => large_prime _ _ (hp i) (hp j)
        (lt_trans (by decide) (hl i)) (lt_trans (by decide) (hl j)) (hu i j)
  let e := (ZMod.chineseRemainder hprod).trans
    (RingEquiv.prodCongr (RingEquiv.refl _) (ZMod.prodEquivPi p hdist))
  exact e.toAddEquiv.isAddCyclic.mp (by infer_instance)

theorem cyclic (x : ℕ) (hx : 10000 ≤ x) (p : Fin 19 → ℕ)
    (hinj : Function.Injective p)
    (hp : ∀ i, Nat.Prime (p i) ∧ 10^20*x < p i ∧ p i ≤ (10^20+1)*x) :
    IsAddCyclic (ZMod (198 * ∏ i, (p i - 1)) × ((i : Fin 19) → ZMod (p i))) := by
  refine split_coprime p hinj (fun i => (hp i).1) ?_ ?_
  · intro i
    have h := (hp i).2.1
    omega
  · intro i j
    have h := (hp i).2.1
    have h' := (hp j).2.2
    omega



theorem powerError (C n : ℕ) :
    ∃ u : ℕ, ∀ K : ℕ, 0 < K → (K+C)^(n+1) ≤ K^(n+1) + u*K^n := by
  induction n with
  | zero => exact ⟨C,by simp⟩
  | succ n ih =>
    obtain ⟨u,hu⟩ := ih
    refine ⟨C+u+C*u, fun K hK => ?_⟩
    calc
      (K+C)^(n+1+1) = (K+C)^(n+1)*(K+C) := pow_succ _ _
      _ ≤ (K^(n+1) + u*K^n)*(K+C) := Nat.mul_le_mul_right _ (hu K hK)
      _ = K^(n+1+1) + (C+u)*K^(n+1) + C*u*K^n := by ring
      _ ≤ K^(n+1+1) + (C+u)*K^(n+1) + C*u*K^(n+1) :=
        Nat.add_le_add_left (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right hK (by omega))) _
      _ = K^(n+1+1) + (C+u+C*u)*K^(n+1) := by ring

-- The strict gap absorbs the term of order K^37.
theorem sharpScale (a b : ℕ) (h : 256*a < 198*b) :
    ∃ K : ℕ, 2*10^20 ≤ K ∧
      256*a * (K+(10^12+1))^38 < 198*b * K^38 := by
  obtain ⟨u,hu⟩ := powerError (10^12+1) 37
  let K := 2*10^20 + 256*a*u
  have hK : 256*a*u < K := by unfold K; omega
  have hpos : 0 < K := Nat.zero_lt_of_lt hK
  refine ⟨K, Nat.le_add_right _ _, ?_⟩
  calc
    _ ≤ 256*a * (K^38 + u*K^37) := Nat.mul_le_mul_left _ (hu K hpos)
    _ = 256*a * K^38 + 256*a*u * K^37 := by ring
    _ < 256*a * K^38 + K*K^37 :=
      Nat.add_lt_add_left (Nat.mul_lt_mul_of_pos_right hK (Nat.pow_pos hpos)) _
    _ = (256*a+1) * K^38 := by ring
    _ ≤ _ := Nat.mul_le_mul_right _ h

-- The allowance r = M^10 can be charged to a single extra
-- point on each side length of the nineteen-dimensional box.
theorem sharpReserve (M : ℕ) (hm : 55 ≤ M) :
    0 < M^10 ∧ 3*(16*M^19)+1 ≤ (M^10)^2 ∧
    (16*M^19+4*M^10)^2 ≤ 256*(M+1)^38 := by
  have hpos : 0 < M := by omega
  refine ⟨Nat.pow_pos hpos, ?_, ?_⟩
  · have hp : 0 < M^19 := Nat.pow_pos hpos
    calc
      _ ≤ 55*M^19 := by omega
      _ ≤ M*M^19 := Nat.mul_le_mul_right _ hm
      _ = (M^10)^2 := by ring
  · have hpow : M^10 ≤ M^18 := Nat.pow_le_pow_right hpos (by decide)
    have hinc : M^19 + M^18 ≤ (M+1)^19 := by
      calc
        _ = M^18*(M+1) := by ring
        _ ≤ (M+1)^18*(M+1) := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by omega) _)
        _ = _ := (pow_succ _ 18).symm
    calc
      _ ≤ (16*(M+1)^19)^2 := Nat.pow_le_pow_left (by omega) _
      _ = _ := by rw [mul_pow, ← pow_mul]; rfl

theorem sharpEstimate (a b K x M : ℕ) (hx : 0 < x) (hM : M = K*x + 10^12*x)
    (hs : 256*a * (K+(10^12+1))^38 < 198*b * K^38)
    (hr : (16*M^19+4*M^10)^2 ≤ 256*(M+1)^38) :
    a*(16*M^19 + 4*M^10)^2 < b*(198*(K*x)^38) := by
  have h : M+1 ≤ (K+(10^12+1))*x := by rw [add_mul]; omega
  calc
    _ ≤ a*(256*(M+1)^38) := Nat.mul_le_mul_left _ hr
    _ = 256*a*(M+1)^38 := by rw [← mul_assoc, mul_comm a]
    _ ≤ 256*a*((K+(10^12+1))*x)^38 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left h _)
    _ = 256*a*(K+(10^12+1))^38*x^38 := by rw [mul_pow, mul_assoc (256*a)]
    _ < 198*b*K^38*x^38 := Nat.mul_lt_mul_of_pos_right hs (Nat.pow_pos hx)
    _ = _ := by rw [mul_pow]; ring


open Lewis Finset
set_option maxHeartbeats 1200000
def Good (n : ℕ) (φ : ZMod n →+ ZMod 2) (d : ℕ) : Prop :=
  ∀ e : ZMod 2, ∃ S : Finset (ZMod n), S.card ≤ d ∧
    (∀ a ∈ S, -a ∈ S) ∧ (∀ a ∈ S, φ a = e) ∧
    ∀ z : ZMod n, φ z = 0 → ∃ a ∈ S, ∃ b ∈ S, a+b=z

private theorem sharpCyclic (K x : ℕ) (hK : 2*10^20 ≤ K) (hx : 10^25 ≤ x)
    (p : J → ℕ) (hinj : Function.Injective p)
    (hp : ∀ i, Nat.Prime (p i) ∧ K*x < p i ∧ p i ≤ (K+1)*x) :
    IsAddCyclic (Block p) := by
  let y := K*x / 10^20
  have hlo : 2*10^20*x ≤ K*x := Nat.mul_le_mul_right x hK
  have hdiv : 10^20*y ≤ K*x := Nat.mul_div_le _ _
  have hrem := Nat.lt_mul_div_succ (K*x) (by decide : 0 < 10^20)
  have hu : (K+1)*x ≤ (10^20+1)*y := by
    rw [add_mul K,one_mul]
    unfold y
    omega
  have hy : 10000 ≤ y := by unfold y; omega
  have hc := cyclic y hy p hinj (fun i =>
    ⟨(hp i).1, hdiv.trans_lt (hp i).2.1, (hp i).2.2.trans hu⟩)
  have hn : ordN p = 198 * ∏ j, (p j - 1) := by rw [ordN]
  rw [← hn] at hc
  exact hc

private theorem sharpOrder (L : ℕ) (p : J → ℕ) (hl : ∀ i, L < p i) :
    198*L^38 ≤ (198 * ∏ i, (p i - 1)) * ∏ i, p i := by
  have lower (f : J → ℕ) (hf : ∀ i, L ≤ f i) : L^19 ≤ ∏ i, f i := by
    have h : (∏ _ : J, L) ≤ ∏ i, f i := prod_le_prod fun i _ => hf i
    simpa [J] using h
  have h₁ := lower (fun i => p i-1) (fun i => Nat.le_sub_one_of_lt (hl i))
  have h₂ := lower p (fun i => (hl i).le)
  calc
    _ = 198*L^19*L^19 := by ring
    _ ≤ _ := Nat.mul_le_mul (Nat.mul_le_mul_left 198 h₁) h₂

theorem seed (a b : ℕ) (hb : 0 < b) (h : 256*a < 198*b) :
    ∃ (n d r : ℕ) (_ : NeZero n) (φ : ZMod n →+ ZMod 2), n%2=0 ∧ 0 < r ∧
      3*d+1 ≤ r^2 ∧ Good n φ d ∧ a*(d+4*r)^2 < b*n := by
  obtain ⟨K,hK,hs⟩ := Twin.sharpScale a b h
  obtain ⟨x,p,hx,hinj,hp⟩ :=
    cluster 19 K (max (10^25) (K+b)) (by decide) (by omega)
  obtain ⟨hx,hkx⟩ := max_le_iff.mp hx
  have hL : x ≤ K*x := Nat.le_mul_of_pos_left _ (by omega)
  have hsq : K*x+x ≤ x^2 := by
    rw [← add_one_mul, sq]
    exact Nat.mul_le_mul_right x ((Nat.add_le_add_left hb K).trans hkx)
  let M := K*x + 10^12*x
  obtain ⟨hr,hres,he⟩ := Twin.sharpReserve M (by unfold M; omega)
  have h₁ : 0 < ordN p := by
    rw [ordN]
    apply Nat.mul_pos (by decide)
    exact prod_pos (fun j _ => by have := (hp j).1.two_le; omega)
  let : NeZero (ordN p) := ⟨h₁.ne'⟩
  let : ∀ j, NeZero (p j) := fun j => ⟨(hp j).1.pos.ne'⟩
  let : IsAddCyclic (Block p) := sharpCyclic K x hK hx p hinj hp
  let n := Nat.card (Block p)
  have hsize : n = (198 * ∏ i, (p i - 1)) * ∏ i, p i := by
    unfold n
    rw [Nat.card_eq_fintype_card, Fintype.card_prod, ZMod.card, Fintype.card_pi]
    simp only [ZMod.card]
    rw [ordN]
  have hlo : 198*(K*x)^38 ≤ n := by
    rw [hsize]
    exact sharpOrder _ p (fun i => (hp i).2.1)
  have hn : 0 < n := lt_of_lt_of_le
    (Nat.mul_pos (by decide) (Nat.pow_pos (by omega))) hlo
  have heven : n % 2 = 0 := by
    rw [hsize]
    apply Nat.mod_eq_zero_of_dvd
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (by decide : 2 ∣ 198) _) _
  let : NeZero n := ⟨hn.ne'⟩
  let iso : Block p ≃+ ZMod n :=
    (zmodAddCyclicAddEquiv (G := Block p) inferInstance).symm
  let φ := par.comp ((project p).comp iso.symm.toAddMonoidHom)
  refine ⟨n,16*M^19,M^10,inferInstance,φ,heven,hr,hres,?_,?_⟩
  · intro e
    obtain ⟨S,hcard,hsym,hpar,hcover⟩ := Twin.build e (K*x) x hx hL hsq p (fun i =>
      ⟨(hp i).1, (hp i).2.1, by rw [← add_one_mul]; exact (hp i).2.2⟩)
    refine ⟨S.image iso,card_image_le.trans hcard,?_,?_,?_⟩
    · intro x hx
      obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
      exact mem_image.mpr ⟨-y,hsym _ hy,map_neg iso y⟩
    · intro a ha
      obtain ⟨u,hu,rfl⟩ := mem_image.mp ha
      change par (project p (iso.symm (iso u))) = _
      rw [iso.symm_apply_apply]
      exact hpar u hu
    · intro z hz
      obtain ⟨u,hu,v,hv,huv⟩ := hcover (iso.symm z) hz
      refine ⟨_,mem_image_of_mem iso hu,_,mem_image_of_mem iso hv,?_⟩
      rw [← map_add,huv,iso.apply_symm_apply]
  exact (Twin.sharpEstimate a b K x M (by omega) rfl hs he).trans_le (Nat.mul_le_mul_left b hlo)

#print axioms seed
end Twin
