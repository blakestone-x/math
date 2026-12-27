import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

namespace WeightedCube
noncomputable section
open Finset

def tri (P s : ℕ) : ℕ := min (s%P) (P-s%P)

theorem tri_reflect (P N s : ℕ) (hP : 0<P) (hN : P∣N) (hs : s≤N) :
    tri P (N-s)=tri P s := by
  have hr := Nat.mod_lt s hP
  have ht := Nat.mod_lt (N-s) hP
  have hz : ((N-s)%P+s%P)%P=0 := by
    rw [← Nat.add_mod, Nat.sub_add_cancel hs,Nat.mod_eq_zero_of_dvd hN]
  by_cases h : (N-s)%P+s%P<P
  · rw [Nat.mod_eq_of_lt h] at hz
    have h₁ : (N-s)%P=0 := by omega
    have h₂ : s%P=0 := by omega
    simp [tri,h₁,h₂]
  · have hle : P≤(N-s)%P+s%P := by omega
    have hh := Nat.mod_eq_sub_mod hle
    rw [hh,Nat.mod_eq_of_lt (by omega)] at hz
    have h₁ : (N-s)%P=P-s%P := by omega
    unfold tri
    rw [h₁]
    have he : P-(P-s%P)=s%P := by omega
    rw [he,min_comm]

theorem tri_small (j s : ℕ) (hs : s≤2^j) : tri (2^(j+1)) s=s := by
  rw [tri,pow_succ]
  have hp : 0<2^j := by positivity
  rw [Nat.mod_eq_of_lt (by omega),min_eq_left (by omega)]

def L (w : ℕ→ℝ) (m s : ℕ) : ℝ :=
  ∑ i ∈ range m, w (i+1)*(tri (2^(i+1)) s:ℝ)

theorem L_zero (w : ℕ→ℝ) (s : ℕ) : L w 0 s=0 := by simp [L]

theorem L_succ (w : ℕ→ℝ) (m s : ℕ) :
    L w (m+1) s=L w m s+w (m+1)*(tri (2^(m+1)) s:ℝ) := by simp [L,sum_range_succ]

theorem L_symm (w : ℕ→ℝ) (m s : ℕ) (hs : s≤2^m) :
    L w m (2^m-s)=L w m s := by
  unfold L
  apply sum_congr rfl
  intro i hi
  have h := mem_range.mp hi
  rw [tri_reflect (2^(i+1)) (2^m) s (by positivity) (pow_dvd_pow 2 (by omega)) hs]

def E (w : ℕ→ℝ) (m : ℕ) (a : ℝ) (s : ℕ) : ℝ := L w m s-a*(s:ℝ)

theorem E_lower (w : ℕ→ℝ) (j s : ℕ) (a : ℝ) (hs : s≤2^j) :
    E w (j+1) a s=E w j (a-w (j+1)) s := by
  unfold E
  rw [L_succ,tri_small j s hs]
  ring

theorem E_reflect (w : ℕ→ℝ) (m s : ℕ) (a : ℝ) (hs : s≤2^m) :
    E w m a (2^m-s)=E w m a s-a*((2^m:ℕ):ℝ)+2*a*(s:ℝ) := by
  unfold E
  rw [L_symm w m s hs,Nat.cast_sub hs]
  ring

theorem E_child_negative (w : ℕ→ℝ) (j s : ℕ) (a : ℝ) (hs : s≤2^j) :
    E w (j+1) a s=(2^j:ℕ)*(w (j+1)-a)+E w j (w (j+1)-a) (2^j-s) := by
  rw [E_lower w j s a hs]
  unfold E
  rw [L_symm w j s hs,Nat.cast_sub hs]
  ring

def barrier (w : ℕ→ℝ) : ℕ→ℝ→ℝ
  | 0, _ => 0
  | j+1,a => (2^j:ℕ)*max (w (j+1)-a) 0+barrier w j |a-w (j+1)|

def Arg (w : ℕ→ℝ) (m : ℕ) (a : ℝ) (s : ℕ) : Prop :=
  s≤2^m ∧ E w m a s=barrier w m a

def LowerArg (w : ℕ→ℝ) (j : ℕ) (a : ℝ) (s : ℕ) : Prop :=
  s≤2^j ∧
    if w (j+1)≤a then Arg w j |a-w (j+1)| s
      else Arg w j |a-w (j+1)| (2^j-s)

theorem lower_profile_bound (w : ℕ→ℝ) (j : ℕ) (a : ℝ)
    (ih : ∀ s≤2^j, E w j |a-w (j+1)| s≤barrier w j |a-w (j+1)|)
    (s : ℕ) (hs : s≤2^j) : E w (j+1) a s≤barrier w (j+1) a := by
  rw [barrier]
  by_cases h : w (j+1)≤a
  · rw [max_eq_right (sub_nonpos.mpr h),mul_zero,zero_add,E_lower w j s a hs,
      abs_of_nonneg (sub_nonneg.mpr h)] at *
    exact ih s hs
  · have h' : a<w (j+1) := lt_of_not_ge h
    rw [max_eq_left (sub_nonneg.mpr h'.le),E_child_negative w j s a hs]
    have hi := ih (2^j-s) (by omega)
    rw [abs_of_nonpos (sub_nonpos.mpr h'.le),neg_sub] at hi ⊢
    linarith

theorem profile_bound (w : ℕ→ℝ) (m : ℕ) (a : ℝ) (ha : 0≤a) (s : ℕ) (hs : s≤2^m) :
    E w m a s≤barrier w m a := by
  induction m generalizing a s with
  | zero =>
    simp [E,L_zero,barrier]
    positivity
  | succ j ih =>
    have ih' : ∀ t≤2^j, E w j |a-w (j+1)| t≤barrier w j |a-w (j+1)| :=
      ih _ (abs_nonneg _)
    by_cases h : s≤2^j
    · exact lower_profile_bound w j a ih' s h
    · have hh : 2^(j+1)-s≤2^j := by rw [pow_succ] at *; omega
      have hbound := lower_profile_bound w j a ih' (2^(j+1)-s) hh
      have he := E_reflect w (j+1) s a hs
      have hsc : ((2^(j+1):ℕ):ℝ)<2*(s:ℝ) := by
        rw [pow_succ]
        push_cast
        have hh' : (2^j:ℕ)<s := by omega
        exact_mod_cast (show (2^j:ℕ)*2<2*s by omega)
      nlinarith [mul_nonneg ha (sub_nonneg.mpr hsc.le)]

theorem lower_arg_iff (w : ℕ→ℝ) (j : ℕ) (a : ℝ) (s : ℕ) (hs : s≤2^j) :
    E w (j+1) a s=barrier w (j+1) a ↔ LowerArg w j a s := by
  unfold LowerArg
  rw [barrier]
  simp only [hs,true_and]
  by_cases h : w (j+1)≤a
  · rw [if_pos h,max_eq_right (sub_nonpos.mpr h),mul_zero,zero_add,
      E_lower w j s a hs,abs_of_nonneg (sub_nonneg.mpr h)]
    simp [Arg,hs]
  · have h' : a<w (j+1) := lt_of_not_ge h
    rw [if_neg h,max_eq_left (sub_nonneg.mpr h'.le),E_child_negative w j s a hs,
      abs_of_nonpos (sub_nonpos.mpr h'.le),neg_sub]
    simp [Arg,show 2^j-s≤2^j by omega]
    

theorem arg_recurrence (w : ℕ→ℝ) (j : ℕ) (a : ℝ) (ha : 0≤a) (s : ℕ) :
    Arg w (j+1) a s ↔ LowerArg w j a s ∨
      (a=0 ∧ s≤2^(j+1) ∧ LowerArg w j a (2^(j+1)-s)) := by
  constructor
  · intro h
    by_cases hs : s≤2^j
    · left; exact (lower_arg_iff w j a s hs).mp h.2
    · have hh : 2^(j+1)-s≤2^j := by rw [pow_succ] at *; omega
      have he := E_reflect w (j+1) s a h.1
      have hb := profile_bound w (j+1) a ha (2^(j+1)-s) (Nat.sub_le _ _)
      have hsc : ((2^(j+1):ℕ):ℝ)<2*(s:ℝ) := by
        rw [pow_succ]
        push_cast
        exact_mod_cast (show (2^j:ℕ)*2<2*s by omega)
      have hz : a=0 := by
        by_contra hn
        have hh' := mul_pos (lt_of_le_of_ne ha (Ne.symm hn)) (sub_pos.mpr hsc)
        linarith [h.2,he,hb]
      refine Or.inr ⟨hz,h.1,(lower_arg_iff w j a _ hh).mp ?_⟩
      rw [hz] at he
      norm_num at he
      rw [hz,he,←hz]
      exact h.2
  · rintro (h|⟨hz,hs,h⟩)
    · exact ⟨by have hh := h.1; rw [pow_succ]; omega,(lower_arg_iff w j a s h.1).mpr h⟩
    · refine ⟨hs,?_⟩
      have hb := (lower_arg_iff w j a _ h.1).mpr h
      have he := E_reflect w (j+1) s a hs
      rw [hz] at he
      norm_num at he
      rw [hz] at hb ⊢
      exact he.symm.trans hb

theorem arg_exists (w : ℕ→ℝ) (m : ℕ) (a : ℝ) (ha : 0≤a) :
    ∃ s, Arg w m a s := by
  induction m generalizing a with
  | zero => exact ⟨0,by simp [Arg,E,L_zero,barrier]⟩
  | succ j ih =>
    obtain ⟨s,hs⟩ := ih _ (abs_nonneg (a-w (j+1)))
    by_cases h : w (j+1)≤a
    · refine ⟨s,(arg_recurrence w j a ha s).mpr (Or.inl ?_)⟩
      simp [LowerArg,hs.1,h,hs]
    · refine ⟨2^j-s,(arg_recurrence w j a ha _).mpr (Or.inl ?_)⟩
      have he : 2^j-(2^j-s)=s := by have hh:=hs.1; omega
      simp [LowerArg,h,he,hs]


/-- Lower endpoints of actual Hamming direction edges, represented by binary integers:
    period 2p, first p entries paired with the following p entries. -/
def prefixCross (p s : ℕ) : Finset ℕ :=
  (range s).filter (fun x=> x%(2*p)<p ∧ s≤x+p)

theorem cross_same_period (p s x : ℕ) (_hp : 0<p) (hx : x<s)
    (hl : x%(2*p)<p) (hu : s≤x+p) : x/(2*p)=s/(2*p) := by
  have hd := Nat.div_le_div_right (c:=2*p) hx.le
  by_contra! h
  have hc : x/(2*p)+1≤s/(2*p) := by omega
  have hm := Nat.mul_le_mul_left (2*p) hc
  rw [Nat.mul_add,Nat.mul_one] at hm
  have h₁ := Nat.mod_add_div x (2*p)
  have h₂ := Nat.mod_add_div s (2*p)
  omega

theorem prefixCross_interval (p s : ℕ) (hp : 0<p) :
    prefixCross p s =
      Ico ((2*p)*(s/(2*p))+(s%(2*p)-p)) ((2*p)*(s/(2*p))+min (s%(2*p)) p) := by
  ext x
  simp only [prefixCross,mem_filter,mem_range,mem_Ico]
  let q:=s/(2*p)
  let r:=s%(2*p)
  have hsr : r+(2*p)*q=s := Nat.mod_add_div _ _
  have hr : r<2*p := Nat.mod_lt _ (by omega)
  change (x<s ∧ x%(2*p)<p ∧ s≤x+p) ↔
    2*p*q+(r-p)≤x ∧ x<2*p*q+min r p
  constructor
  · rintro ⟨hx,hl,hu⟩
    have hq := cross_same_period p s x hp hx hl hu
    have hh := Nat.mod_add_div x (2*p)
    change x/(2*p)=q at hq
    rw [hq] at hh
    omega
  · rintro ⟨hl,hu⟩
    have hh : x=2*p*q+(x-2*p*q) := by omega
    have hz : x-2*p*q<2*p := by omega
    have hmod : x%(2*p)=x-2*p*q := by
      conv_lhs => rw [hh,Nat.add_comm]
      rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hz]
    rw [hmod]
    omega

theorem prefixCross_card (p s : ℕ) (hp : 0<p) :
    (prefixCross p s).card=tri (2*p) s := by
  rw [prefixCross_interval p s hp,Nat.card_Ico]
  unfold tri
  have hr := Nat.mod_lt s (show 0<2*p by omega)
  omega

/-- Directional boundary of a finite set of binary integers. Each unoriented
    edge is represented once, by its lower endpoint in the first half-period. -/
def cross (m i : ℕ) (A : Finset ℕ) : Finset ℕ :=
  (range (2^m)).filter (fun x =>
    x%(2^(i+1))<2^i ∧ ((x∈A ∧ x+2^i∉A) ∨ (x∉A ∧ x+2^i∈A)))

theorem prefix_cross_eq (m i s : ℕ) (hs : s≤2^m) :
    cross m i (range s)=prefixCross (2^i) s := by
  ext x
  simp only [cross,prefixCross,mem_filter,mem_range,not_lt,pow_succ]
  constructor
  · rintro ⟨hx,hl,h|h⟩
    · exact ⟨h.1,by simpa [mul_comm] using hl,h.2⟩
    · omega
  · rintro ⟨hx,hl,hu⟩
    exact ⟨hx.trans_le hs,by simpa [mul_comm] using hl,Or.inl ⟨hx,hu⟩⟩

theorem prefix_direction_formula (m i s : ℕ) (hs : s≤2^m) :
    (cross m i (range s)).card=tri (2^(i+1)) s := by
  rw [prefix_cross_eq m i s hs,prefixCross_card _ _ (by positivity),pow_succ]
  ring_nf

def cutEnergy (w : ℕ→ℝ) (m : ℕ) (a : ℝ) (A : Finset ℕ) : ℝ :=
  ∑ i ∈ range m, w (i+1)*((cross m i A).card:ℝ) - a*(A.card:ℝ)

theorem actual_prefix_energy (w : ℕ→ℝ) (m s : ℕ) (a : ℝ) (hs : s≤2^m) :
    cutEnergy w m a (range s)=E w m a s := by
  unfold cutEnergy E L
  rw [card_range]
  congr 1
  apply sum_congr rfl
  intro i hi
  rw [prefix_direction_formula m i s hs]

theorem arg_base (w : ℕ→ℝ) (a : ℝ) (_ha : 0≤a) (s : ℕ) :
    Arg w 0 a s ↔ s=0 ∨ (s=1 ∧ a=0) := by
  constructor
  · intro h
    have hs : s≤1 := by simpa using h.1
    have he : s=0∨s=1 := by omega
    rcases he with rfl|rfl
    · exact Or.inl rfl
    · right
      exact ⟨rfl,by simpa [E,L_zero,barrier] using h.2⟩
  · rintro (rfl|⟨rfl,rfl⟩) <;> simp [Arg,E,L_zero,barrier]


/-- Abel summation identity used for weighted directional majorization. -/
def pref (e : ℕ→ℝ) (k : ℕ) : ℝ := ∑ i ∈ range k,e i

theorem pref_succ (e : ℕ→ℝ) (k : ℕ) : pref e (k+1)=pref e k+e k := by
  simp [pref,sum_range_succ]

theorem abel (w e : ℕ→ℝ) (m : ℕ) :
    (∑ i ∈ range m,w i*e i) =
      (∑ i ∈ range m,(w i-w (i+1))*pref e (i+1))+w m*pref e m := by
  induction m with
  | zero => simp [pref]
  | succ m ih =>
    rw [sum_range_succ,sum_range_succ,ih,pref_succ]
    ring

theorem weighted_majorization (w e f : ℕ→ℝ) (m : ℕ)
    (hw : ∀ i<m,w (i+1)≤w i) (hwlast : 0≤w m)
    (hp : ∀ k≤m,pref e k≤pref f k) :
    (∑ i ∈ range m,w i*e i)≤∑ i ∈ range m,w i*f i := by
  rw [abel w e m,abel w f m]
  apply add_le_add
  · apply sum_le_sum
    intro i hi
    have hh := mem_range.mp hi
    exact mul_le_mul_of_nonneg_left (hp (i+1) (by omega)) (sub_nonneg.mpr (hw i hh))
  · exact mul_le_mul_of_nonneg_left (hp m le_rfl) hwlast

theorem weighted_strict_total (w e f : ℕ→ℝ) (m : ℕ)
    (hw : ∀ i<m,w (i+1)≤w i) (hwlast : 0<w m)
    (hp : ∀ k≤m,pref e k≤pref f k) (h : pref e m<pref f m) :
    (∑ i ∈ range m,w i*e i)<∑ i ∈ range m,w i*f i := by
  rw [abel w e m,abel w f m]
  apply add_lt_add_of_le_of_lt
  · apply sum_le_sum
    intro i hi
    have hh := mem_range.mp hi
    exact mul_le_mul_of_nonneg_left (hp (i+1) (by omega)) (sub_nonneg.mpr (hw i hh))
  · exact mul_lt_mul_of_pos_left h hwlast

/-- Finite packing of capped fiber sizes by an arbitrary superadditive internal-edge
    profile with the complement carry inequality, exactly as in the source proof. -/
def packed (M : ℕ) (f : ℕ→ℝ) (n : ℕ) : ℝ :=
  (n/M:ℕ)*f M+f (n%M)

theorem packed_add (M : ℕ) (hM : 0<M) (f : ℕ→ℝ)
    (hsmall : ∀ a b, a+b≤M → f a+f b≤f (a+b))
    (hlarge : ∀ a b, a≤M → b≤M → M≤a+b → f a+f b≤f M+f (a+b-M))
    (n a : ℕ) (ha : a≤M) : packed M f n+f a≤packed M f (n+a) := by
  let q:=n/M
  let r:=n%M
  have hn : n=r+M*q := (Nat.mod_add_div n M).symm
  have hr : r<M := Nat.mod_lt _ hM
  have he : n+a=(r+a)+M*q := by omega
  have hd : (n+a)/M=(r+a)/M+q := by rw [he,Nat.add_mul_div_left _ _ hM]
  have hm : (n+a)%M=(r+a)%M := by rw [he,Nat.add_mul_mod_self_left]
  unfold packed
  rw [hd,hm]
  change (q:ℝ)*f M+f r+f a≤((r+a)/M+q:ℕ)*f M+f ((r+a)%M)
  by_cases h : r+a<M
  · rw [Nat.div_eq_of_lt h,Nat.mod_eq_of_lt h,zero_add]
    linarith [hsmall r a h.le]
  · have hle : M≤r+a := by omega
    have hlt : r+a-M<M := by omega
    have hdiv : (r+a)/M=1 := by
      have hh : r+a=(r+a-M)+M*1 := by omega
      rw [hh,Nat.add_mul_div_left _ _ hM,Nat.div_eq_of_lt hlt,zero_add]
    rw [hdiv,Nat.mod_eq_sub_mod hle,Nat.mod_eq_of_lt hlt,Nat.cast_add,Nat.cast_one]
    have hh := hlarge r a hr.le ha hle
    linarith

theorem packed_fibers (M : ℕ) (hM : 0<M) (f : ℕ→ℝ) (hf0 : f 0=0)
    (hsmall : ∀ a b, a+b≤M → f a+f b≤f (a+b))
    (hlarge : ∀ a b, a≤M → b≤M → M≤a+b → f a+f b≤f M+f (a+b-M))
    (l : List ℕ) (hl : ∀ a∈l,a≤M) :
    (l.map f).sum ≤ packed M f l.sum := by
  induction l with
  | nil => simp [packed,hf0]
  | cons a l ih =>
    simp only [List.map_cons,List.sum_cons]
    have hla : a≤M := hl a (by simp)
    have ih' := ih (fun b hb=>hl b (List.mem_cons_of_mem a hb))
    have hh := packed_add M hM f hsmall hlarge l.sum a hla
    rw [Nat.add_comm a l.sum]
    linarith

theorem large_from_complement (M : ℕ) (f : ℕ→ℝ) (k : ℝ)
    (hsmall : ∀ a b, a+b≤M → f a+f b≤f (a+b))
    (hcomp : ∀ a≤M, f (M-a)=f M-k*(a:ℝ)+f a)
    (a b : ℕ) (ha : a≤M) (hb : b≤M) (hab : M≤a+b) :
    f a+f b≤f M+f (a+b-M) := by
  have h := hsmall (M-a) (M-b) (by omega)
  have h₁ := hcomp (M-a) (by omega)
  have h₂ := hcomp (M-b) (by omega)
  have h₃ := hcomp ((M-a)+(M-b)) (by omega)
  rw [show M-(M-a)=a by omega] at h₁
  rw [show M-(M-b)=b by omega] at h₂
  rw [show M-(M-a+(M-b))=a+b-M by omega] at h₃
  push_cast [Nat.cast_sub ha,Nat.cast_sub hb] at h₁ h₂ h₃
  linarith


/-- Actual one-spin changes of subset configurations. -/
def Flip (A B : Finset ℕ) : Prop :=
  (∃ x∉A, B=insert x A) ∨ (∃ x∉B, A=insert x B)

theorem flip_card (A B : Finset ℕ) (h : Flip A B) :
    B.card≤A.card+1 ∧ A.card≤B.card+1 := by
  rcases h with ⟨x,hx,rfl⟩|⟨x,hx,rfl⟩ <;> rw [card_insert_of_notMem hx] <;> omega

inductive Reach (w : ℕ→ℝ) (m : ℕ) (a c : ℝ) : Finset ℕ → Prop
  | empty (h : cutEnergy w m a ∅≤c) : Reach w m a c ∅
  | step {A B : Finset ℕ} (hA : Reach w m a c A)
      (hB : B⊆range (2^m)) (hf : Flip A B) (hE : cutEnergy w m a B≤c) :
      Reach w m a c B

theorem reach_sizes (w : ℕ→ℝ) (m : ℕ) (a c : ℝ) {A : Finset ℕ}
    (h : Reach w m a c A) : ∀ s≤A.card, ∃ B⊆range (2^m), B.card=s ∧ cutEnergy w m a B≤c := by
  induction h with
  | empty h =>
    intro s hs
    have he : s=0 := by simpa using hs
    exact ⟨∅,empty_subset _,by simp [he],h⟩
  | @step A B hA hB hf hE ih =>
    intro s hs
    by_cases hh : s≤A.card
    · exact ih s hh
    · have hc := (flip_card A B hf).1
      exact ⟨B,hB,by omega,hE⟩

theorem prefix_reach (w : ℕ→ℝ) (m : ℕ) (a : ℝ) (ha : 0≤a) (s : ℕ) (hs : s≤2^m) :
    Reach w m a (barrier w m a) (range s) := by
  induction s with
  | zero =>
    have he := actual_prefix_energy w m 0 a (by omega)
    rw [range_zero] at he ⊢
    apply Reach.empty
    rw [he]
    exact profile_bound w m a ha 0 (by omega)
  | succ s ih =>
    apply Reach.step (ih (by omega))
    · exact range_mono hs
    · exact Or.inl ⟨s,by simp,by ext x; simp; omega⟩
    · rw [actual_prefix_energy w m (s+1) a hs]
      exact profile_bound w m a ha (s+1) hs

theorem reach_mono (w : ℕ→ℝ) (m : ℕ) (a c d : ℝ) {A : Finset ℕ}
    (h : c≤d) (hr : Reach w m a c A) : Reach w m a d A := by
  induction hr with
  | empty hE => exact .empty (hE.trans h)
  | step _ hB hf hE ih => exact .step ih hB hf (hE.trans h)

theorem communication_height (w : ℕ→ℝ) (m : ℕ) (a : ℝ) (ha : 0≤a) (c : ℝ)
    (hopt : ∀ A⊆range (2^m), E w m a A.card≤cutEnergy w m a A) :
    Reach w m a c (range (2^m)) ↔ barrier w m a≤c := by
  constructor
  · intro h
    obtain ⟨s,hs⟩ := arg_exists w m a ha
    obtain ⟨B,hB,hcard,hE⟩ := reach_sizes w m a c h s (by simpa using hs.1)
    have hb := hopt B hB
    rw [hcard,hs.2] at hb
    exact hb.trans hE
  · intro h
    have hr := prefix_reach w m a ha (2^m) le_rfl
    exact reach_mono w m a _ c h hr


/-- Weighted optimum given the unweighted directional partial-majorization theorem
    (the source's independently argued fiber packing and edge-isoperimetry). -/
theorem weighted_cut_optimal (w : ℕ→ℝ) (m : ℕ) (a : ℝ) (A : Finset ℕ)
    (hA : A⊆range (2^m))
    (hw : ∀ i<m, 0≤w (i+1))
    (hsorted : ∀ i, i+1<m → w (i+2)≤w (i+1))
    (hpartial : ∀ k≤m,
      (∑ i ∈ range k,(cross m i (range A.card)).card)≤∑ i ∈ range k,(cross m i A).card) :
    E w m a A.card≤cutEnergy w m a A := by
  let u : ℕ→ℝ := fun i => if i<m then w (i+1) else 0
  let e : ℕ→ℝ := fun i => (cross m i (range A.card)).card
  let f : ℕ→ℝ := fun i => (cross m i A).card
  have hu : ∀ i<m,u (i+1)≤u i := by
    intro i hi
    by_cases hh : i+1<m
    · simpa [u,hi,hh] using hsorted i hh
    · simpa [u,hi,hh] using hw i hi
  have hul : 0≤u m := by simp [u]
  have hp : ∀ k≤m,pref e k≤pref f k := by
    intro k hk
    have hh := hpartial k hk
    unfold pref e f
    exact_mod_cast hh
  have hh := weighted_majorization u e f m hu hul hp
  have he : (∑ i ∈ range m,u i*e i)=∑ i ∈ range m,w (i+1)*e i := by
    apply sum_congr rfl
    intro i hi
    simp [u,mem_range.mp hi]
  have hf : (∑ i ∈ range m,u i*f i)=∑ i ∈ range m,w (i+1)*f i := by
    apply sum_congr rfl
    intro i hi
    simp [u,mem_range.mp hi]
  rw [he,hf] at hh
  have hs : A.card≤2^m := by simpa using card_le_card hA
  rw [←actual_prefix_energy w m A.card a hs]
  unfold cutEnergy
  rw [card_range]
  exact sub_le_sub_right hh _

theorem communication_height_partial (w : ℕ→ℝ) (m : ℕ) (a c : ℝ) (ha : 0≤a)
    (hw : ∀ i<m,0≤w (i+1))
    (hsorted : ∀ i,i+1<m → w (i+2)≤w (i+1))
    (hpartial : ∀ A⊆range (2^m), ∀ k≤m,
      (∑ i ∈ range k,(cross m i (range A.card)).card)≤∑ i ∈ range k,(cross m i A).card) :
    Reach w m a c (range (2^m)) ↔ barrier w m a≤c :=
  communication_height w m a ha c (fun A hA=>weighted_cut_optimal w m a A hA hw hsorted (hpartial A hA))


def cutBit (A : Finset ℕ) (x y : ℕ) : ℝ :=
  if (x∈A ∧ y∉A) ∨ (x∉A ∧ y∈A) then 1 else 0

def betweenBit (A B : Finset ℕ) (x y : ℕ) : ℝ :=
  if (x∈A ∧ y∈B) ∨ (x∈B ∧ y∈A) then 1 else 0

theorem edge_submod (A B : Finset ℕ) (x y : ℕ) :
    cutBit A x y+cutBit B x y-cutBit (A∩B) x y-cutBit (A∪B) x y =
      2*betweenBit (A\B) (B\A) x y := by
  unfold cutBit betweenBit
  by_cases hxA : x∈A <;> by_cases hyA : y∈A <;>
    by_cases hxB : x∈B <;> by_cases hyB : y∈B <;>
    norm_num [hxA,hyA,hxB,hyB]

def edgeLower (m i : ℕ) : Finset ℕ :=
  (range (2^m)).filter (fun x=>x%(2^(i+1))<2^i)

theorem cross_card_sum (m i : ℕ) (A : Finset ℕ) :
    ((cross m i A).card:ℝ)=∑ x ∈ edgeLower m i,cutBit A x (x+2^i) := by
  have he : cross m i A=(edgeLower m i).filter (fun x=>
      (x∈A ∧ x+2^i∉A) ∨ (x∉A ∧ x+2^i∈A)) := by
    ext x
    simp [cross,edgeLower,and_assoc]
  rw [he]
  simp [cutBit,Finset.sum_boole]

def crossWeight (w : ℕ→ℝ) (m : ℕ) (A B : Finset ℕ) : ℝ :=
  ∑ i ∈ range m, w (i+1)*∑ x ∈ edgeLower m i, betweenBit A B x (x+2^i)

theorem weighted_boundary_identity (w : ℕ→ℝ) (m : ℕ) (A B : Finset ℕ) :
    (∑ i ∈ range m,w (i+1)*((cross m i A).card:ℝ))+
    (∑ i ∈ range m,w (i+1)*((cross m i B).card:ℝ))-
    (∑ i ∈ range m,w (i+1)*((cross m i (A∩B)).card:ℝ))-
    (∑ i ∈ range m,w (i+1)*((cross m i (A∪B)).card:ℝ)) =
       2*crossWeight w m (A\B) (B\A) := by
  simp only [cross_card_sum,crossWeight,←sum_add_distrib,←sum_sub_distrib, mul_sum]
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro x hx
  linear_combination w (i+1)*edge_submod A B x (x+2^i)

theorem actual_energy_submod_identity (w : ℕ→ℝ) (m : ℕ) (a : ℝ) (A B : Finset ℕ) :
    cutEnergy w m a A+cutEnergy w m a B-cutEnergy w m a (A∩B)-cutEnergy w m a (A∪B) =
      2*crossWeight w m (A\B) (B\A) := by
  have hcard : ((A∪B).card:ℝ)+((A∩B).card:ℝ)=(A.card:ℝ)+B.card := by
    exact_mod_cast card_union_add_card_inter A B
  unfold cutEnergy
  linear_combination weighted_boundary_identity w m A B+ a*hcard

theorem crossWeight_nonneg (w : ℕ→ℝ) (m : ℕ) (A B : Finset ℕ)
    (hw : ∀ i<m,0≤w (i+1)) : 0≤crossWeight w m A B := by
  unfold crossWeight
  apply sum_nonneg
  intro i hi
  apply mul_nonneg (hw i (mem_range.mp hi))
  apply sum_nonneg
  intro x hx
  unfold betweenBit
  split <;> norm_num

theorem actual_energy_submod (w : ℕ→ℝ) (m : ℕ) (a : ℝ) (A B : Finset ℕ)
    (hw : ∀ i<m,0≤w (i+1)) :
    cutEnergy w m a (A∩B)+cutEnergy w m a (A∪B)≤cutEnergy w m a A+cutEnergy w m a B := by
  have hh := actual_energy_submod_identity w m a A B
  have hn := crossWeight_nonneg w m (A\B) (B\A) hw
  linarith

theorem actual_marginal_antitone (w : ℕ→ℝ) (m : ℕ) (a : ℝ) (A B : Finset ℕ)
    (hw : ∀ i<m,0≤w (i+1)) (hAB : A⊆B) (x : ℕ) (hx : x∉B) :
    cutEnergy w m a (insert x B)-cutEnergy w m a B≤
       cutEnergy w m a (insert x A)-cutEnergy w m a A := by
  have hh := actual_energy_submod w m a (insert x A) B hw
  have he₁ : insert x A ∩ B=A := by
    ext y
    simp only [mem_inter,mem_insert]
    aesop
  have he₂ : insert x A ∪ B=insert x B := by
    ext y
    simp only [mem_union,mem_insert]
    aesop
  rw [he₁,he₂] at hh
  linarith


theorem crossWeight_edge_lower (w : ℕ→ℝ) (m : ℕ) (A B : Finset ℕ)
    (hw : ∀ i<m,0≤w (i+1)) (i x : ℕ) (hi : i<m)
    (hx : x∈edgeLower m i)
    (he : (x∈A ∧ x+2^i∈B) ∨ (x∈B ∧ x+2^i∈A)) :
    w (i+1)≤crossWeight w m A B := by
  unfold crossWeight
  have hsum : 1≤∑ y ∈ edgeLower m i,betweenBit A B y (y+2^i) := by
    have h := single_le_sum (f:=fun y=>betweenBit A B y (y+2^i))
      (fun y _=>by change 0≤betweenBit A B y (y+2^i); unfold betweenBit; split <;> norm_num) hx
    simpa [betweenBit,he] using h
  have h₁ := mul_le_mul_of_nonneg_left hsum (hw i hi)
  rw [mul_one] at h₁
  apply h₁.trans
  apply single_le_sum (f:=fun k=>w (k+1)*∑ y ∈ edgeLower m k,betweenBit A B y (y+2^k)) _ (mem_range.mpr hi)
  intro k hk
  apply mul_nonneg (hw k (mem_range.mp hk))
  apply sum_nonneg
  intro y hy
  unfold betweenBit
  split <;> norm_num

theorem strict_union_elevation (w : ℕ→ℝ) (m : ℕ) (a δ : ℝ) (A B : Finset ℕ)
    (hw : ∀ i<m,0≤w (i+1)) (_hδ : 0<δ)
    (h : δ≤cutEnergy w m a (A∩B) ∨
      (0≤cutEnergy w m a (A∩B) ∧
        ∃ i<m, ∃ x∈edgeLower m i, δ≤2*w (i+1) ∧
          ((x∈A\B ∧ x+2^i∈B\A) ∨ (x∈B\A ∧ x+2^i∈A\B)))) :
    cutEnergy w m a (A∪B)-cutEnergy w m a B≤cutEnergy w m a A-δ := by
  have hh := actual_energy_submod_identity w m a A B
  have hn := crossWeight_nonneg w m (A\B) (B\A) hw
  rcases h with h|⟨h, i, hi, x, hx, hweight, he⟩
  · linarith
  · have hb := crossWeight_edge_lower w m (A\B) (B\A) hw i x hi hx he
    linarith

end
end WeightedCube

#print axioms WeightedCube.tri_reflect
#print axioms WeightedCube.tri_small
#print axioms WeightedCube.L_zero
#print axioms WeightedCube.L_succ
#print axioms WeightedCube.L_symm
#print axioms WeightedCube.E_lower
#print axioms WeightedCube.E_reflect
#print axioms WeightedCube.E_child_negative
#print axioms WeightedCube.lower_profile_bound
#print axioms WeightedCube.profile_bound
#print axioms WeightedCube.lower_arg_iff
#print axioms WeightedCube.arg_recurrence
#print axioms WeightedCube.arg_exists
#print axioms WeightedCube.cross_same_period
#print axioms WeightedCube.prefixCross_interval
#print axioms WeightedCube.prefixCross_card
#print axioms WeightedCube.prefix_cross_eq
#print axioms WeightedCube.prefix_direction_formula
#print axioms WeightedCube.actual_prefix_energy
#print axioms WeightedCube.arg_base
#print axioms WeightedCube.pref_succ
#print axioms WeightedCube.abel
#print axioms WeightedCube.weighted_majorization
#print axioms WeightedCube.weighted_strict_total
#print axioms WeightedCube.packed_add
#print axioms WeightedCube.packed_fibers
#print axioms WeightedCube.large_from_complement
#print axioms WeightedCube.flip_card
#print axioms WeightedCube.reach_sizes
#print axioms WeightedCube.prefix_reach
#print axioms WeightedCube.reach_mono
#print axioms WeightedCube.communication_height
#print axioms WeightedCube.weighted_cut_optimal
#print axioms WeightedCube.communication_height_partial
#print axioms WeightedCube.edge_submod
#print axioms WeightedCube.cross_card_sum
#print axioms WeightedCube.weighted_boundary_identity
#print axioms WeightedCube.actual_energy_submod_identity
#print axioms WeightedCube.crossWeight_nonneg
#print axioms WeightedCube.actual_energy_submod
#print axioms WeightedCube.actual_marginal_antitone
#print axioms WeightedCube.crossWeight_edge_lower
#print axioms WeightedCube.strict_union_elevation
