import Mathlib.Tactic
import Mathlib.Data.List.Basic
import Mathlib.Algebra.Order.Floor.Ring
namespace SSS
abbrev Q := ℚ
def step (h x : Q) : Q := max 0 (h+x)
def reflect (h : Q) (l : List Q) : Q := l.foldl step h
def Safe (T : Q) (h : Q) : List Q → Prop
  | [] => 0 ≤ h ∧ h ≤ T
  | x::xs => (0 ≤ h ∧ h ≤ T) ∧ Safe T (step h x) xs
def Stock (H : Q) (s : Q) (l : List Q) : Prop :=
  ∀ p q, l = p ++ q → 0 ≤ s+p.sum ∧ s+p.sum ≤ H
def Bound (H : Q) (l : List Q) : Prop :=
  ∀ p m q, l = p ++ m ++ q → m.sum ≤ H

theorem step_mono {h k x y : Q} (hh : h ≤ k) (hx : x ≤ y) :
    step h x ≤ step k y := by
  unfold step
  exact max_le_max le_rfl (add_le_add hh hx)

theorem step_nonneg (h x : Q) : 0 ≤ step h x := le_max_left _ _

theorem safe_mono {T h k : Q} {l : List Q}
    (hh : 0 ≤ h) (hk : h ≤ k) (hs : Safe T k l) : Safe T h l := by
  induction l generalizing h k with
  | nil => exact ⟨hh, hk.trans hs.2⟩
  | cons x xs ih =>
    exact ⟨⟨hh, hk.trans hs.1.2⟩,
      ih (step_nonneg _ _) (step_mono hk le_rfl) hs.2⟩

theorem safe_prefix {T h : Q} {l p q : List Q} (e : l = p ++ q)
    (hs : Safe T h l) : Safe T h p ∧ Safe T (reflect h p) q := by
  subst l
  induction p generalizing h with
  | nil =>
    cases q with
    | nil => exact ⟨hs,hs⟩
    | cons x xs => exact ⟨hs.1,hs⟩
  | cons x xs ih =>
    have z := ih hs.2
    exact ⟨⟨hs.1,z.1⟩, z.2⟩

theorem safe_start {T h : Q} {l : List Q} (hs : Safe T h l) : 0 ≤ h ∧ h ≤ T := by
  cases l with
  | nil => exact hs
  | cons x xs => exact hs.1

theorem reflect_lower (h : Q) (l : List Q) : h+l.sum ≤ reflect h l := by
  induction l generalizing h with
  | nil => simp [reflect]
  | cons x xs ih =>
    change h+(x+xs.sum) ≤ reflect (step h x) xs
    unfold step at *
    linarith [ih (max 0 (h+x)), le_max_right 0 (h+x)]

theorem safe_bound {T h : Q} {l : List Q} (hs : Safe T h l) : Bound T l := by
  intro p m q e
  have a := safe_prefix (p := p) (q := m++q) (by simpa [List.append_assoc] using e) hs
  have b := safe_prefix (l := m++q) (p := m) (q := q) rfl a.2
  have hh := safe_start a.2
  have hT := (safe_start b.2).2
  linarith [reflect_lower (reflect h p) m,hh.1]

theorem reflect_suffix (l : List Q) : ∃ p m, l = p++m ∧ reflect 0 l = m.sum := by
  -- induction from the right
  induction l using List.reverseRecOn with
  | nil => exact ⟨[],[],rfl,rfl⟩
  | append_singleton l x ih =>
    obtain ⟨p,m,e,hr⟩ := ih
    have hf : reflect 0 (l++[x]) = step (reflect 0 l) x := by simp [reflect,List.foldl_append]
    by_cases h : reflect 0 l+x ≤ 0
    · exact ⟨l++[x],[],by simp,by rw [hf]; simp [step,max_eq_left h]⟩
    · refine ⟨p,m++[x],?_,?_⟩
      · rw [e,List.append_assoc]
      · rw [hf,step,max_eq_right (le_of_lt (lt_of_not_ge h)),hr,List.sum_append]
        simp

theorem bound_reflect {T : Q} {l : List Q} (hb : Bound T l) :
    reflect 0 l ≤ T := by
  obtain ⟨p,m,e,hr⟩ := reflect_suffix l
  rw [hr]
  exact hb p m [] (by simpa using e)

theorem reflect_append (h : Q) (l r : List Q) :
    reflect h (l++r) = reflect (reflect h l) r := by simp [reflect,List.foldl_append]

theorem bound_safe {T : Q} {l : List Q} (hb : Bound T l) : Safe T 0 l := by
  have aux : ∀ (p r : List Q), Bound T (p++r) → Safe T (reflect 0 p) r := by
    intro p r
    induction r generalizing p with
    | nil =>
      intro b
      have bp : Bound T p := by simpa using b
      have h0 : 0 ≤ reflect 0 p := by
        induction p using List.reverseRecOn with
        | nil => rfl
        | append_singleton p x ih =>
          rw [reflect_append]
          exact step_nonneg _ _
      exact ⟨h0,bound_reflect bp⟩
    | cons x xs ih =>
      intro b
      have bp : Bound T p := by
        intro a m q e
        apply b a m (q++x::xs)
        rw [e]
        simp [List.append_assoc]
      have h0 : 0 ≤ reflect 0 p := by
        induction p using List.reverseRecOn with
        | nil => rfl
        | append_singleton p x ih =>
          rw [reflect_append]
          exact step_nonneg _ _
      refine ⟨⟨h0,bound_reflect bp⟩,?_⟩
      have z := ih (p++[x]) (by simpa [List.append_assoc] using b)
      rw [reflect_append] at z
      exact z
  exact aux [] l (by simpa using hb)

theorem stock_rotate {H : Q} {a b : List Q}
    (hs : Stock H 0 (a++b)) (hz : (a++b).sum = 0) :
    Stock H a.sum (b++a) := by
  intro p q e
  rcases List.append_eq_append_iff.mp e with ⟨r,hb,hq⟩ | ⟨r,hp,ha⟩
  · have z := hs r (q++b) (by rw [hq]; simp [List.append_assoc])
    have hab : a.sum + b.sum = 0 := by simpa [List.sum_append] using hz
    rw [hb,List.sum_append]
    constructor <;> linarith [z.1,z.2]
  · have z := hs (a++p) r (by rw [hp]; simp [List.append_assoc])
    rw [List.sum_append] at z
    simpa using z

theorem stock_bound {H s : Q} {l : List Q} (hs : Stock H s l) :
    Bound H l := by
  intro p m q e
  have h1 := hs p (m++q) (by simpa [List.append_assoc] using e)
  have h2 := hs (p++m) q e
  rw [List.sum_append] at h2
  linarith [h1.1,h2.2]

inductive Decode : List Q → List Q → Prop
  | nil : Decode [] []
  | keep {x y xs ys} : y ≤ x → Decode xs ys → Decode (x::xs) (y::ys)
  | erase {x xs ys} : 0 ≤ x → Decode xs ys → Decode (x::xs) ys

theorem decode_safe {H h k : Q} {l r : List Q}
    (hd : Decode l r) (hs : Safe H h l) (hk : 0 ≤ k) (hh : k ≤ h) :
    Safe H k r := by
  induction hd generalizing h k with
  | nil => exact ⟨hk,hh.trans hs.2⟩
  | keep hxy hd ih =>
    exact ⟨⟨hk,hh.trans hs.1.2⟩,
      ih hs.2 (step_nonneg _ _) (step_mono hh hxy)⟩
  | @erase x xs ys hx hd ih =>
    exact ih hs.2 hk (hh.trans (by unfold step; linarith [le_max_right 0 (h+x)]))

theorem decode_bound {H : Q} {l r : List Q}
    (hd : Decode l r) (hb : Bound H l) : Bound H r :=
  safe_bound (decode_safe hd (bound_safe hb) le_rfl le_rfl)

theorem tagged_last_decode {H v : Q} {a b r : List Q}
    (hs : Stock H 0 (a++v::b)) (hz : (a++v::b).sum = 0)
    (hd : Decode (b++a) r) : Bound H r := by
  have hs' : Stock H 0 ((a++[v])++b) := by simpa [List.append_assoc] using hs
  have hz' : ((a++[v])++b).sum = 0 := by simpa [List.append_assoc] using hz
  have hrot := stock_bound (stock_rotate hs' hz')
  have hbound : Bound H (b++a) := by
    intro p m q e
    exact hrot p m (q++[v]) (by rw [← List.append_assoc,e]; simp [List.append_assoc])
  exact decode_bound hd hbound


theorem safe_append {T h : Q} {a b : List Q}
    (ha : Safe T h a) (hb : Safe T (reflect h a) b) : Safe T h (a++b) := by
  induction a generalizing h with
  | nil => exact hb
  | cons x xs ih => exact ⟨ha.1, ih ha.2 hb⟩

theorem reflect_clip {T h : Q} {l : List Q} (hs : Safe T h l) :
    Safe T h (l.map (max (-T))) ∧ reflect h (l.map (max (-T))) = reflect h l := by
  induction l generalizing h with
  | nil => exact ⟨hs,rfl⟩
  | cons x xs ih =>
    have eq : step h (max (-T) x) = step h x := by
      by_cases hx : -T ≤ x
      · rw [max_eq_right hx]
      · have ht := hs.1.2
        rw [max_eq_left (le_of_lt (lt_of_not_ge hx))]
        unfold step
        rw [max_eq_left (by linarith),max_eq_left (by linarith)]
    have z := ih hs.2
    exact ⟨⟨hs.1,by rw [eq]; exact z.1⟩,by simp only [List.map_cons,reflect,List.foldl_cons]; change reflect (step h (max (-T) x)) _ = reflect (step h x) _; rw [eq]; exact z.2⟩

theorem safe_end {T h : Q} {l : List Q} (hs : Safe T h l) :
    0 ≤ reflect h l ∧ reflect h l ≤ T := by
  induction l generalizing h with
  | nil => exact hs
  | cons x xs ih => exact ih hs.2

theorem append_virtual {T : Q} {l : List Q} (hs : Safe T 0 l) :
    let b := l.map (max (-T)) ++ [-T]
    Safe T 0 b ∧ reflect 0 b = 0 ∧ b.sum ≤ 0 ∧ ∀ x ∈ b, -T ≤ x := by
  dsimp
  have hc := reflect_clip hs
  have ht := safe_end hc.1
  have hz : step (reflect 0 (l.map (max (-T)))) (-T) = 0 := by
    unfold step
    exact max_eq_left (by linarith [ht.2])
  have h : Safe T (reflect 0 (l.map (max (-T)))) [-T] :=
    ⟨ht,by rw [hz]; exact ⟨le_rfl,(safe_start hs).2⟩⟩
  have he : reflect 0 (l.map (max (-T))++[-T]) = 0 := by
    rw [reflect_append]
    exact hz
  refine ⟨safe_append hc.1 h,he,?_,?_⟩
  · have u := reflect_lower 0 (l.map (max (-T))++[-T])
    linarith
  · intro x hx
    simp only [List.mem_append,List.mem_map,List.mem_singleton] at hx
    rcases hx with ⟨y,_,rfl⟩ | rfl
    · exact le_max_left _ _
    · exact le_rfl

theorem stock_cons {H s x : Q} {l : List Q}
    (hs : 0 ≤ s ∧ s ≤ H) (ht : Stock H (s+x) l) : Stock H s (x::l) := by
  intro p q e
  cases p with
  | nil => simpa using hs
  | cons y p =>
    simp only [List.cons_append,List.cons.injEq] at e
    obtain ⟨rfl,he⟩ := e
    have z := ht p q he
    simpa [List.sum_cons,add_assoc] using z

theorem stock_replicate_append {H s η : Q} {k : ℕ} {l : List Q}
    (hη : 0 ≤ η) (h0 : 0 ≤ s) (h1 : Stock H (s+(k:Q)*η) l) :
    Stock H s (List.replicate k η ++ l) := by
  induction k generalizing s with
  | zero => simpa using h1
  | succ k ih =>
    have he : s+(↑(k+1):Q)*η = (s+η)+(k:Q)*η := by push_cast; ring
    rw [he] at h1
    have hs1 := h1 [] l (by simp)
    simp only [List.sum_nil,add_zero] at hs1
    have hk : 0 ≤ (k:Q)*η := mul_nonneg (by positivity) hη
    exact stock_cons ⟨h0,by linarith [hs1.2]⟩ (ih (by linarith) h1)

theorem fill_step {T η h s x : Q} (hη : 0 < η)
    (hh : 0 ≤ h) (hT : h ≤ T) (hs : h ≤ s) (hs' : s < h+η)
    (hx : -T ≤ x) :
    ∃ k : ℕ, let t := s+(k:Q)*η
      0 ≤ t ∧ t ≤ T+η ∧ step h x ≤ t+x ∧ t+x < step h x+η := by
  by_cases hp : 0 ≤ s+x
  · refine ⟨0,?_⟩
    dsimp
    simp only [zero_mul,add_zero]
    have hp' : step h x ≤ s+x := max_le hp (by linarith)
    have hh' : s+x < step h x+η := by unfold step; linarith [le_max_right 0 (h+x)]
    exact ⟨by linarith,by linarith,hp',hh'⟩
  · let z : Q := -(s+x)/η
    let k : ℤ := ⌈z⌉
    have hz : 0 ≤ z := div_nonneg (by linarith) hη.le
    have hk : 0 ≤ k := by exact_mod_cast hz.trans (Int.le_ceil z)
    have hcast : ((k.toNat:ℕ):Q) = (k:Q) := by exact_mod_cast Int.toNat_of_nonneg hk
    have hle : z ≤ (k:Q) := Int.le_ceil z
    have hlt : (k:Q) < z+1 := Int.ceil_lt_add_one z
    have hmul : z*η = -(s+x) := by dsimp [z]; field_simp
    have h1 := mul_le_mul_of_nonneg_right hle hη.le
    have h2 := mul_lt_mul_of_pos_right hlt hη
    rw [hmul] at h1
    rw [add_mul,hmul,one_mul] at h2
    have hstep : step h x = 0 := max_eq_left (by linarith)
    refine ⟨k.toNat,?_⟩
    dsimp
    rw [hcast,hstep]
    constructor
    · linarith [mul_nonneg (show 0 ≤ (k:Q) by exact_mod_cast hk) hη.le]
    exact ⟨by linarith,by linarith,by linarith⟩

inductive Filled (η : Q) : List Q → List Q → ℕ → Prop
  | nil : Filled η [] [] 0
  | cons {x xs ys k m} : Filled η xs ys m →
      Filled η (x::xs) (List.replicate k η ++ x::ys) (k+m)

theorem filled_sum {η : Q} {l r : List Q} {k : ℕ}
    (hf : Filled η l r k) : r.sum = l.sum+(k:Q)*η := by
  induction hf with
  | nil => simp
  | cons hf ih =>
    rw [List.sum_append,List.sum_replicate,List.sum_cons,ih,List.sum_cons]
    simp only [nsmul_eq_mul,Nat.cast_add]
    ring

theorem fill_exists {T η h s : Q} {l : List Q}
    (hη : 0 < η) (hsafe : Safe T h l)
    (hlo : h ≤ s) (hhi : s < h+η)
    (hx : ∀ x ∈ l, -T ≤ x) :
    ∃ (r : List Q) (k : ℕ), Filled η l r k ∧ Stock (T+η) s r ∧
        reflect h l ≤ s+r.sum ∧ s+r.sum < reflect h l+η := by
  induction l generalizing h s with
  | nil =>
    refine ⟨[],0,Filled.nil,?_,?_,?_⟩
    · intro p q he
      simp at he
      obtain ⟨rfl,rfl⟩ := he
      simp
      exact ⟨by linarith [hsafe.1],by linarith [hsafe.2]⟩
    · simpa [reflect] using hlo
    · simpa [reflect] using hhi
  | cons x xs ih =>
    obtain ⟨k,hk⟩ := fill_step hη hsafe.1.1 hsafe.1.2 hlo hhi
      (hx x (by simp))
    dsimp at hk
    obtain ⟨r,m,hr,hstock,h1,h2⟩ := ih hsafe.2 hk.2.2.1 hk.2.2.2 (by
      intro y hy; exact hx y (by simp [hy]))
    refine ⟨List.replicate k η ++ x::r,k+m,Filled.cons hr,?_,?_,?_⟩
    · apply stock_replicate_append hη.le (by linarith [hsafe.1.1])
      exact stock_cons ⟨hk.1,hk.2.1⟩ hstock
    · change reflect (step h x) xs ≤ _
      rw [List.sum_append,List.sum_replicate,List.sum_cons]
      simp only [nsmul_eq_mul]
      linarith
    · change _ < reflect (step h x) xs+η
      rw [List.sum_append,List.sum_replicate,List.sum_cons]
      simp only [nsmul_eq_mul]
      linarith

theorem balanced_filler {T η : Q} {l : List Q} {K : ℕ}
    (hη : 0 < η) (hs : Safe T 0 l) (he : reflect 0 l = 0)
    (hx : ∀ x ∈ l, -T ≤ x) (ht : l.sum + (K:Q)*η = 0) :
    ∃ r, Filled η l r K ∧ Stock (T+η) 0 r ∧ r.sum = 0 := by
  obtain ⟨r,k,hf,hstock,h1,h2⟩ := fill_exists hη hs le_rfl (by linarith) hx
  rw [he,zero_add] at h1 h2
  have hsum := filled_sum hf
  have hle : K ≤ k := by
    by_contra h
    have hlt : (k:Q) < K := by exact_mod_cast (lt_of_not_ge h)
    have hm := mul_lt_mul_of_pos_right hlt hη
    linarith
  have hlt : k < K+1 := by
    by_contra h
    have hge : (K:Q)+1 ≤ k := by exact_mod_cast (le_of_not_gt h)
    have hm := mul_le_mul_of_nonneg_right hge hη.le
    rw [add_mul,one_mul] at hm
    linarith
  have hk : k=K := by omega
  subst k
  exact ⟨r,hf,hstock,by linarith⟩


theorem stock_zero_filler {T : Q} {l : List Q}
    (hs : Safe T 0 l) (he : reflect 0 l = 0) (hz : l.sum = 0) :
    Stock T 0 l := by
  intro p q e
  have hp := safe_prefix e hs
  have hr := reflect_lower 0 p
  have hrq := reflect_lower (reflect 0 p) q
  have hfinal : reflect (reflect 0 p) q = 0 := by rw [← reflect_append,← e,he]
  have hsum : p.sum + q.sum = 0 := by rw [e,List.sum_append] at hz; exact hz
  have h0 := (safe_end hp.1).1
  have hT := (safe_end hp.1).2
  constructor <;> linarith

theorem filled_perm {η : Q} {l r : List Q} {k : ℕ} (hf : Filled η l r k) :
    r.Perm (l++List.replicate k η) := by
  induction hf with
  | nil => exact List.Perm.nil
  | @cons x xs ys k m h ih =>
    have z := List.Perm.append_right (List.replicate k η) (List.Perm.cons x ih)
    have h1 : (List.replicate k η ++ x::ys).Perm ((x::ys)++List.replicate k η) := List.perm_append_comm
    have h2 := h1.trans z
    simpa [List.cons_append,List.append_assoc,←List.replicate_add,Nat.add_comm m k] using h2


theorem clipped_virtual_completion {T η : Q} {l : List Q} {K : ℕ}
    (hb : Bound T l) (hη : 0 < η)
    (ht : (l.map (max (-T))++[-T]).sum +(K:Q)*η = 0) :
    ∃ r, r.Perm (l.map (max (-T))++[-T]++List.replicate K η) ∧
      Stock (T+η) 0 r ∧ r.sum = 0 := by
  have z := append_virtual (bound_safe hb)
  obtain ⟨r,hf,hs,hz⟩ := balanced_filler hη z.1 z.2.1 z.2.2.2 ht
  exact ⟨r,filled_perm hf,hs,hz⟩

theorem clipped_virtual_zero {T : Q} {l : List Q}
    (hb : Bound T l) (ht : (l.map (max (-T))++[-T]).sum = 0) :
    Stock T 0 (l.map (max (-T))++[-T]) := by
  have z := append_virtual (bound_safe hb)
  exact stock_zero_filler z.1 z.2.1 ht

theorem clipped_virtual_total {T : Q} {l : List Q} (hb : Bound T l) :
    0 ≤ -(l.map (max (-T))++[-T]).sum :=
  neg_nonneg.mpr (append_virtual (bound_safe hb)).2.2.1

theorem sum_lower_bound {T : Q} {l : List Q} (hx : ∀ x ∈ l, -T ≤ x) :
    -(l.length:Q)*T ≤ l.sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.length_cons,Nat.cast_add,Nat.cast_one,List.sum_cons]
    have hh := hx x (by simp)
    have ht := ih (by intro y hy; exact hx y (by simp [hy]))
    linarith

theorem filler_budget {E δ T : Q} {n : ℕ}
    (hE : 0 < E) (hd : 0 < δ) (hT : 0 < T) (hbound : E ≤ ((n:Q)+1)*T) :
    let K := (⌈E/(δ*T)⌉ : ℤ).toNat
    let η := E/(K:Q)
    0 < K ∧ 0 < η ∧ η ≤ δ*T ∧ (K:Q)*η = E ∧
      K ≤ (⌈((n:Q)+1)/δ⌉ : ℤ).toNat := by
  dsimp
  let z : Q := E/(δ*T)
  let k : ℤ := ⌈z⌉
  let K := k.toNat
  have hz : 0 < z := div_pos hE (mul_pos hd hT)
  have hk : 0 < k := by exact_mod_cast hz.trans_le (Int.le_ceil z)
  have hK : 0 < K := by omega
  have hkQ : 0 < (K:Q) := by exact_mod_cast hK
  have hcast : (K:Q) = (k:Q) := by exact_mod_cast Int.toNat_of_nonneg hk.le
  have hle : z ≤ (K:Q) := by rw [hcast]; exact Int.le_ceil z
  have hmul : E ≤ (K:Q)*(δ*T) := (div_le_iff₀ (mul_pos hd hT)).mp hle
  have hη : E/(K:Q) ≤ δ*T := (div_le_iff₀ hkQ).mpr (by linarith)
  have hZ : z ≤ ((n:Q)+1)/δ := by
    apply (div_le_iff₀ (mul_pos hd hT)).mpr
    have hx : (((n:Q)+1)/δ)*(δ*T) = ((n:Q)+1)*T := by field_simp
    rw [hx]
    exact hbound
  have hceil := Int.ceil_mono hZ
  exact ⟨hK,div_pos hE hkQ,hη,by change (K:Q)*(E/(K:Q)) = E; field_simp,Int.toNat_le_toNat hceil⟩

theorem approximation_factor {δ ε : Q}
    (hd : 0 ≤ δ) (hquarter : δ ≤ 1/4) (he : 6*δ ≤ ε) :
    (3/2:Q)*(1+δ)^2 ≤ 3/2+ε := by
  have hh := mul_nonneg hd (show 0 ≤ 1/4-δ by linarith)
  nlinarith


theorem clipped_virtual_budget {T : Q} {l : List Q} :
    -(l.map (max (-T))++[-T]).sum ≤ ((l.length:Q)+1)*T := by
  have h := sum_lower_bound (T := T) (l := l.map (max (-T))++[-T]) (by
    intro x hx
    simp only [List.mem_append,List.mem_map,List.mem_singleton] at hx
    rcases hx with ⟨y,_,rfl⟩ | rfl
    · exact le_max_left _ _
    · exact le_rfl)
  simp only [List.length_append,List.length_map,List.length_cons,List.length_nil,zero_add,Nat.cast_add,Nat.cast_one] at h
  linarith

theorem guessed_balanced_stock {T δ : Q} {l : List Q}
    (hT : 0 < T) (hd : 0 < δ) (hb : Bound T l) :
    let b := l.map (max (-T))++[-T]
    let E := -b.sum
    let K := (⌈E/(δ*T)⌉ : ℤ).toNat
    let η := if K=0 then 0 else E/(K:Q)
    0 ≤ E ∧ η ≤ δ*T ∧ K ≤ (⌈((l.length:Q)+1)/δ⌉ : ℤ).toNat ∧
      ∃ r, r.Perm (b++List.replicate K η) ∧ Stock (T+η) 0 r ∧ r.sum = 0 := by
  dsimp
  let b := l.map (max (-T))++[-T]
  let E := -b.sum
  let K := (⌈E/(δ*T)⌉ : ℤ).toNat
  let η := if K=0 then 0 else E/(K:Q)
  change 0 ≤ E ∧ η ≤ δ*T ∧ K ≤ (⌈((l.length:Q)+1)/δ⌉ : ℤ).toNat ∧
      ∃ r, r.Perm (b++List.replicate K η) ∧ Stock (T+η) 0 r ∧ r.sum = 0
  have hE : 0 ≤ E := clipped_virtual_total hb
  refine ⟨hE,?_⟩
  rcases eq_or_lt_of_le hE with hzero | hpos
  · have hK : K=0 := by simp [K,←hzero]
    have hη : η=0 := by simp [η,hK]
    have hb0 : b.sum=0 := by dsimp [E] at hzero; linarith
    have hs := clipped_virtual_zero hb hb0
    refine ⟨by rw [hη]; positivity,by simp [hK],b,?_⟩
    simp [hK,hη,hb0]
    exact hs
  · have bgt := filler_budget hpos hd hT (clipped_virtual_budget (T := T) (l := l))
    dsimp at bgt
    have hK : 0 < K := bgt.1
    have hη : η = E/(K:Q) := by simp [η,ne_of_gt hK]
    have hηp : 0 < η := hη ▸ bgt.2.1
    have heq : (K:Q)*η=E := by rw [hη]; exact bgt.2.2.2.1
    have ht : b.sum+(K:Q)*η = 0 := by rw [heq]; simp [E]
    refine ⟨by rw [hη]; exact bgt.2.2.1,bgt.2.2.2.2,?_⟩
    exact clipped_virtual_completion hb hηp ht


inductive Item where
  | original (x : Q)
  | filler (x : Q)
  deriving DecidableEq

def encoded (T : Q) : Item → Q
  | .original x => max (-T) x
  | .filler x => x

def originalValue : Item → Option Q
  | .original x => some x
  | .filler _ => none

def ValidFillers (l : List Item) : Prop :=
  ∀ x, Item.filler x ∈ l → 0 ≤ x

theorem item_decode {T : Q} {l : List Item} (h : ValidFillers l) :
    Decode (l.map (encoded T)) (l.filterMap originalValue) := by
  induction l with
  | nil => exact Decode.nil
  | cons i is ih =>
    have hi := ih (by intro x hx; exact h x (by simp [hx]))
    cases i with
    | original x =>
      exact Decode.keep (le_max_right _ _) hi
    | filler x =>
      exact Decode.erase (h x (by simp)) hi

theorem actual_tagged_decode {T H : Q} {a b : List Item}
    (hvalid : ValidFillers (b++a))
    (hs : Stock H 0 (a.map (encoded T)++(-T)::b.map (encoded T)))
    (hz : (a.map (encoded T)++(-T)::b.map (encoded T)).sum = 0) :
    Bound H ((b++a).filterMap originalValue) := by
  apply tagged_last_decode hs hz
  simpa [List.map_append] using item_decode (T := T) hvalid

end SSS
#print axioms SSS.step_mono
#print axioms SSS.step_nonneg
#print axioms SSS.safe_mono
#print axioms SSS.safe_prefix
#print axioms SSS.safe_start
#print axioms SSS.reflect_lower
#print axioms SSS.safe_bound
#print axioms SSS.reflect_suffix
#print axioms SSS.bound_reflect
#print axioms SSS.reflect_append
#print axioms SSS.bound_safe
#print axioms SSS.stock_rotate
#print axioms SSS.stock_bound
#print axioms SSS.decode_safe
#print axioms SSS.decode_bound
#print axioms SSS.tagged_last_decode
#print axioms SSS.safe_append
#print axioms SSS.reflect_clip
#print axioms SSS.safe_end
#print axioms SSS.append_virtual
#print axioms SSS.stock_cons
#print axioms SSS.stock_replicate_append
#print axioms SSS.fill_step
#print axioms SSS.filled_sum
#print axioms SSS.fill_exists
#print axioms SSS.balanced_filler
#print axioms SSS.stock_zero_filler
#print axioms SSS.filled_perm
#print axioms SSS.clipped_virtual_completion
#print axioms SSS.clipped_virtual_zero
#print axioms SSS.clipped_virtual_total
#print axioms SSS.sum_lower_bound
#print axioms SSS.filler_budget
#print axioms SSS.approximation_factor
#print axioms SSS.clipped_virtual_budget
#print axioms SSS.guessed_balanced_stock
#print axioms SSS.item_decode
#print axioms SSS.actual_tagged_decode
