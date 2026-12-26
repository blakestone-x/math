import GreedySumfree
open scoped BigOperators
open Finset
namespace GreedySumfree

theorem restricted_consecutive_sums (g A j N : ℕ) (hj : 0< j) (hJA : j≤ A)
    (hN : N≤ j*(A-j)) :
    ∃ F : Finset ℕ, F.card=j ∧ (∀ x ∈ F, g≤ x ∧ x< g+A) ∧
      (∑ x ∈ F,x)=j*g+j*(j-1)/2+N := by
  classical
  let q := N/j
  let r := N%j
  have hr : r< j := Nat.mod_lt N hj
  have hqr : r+j*q=N := Nat.mod_add_div N j
  have hq : q≤ A-j := by
    by_contra! hh
    have h := Nat.mul_le_mul_left j hh
    have h' : j*(A-j+1) ≤ j*q := Nat.mul_le_mul_left j (by omega)
    rw [Nat.mul_add,Nat.mul_one] at h'
    omega
  have hqstrict (h : 0<r) : q<A-j := by
    by_contra! hh
    have h' := Nat.mul_le_mul_left j hh
    omega
  let φ : ℕ → ℕ := fun i => g+i+q+(if j-r≤ i then 1 else 0)
  have hmono : StrictMono φ := by
    intro a b hab
    unfold φ
    by_cases ha : j-r≤ a
    · have hb : j-r≤ b := by omega
      simp [ha,hb]
      omega
    · by_cases hb : j-r≤ b
      · simp [ha,hb]; omega
      · simp [ha,hb]; omega
  refine ⟨(range j).image φ, ?_, ?_, ?_⟩
  · rw [card_image_of_injective _ hmono.injective,card_range]
  · intro x hx
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
    have hi' := mem_range.mp hi
    unfold φ
    constructor
    · exact Nat.le_add_right_of_le (Nat.le_add_right_of_le (Nat.le_add_right g i))
    · split
      · have hrpos : 0<r := by omega
        have hh := hqstrict hrpos
        omega
      · omega
  · rw [sum_image (fun a _ b _ h => hmono.injective h)]
    change (∑ i ∈ range j, (g + i + q + (if j-r ≤ i then 1 else 0))) = _
    rw [sum_add_distrib,sum_add_distrib,sum_add_distrib,sum_const,sum_const,card_range,
      nsmul_eq_mul,nsmul_eq_mul,sum_range_id]
    have hfilter : (range j).filter (fun i => j-r≤ i)=Ico (j-r) j := by
      ext i
      simp [mem_filter,mem_range,mem_Ico]
      omega
    rw [sum_boole,hfilter]
    have hcard : (Ico (j-r) j).card = r := by simp; omega
    rw [hcard]
    simp only [Nat.cast_id]
    omega

def SeedSet (n : ℕ) (a : ℕ → ℕ) : Finset ℕ := (range n).image a

def Greedy (S : Set ℕ) (n : ℕ) (a : ℕ → ℕ) : Prop :=
  (∀ x, x∈S → 0< x) ∧ (∀ i≤ n, a i∈S) ∧
  (∀ x∈S, x≤ a n → x∈SeedSet (n+1) a) ∧
  ∀ x>a n, x∈S ↔ ¬∃ F : Finset ℕ, F.card=n+1 ∧
    (∀ y∈F, y∈S ∧ y< x) ∧ (∑ y ∈ F,y)=x

theorem seed_min_sum (S : Set ℕ) (n : ℕ) (a : ℕ → ℕ)
    (ha : StrictMono a) (hG : Greedy S n a)
    (F : Finset ℕ) (hF : F.card=n+1) (hsub : ∀ y∈F, y∈S) :
    (∑ i ∈ range (n+1), a i) ≤ ∑ y ∈ F,y := by
  classical
  let E := SeedSet (n+1) a
  have hE : E.card=n+1 := by simp [E,SeedSet,card_image_of_injective _ ha.injective]
  have he : ∑ y ∈ E,y = ∑ i ∈ range (n+1), a i := by
    unfold E SeedSet
    exact sum_image (fun i _ j _ h => ha.injective h)
  have hcard : (E\F).card=(F\E).card := by
    rw [card_sdiff,card_sdiff,hE,hF,inter_comm]
  have hu : ∑ y ∈ E\F,y ≤ ∑ _y ∈ E\F,a n := by
    apply sum_le_sum
    intro y hy
    obtain ⟨i,hi,rfl⟩ := mem_image.mp (mem_sdiff.mp hy).1
    exact ha.monotone (by have h := mem_range.mp hi;omega)
  have hl : ∑ _y ∈ F\E,a n ≤ ∑ y ∈ F\E,y := by
    apply sum_le_sum
    intro y hy
    by_contra! h
    have hh := hG.2.2.1 y (hsub y (mem_sdiff.mp hy).1) h.le
    exact (mem_sdiff.mp hy).2 hh
  rw [sum_const,hcard] at hu
  rw [sum_const] at hl
  rw [←he]
  have h1 := sum_sdiff (f:=fun x : ℕ => x) (show E∩F ⊆ E by exact inter_subset_left)
  have h2 := sum_sdiff (f:=fun x : ℕ => x) (show E∩F ⊆ F by exact inter_subset_right)
  have he1 : E\(E∩F)=E\F := by ext x; simp
  have he2 : F\(E∩F)=F\E := by ext x; simp
  rw [he1] at h1
  rw [he2] at h2
  dsimp only at h1 h2
  omega

theorem forced_initial_block (S : Set ℕ) (n : ℕ) (a : ℕ → ℕ)
    (ha : StrictMono a) (hG : Greedy S n a) :
    ∀ x, a n≤ x → x< a n+(∑ i ∈ range n,a i) → x∈S := by
  intro x hlo hhi
  by_cases h : x=a n
  · subst x; exact hG.2.1 n le_rfl
  apply (hG.2.2.2 x (by omega)).mpr
  rintro ⟨F,hF,hs,hSum⟩
  have hmin := seed_min_sum S n a ha hG F hF (fun y hy => (hs y hy).1)
  rw [sum_range_succ,hSum] at hmin
  omega

noncomputable def TailIndicator (S : Set ℕ) (X : ℕ) (z : ℤ) : ℤ := by
  classical
  exact if (X:ℤ)< z ∧ z.toNat∈S then 1 else 0

theorem tail_binary (S : Set ℕ) (X : ℕ) : Binary (TailIndicator S X) := by
  intro z
  unfold TailIndicator
  split <;> norm_num

theorem tail_forbidden_from_prefix (S : Set ℕ) (n : ℕ) (a : ℕ → ℕ)
    (hG : Greedy S n a) (X : ℕ) (hX : a n≤ X)
    (F : Finset ℕ) (hF : F.card=n) (hsub : ∀ y∈F, y∈S ∧ y≤ X)
    (d : ℕ) (hd : 0<d) (hSum : (∑ y ∈ F,y)=d) :
    Forbidden (TailIndicator S X) d := by
  classical
  intro z
  unfold TailIndicator
  split
  next hz =>
    split
    next hz' =>
      exfalso
      have hp : (0:ℤ)≤ z := by omega
      have he : (z+d).toNat=z.toNat+d := by omega
      have hx : X< z.toNat := by omega
      have hmem : z.toNat∈S := hz.2
      have hmem' : z.toNat+d∈S := by simpa only [he] using hz'.2
      apply (hG.2.2.2 (z.toNat+d) (by omega)).mp hmem'
      have hnot : z.toNat∉F := by
        intro h
        have hh := (hsub _ h).2
        omega
      refine ⟨insert z.toNat F,by rw [card_insert_of_notMem hnot,hF],?_,?_⟩
      · intro y hy
        rcases mem_insert.mp hy with rfl|hy
        · exact ⟨hmem,by omega⟩
        · exact ⟨(hsub y hy).1,by have hh := (hsub y hy).2; omega⟩
      · rw [sum_insert hnot,hSum]
    · norm_num
  · split <;> norm_num

theorem strict_mono_increment (a : ℕ → ℕ) (ha : StrictMono a) (i k : ℕ) :
    a i+k ≤ a (i+k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := ha (show i+k < i+(k+1) by omega)
    omega

theorem seed_sum_lower (a : ℕ → ℕ) (ha : StrictMono a) (h0 : 0< a 0) (n : ℕ) :
    n ≤ ∑ i ∈ range n, a i := by
  have h : ∑ _i ∈ range n, (1:ℕ) ≤ ∑ i ∈ range n,a i := by
    apply sum_le_sum
    intro i _
    have hh := ha.monotone (Nat.zero_le i)
    omega
  simpa using h

theorem seed_sum_band (a : ℕ → ℕ) (ha : StrictMono a) (ha0 : 0< a 0)
    (n : ℕ) (hn : 0< n) (g : ℕ) (hg : a (n-1)< g)
    (j k : ℕ) (hj : 0< j) (hjn : j≤ n)
    (hk : k≤(∑ i ∈ range n,a i)-n) :
    ∃ F : Finset ℕ, F.card=n ∧
      (∀ y ∈ F, y∈SeedSet n a ∨ (g≤ y ∧ y< g+(∑ i ∈ range n,a i))) ∧
      (∑ y ∈ F,y)=j*(g+(∑ i ∈ range (n-1),a i))+k := by
  classical
  let A := ∑ i ∈ range n,a i
  let d := ∑ i ∈ range (n-1),a i
  let b := a (n-1)
  let C := ∑ i ∈ range (n-j),a i
  let T := j*(j-1)/2
  have hA : A=d+b := by
    have h := sum_range_succ a (n-1)
    rw [show n-1+1=n by omega] at h
    exact h
  have hAn : n≤ A := seed_sum_lower a ha ha0 n
  have hd : n-1≤ d := seed_sum_lower a ha ha0 (n-1)
  have hC : C≤ d := sum_le_sum_of_subset_of_nonneg (range_mono (by omega)) (by simp)
  have hT : 2*T=j*(j-1) := by
    dsimp [T]
    have hdiv : 2 ∣ j*(j-1) := (even_iff_two_dvd.mp (Nat.even_mul_pred_self j))
    have h := Nat.div_mul_cancel hdiv
    omega
  have hlo : C+T≤ j*d := by
    by_cases hj1 : j=1
    · subst j
      simp [C,d,T]
    · have hh : j≤2*d := by omega
      have hm := Nat.mul_le_mul_right (j-1) hh
      have hsum : (j-1)*d+d=j*d := by
        have he : j-1+1=j := by omega
        calc
          _ = (j-1+1)*d := by ring
          _ = _ := by rw [he]
      have hmul : 2*d*(j-1)=2*((j-1)*d) := by ring
      rw [hmul] at hm
      omega
  have hupper : A+T≤C+j*b := by
    have h := sum_range_add a (n-j) j
    rw [show n-j+j=n by omega] at h
    change A=C+∑ i ∈ range j,a (n-j+i) at h
    have hT' : ∑ i ∈ range j,(j-1-i)=T := by
      rw [sum_range_reflect (fun i : ℕ => i),sum_range_id]
    have hh : ∑ i ∈ range j,(a (n-j+i)+(j-1-i)) ≤ ∑ _i ∈ range j,b := by
      apply sum_le_sum
      intro i hi
      have hi' := mem_range.mp hi
      have h := strict_mono_increment a ha (n-j+i) (j-1-i)
      rw [show n-j+i+(j-1-i)=n-1 by omega] at h
      exact h
    rw [sum_add_distrib,hT',sum_const,card_range,nsmul_eq_mul] at hh
    change (∑ i ∈ range j,a (n-j+i))+T ≤ j*b at hh
    omega
  let target := j*(g+d)+k
  have hlow : C+j*g+T≤target := by
    dsimp [target]
    rw [Nat.mul_add]
    omega
  have hupp : target≤C+j*g+T+j*(A-j) := by
    have hja : j≤ A := by omega
    have hmul : j*(A-j)=j*A-j*j := Nat.mul_sub_left_distrib _ _ _
    have hmulA : j*A=j*d+j*b := by rw [hA,Nat.mul_add]
    have hmulT : j*(j-1)=j*j-j := by rw [Nat.mul_sub_left_distrib,Nat.mul_one]
    have hmul_le := Nat.mul_le_mul_left j hja
    dsimp [target]
    rw [Nat.mul_add,hmul,hmulA]
    rw [hmulT] at hT
    omega
  let N := target-(C+j*g+T)
  have hN : N≤ j*(A-j) := by dsimp [N];omega
  obtain ⟨F,hF,hFmem,hFsum⟩ := restricted_consecutive_sums g A j N hj (by omega) hN
  let E := SeedSet (n-j) a
  have hEcard : E.card=n-j := by simp [E,SeedSet,card_image_of_injective _ ha.injective]
  have hEsum : ∑ y ∈ E,y=C := by
    unfold E SeedSet
    exact sum_image (fun i _ l _ h => ha.injective h)
  have hEsub : E⊆SeedSet n a := by
    intro y hy
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
    exact mem_image.mpr ⟨i,mem_range.mpr (by have h := mem_range.mp hi;omega),rfl⟩
  have hdis : Disjoint E F := by
    apply disjoint_left.mpr
    intro y hy hFy
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
    have hi' := mem_range.mp hi
    have hle := ha.monotone (show i≤ n-1 by omega)
    have hg' := (hFmem _ hFy).1
    omega
  refine ⟨E∪F, ?_, ?_, ?_⟩
  · rw [card_union_of_disjoint hdis,hEcard,hF]
    omega
  · intro y hy
    rcases mem_union.mp hy with h|h
    · exact Or.inl (hEsub h)
    · exact Or.inr (hFmem y h)
  · rw [sum_union hdis,hEsum,hFsum]
    change C+(j*g+T+N)=target
    dsimp [N]
    omega

theorem actual_greedy_forbidden_band (S : Set ℕ) (n : ℕ) (hn : 0< n)
    (a : ℕ → ℕ) (ha : StrictMono a) (hG : Greedy S n a) :
    let A := ∑ i ∈ range n,a i
    let m := a n+∑ i ∈ range (n-1),a i
    let X := a n+A-1
    Band (TailIndicator S X) (n+1) m (A-n) ∧ Forbidden (TailIndicator S X) A := by
  dsimp
  let A := ∑ i ∈ range n,a i
  let m := a n+∑ i ∈ range (n-1),a i
  let X := a n+A-1
  have ha0 := hG.1 (a 0) (hG.2.1 0 (Nat.zero_le n))
  have hAn : n≤ A := seed_sum_lower a ha ha0 n
  have hX : a n≤ X := by dsimp [X];omega
  have hprefix : ∀ y, y∈SeedSet n a ∨ (a n≤ y ∧ y< a n+A) → y∈S ∧ y≤ X := by
    intro y hy
    rcases hy with he|hb
    · obtain ⟨i,hi,rfl⟩ := mem_image.mp he
      have hi' := mem_range.mp hi
      exact ⟨hG.2.1 i (by omega),le_trans (ha.monotone (by omega)) hX⟩
    · exact ⟨forced_initial_block S n a ha hG y hb.1 hb.2,by dsimp [X];omega⟩
  refine ⟨?_,?_⟩
  · intro j k hj hjn hk
    have hg : a (n-1)< a n := ha (by omega)
    obtain ⟨F,hF,hFmem,hFsum⟩ := seed_sum_band a ha ha0 n hn (a n) hg j k (by omega) (by omega) hk
    have hpos : 0<j*m+k := by
      have hg0 := hG.1 (a n) (hG.2.1 n le_rfl)
      have hm : 0 < m := by dsimp [m];omega
      positivity
    have h := tail_forbidden_from_prefix S n a hG X hX F hF
      (fun y hy => hprefix y (hFmem y hy)) (j*m+k) hpos hFsum
    push_cast at h
    exact h
  · let E := SeedSet n a
    have hcard : E.card=n := by simp [E,SeedSet,card_image_of_injective _ ha.injective]
    have hsum : ∑ y ∈ E,y=A := by
      unfold E SeedSet
      exact sum_image (fun i _ j _ h => ha.injective h)
    exact tail_forbidden_from_prefix S n a hG X hX E hcard
      (fun y hy => hprefix y (Or.inl hy)) A (by omega) hsum

noncomputable def FullIndicator (S : Set ℕ) (z : ℤ) : ℤ := by
  classical
  exact if 0≤ z ∧ z.toNat∈S then 1 else 0

theorem remove_prefix_bound (S : Set ℕ) (X : ℕ) (x : ℤ) (L : ℕ) :
    W (FullIndicator S) x L ≤ W (TailIndicator S X) x L+X+1 := by
  classical
  let J : Finset ℕ := (range L).filter (fun i : ℕ => 0≤x+(i:ℤ) ∧ x+(i:ℤ)≤ X)
  have hpoint (i : ℕ) : FullIndicator S (x+i) ≤
      TailIndicator S X (x+i)+(if i∈J then 1 else 0) ∨ i∉range L := by
    by_cases hi : i∈range L
    · left
      unfold FullIndicator TailIndicator
      by_cases hz : (0:ℤ)≤x+i
      · by_cases hx : (x+(i:ℤ))≤ X
        · have hJ : i∈J := by simp [J,hi,hz,hx]
          simp [hJ,hz]
          split <;> omega
        · have hX : (X:ℤ)< x+i := by omega
          by_cases hs : (x+(i:ℤ)).toNat∈S
          · simp [hz,hX,hs]; positivity
          · simp [hs]; positivity
      · have hX : ¬((X:ℤ)< x+i) := by omega
        simp [hz,hX]; positivity
    · exact Or.inr hi
  have hh : W (FullIndicator S) x L ≤
      W (TailIndicator S X) x L+(J.card:ℤ) := by
    unfold W
    have hJ : (range L).filter (fun i => i∈J)=J := by ext i; simp [J]
    have hh : ∑ i ∈ range L, FullIndicator S (x+i) ≤
        ∑ i ∈ range L, (TailIndicator S X (x+i)+(if i∈J then 1 else 0)) := by
      apply sum_le_sum
      intro i hi
      exact (hpoint i).resolve_right (by simpa using hi)
    rwa [sum_add_distrib,sum_boole,hJ] at hh
  let φ := fun i : ℕ => (x+(i:ℤ)).toNat
  have hinj : Set.InjOn φ J := by
    intro i hi j hj he
    have hi' := (mem_filter.mp hi).2.1
    have hj' := (mem_filter.mp hj).2.1
    dsimp [φ] at he
    omega
  have hsub : J.image φ ⊆ range (X+1) := by
    intro y hy
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
    have hh := (mem_filter.mp hi).2.2
    have hh' := (mem_filter.mp hi).2.1
    apply mem_range.mpr
    dsimp [φ]
    omega
  have hc := card_le_card hsub
  rw [card_range,card_image_iff.mpr hinj] at hc
  omega

theorem seed_sum_strong (a : ℕ → ℕ) (ha : StrictMono a) (ha0 : 0< a 0)
    (n : ℕ) (hn : 3≤ n) : 2*n≤∑ i ∈ range n,a i := by
  have h : ∑ i ∈ range n,(i+1) ≤ ∑ i ∈ range n,a i := by
    apply sum_le_sum
    intro i _
    have hh := strict_mono_increment a ha 0 i
    simp only [zero_add] at hh
    omega
  rw [sum_add_distrib,sum_range_id,sum_const,card_range,nsmul_eq_mul,Nat.mul_one] at h
  change n*(n-1)/2+n≤∑ i ∈ range n,a i at h
  have hn' : 2≤ n-1 := by omega
  have hm := Nat.mul_le_mul_left n hn'
  omega

theorem actual_greedy_all_window_bounds (S : Set ℕ) (n : ℕ) (hn : 0< n)
    (a : ℕ → ℕ) (ha : StrictMono a) (hG : Greedy S n a) :
    let A := ∑ i ∈ range n,a i
    let m := a n+∑ i ∈ range (n-1),a i
    let X := a n+A-1
    (∀ x L, ((n:ℤ)+1)*W (FullIndicator S) x L ≤
      (L:ℤ)+((n:ℤ)+1)*(((n:ℤ)+1)*m+(A-n:ℕ))+((n:ℤ)+1)*(X+1)) ∧
    (2*n≤ A → ∀ x L, (2+4*((n:ℤ)+1))*W (FullIndicator S) x L ≤
       4*(L:ℤ)+4*((n:ℤ)+1)*(((n:ℤ)+1)*m+(A-n:ℕ))+2*(m:ℤ)+A+n+
        (2+4*((n:ℤ)+1))*(X+1)) ∧
    (n=2 → A<4 → ∀ x L, 20*W (FullIndicator S) x L ≤
      6*(L:ℤ)+57*(m:ℤ)+24+20*(X+1)) := by
  dsimp
  let A := ∑ i ∈ range n,a i
  let m := a n+∑ i ∈ range (n-1),a i
  let X := a n+A-1
  obtain ⟨hband,hforbid⟩ := actual_greedy_forbidden_band S n hn a ha hG
  change Band (TailIndicator S X) (n+1) m (A-n) at hband
  change Forbidden (TailIndicator S X) A at hforbid
  have hf := tail_binary S X
  refine ⟨?_,?_,?_⟩
  · intro x L
    have h1 := finite_window_general_bound _ hf (n+1) m (A-n) hband x L
    have h2 := remove_prefix_bound S X x L
    have h3 := mul_le_mul_of_nonneg_left h2 (show 0≤((n:ℤ)+1) by positivity)
    push_cast at h1
    change ((n:ℤ)+1)*W (FullIndicator S) x L ≤
      (L:ℤ)+((n:ℤ)+1)*(((n:ℤ)+1)*m+(A-n:ℕ))+((n:ℤ)+1)*(X+1)
    linarith
  · intro hA x L
    have h1 := finite_window_historical_gap _ hf (n+1) m A (by omega) (by omega)
      (by simpa only [Nat.add_sub_cancel] using hband) hforbid x L
    have h2 := remove_prefix_bound S X x L
    have h3 := mul_le_mul_of_nonneg_left h2 (show 0≤(2+4*((n:ℤ)+1)) by positivity)
    simp only [Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one] at h1
    change (2+4*((n:ℤ)+1))*W (FullIndicator S) x L ≤
      4*(L:ℤ)+4*((n:ℤ)+1)*(((n:ℤ)+1)*m+(A-n:ℕ))+2*(m:ℤ)+A+n+
        (2+4*((n:ℤ)+1))*(X+1)
    linarith
  · intro hn2 hA x L
    have ha0 := hG.1 (a 0) (hG.2.1 0 (Nat.zero_le n))
    have h01 := ha (show 0<1 by omega)
    have hAs : A=a 0+a 1 := by dsimp [A]; rw [hn2]; simp [sum_range_succ]
    have hA3 : A=3 := by omega
    have hband' : Band (TailIndicator S X) 3 m 1 := by simpa [hn2,hA3] using hband
    have hforbid' : Forbidden (TailIndicator S X) 3 := by simpa [hA3] using hforbid
    have h1 := finite_window_three_seed_exception _ hf m hband' hforbid' x L
    have h2 := remove_prefix_bound S X x L
    change 20*W (FullIndicator S) x L ≤ 6*(L:ℤ)+57*(m:ℤ)+24+20*(X+1)
    linarith

def DensityAtMost (S : Set ℕ) (q : ℝ) : Prop :=
  ∀ ε : ℝ, 0<ε → ∃ L0 : ℕ, 0 < L0 ∧ ∀ x : ℤ, ∀ L≥ L0,
    (W (FullIndicator S) x L : ℝ)/(L:ℝ) ≤ q+ε

theorem finite_window_implies_density (S : Set ℕ) (a b C : ℤ)
    (ha : 0 < a) (h : ∀ x L, a*W (FullIndicator S) x L ≤ b*(L:ℤ)+C) :
    DensityAtMost S ((b:ℝ)/a) := by
  intro ε hε
  have ha' : 0<(a:ℝ) := by exact_mod_cast ha
  obtain ⟨L0,hL0⟩ := exists_nat_gt (max 0 ((C:ℝ)/((a:ℝ)*ε)))
  have hL0' : 0 < L0 := by
    have h := lt_of_le_of_lt (le_max_left 0 ((C:ℝ)/((a:ℝ)*ε))) hL0
    exact_mod_cast h
  refine ⟨L0,hL0',?_⟩
  intro x L hL
  have hL' : 0<(L:ℝ) := by exact_mod_cast (lt_of_lt_of_le hL0' hL)
  have hCL0 := lt_of_le_of_lt (le_max_right 0 ((C:ℝ)/((a:ℝ)*ε))) hL0
  have hpos : 0<(a:ℝ)*ε := mul_pos ha' hε
  have hC := (div_lt_iff₀ hpos).mp hCL0
  have hLL0 : (L0:ℝ)≤ L := by exact_mod_cast hL
  have hC' := lt_of_lt_of_le hC (mul_le_mul_of_nonneg_right hLL0 hpos.le)
  have hh := h x L
  have hh' : (a:ℝ)*(W (FullIndicator S) x L : ℝ) ≤ (b:ℝ)*(L:ℝ)+C := by exact_mod_cast hh
  apply (div_le_iff₀ hL').mpr
  have hcalc : (((b:ℝ)/a+ε)*(L:ℝ))*(a:ℝ)=(b:ℝ)*L+(L:ℝ)*((a:ℝ)*ε)  := by field_simp
  apply le_of_mul_le_mul_right _ ha'
  rw [hcalc]
  nlinarith

theorem density_mono (S : Set ℕ) (p q : ℝ) (h : p≤ q) (hp : DensityAtMost S p) :
    DensityAtMost S q := by
  intro ε hε
  obtain ⟨L0,hL0,hL⟩ := hp ε hε
  exact ⟨L0,hL0,fun x L hL' => le_trans (hL x L hL') (by linarith)⟩

theorem actual_greedy_density_bounds (S : Set ℕ) (n : ℕ) (hn : 0< n)
    (a : ℕ → ℕ) (ha : StrictMono a) (hG : Greedy S n a) :
    DensityAtMost S (1/((n:ℝ)+1)) ∧
    (2*n≤(∑ i ∈ range n,a i) → DensityAtMost S (2/(2*((n:ℝ)+1)+1))) ∧
    (3≤ n → DensityAtMost S (2/(2*((n:ℝ)+1)+1))) ∧
    (n=2 → DensityAtMost S (3/10)) := by
  let A := ∑ i ∈ range n,a i
  let m := a n+∑ i ∈ range (n-1),a i
  let X := a n+A-1
  obtain ⟨h1,h2,h3⟩ := actual_greedy_all_window_bounds S n hn a ha hG
  have hd1 : DensityAtMost S (1/((n:ℝ)+1)) := by
    have hh := finite_window_implies_density S ((n:ℤ)+1) 1
      (((n:ℤ)+1)*(((n:ℤ)+1)*m+(A-n:ℕ))+((n:ℤ)+1)*(X+1))
      (by positivity) (by
        intro x L
        have h := h1 x L
        change ((n:ℤ)+1)*W (FullIndicator S) x L ≤
          (L:ℤ)+((n:ℤ)+1)*(((n:ℤ)+1)*m+(A-n:ℕ))+((n:ℤ)+1)*(X+1) at h
        linarith)
    simpa using hh
  have hd2 : 2*n≤ A → DensityAtMost S (2/(2*((n:ℝ)+1)+1)) := by
    intro hA
    have hh := finite_window_implies_density S (2+4*((n:ℤ)+1)) 4
      (4*((n:ℤ)+1)*(((n:ℤ)+1)*m+(A-n:ℕ))+2*(m:ℤ)+A+n+
        (2+4*((n:ℤ)+1))*(X+1)) (by positivity) (by
        intro x L
        have h := h2 hA x L
        change (2+4*((n:ℤ)+1))*W (FullIndicator S) x L ≤
          4*(L:ℤ)+4*((n:ℤ)+1)*(((n:ℤ)+1)*m+(A-n:ℕ))+2*(m:ℤ)+A+n+
          (2+4*((n:ℤ)+1))*(X+1) at h
        linarith)
    push_cast at hh
    convert hh using 1
    field_simp
    ring
  refine ⟨hd1,hd2,?_,?_⟩
  · intro hn3
    exact hd2 (seed_sum_strong a ha (hG.1 _ (hG.2.1 0 (Nat.zero_le n))) n hn3)
  · intro hn2
    by_cases hA : 2*n≤ A
    · apply density_mono S _ _ ?_ (hd2 hA)
      rw [hn2]
      norm_num
    · have hA4 : A<4 := by omega
      have hh := finite_window_implies_density S 20 6 (57*(m:ℤ)+24+20*(X+1))
        (by norm_num) (by
          intro x L
          have h := h3 hn2 hA4 x L
          change 20*W (FullIndicator S) x L ≤ 6*(L:ℤ)+57*(m:ℤ)+24+20*(X+1) at h
          linarith)
      norm_num at hh ⊢
      exact hh

theorem historical_strict_density_gap (S : Set ℕ) (n : ℕ) (hn : 2≤ n)
    (a : ℕ → ℕ) (ha : StrictMono a) (hG : Greedy S n a) :
    let q : ℝ := if n=2 then 3/10 else 2/(2*((n:ℝ)+1)+1)
    DensityAtMost S q ∧ q<1/((n:ℝ)+1) := by
  dsimp
  obtain ⟨_,_,hh,he⟩ := actual_greedy_density_bounds S n (by omega) a ha hG
  by_cases h : n=2
  · simp [h,he h]
    norm_num
  · simp only [if_neg h]
    refine ⟨hh (by omega),?_⟩
    apply (div_lt_div_iff₀ (by positivity) (by positivity)).mpr
    linarith

#print axioms actual_greedy_density_bounds
#print axioms historical_strict_density_gap
#print axioms density_mono
#print axioms finite_window_implies_density
#print axioms seed_sum_strong
#print axioms actual_greedy_all_window_bounds
#print axioms actual_greedy_forbidden_band
#print axioms remove_prefix_bound
#print axioms strict_mono_increment
#print axioms seed_sum_lower
#print axioms seed_sum_band
#print axioms seed_min_sum
#print axioms forced_initial_block
#print axioms tail_binary
#print axioms tail_forbidden_from_prefix
#print axioms restricted_consecutive_sums
end GreedySumfree
