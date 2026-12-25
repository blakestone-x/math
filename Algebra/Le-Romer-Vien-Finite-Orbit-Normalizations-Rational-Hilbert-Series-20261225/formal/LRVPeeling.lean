import Mathlib.Analysis.MeanInequalities
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace LRV
noncomputable section
open scoped BigOperators

def nonnegative (xs : List ℝ) : Prop := ∀ a∈xs, 0≤a
def descending (xs : List ℝ) : Prop := xs.Pairwise (fun a b => b≤a)

def pre (xs : List ℝ) (r : ℕ) : ℝ := (xs.take r).sum
def residual (xs : List ℝ) (r : ℕ) : ℝ := (xs.drop r).sum

theorem sum_nonneg {xs : List ℝ} (h : nonnegative xs) : 0≤xs.sum :=
  List.sum_nonneg h

theorem sum_bound {xs : List ℝ} {q : ℝ} (h : ∀ a∈xs, a≤q) :
    xs.sum≤(xs.length:ℝ)*q := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hh := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons,List.length_cons,Nat.cast_succ]
    linarith

theorem sum_strict_lower {xs : List ℝ} {q : ℝ} (hne : xs≠[]) (h : ∀ a∈xs, q<a) :
    (xs.length:ℝ)*q<xs.sum := by
  have weak : ∀ ys : List ℝ, (∀ a∈ys, q≤a) → (ys.length:ℝ)*q≤ys.sum := by
    intro ys hy
    induction ys with
    | nil => simp
    | cons a ys ih =>
      have ha := hy a (by simp)
      have hh := ih (fun x hx => hy x (by simp [hx]))
      simp only [List.sum_cons,List.length_cons,Nat.cast_succ]
      linarith
  cases xs with
  | nil => contradiction
  | cons a xs =>
    have ha := h a (by simp)
    have hh := weak xs (fun x hx => (h x (by simp [hx])).le)
    simp only [List.sum_cons,List.length_cons,Nat.cast_succ]
    linarith

def markGroup (c : ℝ) (xs : List ℝ) : List ℝ :=
  xs.takeWhile (fun a => c*xs.sum<a)

def remainder (c : ℝ) (xs : List ℝ) : List ℝ :=
  xs.dropWhile (fun a => c*xs.sum<a)

theorem marked_pass (q : ℝ) (xs : List ℝ) :
    ∀ a∈xs.takeWhile (fun a => q<a), q<a := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.takeWhile_cons]
    by_cases h : q<a
    · simp only [h,decide_true,if_true,List.mem_cons]
      intro b hb
      rcases hb with rfl|hb
      · exact h
      · exact ih b hb
    · simp [h]

theorem remainder_fail (q : ℝ) {xs : List ℝ} (hs : descending xs) :
    ∀ a∈xs.dropWhile (fun a => q<a), a≤q := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨hhd,htail⟩ := List.pairwise_cons.mp hs
    rw [List.dropWhile_cons]
    by_cases h : q<a
    · simp [h]; exact ih htail
    · simp only [h,decide_false,Bool.false_eq_true,if_false,List.mem_cons]
      intro b hb
      rcases hb with rfl|hb
      · exact le_of_not_gt h
      · exact (hhd b hb).trans (le_of_not_gt h)

theorem group_partition (c : ℝ) (xs : List ℝ) : markGroup c xs++remainder c xs=xs :=
  List.takeWhile_append_dropWhile

theorem remainder_nonnegative (c : ℝ) {xs : List ℝ} (hx : nonnegative xs) :
    nonnegative (remainder c xs) :=
  fun a ha => hx a ((List.dropWhile_sublist _).subset ha)

theorem remainder_descending (c : ℝ) {xs : List ℝ} (hx : descending xs) :
    descending (remainder c xs) := hx.sublist (List.dropWhile_sublist _)

theorem group_count {c : ℝ} (hc : 0<c) {B : ℕ} (hB : 1≤(B:ℝ)*c)
    {xs : List ℝ} (hx : nonnegative xs) :
    (markGroup c xs).length≤B := by
  let g := markGroup c xs
  let t := remainder c xs
  have hpart : g++t=xs := group_partition c xs
  by_cases hg : g=[]
  · change g.length≤B
    simp [hg]
  · have hsum := sum_strict_lower hg (marked_pass (c*xs.sum) xs)
    have ht := sum_nonneg (remainder_nonnegative c hx)
    have htotal : g.sum+t.sum=xs.sum := by rw [← List.sum_append,hpart]
    have hp : 0<xs.sum := by
      have h0 := sum_nonneg hx
      by_contra hh
      have hz : xs.sum=0 := by linarith
      rw [hz,mul_zero,mul_zero] at hsum
      linarith
    change g.length≤B
    by_contra hh
    have hlt : (B:ℝ)<g.length := by exact_mod_cast (lt_of_not_ge hh)
    have hmult := mul_lt_mul_of_pos_right hlt hc
    have hB' : 1≤(g.length:ℝ)*c := by linarith
    have hR := mul_le_mul_of_nonneg_right hB' hp.le
    change (g.length:ℝ)*(c*xs.sum)<g.sum at hsum
    nlinarith

theorem stop_empty_bound (c : ℝ) {xs : List ℝ} (hs : descending xs)
    (h : markGroup c xs=[]) : ∀ a∈xs,a≤c*xs.sum := by
  have hp := group_partition c xs
  rw [h,List.nil_append] at hp
  rw [← hp] at ⊢
  -- avoid rewriting sum threshold itself
  intro a ha
  have hh := remainder_fail (c*xs.sum) hs
  rw [hp]
  exact hh a ha

/-- Exact bounded-fuel peeling on sorted vectors. It emits the new marks
in order and the unmarked suffix. r is the number already marked. -/
def peel (c : ℝ) (m : ℕ) : ℕ→ℕ→List ℝ→List ℝ×List ℝ
  | 0,_,xs => ([],xs)
  | f+1,r,xs =>
    if m≤r then ([],xs) else
      let g := markGroup c xs
      let t := remainder c xs
      if g=[] then ([],xs) else
        let out := peel c m f (r+g.length) t
        (g++out.1,out.2)

theorem peel_properties {c : ℝ} (hc : 0<c) {B : ℕ} (hB : 1≤(B:ℝ)*c)
    (m fuel r : ℕ) (xs : List ℝ) (hx : nonnegative xs) (hs : descending xs)
    (hbudget : m≤r+fuel) :
    let out := peel c m fuel r xs
    out.1++out.2=xs ∧ out.1.length≤fuel*B ∧
      (m≤r+out.1.length ∨ ∀ a∈out.2,a≤c*out.2.sum) := by
  induction fuel generalizing r xs with
  | zero =>
    simp [peel]
    exact Or.inl (by omega)
  | succ f ih =>
    by_cases hr : m≤r
    · simp [peel,hr]
    · by_cases hg : markGroup c xs=[]
      · simp [peel,hr,hg]
        exact stop_empty_bound c hs hg
      · let g := markGroup c xs
        let t := remainder c xs
        have hlen : 0<g.length := List.length_pos_iff.mpr hg
        have hbudget' : m≤r+g.length+f := by omega
        have ht := remainder_nonnegative c hx
        have hts := remainder_descending c hs
        have h := ih (r+g.length) t ht hts hbudget'
        let out := peel c m f (r+g.length) t
        change out.1++out.2=t ∧ out.1.length≤f*B ∧
          (m≤r+g.length+out.1.length ∨ ∀ a∈out.2,a≤c*out.2.sum) at h
        have hgB := group_count hc hB hx
        change g.length≤B at hgB
        have he : peel c m (f+1) r xs=(g++out.1,out.2) := by simp [peel,hr,hg,g,t,out]
        rw [he]
        simp only [List.length_append,Nat.succ_mul]
        refine ⟨?_,by omega,?_⟩
        · rw [List.append_assoc,h.1]
          exact group_partition c xs
        · rcases h.2.2 with hh|hh
          · left; omega
          · exact Or.inr hh

/-- Starting at zero marks and fuel m gives a bounded sorted initial segment
and either at least m marks or a valid final residual threshold. -/
theorem bounded_peel {c : ℝ} (hc : 0<c) {B : ℕ} (hB : 1≤(B:ℝ)*c)
    (m : ℕ) (xs : List ℝ) (hx : nonnegative xs) (hs : descending xs) :
    let out := peel c m m 0 xs
    out.1++out.2=xs ∧ out.1.length≤m*B ∧
      (m≤out.1.length ∨ ∀ a∈out.2,a≤c*out.2.sum) := by
  simpa using peel_properties hc hB m m 0 xs hx hs (by omega)


theorem pre_residual (xs : List ℝ) (r : ℕ) :
    pre xs r+residual xs r=xs.sum := by
  rw [pre,residual,← List.sum_append,List.take_append_drop]

theorem pre_nonneg {xs : List ℝ} (hx : nonnegative xs) (r : ℕ) : 0≤pre xs r :=
  sum_nonneg (fun a ha => hx a ((List.take_sublist _ _).subset ha))

theorem residual_nonneg {xs : List ℝ} (hx : nonnegative xs) (r : ℕ) : 0≤residual xs r :=
  sum_nonneg (fun a ha => hx a ((List.drop_sublist _ _).subset ha))

theorem pre_drop_add (xs : List ℝ) (r a : ℕ) :
    pre xs (r+a)=pre xs r+pre (xs.drop r) a := by unfold pre; rw [List.take_add,List.sum_append]

theorem pre_append (as bs : List ℝ) (a : ℕ) :
    pre (as++bs) (as.length+a)=as.sum+pre bs a := by unfold pre; rw [List.take_append,List.sum_append]

theorem pre_marked (as bs : List ℝ) : pre (as++bs) as.length=as.sum := by
  have h := pre_append as bs 0
  simpa [pre] using h

def profile (δ : ℝ) (xs : List ℝ) : Prop :=
  nonnegative xs ∧ descending xs ∧ xs.sum=1 ∧ (∀ a∈xs, 0<a → δ≤a)

/-- Key residual-mass property of each normalized decreasing profile.
Every nonempty residual has first positive entry at least δ times the
residual sum (and a block of at least one coordinate includes it). -/
theorem profile_residual_increment {δ : ℝ} (hδ : 0≤δ)
    {xs : List ℝ} (hx : profile δ xs) (r a : ℕ) (ha : 0<a) :
    δ*residual xs r≤pre (xs.drop r) a := by
  obtain ⟨hn,hs,ht,hmin⟩ := hx
  let t := xs.drop r
  have hn' : nonnegative t := fun b hb => hn b ((List.drop_sublist _ _).subset hb)
  have hs' : descending t := hs.sublist (List.drop_sublist _ _)
  have hmin' : ∀ b∈t,0<b → δ≤b := fun b hb h => hmin b ((List.drop_sublist _ _).subset hb) h
  have hR : t.sum≤1 := by
    have h := pre_residual xs r
    rw [ht] at h
    have h0 := pre_nonneg hn r
    change pre xs r+t.sum=1 at h
    linarith
  change δ*t.sum≤pre t a
  cases ht' : t with
  | nil => simp [pre]
  | cons z zs =>
    have hz : 0≤z := hn' z (by simp [ht'])
    have hzs : nonnegative zs := fun b hb => hn' b (by simp [ht',hb])
    have hzmin : 0<z → δ≤z := hmin' z (by simp [ht'])
    have hsorted : descending (z::zs) := by rw [← ht']; exact hs'
    have hnon : z≤pre (z::zs) a := by
      unfold pre
      rw [List.take_cons ha,List.sum_cons]
      have hh := pre_nonneg hzs (a-1)
      unfold pre at hh; linarith
    by_cases hz0 : z=0
    · have htail : ∀ b∈zs,b≤0 := by
        intro b hb
        have hh := (List.pairwise_cons.mp hsorted).1 b hb
        linarith
      have hsum := sum_bound htail
      have hsum0 := sum_nonneg hzs
      have he : zs.sum=0 := by linarith
      simp [hz0,he]
      rw [ht',hz0] at hn'
      exact pre_nonneg hn' a
    · have hp : 0<z := lt_of_le_of_ne hz (Ne.symm hz0)
      have hδz := hzmin hp
      have hmult := mul_le_mul_of_nonneg_left hR hδ
      rw [ht'] at hmult
      linarith

def mixPre {ι : Type*} (I : Finset ι) (θ : ι→ℝ) (v : ι→List ℝ) (r : ℕ) : ℝ :=
  ∑ j ∈ I, θ j*pre (v j) r

def mixRes {ι : Type*} (I : Finset ι) (θ : ι→ℝ) (v : ι→List ℝ) (r : ℕ) : ℝ :=
  ∑ j ∈ I, θ j*residual (v j) r

theorem mix_total {ι : Type*} (I : Finset ι) (θ : ι→ℝ) (v : ι→List ℝ)
    {δ : ℝ} (hv : ∀ j∈I, profile δ (v j)) (r : ℕ) :
    mixPre I θ v r+mixRes I θ v r=∑ j∈I, θ j := by
  unfold mixPre mixRes
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j hj
  rw [← mul_add,pre_residual,(hv j hj).2.2.1,mul_one]

theorem mix_res_nonneg {ι : Type*} (I : Finset ι) (θ : ι→ℝ) (v : ι→List ℝ)
    {δ : ℝ} (hv : ∀ j∈I, profile δ (v j)) (hθ : ∀ j∈I,0≤θ j) (r : ℕ) :
    0≤mixRes I θ v r := Finset.sum_nonneg (fun j hj => mul_nonneg (hθ j hj) (residual_nonneg (hv j hj).1 r))

theorem mix_residual_increment {ι : Type*} (I : Finset ι) (θ : ι→ℝ) (v : ι→List ℝ)
    {δ : ℝ} (hδ : 0≤δ) (hv : ∀ j∈I, profile δ (v j)) (hθ : ∀ j∈I,0≤θ j)
    (r a : ℕ) (ha : 0<a) :
    mixPre I θ v r+δ*mixRes I θ v r≤mixPre I θ v (r+a) := by
  unfold mixPre mixRes
  rw [Finset.mul_sum,← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro j hj
  have he := profile_residual_increment hδ (hv j hj) r a ha
  rw [pre_drop_add,mul_add]
  have h := mul_le_mul_of_nonneg_left he (hθ j hj)
  nlinarith

/-- Exact reusable bounded residual-mass majorization lemma. The same
mixture witnesses all missing constraints. Valid for real nonnegative
vectors and profile families, including r=0 and zero residual. -/
theorem residual_majorization {ι : Type*} (I : Finset ι) (θ : ι→ℝ) (v : ι→List ℝ)
    {δ c : ℝ} (hδ0 : 0≤δ) (hδ1 : δ≤1) (hc : 0≤c) (m : ℕ)
    (hcm : (m:ℝ)*c≤δ) (marked tail : List ℝ)
    (hx : nonnegative (marked++tail))
    (hv : ∀ j∈I,profile δ (v j)) (hθ : ∀ j∈I,0≤θ j)
    (hTotal : ∑ j∈I,θ j=(marked++tail).sum)
    (hStop : m≤marked.length ∨ ∀ a∈tail,a≤c*tail.sum)
    (hPrefix : ∀ k≤min marked.length m, pre (marked++tail) k≤mixPre I θ v k) :
    ∀ k≤m, pre (marked++tail) k≤mixPre I θ v k := by
  intro k hk
  by_cases hr : k≤marked.length
  · exact hPrefix k (le_min hr hk)
  · have hm : marked.length<m := by omega
    have htail : ∀ a∈tail,a≤c*tail.sum := by rcases hStop with h|h; omega; exact h
    let r := marked.length
    let a := k-r
    have ha : 0<a := by omega
    have hk' : r+a=k := by omega
    have ham : a≤m := by omega
    have hpre := hPrefix r (by exact le_min le_rfl hm.le)
    have hprex : pre (marked++tail) r=marked.sum := pre_marked marked tail
    rw [hprex] at hpre
    let R := tail.sum
    let U := mixRes I θ v r
    have hR : 0≤R := sum_nonneg (fun b hb => hx b (by simp [hb]))
    have hU : 0≤U := mix_res_nonneg I θ v hv hθ r
    have htotalR := mix_total I θ v hv r
    rw [hTotal,List.sum_append] at htotalR
    change mixPre I θ v r+U=marked.sum+R at htotalR
    have hUR : U≤R := by linarith
    have hinc := mix_residual_increment I θ v hδ0 hv hθ r a ha
    rw [hk'] at hinc
    have htotalK := mix_total I θ v hv k
    rw [hTotal,List.sum_append] at htotalK
    have hresK : mixRes I θ v k≤(1-δ)*U := by
      change mixPre I θ v r+δ*U≤mixPre I θ v k at hinc
      change mixPre I θ v k+mixRes I θ v k=marked.sum+R at htotalK
      nlinarith
    have hresBound : mixRes I θ v k≤(1-δ)*R :=
      hresK.trans (mul_le_mul_of_nonneg_left hUR (sub_nonneg.mpr hδ1))
    have hpreTail : pre tail a≤(a:ℝ)*(c*R) := by
      unfold pre
      have hh := sum_bound (xs:=tail.take a) (fun b hb => htail b ((List.take_sublist _ _).subset hb))
      change (tail.take a).sum≤((tail.take a).length:ℝ)*(c*R) at hh
      have hlen : ((tail.take a).length:ℝ)≤a := by exact_mod_cast List.length_take_le a tail
      exact hh.trans (mul_le_mul_of_nonneg_right hlen (mul_nonneg hc hR))
    have hca : (a:ℝ)*c≤δ := by
      have hle : (a:ℝ)≤m := by exact_mod_cast ham
      exact (mul_le_mul_of_nonneg_right hle hc).trans hcm
    have hpreTail' : pre tail a≤δ*R := by
      exact hpreTail.trans (by nlinarith [mul_le_mul_of_nonneg_right hca hR])
    have hpreK : pre (marked++tail) k=marked.sum+pre tail a := by
      rw [← hk']
      exact pre_append marked tail a
    rw [hpreK]
    nlinarith

/-- Actual peeling followed by bounded-prefix majorization equivalence. -/
theorem bounded_peel_majorization {ι : Type*} (I : Finset ι) (θ : ι→ℝ) (v : ι→List ℝ)
    {δ c : ℝ} (hδ0 : 0≤δ) (hδ1 : δ≤1) (hc : 0<c) (m : ℕ)
    (hcm : (m:ℝ)*c≤δ) {B : ℕ} (hB : 1≤(B:ℝ)*c)
    (xs : List ℝ) (hx : nonnegative xs) (hs : descending xs)
    (hv : ∀ j∈I,profile δ (v j)) (hθ : ∀ j∈I,0≤θ j) (hTotal : ∑ j∈I,θ j=xs.sum) :
    let out := peel c m m 0 xs
    (∀ k≤min out.1.length m, pre xs k≤mixPre I θ v k) ↔
    (∀ k≤m, pre xs k≤mixPre I θ v k) := by
  intro out
  have h := bounded_peel hc hB m xs hx hs
  change out.1++out.2=xs ∧ out.1.length≤m*B ∧
    (m≤out.1.length ∨ ∀ a∈out.2,a≤c*out.2.sum) at h
  constructor
  · intro hP
    have h' := residual_majorization I θ v hδ0 hδ1 hc.le m hcm out.1 out.2
      (by rw [h.1]; exact hx) hv hθ (by rw [h.1]; exact hTotal) h.2.2
      (by rw [h.1]; exact hP)
    rwa [h.1] at h'
  · intro hP k hk
    exact hP k (le_trans hk (min_le_right _ _))


/-- Exact inclusion-exclusion truncated by a uniform bound on the number
of simultaneous bad events. The count is an integer, so cancellation is
exact rather than truncated arithmetic on natural numbers. -/
theorem bounded_inclusion_exclusion {Ω ι : Type*} [Fintype ι] [DecidableEq ι]
    (X : Finset Ω) (bad : Ω→Finset ι) (B : ℕ) (hb : ∀ x∈X,(bad x).card≤B) :
    ((X.filter (fun x => bad x=∅)).card:ℤ)=
      ∑ T ∈ (Finset.univ : Finset ι).powerset.filter (fun T => T.card≤B),
        (-1:ℤ)^T.card*((X.filter (fun x => T⊆bad x)).card:ℤ) := by
  classical
  let U := (Finset.univ : Finset ι).powerset.filter (fun T => T.card≤B)
  have hpoint : ∀ x∈X, (if bad x=∅ then (1:ℤ) else 0)=
      ∑ T∈U, if T⊆bad x then (-1:ℤ)^T.card else 0 := by
    intro x hx
    rw [← Finset.sum_filter]
    have he : U.filter (fun T => T⊆bad x)=(bad x).powerset := by
      ext T
      simp only [U,Finset.mem_filter,Finset.mem_powerset,Finset.subset_univ,true_and]
      constructor
      · exact And.right
      · intro hT; exact ⟨(Finset.card_le_card hT).trans (hb x hx),hT⟩
    rw [he,Finset.sum_powerset_neg_one_pow_card]
  rw [Finset.card_filter,Nat.cast_sum]
  change _ = ∑ T∈U, _
  calc
    _ = ∑ x∈X, (if bad x=∅ then (1:ℤ) else 0) := by
      apply Finset.sum_congr rfl
      intro x hx
      split <;> simp
    _ = ∑ x∈X, ∑ T∈U, if T⊆bad x then (-1:ℤ)^T.card else 0 :=
      Finset.sum_congr rfl hpoint
    _ = ∑ T∈U, ∑ x∈X, if T⊆bad x then (-1:ℤ)^T.card else 0 := Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro T hT
      rw [← Finset.sum_filter,Finset.sum_const,nsmul_eq_mul]
      ring

def comp (l w : ℕ) : Finset (Fin l→Fin (w+1)) :=
  Finset.univ.filter (fun x => (∑ i,(x i).val)=w)

def badCoords {l w : ℕ} (h : ℕ) (x : Fin l→Fin (w+1)) : Finset (Fin l) :=
  Finset.univ.filter (fun i => h<(x i).val)

theorem violation_mass_bound {l w h : ℕ} {x : Fin l→Fin (w+1)}
    (hx : x∈comp l w) : (badCoords h x).card*(h+1)≤w := by
  have hsum : (∑ i,(x i).val)=w := (Finset.mem_filter.mp hx).2
  calc
    _ = ∑ _ ∈ badCoords h x,(h+1) := by simp [nsmul_eq_mul]
    _ ≤ ∑ i ∈ badCoords h x,(x i).val := by
      apply Finset.sum_le_sum
      intro i hi
      have h := (Finset.mem_filter.mp hi).2
      omega
    _ ≤ ∑ i,(x i).val :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun _ _ _ => Nat.zero_le _)
    _ = _ := hsum

/-- Actual bounded integer compositions: if h+1>cw and Bc≥1,
no composition of w can violate the cap h at more than B coordinates. -/
theorem badCoords_bounded {l w h B : ℕ} {c : ℝ} (hc : 0<c) (hB : 1≤(B:ℝ)*c)
    (hcap : c*(w:ℝ)<(h:ℝ)+1) {x : Fin l→Fin (w+1)} (hx : x∈comp l w) :
    (badCoords h x).card≤B := by
  have hmass := violation_mass_bound (h:=h) hx
  have hmassR : ((badCoords h x).card:ℝ)*((h:ℝ)+1)≤w := by exact_mod_cast hmass
  by_contra hh
  have hlt : (B:ℝ)<(badCoords h x).card := by exact_mod_cast (lt_of_not_ge hh)
  have hpos : 0<((badCoords h x).card:ℝ) := by linarith
  have h1 : 1≤((badCoords h x).card:ℝ)*c := by
    linarith [mul_lt_mul_of_pos_right hlt hc]
  have h2 := mul_lt_mul_of_pos_left hcap hpos
  have h3 := mul_le_mul_of_nonneg_right h1 (show 0≤(w:ℝ) by positivity)
  nlinarith

theorem bounded_composition_IE {l w h B : ℕ} {c : ℝ} (hc : 0<c) (hB : 1≤(B:ℝ)*c)
    (hcap : c*(w:ℝ)<(h:ℝ)+1) :
    (((comp l w).filter (fun x => badCoords h x=∅)).card:ℤ) =
    ∑ T ∈ (Finset.univ : Finset (Fin l)).powerset.filter (fun T => T.card≤B),
      (-1:ℤ)^T.card*(((comp l w).filter (fun x => T⊆badCoords h x)).card:ℤ) :=
  bounded_inclusion_exclusion (comp l w) (badCoords h) B (fun x hx => badCoords_bounded hc hB hcap hx)

def shift {l : ℕ} (T : Finset (Fin l)) (h : ℕ) (i : Fin l) : ℕ :=
  if i∈T then h+1 else 0

theorem sum_shift {l : ℕ} (T : Finset (Fin l)) (h : ℕ) :
    ∑ i,shift T h i = T.card*(h+1) := by
  unfold shift
  rw [← Finset.sum_filter]
  simp [nsmul_eq_mul]

theorem shift_le_of_bad {l w h : ℕ} {T : Finset (Fin l)} {x : Fin l→Fin (w+1)}
    (hx : T⊆badCoords h x) (i : Fin l) : shift T h i≤(x i).val := by
  by_cases hi : i∈T
  · have hh := (Finset.mem_filter.mp (hx hi)).2
    simp [shift,hi]
    omega
  · simp [shift,hi]

theorem shift_mass_le {l w h : ℕ} {T : Finset (Fin l)} {x : Fin l→Fin (w+1)}
    (hx : x∈comp l w) (hT : T⊆badCoords h x) :
    T.card*(h+1)≤w := by
  have h := Finset.sum_le_sum (s:=Finset.univ) (fun i _ => shift_le_of_bad hT i)
  rw [sum_shift,(Finset.mem_filter.mp hx).2] at h
  exact h

def shiftedCount (l w h j : ℕ) : ℕ :=
  if j*(h+1)≤w then (comp l (w-j*(h+1))).card else 0

/-- Subtracting the cap+1 from selected coordinates is an explicit finite
bijection, including width zero and impossible negative residual. -/
theorem shifted_composition_count (l w h : ℕ) (T : Finset (Fin l)) :
    ((comp l w).filter (fun x => T⊆badCoords h x)).card=shiftedCount l w h T.card := by
  classical
  by_cases hTW : T.card*(h+1)≤w
  · unfold shiftedCount
    rw [if_pos hTW]
    let u := w-T.card*(h+1)
    have hu : u+T.card*(h+1)=w := Nat.sub_add_cancel hTW
    have hsum : ∀ x∈(comp l w).filter (fun x => T⊆badCoords h x),
        (∑ i,((x i).val-shift T h i))=u := by
      intro x hx
      obtain ⟨hx0,hT⟩ := Finset.mem_filter.mp hx
      rw [Finset.sum_tsub_distrib Finset.univ (fun i _ => shift_le_of_bad hT i),sum_shift,
        (Finset.mem_filter.mp hx0).2]
    let f : (x : Fin l→Fin (w+1)) → x∈(comp l w).filter (fun x => T⊆badCoords h x) → Fin l→Fin (u+1) :=
      fun x hx i => ⟨(x i).val-shift T h i,by
        have hh := Finset.single_le_sum (f:=fun j => (x j).val-shift T h j) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
        rw [hsum x hx] at hh
        change (x i).val-shift T h i≤u at hh
        exact Nat.lt_succ_of_le hh⟩
    change ((comp l w).filter (fun x => T⊆badCoords h x)).card=(comp l u).card
    apply Finset.card_bij f
    · intro x hx
      apply Finset.mem_filter.mpr
      exact ⟨Finset.mem_univ _,hsum x hx⟩
    · intro x hx y hy hxy
      funext i
      apply Fin.ext
      have hval := congrArg (fun v : Fin (u+1) => v.val) (congrFun hxy i)
      change (x i).val-shift T h i=(y i).val-shift T h i at hval
      have hx' := shift_le_of_bad (Finset.mem_filter.mp hx).2 i
      have hy' := shift_le_of_bad (Finset.mem_filter.mp hy).2 i
      omega
    · intro y hy
      have hysum : (∑ i,(y i).val)=u := (Finset.mem_filter.mp hy).2
      have htotal : (∑ i,((y i).val+shift T h i))=w := by
        rw [Finset.sum_add_distrib,hysum,sum_shift,hu]
      let x : Fin l→Fin (w+1) :=
        fun i => ⟨(y i).val+shift T h i,by
          have hh := Finset.single_le_sum (f:=fun j => (y j).val+shift T h j) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
          rw [htotal] at hh
          change (y i).val+shift T h i≤w at hh
          exact Nat.lt_succ_of_le hh⟩
      have hx : x∈(comp l w).filter (fun x => T⊆badCoords h x) := by
        refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _,htotal⟩,?_⟩
        intro i hi
        apply Finset.mem_filter.mpr
        refine ⟨Finset.mem_univ _,?_⟩
        change h<(y i).val+shift T h i
        rw [shift,if_pos hi]
        omega
      refine ⟨x,hx,?_⟩
      funext i
      apply Fin.ext
      change (y i).val+shift T h i-shift T h i=(y i).val
      omega
  · unfold shiftedCount
    rw [if_neg hTW]
    apply Finset.card_eq_zero.mpr
    apply Finset.not_nonempty_iff_eq_empty.mp
    rintro ⟨x,hx⟩
    obtain ⟨hx0,hxT⟩ := Finset.mem_filter.mp hx
    exact hTW (shift_mass_le hx0 hxT)

/-- Exact manuscript formula (3) with fixed B, using actual finite weak
composition counts, and zero contribution from negative residual sums. -/
theorem bounded_composition_formula {l w h B : ℕ} {c : ℝ} (hc : 0<c) (hB : 1≤(B:ℝ)*c)
    (hcap : c*(w:ℝ)<(h:ℝ)+1) :
    (((comp l w).filter (fun x => badCoords h x=∅)).card:ℤ) =
      ∑ j ∈ Finset.range (B+1), (-1:ℤ)^j*(l.choose j:ℤ)*(shiftedCount l w h j:ℤ) := by
  rw [bounded_composition_IE hc hB hcap]
  simp_rw [shifted_composition_count]
  rw [Finset.sum_filter]
  let f : ℕ→ℤ := fun j => (-1:ℤ)^j*(l.choose j:ℤ)*(shiftedCount l w h j:ℤ)
  have he : (∑ T ∈ (Finset.univ : Finset (Fin l)).powerset,
      if T.card≤B then (-1:ℤ)^T.card*(shiftedCount l w h T.card:ℤ) else 0) =
      ∑ j ∈ Finset.range (l+1), if j≤B then f j else 0 := by
    rw [Finset.sum_powerset_apply_card
      (fun j => if j≤B then (-1:ℤ)^j*(shiftedCount l w h j:ℤ) else 0),Finset.card_univ,Fintype.card_fin]
    apply Finset.sum_congr rfl
    intro j hj
    by_cases hjB : j≤B <;> simp [hjB,f,nsmul_eq_mul'] <;> ring
  rw [he]
  rw [← Finset.sum_filter]
  apply Finset.sum_subset
  · intro j hj
    exact Finset.mem_range.mpr (by have := (Finset.mem_filter.mp hj).2; omega)
  · intro j hj hnot
    have hjB : j≤B := by have := Finset.mem_range.mp hj; omega
    have hjl : l<j := by
      by_contra h
      have hh : j∈Finset.range (l+1) := Finset.mem_range.mpr (by omega)
      exact hnot (Finset.mem_filter.mpr ⟨hh,hjB⟩)
    simp [f,Nat.choose_eq_zero_of_lt hjl]

/-- Source threshold parameters, with actual natural-number ceiling. -/
theorem source_parameters {δ : ℝ} (hd : 0<δ) {m : ℕ} (hm : 0<m) :
    let c := δ/(m:ℝ)
    let B := ⌈1/c⌉₊
    0<c ∧ (m:ℝ)*c=δ ∧ 1≤(B:ℝ)*c := by
  intro c B
  have hmR : 0<(m:ℝ) := by exact_mod_cast hm
  have hc : 0<c := div_pos hd hmR
  refine ⟨hc,?_,?_⟩
  · unfold c; field_simp
  · have h := Nat.le_ceil (1/c)
    change 1/c≤(B:ℝ) at h
    simpa only [one_div,inv_mul_cancel₀ hc.ne'] using mul_le_mul_of_nonneg_right h hc.le

/-- The existential mixture feasibility test used by normalization must
not count witnesses. Exact equivalence at the level of a Boolean
predicate, with the identical coefficients on either side. -/
theorem mixture_feasibility {ι : Type*} (I : Finset ι) (v : ι→List ℝ)
    {δ : ℝ} (hd : 0<δ) (hd1 : δ≤1) (m : ℕ) (hm : 0<m)
    (xs : List ℝ) (hx : nonnegative xs) (hs : descending xs)
    (hv : ∀ j∈I,profile δ (v j)) :
    let c := δ/(m:ℝ)
    let B := ⌈1/c⌉₊
    let out := peel c m m 0 xs
    (∃ θ : ι→ℝ, (∀ j∈I,0≤θ j) ∧ (∑ j∈I,θ j)=xs.sum ∧
      ∀ k≤min out.1.length m, pre xs k≤mixPre I θ v k) ↔
    (∃ θ : ι→ℝ, (∀ j∈I,0≤θ j) ∧ (∑ j∈I,θ j)=xs.sum ∧
      ∀ k≤m, pre xs k≤mixPre I θ v k) := by
  intro c B out
  obtain ⟨hc,hcm,hB⟩ := source_parameters hd hm
  change 0<c at hc
  change (m:ℝ)*c=δ at hcm
  change 1≤(B:ℝ)*c at hB
  constructor
  · rintro ⟨θ,hθ,hTotal,hPrefix⟩
    refine ⟨θ,hθ,hTotal,?_⟩
    exact (bounded_peel_majorization I θ v hd.le hd1 hc m hcm.le hB xs hx hs hv hθ hTotal).1 hPrefix
  · rintro ⟨θ,hθ,hTotal,hPrefix⟩
    refine ⟨θ,hθ,hTotal,?_⟩
    exact (bounded_peel_majorization I θ v hd.le hd1 hc m hcm.le hB xs hx hs hv hθ hTotal).2 hPrefix

theorem threshold_floor_guard {c : ℝ} (hc : 0≤c) {w hstar : ℕ} (hw : w≤hstar) :
    c*(w:ℝ)<(⌊c*(hstar:ℝ)⌋₊:ℝ)+1 := by
  have h := mul_le_mul_of_nonneg_left (show (w:ℝ)≤hstar by exact_mod_cast hw) hc
  exact h.trans_lt (Nat.lt_floor_add_one _)

/-- Source bounded IE formula with its actual floor cap and hstar≥w. -/
theorem source_composition_formula {l w hstar B : ℕ} {c : ℝ} (hc : 0<c) (hB : 1≤(B:ℝ)*c)
    (hw : w≤hstar) :
    let h := ⌊c*(hstar:ℝ)⌋₊
    (((comp l w).filter (fun x => badCoords h x=∅)).card:ℤ) =
      ∑ j ∈ Finset.range (B+1), (-1:ℤ)^j*(l.choose j:ℤ)*(shiftedCount l w h j:ℤ) :=
  bounded_composition_formula hc hB (threshold_floor_guard hc.le hw)

#print axioms source_composition_formula
#print axioms mixture_feasibility
#print axioms source_parameters
#print axioms bounded_composition_formula
#print axioms shifted_composition_count
#print axioms bounded_composition_IE
#print axioms badCoords_bounded
#print axioms bounded_inclusion_exclusion
#print axioms bounded_peel_majorization
#print axioms residual_majorization
#print axioms profile_residual_increment
#print axioms bounded_peel
#print axioms group_count
end
end LRV
