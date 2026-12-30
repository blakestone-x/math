import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace MaubachChain
open Finset

def value : List ℕ → ℕ
  | [] => 0
  | x::l => x*x*(1+value l)

def intValue : List ℤ → ℤ
  | [] => 0
  | x::l => x*x*(1+intValue l)

def prefixSum (a : ℕ) : List ℕ → ℕ
  | [] => 0
  | x::l => (a*x)*(a*x)+prefixSum (a*x) l

theorem prefixSum_eq (a : ℕ) (l : List ℕ) : prefixSum a l = a*a*value l := by
  induction l generalizing a with
  | nil => simp [prefixSum,value]
  | cons x l ih =>
    simp only [prefixSum,value,ih]
    ring

theorem nested_is_prefix_sum (l : List ℕ) : value l=prefixSum 1 l := by simp [prefixSum_eq]

theorem intValue_eq_natAbs (l : List ℤ) : intValue l=(value (l.map Int.natAbs):ℤ) := by
  induction l with
  | nil => simp [intValue,value]
  | cons x l ih =>
    simp only [intValue,value,List.map_cons,ih,Nat.cast_mul,Nat.cast_add,Nat.cast_one]
    have hx : ((x.natAbs:ℕ):ℤ)*((x.natAbs:ℕ):ℤ)=x*x := by
      rcases Int.natAbs_eq x with h|h
      · exact congrArg (fun z : ℤ => z*z) h.symm
      · calc
          _ = (-((x.natAbs:ℕ):ℤ))*(-((x.natAbs:ℕ):ℤ)) := by ring
          _ = _ := congrArg (fun z : ℤ => z*z) h.symm
    rw [hx]

theorem natValue_eq_int (l : List ℕ) : intValue (l.map (fun n : ℕ => (n:ℤ)))=value l := by
  rw [intValue_eq_natAbs,List.map_map]
  simp [Function.comp_def]

theorem value_zeros (n : ℕ) : value (List.replicate n 0)=0 := by
  cases n with
  | zero => rfl
  | succ n => simp [List.replicate_succ,value]

theorem value_append_zeros (l : List ℕ) (n : ℕ) : value (l++List.replicate n 0)=value l := by
  induction l with
  | nil => simp [value_zeros,value]
  | cons x l ih => simp [value,ih]

theorem value_ones_append (r : ℕ) (l : List ℕ) : value (List.replicate r 1++l)=r+value l := by
  induction r with
  | zero => simp
  | succ r ih => simp [List.replicate_succ,value,ih]; omega

theorem value_ones (n : ℕ) : value (List.replicate n 1)=n := by simpa [value] using value_ones_append n []

theorem repr_exponential (j n : ℕ) (hj : 1≤j) (hn : n<4^j) :
    ∃ l : List ℕ, l.length≤4*j-1 ∧ value l=n := by
  induction j generalizing n with
  | zero => omega
  | succ j ih =>
    by_cases hsmall : n<4
    · exact ⟨List.replicate n 1,by simp; omega,value_ones n⟩
    · have hj' : 1≤j := by
        by_contra! h0
        have he : j=0 := by omega
        subst j
        norm_num at hn
        omega
      let r := n%4
      let n' := n/4-1
      have hr : r<4 := Nat.mod_lt _ (by decide)
      have hdiv : 1≤n/4 := by omega
      have h' : n'<4^j := by
        rw [pow_succ] at hn
        dsimp [n']
        omega
      obtain ⟨l,hlen,hval⟩ := ih n' hj' h'
      refine ⟨List.replicate r 1++2::l,?_,?_⟩
      · simp only [List.length_append,List.length_replicate,List.length_cons]
        omega
      · rw [value_ones_append,value,hval]
        dsimp [r,n']
        omega

def represents (k n : ℕ) : Prop :=
  ∃ l : List ℕ, l.length=k ∧ value l=n

def intRepresents (k n : ℕ) : Prop :=
  ∃ l : List ℤ, l.length=k ∧ intValue l=(n:ℤ)

theorem represents_iff_int (k n : ℕ) : represents k n ↔ intRepresents k n := by
  constructor
  · rintro ⟨l,hlen,hval⟩
    exact ⟨l.map (fun n : ℕ => (n:ℤ)),by simpa using hlen,by simp [natValue_eq_int,hval]⟩
  · rintro ⟨l,hlen,hval⟩
    refine ⟨l.map Int.natAbs,by simpa using hlen,?_⟩
    rw [intValue_eq_natAbs] at hval
    exact_mod_cast hval

theorem repr_padding {l : List ℕ} {k n : ℕ} (hlen : l.length≤k) (hval : value l=n) :
    represents k n := by
  refine ⟨l++List.replicate (k-l.length) 0,?_,by rw [value_append_zeros,hval]⟩
  simp
  omega

theorem represents_initial (k n : ℕ) (h : n≤k) : represents k n :=
  repr_padding (l:=List.replicate n 1) (by simpa using h) (value_ones n)

theorem represents_exponential (k j n : ℕ) (hj : 1≤j) (hk : 4*j-1≤k) (hn : n<4^j) :
    represents k n := by
  obtain ⟨l,hlen,hval⟩ := repr_exponential j n hj hn
  exact repr_padding (hlen.trans hk) hval

theorem represents_exponential_floor (k n : ℕ) (hk : 3≤k)
    (hn : n<4^((k+1)/4)) : represents k n :=
  represents_exponential k ((k+1)/4) n (by omega) (by omega) hn

def positivePrefix : List ℕ → List ℕ
  | [] => []
  | x::l => if x=0 then [] else x::positivePrefix l

theorem positivePrefix_length (l : List ℕ) : (positivePrefix l).length≤l.length := by
  induction l with
  | nil => simp [positivePrefix]
  | cons x l ih =>
    unfold positivePrefix
    split <;> simp [ih]

theorem positivePrefix_pos (l : List ℕ) : ∀ x∈positivePrefix l, 0<x := by
  induction l with
  | nil => simp [positivePrefix]
  | cons x l ih =>
    unfold positivePrefix
    split
    · simp
    · rename_i hx
      intro y hy
      rcases List.mem_cons.mp hy with rfl|hy
      · omega
      · exact ih _ hy

theorem positivePrefix_value (l : List ℕ) : value (positivePrefix l)=value l := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    unfold positivePrefix
    split
    · rename_i hx
      simp [hx,value]
    · simp [value,ih]

theorem product_sq_le_value (l : List ℕ) (h : l≠[]) : l.prod*l.prod≤value l := by
  induction l with
  | nil => contradiction
  | cons x l ih =>
    cases l with
    | nil => simp [value]
    | cons y l =>
      have hh := ih (by simp)
      simp only [List.prod_cons,value] at hh ⊢
      have hm := Nat.mul_le_mul_left (x*x) hh
      nlinarith

noncomputable def weight (n : ℕ) : ℝ := ((n:ℝ)*Real.sqrt n)⁻¹

theorem weight_nonneg (n : ℕ) : 0≤weight n := by unfold weight; positivity

theorem weight_step (n : ℕ) (hn : 2≤n) :
    weight n ≤ 2*((Real.sqrt ((n:ℝ)-1))⁻¹-(Real.sqrt n)⁻¹) := by
  let a := Real.sqrt ((n:ℝ)-1)
  let b := Real.sqrt (n:ℝ)
  have hn' : (2:ℝ)≤n := by exact_mod_cast hn
  have ha : 0<a := Real.sqrt_pos.mpr (by linarith)
  have hb : 0<b := Real.sqrt_pos.mpr (by linarith)
  have ha2 : a^2=(n:ℝ)-1 := Real.sq_sqrt (by linarith)
  have hb2 : b^2=(n:ℝ) := Real.sq_sqrt (by positivity)
  have hab : a≤b := Real.sqrt_le_sqrt (by linarith)
  have hprod : (b-a)*(b+a)=1 := by nlinarith
  have hcomp : a*(a+b)≤2*b^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hab) ha.le,mul_nonneg (sub_nonneg.mpr hab) hb.le]
  have h1 : (b^2*b)⁻¹ ≤ 2/(a*b*(a+b)) := by
    rw [← one_div]
    apply (div_le_div_iff₀ (by positivity : 0<b^2*b) (by positivity : 0<a*b*(a+b))).mpr
    have hh := mul_le_mul_of_nonneg_right hcomp hb.le
    nlinarith
  have h2 : 2/(a*b*(a+b))=2*(a⁻¹-b⁻¹) := by
    have hab' : 0<a+b := by positivity
    field_simp
    nlinarith [hprod]
  unfold weight
  change ((n:ℝ)*b)⁻¹≤2*(a⁻¹-b⁻¹)
  rw [← hb2]
  exact h1.trans_eq h2

theorem weight_sum_bound_strict (N : ℕ) :
    ∑ i∈range (N+1),weight (i+1)≤3-2*(Real.sqrt ((N+1:ℕ):ℝ))⁻¹ := by
  induction N with
  | zero => norm_num [weight]
  | succ N ih =>
    rw [sum_range_succ]
    have h := weight_step (N+1+1) (by omega)
    have he : ((N+1+1:ℕ):ℝ)-1=((N+1:ℕ):ℝ) := by push_cast; ring
    rw [he] at h
    linarith

theorem weight_sum_le_three (Y : ℕ) :
    ∑ i∈range Y,weight (i+1)≤3 := by
  cases Y with
  | zero => simp
  | succ Y =>
    have hh := weight_sum_bound_strict Y
    have hp : 0≤(Real.sqrt ((Y+1:ℕ):ℝ))⁻¹ := by positivity
    linarith

def tuples (Y : ℕ) : ℕ→Finset (List ℕ)
  | 0 => {[]}
  | n+1 => (range Y).biUnion fun i => (tuples Y n).image (List.cons (i+1))

theorem tuples_mem (Y n : ℕ) (l : List ℕ) :
    l∈tuples Y n ↔ l.length=n ∧ ∀ a∈l, 1≤a ∧ a≤Y := by
  induction n generalizing l with
  | zero => cases l <;> simp [tuples]
  | succ n ih =>
    constructor
    · intro hl
      obtain ⟨i,hi,hm⟩ := mem_biUnion.mp hl
      obtain ⟨m,hm',rfl⟩ := mem_image.mp hm
      obtain ⟨hlen,hval⟩ := (ih m).mp hm'
      refine ⟨by simp [hlen],?_⟩
      intro a ha
      rcases List.mem_cons.mp ha with rfl|ha
      · have hiy := mem_range.mp hi
        omega
      · exact hval _ ha
    · rintro ⟨hlen,hval⟩
      cases l with
      | nil => simp at hlen
      | cons a l =>
        have ha := hval a (by simp)
        have haY : a-1<Y := by omega
        have he : a-1+1=a := by omega
        apply mem_biUnion.mpr
        refine ⟨a-1,mem_range.mpr haY,mem_image.mpr ⟨l,?_,by rw [he]⟩⟩
        exact (ih l).mpr ⟨by simpa using hlen,fun b hb => hval b (List.mem_cons_of_mem _ hb)⟩

noncomputable def tupleWeight (l : List ℕ) : ℝ := (l.map weight).prod

theorem tupleWeight_nonneg (l : List ℕ) : 0≤tupleWeight l := by
  induction l with
  | nil => simp [tupleWeight]
  | cons a l ih =>
    exact mul_nonneg (weight_nonneg a) ih

theorem tupleWeight_eq (l : List ℕ) :
    tupleWeight l=((l.prod:ℝ)*Real.sqrt (l.prod:ℝ))⁻¹ := by
  induction l with
  | nil => simp [tupleWeight]
  | cons a l ih =>
    change weight a * tupleWeight l=_
    rw [ih]
    simp only [List.prod_cons,Nat.cast_mul,Real.sqrt_mul (Nat.cast_nonneg _),weight]
    rw [← mul_inv]
    ring_nf

theorem tupleWeight_sum (Y n : ℕ) :
    ∑ l∈tuples Y n,tupleWeight l = (∑ i∈range Y,weight (i+1))^n := by
  induction n with
  | zero => simp [tuples,tupleWeight]
  | succ n ih =>
    have hd : ((range Y : Finset ℕ) : Set ℕ).PairwiseDisjoint
        (fun i => (tuples Y n).image (List.cons (i+1))) := by
      intro i hi j hj hne
      change Disjoint ((tuples Y n).image (List.cons (i+1))) ((tuples Y n).image (List.cons (j+1)))
      rw [Finset.disjoint_left]
      intro l hl hj'
      obtain ⟨a,_,rfl⟩ := mem_image.mp hl
      obtain ⟨b,_,he⟩ := mem_image.mp hj'
      have hh := (List.cons.inj he).1
      exact hne (by omega)
    rw [tuples,sum_biUnion hd,pow_succ,mul_sum]
    apply sum_congr rfl
    intro i hi
    rw [sum_image (fun _ _ _ _ h => (List.cons.inj h).2)]
    simp only [tupleWeight,List.map_cons,List.prod_cons]
    rw [← mul_sum]
    change weight (i+1)*(∑ x∈tuples Y n,tupleWeight x)=_
    rw [ih]
    ring

def smallTuples (Y n : ℕ) : Finset (List ℕ) :=
  (tuples Y n).filter fun l => l.prod≤Y

theorem smallTuples_card_bound (Y n : ℕ) :
    ((smallTuples Y n).card:ℝ) ≤ (Y:ℝ)*Real.sqrt Y*3^n := by
  let M : ℝ := (Y:ℝ)*Real.sqrt Y
  have hM : 0≤M := by positivity
  have hweight (l : List ℕ) (hl : l∈smallTuples Y n) : 1≤M*tupleWeight l := by
    have hh := mem_filter.mp hl
    have hpos : 0<l.prod := List.prod_pos (fun a ha => by have h := ((tuples_mem Y n l).mp hh.1).2 a ha; omega)
    have hp : 0<(l.prod:ℝ) := by exact_mod_cast hpos
    have hs := Real.sqrt_pos.mpr hp
    have hle : (l.prod:ℝ)≤Y := by exact_mod_cast hh.2
    have hmul := mul_le_mul hle (Real.sqrt_le_sqrt hle) hs.le (by positivity : 0≤(Y:ℝ))
    rw [tupleWeight_eq,← div_eq_mul_inv]
    apply (le_div_iff₀ (mul_pos hp hs)).mpr
    simpa [M] using hmul
  calc
    _ = ∑ _l∈smallTuples Y n,(1:ℝ) := by simp
    _ ≤ ∑ l∈smallTuples Y n,M*tupleWeight l := sum_le_sum hweight
    _ ≤ ∑ l∈tuples Y n,M*tupleWeight l :=
      sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun l _ _ => mul_nonneg hM (tupleWeight_nonneg l))
    _ = M*(∑ l∈tuples Y n,tupleWeight l) := (mul_sum _ _ _).symm
    _ = M*(∑ i∈range Y,weight (i+1))^n := by rw [tupleWeight_sum]
    _ ≤ M*3^n := by
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (sum_nonneg fun i _ => weight_nonneg _) (weight_sum_le_three Y) n) hM
    _ = _ := rfl

theorem positive_member_le_prod (l : List ℕ) (h : ∀ a∈l,0<a) {a : ℕ} (ha : a∈l) :
    a≤l.prod := by
  induction l with
  | nil => simp at ha
  | cons b l ih =>
    have hb : 0<b := h b (by simp)
    have ht : ∀ c∈l,0<c := fun c hc => h c (List.mem_cons_of_mem _ hc)
    have hp : 0<l.prod := List.prod_pos ht
    rw [List.prod_cons]
    rcases List.mem_cons.mp ha with rfl|ha
    · have hh := Nat.mul_le_mul_left a (show 1≤l.prod by omega)
      simpa using hh
    · have hh := ih ht ha
      have hm := Nat.mul_le_mul_right l.prod (show 1≤b by omega)
      exact hh.trans (by simpa using hm)

def allSmallTuples (Y k : ℕ) : Finset (List ℕ) :=
  (range k).biUnion fun i => smallTuples Y (i+1)

noncomputable def positiveValues (k T : ℕ) : Finset ℕ := by
  classical
  exact ((range (T+1)).erase 0).filter (represents k)

theorem positiveValues_mem {k T n : ℕ} :
    n∈positiveValues k T ↔ 0<n ∧ n≤T ∧ represents k n := by
  classical
  simp only [positiveValues,mem_filter,mem_erase,mem_range]
  constructor
  · rintro ⟨⟨h0,hlt⟩,hr⟩; exact ⟨by omega,by omega,hr⟩
  · rintro ⟨h0,hlt,hr⟩; exact ⟨⟨by omega,by omega⟩,hr⟩

theorem represented_in_tuple_image (k Y : ℕ) :
    positiveValues k (Y*Y)⊆(allSmallTuples Y k).image value := by
  intro n hn
  obtain ⟨hnpos,hnY,l,hlen,hval⟩ := positiveValues_mem.mp hn
  let b := positivePrefix l
  have hbval : value b=n := (positivePrefix_value l).trans hval
  have hblen : b.length≤k := (positivePrefix_length l).trans_eq hlen
  have hbne : b≠[] := by
    intro hh
    rw [hh,value] at hbval
    omega
  have hbpos : ∀ a∈b, 0<a := positivePrefix_pos l
  have hprod : b.prod≤Y := by
    have hh := product_sq_le_value b hbne
    rw [hbval] at hh
    by_contra! h
    have hlt := Nat.mul_self_lt_mul_self h
    omega
  have hlen0 : 0<b.length := List.length_pos_iff.mpr hbne
  have he : b.length-1+1=b.length := by omega
  apply mem_image.mpr
  refine ⟨b,mem_biUnion.mpr ⟨b.length-1,mem_range.mpr (by omega),?_⟩,hbval⟩
  apply mem_filter.mpr
  refine ⟨(tuples_mem Y (b.length-1+1) b).mpr ⟨he.symm,?_⟩,hprod⟩
  intro a ha
  exact ⟨hbpos a ha,(positive_member_le_prod b hbpos ha).trans hprod⟩

theorem represented_card_bound (k Y : ℕ) :
    ((positiveValues k (Y*Y)).card:ℝ)≤(Y:ℝ)*Real.sqrt Y*(∑ i∈range k,(3:ℝ)^(i+1)) := by
  have h1 := (card_le_card (represented_in_tuple_image k Y)).trans card_image_le
  have h2 : (allSmallTuples Y k).card≤∑ i∈range k,(smallTuples Y (i+1)).card := card_biUnion_le
  calc
    _ ≤ ((allSmallTuples Y k).card:ℝ) := by exact_mod_cast h1
    _ ≤ ∑ i∈range k,((smallTuples Y (i+1)).card:ℝ) := by exact_mod_cast h2
    _ ≤ ∑ i∈range k,(Y:ℝ)*Real.sqrt Y*3^(i+1) :=
      sum_le_sum (fun i _ => smallTuples_card_bound Y (i+1))
    _ = _ := (mul_sum _ _ _).symm

theorem geom_three_lt (k : ℕ) : ∑ i∈range k,(3:ℝ)^(i+1)<3^(k+1) := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    rw [sum_range_succ,pow_succ' (3:ℝ) (k+1)]
    have hp : 0<(3:ℝ)^(k+1) := by positivity
    linarith

theorem explicit_gap_exists (k : ℕ) : ∃ n : ℕ, 0<n ∧ n≤3^(4*(k+1)) ∧ ¬represents k n := by
  classical
  let Y : ℕ := 3^(2*(k+1))
  have hY : 0<Y := by dsimp [Y]; positivity
  have hY2 : Y*Y=3^(4*(k+1)) := by
    dsimp [Y]
    rw [← pow_add]
    congr 1
    omega
  have hYr : (Y:ℝ)=((3:ℝ)^(k+1))^2 := by
    dsimp [Y]
    rw [Nat.cast_pow,← pow_mul]
    congr 1
    omega
  have hsqrt : Real.sqrt (Y:ℝ)=(3:ℝ)^(k+1) := by rw [hYr,Real.sqrt_sq (by positivity)]
  have hsum := geom_three_lt k
  have hM : 0<(Y:ℝ)*Real.sqrt Y := by positivity
  have hcount := represented_card_bound k Y
  have hcount' := hcount.trans_lt (mul_lt_mul_of_pos_left hsum hM)
  have he : (Y:ℝ)*Real.sqrt Y*3^(k+1)=((Y*Y:ℕ):ℝ) := by
    rw [Nat.cast_mul,hsqrt]
    nth_rw 2 [hYr]
    ring
  rw [he] at hcount'
  have hcard : (positiveValues k (Y*Y)).card<Y*Y := by exact_mod_cast hcount'
  by_contra! hn
  have hfull : positiveValues k (Y*Y)=(range (Y*Y+1)).erase 0 := by
    ext n
    simp only [positiveValues_mem,mem_erase,mem_range]
    constructor
    · omega
    · rintro ⟨hn0,hnlt⟩
      exact ⟨by omega,by omega,hn n (by omega) (by rw [← hY2]; omega)⟩
  rw [hfull,card_erase_of_mem (by simp),card_range] at hcard
  omega

theorem gap_nonempty (k : ℕ) : ∃ n : ℕ, 0<n ∧ ¬represents k n := by
  obtain ⟨n,hp,_,hn⟩ := explicit_gap_exists k
  exact ⟨n,hp,hn⟩

noncomputable def firstMiss (k : ℕ) : ℕ := by
  classical
  exact Nat.find (gap_nonempty k)

theorem firstMiss_spec (k : ℕ) : 0<firstMiss k ∧ ¬represents k (firstMiss k) := by
  classical
  exact Nat.find_spec (gap_nonempty k)

theorem firstMiss_lower (k : ℕ) : k+1≤firstMiss k := by
  by_contra! hn
  have h := represents_initial k (firstMiss k) (by omega)
  exact (firstMiss_spec k).2 h

theorem firstMiss_exp_lower (k : ℕ) (hk : 3≤k) : 4^((k+1)/4)≤firstMiss k := by
  by_contra! hn
  exact (firstMiss_spec k).2 (represents_exponential_floor k (firstMiss k) hk hn)

theorem firstMiss_upper (k : ℕ) : firstMiss k≤3^(4*(k+1)) := by
  classical
  obtain ⟨n,hpos,hle,hn⟩ := explicit_gap_exists k
  exact (Nat.find_min' (gap_nonempty k) ⟨hpos,hn⟩).trans hle

theorem no_finite_chain_universality_test (S : Finset ℕ) :
    ∃ k : ℕ, 1≤k ∧ (∀ n∈S,intRepresents k n) ∧
      ∃ n : ℕ, 0<n ∧ ¬intRepresents k n := by
  let k := S.sup id+1
  have hk : 1≤k := by dsimp [k]; omega
  refine ⟨k,hk,?_,?_⟩
  · intro n hn
    have hb : n≤S.sup id := le_sup (f:=id) hn
    exact (represents_iff_int k n).mp (represents_initial k n (by dsimp [k]; omega))
  · obtain ⟨n,hpos,_,hn⟩ := explicit_gap_exists k
    exact ⟨n,hpos,fun hi => hn ((represents_iff_int k n).mpr hi)⟩

theorem intValue_all_prefix_products (l : List ℤ) :
    (l.inits.map (fun p => p.prod*p.prod)).sum=1+intValue l := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    rw [List.inits_cons]
    simp only [List.map_cons,List.sum_cons,List.prod_nil,mul_one,List.map_map,Function.comp_def,
      List.prod_cons,intValue]
    have he : (fun t : List ℤ => (x*t.prod)*(x*t.prod))=(fun t => (x*x)*(t.prod*t.prod)) := by
      funext t; ring
    rw [he,List.sum_map_mul_left,ih]

theorem intValue_literal_monomial_squares (l : List ℤ) :
    intValue l=(l.inits.tail.map (fun p => p.prod*p.prod)).sum := by
  cases l with
  | nil => rfl
  | cons x l =>
    rw [List.inits_cons,List.tail_cons,List.map_map]
    simp only [Function.comp_def,List.prod_cons,intValue]
    have he : (fun t : List ℤ => (x*t.prod)*(x*t.prod))=(fun t => (x*x)*(t.prod*t.prod)) := by
      funext t; ring
    rw [he,List.sum_map_mul_left,intValue_all_prefix_products]

def nestedSupports (k : ℕ) : Finset (Finset ℕ) := (range k).image fun i => range (i+1)

theorem nestedSupports_card (k : ℕ) : (nestedSupports k).card=k := by
  rw [nestedSupports,card_image_of_injective,card_range]
  intro a b h
  have hc := congrArg Finset.card h
  simp at hc
  omega

theorem nestedSupports_nonconstant (k : ℕ) {S : Finset ℕ} (hS : S∈nestedSupports k) :
    S.Nonempty := by
  obtain ⟨i,_,rfl⟩ := mem_image.mp hS
  exact ⟨0,mem_range.mpr (by omega)⟩

theorem nestedSupports_variable_bound (k : ℕ) {S : Finset ℕ} (hS : S∈nestedSupports k) :
    S⊆range k := by
  obtain ⟨i,hi,rfl⟩ := mem_image.mp hS
  intro j hj
  have h1 := mem_range.mp hi
  have h2 := mem_range.mp hj
  exact mem_range.mpr (by omega)

theorem positiveValues_mono (k T U : ℕ) (h : T≤U) :
    positiveValues k T⊆positiveValues k U := by
  intro n hn
  obtain ⟨hp,hT,hr⟩ := positiveValues_mem.mp hn
  exact positiveValues_mem.mpr ⟨hp,hT.trans h,hr⟩

theorem represented_card_bound_all (k T Y : ℕ) (h : T≤Y*Y) :
    ((positiveValues k T).card:ℝ)≤(Y:ℝ)*Real.sqrt Y*(∑ i∈range k,(3:ℝ)^(i+1)) :=
  (show ((positiveValues k T).card:ℝ)≤((positiveValues k (Y*Y)).card:ℝ) by
    exact_mod_cast card_le_card (positiveValues_mono k T _ h)).trans (represented_card_bound k Y)

theorem bounded_test_lower (k : ℕ) (hk : 3≤k) (S : Finset ℕ)
    (hS : ∀ n∈S, n<4^((k+1)/4)) :
    (∀ n∈S,intRepresents k n) ∧ ∃ n : ℕ, 0<n ∧ ¬intRepresents k n := by
  refine ⟨?_,?_⟩
  · intro n hn
    exact (represents_iff_int k n).mp (represents_exponential_floor k n hk (hS n hn))
  · obtain ⟨n,hp,hn⟩ := gap_nonempty k
    exact ⟨n,hp,fun h => hn ((represents_iff_int k n).mpr h)⟩

theorem density_zero_epsilon (k : ℕ) (ε : ℝ) (hε : 0<ε) :
    ∃ N : ℕ, ∀ T≥N, ((positiveValues k T).card:ℝ)/(T:ℝ)<ε := by
  let C : ℝ := ∑ i∈range k,(3:ℝ)^(i+1)
  have hC : 0≤C := by dsimp [C]; positivity
  obtain ⟨A,hA⟩ := exists_nat_gt (max (1:ℝ) (4*C/ε))
  have hA1 : (1:ℝ)<A := (le_max_left _ _).trans_lt hA
  have hApos : 0<(A:ℝ) := by linarith
  have hA_nat : 1≤A := by exact_mod_cast hA1.le
  have hsmall : 4*C<ε*(A:ℝ) := by
    have hh := (le_max_right (1:ℝ) (4*C/ε)).trans_lt hA
    have hm := (div_lt_iff₀ hε).mp hh
    linarith
  refine ⟨(A*A)*(A*A),?_⟩
  intro T hT
  let Y := T.sqrt+1
  have hTY : T≤Y*Y := (Nat.lt_succ_sqrt T).le
  have hAS : A*A≤T.sqrt := Nat.le_sqrt.mpr hT
  have hASr : (A:ℝ)^2≤(T.sqrt:ℝ) := by
    rw [pow_two,← Nat.cast_mul]
    exact_mod_cast hAS
  have hAY : (A:ℝ)^2≤(Y:ℝ) := by dsimp [Y]; push_cast; linarith
  have hAsqrt : (A:ℝ)≤Real.sqrt (Y:ℝ) := (Real.le_sqrt hApos.le (by positivity)).mpr hAY
  have hTn : 0<T := (Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) (Nat.mul_pos (by omega) (by omega))).trans_le hT
  have hTr : 0<(T:ℝ) := by exact_mod_cast hTn
  have hS1 : 1≤T.sqrt := by
    have hh : 1≤A*A := Nat.mul_pos (by omega) (by omega)
    exact hh.trans hAS
  have hS1r : (1:ℝ)≤(T.sqrt:ℝ) := by exact_mod_cast hS1
  have hS2 : (T.sqrt:ℝ)^2≤T := by
    rw [pow_two,← Nat.cast_mul]
    exact_mod_cast Nat.sqrt_le T
  have hY2 : (Y:ℝ)^2≤4*(T:ℝ) := by
    dsimp [Y]; push_cast
    nlinarith [mul_nonneg (sub_nonneg.mpr hS1r) (show 0≤(T.sqrt:ℝ) by positivity)]
  have hbound := represented_card_bound_all k T Y hTY
  have hbound' : ((positiveValues k T).card:ℝ) ≤ (Y:ℝ)*Real.sqrt Y*C := hbound
  apply (div_lt_iff₀ hTr).mpr
  apply (mul_lt_mul_iff_of_pos_right hApos).mp
  calc
    _ ≤ (Y:ℝ)*Real.sqrt Y*C*(A:ℝ) := mul_le_mul_of_nonneg_right hbound' hApos.le
    _ ≤ (Y:ℝ)*Real.sqrt Y*C*Real.sqrt Y :=
      mul_le_mul_of_nonneg_left hAsqrt (by positivity)
    _ = (Y:ℝ)^2*C := by
      have hh := Real.sq_sqrt (show 0≤(Y:ℝ) by positivity)
      calc
        _ = (Y:ℝ)*C*(Real.sqrt Y)^2 := by ring
        _ = _ := by rw [hh]; ring
    _ ≤ 4*(T:ℝ)*C := mul_le_mul_of_nonneg_right hY2 hC
    _ < (ε*(T:ℝ))*(A:ℝ) := by
      have hh := mul_lt_mul_of_pos_right hsmall hTr
      linarith

noncomputable def harmonic (Y : ℕ) : ℝ := ∑ i∈range Y,((i+1:ℕ):ℝ)⁻¹

theorem harmonic_nonneg (Y : ℕ) : 0≤harmonic Y := by unfold harmonic; positivity

theorem harmonic_mono {A B : ℕ} (h : A≤B) : harmonic A≤harmonic B := by
  unfold harmonic
  exact sum_le_sum_of_subset_of_nonneg (range_mono h) (by intro i _ _; positivity)

theorem harmonic_one_le {Y : ℕ} (h : 1≤Y) : 1≤harmonic Y := by
  have hh := harmonic_mono h
  simpa [harmonic] using hh

theorem harmonic_log_bound (Y : ℕ) (hY : 1≤Y) :
    harmonic Y≤1+Real.log Y := by
  induction Y with
  | zero => omega
  | succ Y ih =>
    by_cases h0 : Y=0
    · subst Y; norm_num [harmonic]
    · have hY' : 1≤Y := by omega
      have hy : (0:ℝ)<Y := by exact_mod_cast hY'
      have hy' : (0:ℝ)<(Y+1:ℕ) := by positivity
      have hh := Real.log_le_sub_one_of_pos (div_pos hy hy')
      rw [Real.log_div hy.ne' hy'.ne'] at hh
      have he : (Y:ℝ)/((Y+1:ℕ):ℝ)-1= -(((Y+1:ℕ):ℝ)⁻¹) := by push_cast; field_simp; ring
      rw [he] at hh
      unfold harmonic
      rw [sum_range_succ]
      have hprev := ih hY'
      unfold harmonic at hprev
      linarith

theorem smallTuples_count_recurrence (Y n : ℕ) :
    (smallTuples Y (n+1)).card≤ ∑ i∈range Y,(smallTuples (Y/(i+1)) n).card := by
  let U := (range Y).biUnion fun i => (smallTuples (Y/(i+1)) n).image (List.cons (i+1))
  have hsub : smallTuples Y (n+1) ⊆ U := by
    intro l hl
    obtain ⟨hmem,hprod⟩ := mem_filter.mp hl
    obtain ⟨hlen,hpos⟩ := (tuples_mem Y (n+1) l).mp hmem
    cases l with
    | nil => simp at hlen
    | cons a l =>
      have ha := hpos a (by simp)
      have ht : ∀ b∈l,0<b := fun b hb => (hpos b (List.mem_cons_of_mem _ hb)).1
      have ha' : a-1+1=a := by omega
      have hprod' : l.prod≤Y/a := (Nat.le_div_iff_mul_le ha.1).mpr (by simpa [mul_comm] using hprod)
      have hl' : l∈smallTuples (Y/a) n := by
        apply mem_filter.mpr
        refine ⟨(tuples_mem _ _ _).mpr ⟨by simpa using hlen,?_⟩,hprod'⟩
        intro b hb
        exact ⟨ht b hb,(positive_member_le_prod l ht hb).trans hprod'⟩
      refine mem_biUnion.mpr ⟨a-1,mem_range.mpr (by omega),mem_image.mpr ⟨l,?_,?_⟩⟩
      · simpa [ha'] using hl'
      · rw [ha']
  calc
    _ ≤ U.card := card_le_card hsub
    _ ≤ ∑ i∈range Y,((smallTuples (Y/(i+1)) n).image (List.cons (i+1))).card := card_biUnion_le
    _ ≤ _ := sum_le_sum (fun i _ => card_image_le)

theorem smallTuples_harmonic_bound (Y n : ℕ) :
    ((smallTuples Y (n+1)).card:ℝ)≤(Y:ℝ)*(harmonic Y)^n := by
  induction n generalizing Y with
  | zero =>
    have hh := smallTuples_count_recurrence Y 0
    have h1 : ∀ z, (smallTuples z 0).card≤1 := by
      intro z
      have h := card_le_card (filter_subset (fun l : List ℕ => l.prod≤z) (tuples z 0))
      simpa [tuples] using h
    have h2 : (smallTuples Y 1).card≤Y := hh.trans (by
      calc
        _ ≤ ∑ _i∈range Y,(1:ℕ) := sum_le_sum (fun i _ => h1 _)
        _ = _ := by simp)
    simp only [pow_zero,mul_one]
    exact_mod_cast h2
  | succ n ih =>
    have hh := smallTuples_count_recurrence Y (n+1)
    calc
      _ ≤ ∑ i∈range Y,((smallTuples (Y/(i+1)) (n+1)).card:ℝ) := by exact_mod_cast hh
      _ ≤ ∑ i∈range Y,((Y:ℝ)/((i+1:ℕ):ℝ))*(harmonic Y)^n := by
        apply sum_le_sum
        intro i _
        apply (ih (Y/(i+1))).trans
        exact mul_le_mul Nat.cast_div_le
          (pow_le_pow_left₀ (harmonic_nonneg _) (harmonic_mono (Nat.div_le_self _ _)) _)
          (pow_nonneg (harmonic_nonneg _) _) (by positivity)
      _ = (Y:ℝ)*(harmonic Y)^(n+1) := by
        simp only [div_eq_mul_inv,mul_assoc,← sum_mul,← mul_sum,harmonic,pow_succ]
        ring

theorem represented_sharp_count (k Y : ℕ) (hk : 1≤k) (hY : 1≤Y) :
    ((positiveValues k (Y*Y)).card:ℝ)≤(k:ℝ)*Y*(1+Real.log Y)^(k-1) := by
  have h1 := (card_le_card (represented_in_tuple_image k Y)).trans card_image_le
  have h2 : (allSmallTuples Y k).card≤∑ i∈range k,(smallTuples Y (i+1)).card := card_biUnion_le
  have hH := harmonic_one_le hY
  have hlog := harmonic_log_bound Y hY
  calc
    _ ≤ ((allSmallTuples Y k).card:ℝ) := by exact_mod_cast h1
    _ ≤ ∑ i∈range k,((smallTuples Y (i+1)).card:ℝ) := by exact_mod_cast h2
    _ ≤ ∑ _i∈range k,(Y:ℝ)*(1+Real.log Y)^(k-1) := by
      apply sum_le_sum
      intro i hi
      apply (smallTuples_harmonic_bound Y i).trans
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      have hi' : i≤k-1 := by have hh := mem_range.mp hi; omega
      exact (pow_le_pow_right₀ hH hi').trans (pow_le_pow_left₀ (harmonic_nonneg _) hlog (k-1))
    _ = _ := by simp [nsmul_eq_mul,mul_assoc]

theorem represented_sharp_count_all (k T : ℕ) (hk : 1≤k) (hT : 1≤T) :
    ((positiveValues k T).card:ℝ) ≤ (2:ℝ)^k*(k:ℝ)*Real.sqrt T*(1+Real.log T)^(k-1) := by
  let Y := T.sqrt+1
  have hTY : T≤Y*Y := (Nat.lt_succ_sqrt T).le
  have hY : 1≤Y := by dsimp [Y]; omega
  have hbound := (show ((positiveValues k T).card:ℝ)≤((positiveValues k (Y*Y)).card:ℝ) by
    exact_mod_cast card_le_card (positiveValues_mono k T _ hTY)).trans (represented_sharp_count k Y hk hY)
  have hT' : (1:ℝ)≤T := by exact_mod_cast hT
  have hs1 : (1:ℝ)≤Real.sqrt T := (Real.le_sqrt (by norm_num) (by positivity)).mpr (by simpa using hT')
  have hs : (T.sqrt:ℝ)≤Real.sqrt T := by
    apply (Real.le_sqrt (by positivity) (by positivity)).mpr
    rw [pow_two,← Nat.cast_mul]
    exact_mod_cast Nat.sqrt_le T
  have hYle : (Y:ℝ)≤2*Real.sqrt T := by dsimp [Y]; push_cast; linarith
  have hsT : Real.sqrt T≤T := by
    have hh := Real.sq_sqrt (show (0:ℝ)≤T by positivity)
    nlinarith [mul_nonneg (sub_nonneg.mpr hs1) (Real.sqrt_nonneg (T:ℝ))]
  have hYpos : (0:ℝ)<Y := by exact_mod_cast (show 0<Y by omega)
  have hlog : Real.log (Y:ℝ)≤Real.log (2*(T:ℝ)) := Real.log_le_log hYpos (by linarith)
  rw [Real.log_mul (by norm_num) (by positivity : (T:ℝ)≠0)] at hlog
  have hlog2 := Real.log_le_sub_one_of_pos (by norm_num : 0<(2:ℝ))
  have hlogT := Real.log_nonneg hT'
  have hlogY : 0≤Real.log (Y:ℝ) := Real.log_nonneg (by exact_mod_cast hY)
  have h2 : 1+Real.log (Y:ℝ)≤2*(1+Real.log T) := by linarith
  have hpow := pow_le_pow_left₀ (by linarith : 0≤1+Real.log (Y:ℝ)) h2 (k-1)
  calc
    _ ≤ (k:ℝ)*Y*(1+Real.log (Y:ℝ))^(k-1) := hbound
    _ ≤ (k:ℝ)*(2*Real.sqrt T)*(2*(1+Real.log T))^(k-1) := by
      exact mul_le_mul (mul_le_mul_of_nonneg_left hYle (by positivity)) hpow (by positivity) (by positivity)
    _ = _ := by
      rw [mul_pow]
      have he : 2*(2:ℝ)^(k-1)=2^k := by
        rw [← pow_succ']
        congr 1
        omega
      calc
        _ = (2*(2:ℝ)^(k-1))*(k:ℝ)*Real.sqrt T*(1+Real.log T)^(k-1) := by ring
        _ = _ := by rw [he]

end MaubachChain

#print axioms MaubachChain.prefixSum_eq
#print axioms MaubachChain.nested_is_prefix_sum
#print axioms MaubachChain.intValue_eq_natAbs
#print axioms MaubachChain.natValue_eq_int
#print axioms MaubachChain.value_zeros
#print axioms MaubachChain.value_append_zeros
#print axioms MaubachChain.value_ones_append
#print axioms MaubachChain.value_ones
#print axioms MaubachChain.repr_exponential
#print axioms MaubachChain.represents_iff_int
#print axioms MaubachChain.repr_padding
#print axioms MaubachChain.represents_initial
#print axioms MaubachChain.represents_exponential
#print axioms MaubachChain.represents_exponential_floor
#print axioms MaubachChain.positivePrefix_length
#print axioms MaubachChain.positivePrefix_pos
#print axioms MaubachChain.positivePrefix_value
#print axioms MaubachChain.product_sq_le_value
#print axioms MaubachChain.weight_nonneg
#print axioms MaubachChain.weight_step
#print axioms MaubachChain.weight_sum_bound_strict
#print axioms MaubachChain.weight_sum_le_three
#print axioms MaubachChain.tuples_mem
#print axioms MaubachChain.tupleWeight_nonneg
#print axioms MaubachChain.tupleWeight_eq
#print axioms MaubachChain.tupleWeight_sum
#print axioms MaubachChain.smallTuples_card_bound
#print axioms MaubachChain.positive_member_le_prod
#print axioms MaubachChain.positiveValues_mem
#print axioms MaubachChain.represented_in_tuple_image
#print axioms MaubachChain.represented_card_bound
#print axioms MaubachChain.geom_three_lt
#print axioms MaubachChain.explicit_gap_exists
#print axioms MaubachChain.gap_nonempty
#print axioms MaubachChain.firstMiss_spec
#print axioms MaubachChain.firstMiss_lower
#print axioms MaubachChain.firstMiss_exp_lower
#print axioms MaubachChain.firstMiss_upper
#print axioms MaubachChain.no_finite_chain_universality_test
#print axioms MaubachChain.intValue_all_prefix_products
#print axioms MaubachChain.intValue_literal_monomial_squares
#print axioms MaubachChain.nestedSupports_card
#print axioms MaubachChain.nestedSupports_nonconstant
#print axioms MaubachChain.nestedSupports_variable_bound
#print axioms MaubachChain.positiveValues_mono
#print axioms MaubachChain.represented_card_bound_all
#print axioms MaubachChain.bounded_test_lower
#print axioms MaubachChain.density_zero_epsilon
#print axioms MaubachChain.harmonic_nonneg
#print axioms MaubachChain.harmonic_mono
#print axioms MaubachChain.harmonic_one_le
#print axioms MaubachChain.harmonic_log_bound
#print axioms MaubachChain.smallTuples_count_recurrence
#print axioms MaubachChain.smallTuples_harmonic_bound
#print axioms MaubachChain.represented_sharp_count
#print axioms MaubachChain.represented_sharp_count_all
