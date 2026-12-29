import Mathlib.Tactic
namespace LazyBlock

def reward (r : ℕ) : ℕ := r^2/4
def total (rs : List ℕ) : ℕ := (rs.map reward).sum
def gap : List ℕ → ℕ
  | [] => 0
  | r::rs => if r=2 then gap rs else reward (r-1)+total rs

theorem reward_mono : Monotone reward := by
  intro a b hab
  unfold reward
  exact Nat.div_le_div_right (Nat.pow_le_pow_left hab 2)

theorem gap_le_total (rs : List ℕ) : gap rs ≤ total rs := by
  induction rs with
  | nil => simp [gap,total]
  | cons r rs ih =>
    by_cases h : r=2
    · simp [gap,total,h]
      simp [total] at ih
      omega
    · have hm := reward_mono (show r-1≤r by omega)
      simp [gap,total,h] at *
      omega

theorem total_append (rs ts : List ℕ) : total (rs++ts) = total rs+total ts := by
  simp [total]

theorem gap_singletons_prefix (k : ℕ) (rs : List ℕ) :
    gap (List.replicate k 2 ++ rs) = gap rs := by
  induction k with
  | zero => simp
  | succ k ih => simp [List.replicate_succ,gap,ih]

theorem gap_all_twos (k : ℕ) : gap (List.replicate k 2) = 0 := by
  simpa [gap] using gap_singletons_prefix k []

theorem first_special (k r : ℕ) (hr : 3 ≤ r) (mid tail : List ℕ) :
    gap (List.replicate k 2 ++ (r::mid) ++ tail) =
      reward (r-1)+total mid+total tail := by
  rw [List.append_assoc,gap_singletons_prefix]
  simp [gap,show r ≠ 2 by omega,total_append,add_assoc]

def block (r : ℕ) : List Bool := List.replicate (r-1) true ++ [false]
def encode : List ℕ → List Bool
  | [] => []
  | r::rs => block r ++ encode rs

def validParts (rs : List ℕ) : Prop := ∀ r ∈ rs, 2 ≤ r

def withSentinel (eps : Bool) (rs : List ℕ) : List Bool :=
  (if eps then [false] else []) ++ encode rs

def weighted (a : ℤ) : List Bool → ℤ
  | [] => 0
  | x::xs => (if x then a else 0)+weighted (a+1) xs

def indices (a : ℤ) (n : ℕ) : ℤ := weighted a (List.replicate n true)

theorem weighted_append (a : ℤ) (xs ys : List Bool) :
    weighted a (xs++ys) = weighted a xs + weighted (a+xs.length) ys := by
  induction xs generalizing a with
  | nil => simp [weighted]
  | cons x xs ih =>
    simp only [List.cons_append,weighted,List.length_cons,Nat.cast_add,Nat.cast_one,ih]
    rw [show a+1+(xs.length:ℤ)=a+((xs.length:ℤ)+1) by ring]
    ring

theorem indices_succ (a : ℤ) (n : ℕ) : indices a (n+1)=a+indices (a+1) n := by
  simp [indices,List.replicate_succ,weighted]

theorem twice_indices (a : ℤ) (n : ℕ) :
    2*indices a n = (n:ℤ)*(2*a+(n:ℤ)-1) := by
  induction n generalizing a with
  | zero => simp [indices,weighted]
  | succ n ih =>
    rw [indices_succ]
    push_cast
    have hh := ih (a+1)
    linarith

theorem indices_add (a : ℤ) (n m : ℕ) :
    indices a (n+m) = indices a n + indices (a+n) m := by
  unfold indices
  rw [List.replicate_add,weighted_append,List.length_replicate]

theorem weighted_le_indices (a : ℤ) (ha : 0 ≤ a) (xs : List Bool) :
    weighted a xs ≤ indices a xs.length := by
  induction xs generalizing a with
  | nil => simp [weighted,indices]
  | cons x xs ih =>
    rw [List.length_cons,indices_succ,weighted]
    have h := ih (a+1) (by linarith)
    cases x <;> simp <;> omega

theorem block_length (r : ℕ) (hr : 1 ≤ r) : (block r).length = r := by
  simp [block]; omega

theorem block_weighted (a : ℤ) (r : ℕ) : weighted a (block r) = indices a (r-1) := by
  rw [block,weighted_append]
  simp [indices,weighted]

theorem encode_length (rs : List ℕ) (hr : validParts rs) : (encode rs).length = rs.sum := by
  induction rs with
  | nil => simp [encode]
  | cons r rs ih =>
    have h0 := hr r (by simp)
    have hs : validParts rs := fun z hz => hr z (by simp [hz])
    simp [encode,block_length r (by omega),ih hs]

theorem encode_append (rs ts : List ℕ) : encode (rs++ts) = encode rs ++ encode ts := by
  induction rs with
  | nil => simp [encode]
  | cons r rs ih => simp [encode,ih,List.append_assoc]

def excess (a : ℤ) (xs : List Bool) : ℤ :=
  4*weighted a xs - 2*indices a xs.length

theorem excess_append (a : ℤ) (xs ys : List Bool) :
    excess a (xs++ys) = excess a xs + excess (a+xs.length) ys := by
  unfold excess
  rw [weighted_append,List.length_append,indices_add]
  ring

theorem reward_bound (r : ℕ) : 4*(reward r:ℤ) ≤ (r:ℤ)^2 := by
  have h := Nat.div_mul_le_self (r^2) 4
  exact_mod_cast (show 4*reward r ≤ r^2 by simpa [reward,mul_comm] using h)

theorem block_excess_bound (a : ℤ) (r : ℕ) (ha : 1 ≤ a) (hr : 2 ≤ r) :
    excess a (block r) - 4*(reward r:ℤ) ≥ -6*(r:ℤ) := by
  have h1 := twice_indices a (r-1)
  have h2 := twice_indices a r
  have h3 := reward_bound r
  rw [Nat.cast_sub (show 1≤r by omega)] at h1
  norm_num at h1
  unfold excess
  rw [block_weighted,block_length r (by omega)]
  have hrr : (2:ℤ) ≤ r := by exact_mod_cast hr
  have hh := mul_nonneg (show 0 ≤ (r:ℤ)-2 by linarith) (show 0 ≤ a-1 by linarith)
  nlinarith

theorem encoded_bound (a : ℤ) (rs : List ℕ) (ha : 1 ≤ a) (hr : validParts rs) :
    excess a (encode rs) - 4*(total rs:ℤ) ≥ -6*(rs.sum:ℤ) := by
  induction rs generalizing a with
  | nil => simp [encode,excess,total,weighted,indices]
  | cons r rs ih =>
    have h0 := hr r (by simp)
    have hs : validParts rs := fun z hz => hr z (by simp [hz])
    have hfirst := block_excess_bound a r ha h0
    have hrest := ih (a+r) (by have := Nat.cast_nonneg (α := ℤ) r; linarith) hs
    rw [encode,excess_append,block_length r (by omega)]
    simp only [total,List.map_cons,List.sum_cons,Nat.cast_add] at *
    linarith

theorem sentinel_bound (eps : Bool) (rs : List ℕ) (hr : validParts rs) :
    excess 1 (withSentinel eps rs) - 4*(total rs:ℤ) ≥
      -6*((withSentinel eps rs).length:ℤ) := by
  cases eps
  · simp only [withSentinel,Bool.false_eq_true,if_false,List.nil_append]
    rw [encode_length rs hr]
    exact encoded_bound 1 rs (by norm_num) hr
  · simp only [withSentinel,if_true,excess_append,List.length_append,List.length_singleton,Nat.cast_add,Nat.cast_one]
    rw [encode_length rs hr]
    have hh := encoded_bound 2 rs (by norm_num) hr
    have he : excess 1 [false] = -2 := by norm_num [excess,weighted,indices]
    rw [he]
    norm_num at hh ⊢
    linarith

theorem ordinary_envelope (eps : Bool) (rs : List ℕ) (hr : validParts rs)
    (xs : List Bool) (hxs : xs++[false] = withSentinel eps rs) :
    ((xs.length:ℤ)^2+(xs.length:ℤ))-6*((xs.length:ℤ)+1) ≤
      4*(weighted 1 xs-(gap rs:ℤ)) ∧
    4*(weighted 1 xs-(gap rs:ℤ)) ≤
      2*((xs.length:ℤ)^2+(xs.length:ℤ)) := by
  have hb := sentinel_bound eps rs hr
  rw [← hxs] at hb
  rw [excess_append,List.length_append,List.length_singleton,Nat.cast_add,Nat.cast_one] at hb
  have he : excess (1+(xs.length:ℤ)) [false] = -2*(1+(xs.length:ℤ)) := by
    simp [excess,weighted,indices]
  rw [he] at hb
  have hi := twice_indices 1 xs.length
  have hgap : (gap rs:ℤ) ≤ total rs := by exact_mod_cast gap_le_total rs
  have hgap0 : 0 ≤ (gap rs:ℤ) := Nat.cast_nonneg _
  have hupper := weighted_le_indices 1 (by norm_num) xs
  unfold excess at hb
  constructor <;> nlinarith

def decode : ℕ → List Bool → Option (List ℕ)
  | k, [] => if k=0 then some [] else none
  | k, true::xs => decode (k+1) xs
  | k, false::xs => if k=0 then none else (decode 0 xs).map (fun rs => (k+1)::rs)

theorem decode_ones (k n : ℕ) (xs : List Bool) :
    decode k (List.replicate n true ++ xs) = decode (k+n) xs := by
  induction n generalizing k with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ,List.cons_append,decode,ih]
    congr 1
    omega

theorem decode_encode (rs : List ℕ) (hr : validParts rs) :
    decode 0 (encode rs) = some rs := by
  induction rs with
  | nil => simp [encode,decode]
  | cons r rs ih =>
    have h0 := hr r (by simp)
    have hs : validParts rs := fun z hz => hr z (by simp [hz])
    rw [encode,block,List.append_assoc,decode_ones]
    simp only [zero_add,List.singleton_append,decode]
    rw [if_neg (by omega),ih hs]
    simp only [Option.map_some,Option.some.injEq,List.cons.injEq,and_true]
    omega

theorem encode_inj (rs ts : List ℕ) (hr : validParts rs) (ht : validParts ts)
    (he : encode rs = encode ts) : rs=ts := by
  have hh := congrArg (decode 0) he
  rw [decode_encode rs hr,decode_encode ts ht] at hh
  exact Option.some.inj hh

theorem decode_sound (xs : List Bool) (k : ℕ) (rs : List ℕ)
    (h : decode k xs = some rs) :
    validParts rs ∧ encode rs = List.replicate k true ++ xs := by
  induction xs generalizing k rs with
  | nil =>
    simp [decode] at h
    obtain ⟨rfl,rfl⟩ := h
    simp [validParts,encode]
  | cons x xs ih =>
    cases x
    · by_cases hk : k=0
      · simp [decode,hk] at h
      · simp only [decode,if_neg hk] at h
        cases hd : decode 0 xs with
        | none => simp [hd] at h
        | some ts =>
          simp only [hd,Option.map_some,Option.some.injEq] at h
          subst rs
          obtain ⟨hvalid,henc⟩ := ih 0 ts hd
          refine ⟨?_,?_⟩
          · intro t ht
            rcases List.mem_cons.mp ht with he|he
            · rw [he]; omega
            · exact hvalid t he
          · rw [encode,block,henc]
            simp
    · simp only [decode] at h
      obtain ⟨hv,he⟩ := ih (k+1) rs h
      refine ⟨hv,?_⟩
      rw [he, List.replicate_add]
      simp [List.append_assoc]

theorem middle_insertion (k r : ℕ) (hr : 3 ≤ r) (prefixSuffix : List ℕ)
    (mid1 mid2 : List ℕ) (h1 : validParts mid1) (h2 : validParts mid2)
    (hs : validParts prefixSuffix)
    (he : encode (List.replicate k 2 ++ [r] ++ mid1 ++ prefixSuffix) =
      encode (List.replicate k 2 ++ [r] ++ mid2 ++ prefixSuffix)) :
    mid1=mid2 := by
  have hprefix : validParts (List.replicate k 2 ++ [r]) := by
    intro z hz
    rcases List.mem_append.mp hz with hh|hh
    · have : z = 2 := (List.eq_of_mem_replicate hh)
      omega
    · simp at hh
      omega
  have hall1 : validParts (List.replicate k 2 ++ [r] ++ mid1 ++ prefixSuffix) := by
    intro z hz
    rcases List.mem_append.mp hz with hz|hz
    · rcases List.mem_append.mp hz with hz|hz
      · exact hprefix z hz
      · exact h1 z hz
    · exact hs z hz
  have hall2 : validParts (List.replicate k 2 ++ [r] ++ mid2 ++ prefixSuffix) := by
    intro z hz
    rcases List.mem_append.mp hz with hz|hz
    · rcases List.mem_append.mp hz with hz|hz
      · exact hprefix z hz
      · exact h2 z hz
    · exact hs z hz
  have hh := encode_inj _ _ hall1 hall2 he
  have hsame := List.append_cancel_right hh
  rw [List.append_assoc,List.append_assoc] at hsame
  exact List.cons.inj (List.append_cancel_left hsame) |>.2

def no00 : List Bool → Prop
  | [] => True
  | [_] => True
  | x::y::xs => (x=true ∨ y=true) ∧ no00 (y::xs)

theorem no00_tail (x : Bool) (xs : List Bool) (h : no00 (x::xs)) : no00 xs := by
  cases xs with
  | nil => trivial
  | cons y ys => exact h.2

theorem decode_exists (xs : List Bool) (k : ℕ)
    (hNo : no00 xs)
    (hstart : k=0 → xs.head? ≠ some false)
    (hend : (xs=[] ∧ k=0) ∨ xs.getLast?=some false) :
    ∃ rs, decode k xs = some rs := by
  induction xs generalizing k with
  | nil =>
    have hk : k=0 := by simpa using hend
    exact ⟨[],by simp [decode,hk]⟩
  | cons x xs ih =>
    have htail := no00_tail x xs hNo
    cases x
    · have hk : k≠0 := by intro hk; exact hstart hk rfl
      have hfirst : 0=0 → xs.head? ≠ some false := by
        intro _ he
        cases xs with
        | nil => simp at he
        | cons y ys =>
          have hy : y=false := by simpa using he
          subst y
          simp [no00] at hNo
      have hend' : (xs=[] ∧ 0=0) ∨ xs.getLast?=some false := by
        cases xs with
        | nil => simp
        | cons y ys => simpa using hend
      obtain ⟨rs,hrs⟩ := ih 0 htail hfirst hend'
      exact ⟨(k+1)::rs,by simp [decode,hk,hrs]⟩
    · have hfirst : k+1=0 → xs.head? ≠ some false := by omega
      have hend' : (xs=[] ∧ k+1=0) ∨ xs.getLast?=some false := by
        cases xs with
        | nil => simp at hend
        | cons y ys => simpa using hend
      obtain ⟨rs,hrs⟩ := ih (k+1) htail hfirst hend'
      exact ⟨rs,by simpa [decode] using hrs⟩

theorem every_admissible_encoded (xs : List Bool) (hNo : no00 xs)
    (hstart : xs.head? ≠ some false)
    (hend : xs=[] ∨ xs.getLast?=some false) :
    ∃ rs, validParts rs ∧ encode rs=xs := by
  obtain ⟨rs,hrs⟩ := decode_exists xs 0 hNo (fun _=>hstart) (by simpa using hend)
  obtain ⟨hv,he⟩ := decode_sound xs 0 rs hrs
  exact ⟨rs,hv,by simpa using he⟩

theorem reward_even (h : ℕ) : reward (2*h) = h^2 := by
  unfold reward
  rw [show (2*h)^2=h^2*4 by ring]
  omega

theorem reward_odd (h : ℕ) : reward (2*h+1) = h*(h+1) := by
  unfold reward
  rw [show (2*h+1)^2=h*(h+1)*4+1 by ring]
  omega

section MomentAlgebra

noncomputable def S1 (x : ℝ) := x/(1-x)^2
noncomputable def S2 (x : ℝ) := x*(1+x)/(1-x)^3
noncomputable def S3 (x : ℝ) := x*(1+4*x+x^2)/(1-x)^4
noncomputable def S4 (x : ℝ) := x*(1+11*x+11*x^2+x^3)/(1-x)^5

theorem rational_series_values (q : ℝ) (hq : 0<q) (h : q^2+q=1) :
    S1 (q^2) = 1 ∧
    S2 (q^2) = (1+q^2)/q ∧
    S3 (q^2) = (1+4*q^2+q^4)/q^2 ∧
    S4 (q^2) = (1+11*q^2+11*q^4+q^6)/q^3 := by
  have hd : 1-q^2=q := by linarith
  have hn : q≠0 := ne_of_gt hq
  simp only [S1,S2,S3,S4,hd]
  refine ⟨?_,?_,?_,?_⟩ <;> field_simp [hn]

theorem run_moment_G (q : ℝ) (hq : 0<q) (h : q^2+q=1) :
    (1+q)*S2 (q^2)+q*S1 (q^2)=3+2*q := by
  obtain ⟨h1,h2,h3,h4⟩ := rational_series_values q hq h
  rw [h1,h2]
  field_simp [ne_of_gt hq]
  linear_combination (q-1)*h

theorem run_moment_G2 (q : ℝ) (hq : 0<q) (h : q^2+q=1) :
    (1+q)*S4 (q^2)+2*q*S3 (q^2)+q*S2 (q^2)=41+26*q := by
  obtain ⟨h1,h2,h3,h4⟩ := rational_series_values q hq h
  rw [h2,h3,h4]
  field_simp [ne_of_gt hq]
  linear_combination (q^5+2*q^4+11*q^3-16*q^2-2*q-1)*h

theorem run_moment_RG (q : ℝ) (hq : 0<q) (h : q^2+q=1) :
    (2+2*q)*S3 (q^2)+3*q*S2 (q^2)+q*S1 (q^2)=20+12*q := by
  obtain ⟨h1,h2,h3,h4⟩ := rational_series_values q hq h
  rw [h1,h2,h3]
  field_simp [ne_of_gt hq]
  linear_combination (2*q^3+3*q^2-4*q-2)*h

theorem run_moment_R (q : ℝ) (hq : 0<q) (h : q^2+q=1) :
    2+q/(1-q)=3+q := by
  have hd : 1-q=q^2 := by linarith
  rw [hd]
  field_simp [ne_of_gt hq]
  linear_combination -h

theorem run_moment_R2 (q : ℝ) (hq : 0<q) (h : q^2+q=1) :
    4+4*q/(1-q)+q*(1+q)/(1-q)^2=13+7*q := by
  have hd : 1-q=q^2 := by linarith
  rw [hd]
  field_simp [ne_of_gt hq]
  linear_combination (-7*q^2-2*q-1)*h

theorem mean_constant (q : ℝ) (hq : 0<q) (h : q^2+q=1) :
    (3+2*q)/(3+q)=(4+3*q)/5 := by
  have hn : (3+q)≠0 := by linarith
  field_simp [hn]
  linear_combination -3*h

theorem variance_constant (q : ℝ) (hq : 0<q) (h : q^2+q=1) :
    let μ := (3+2*q)/(3+q)
    ((41+26*q)-2*μ*(20+12*q)+μ^2*(13+7*q))/(3+q) = (79+58*q)/25 := by
  dsimp
  rw [mean_constant q hq h]
  have hn : (3+q)≠0 := by linarith
  field_simp [hn]
  linear_combination 25*(63*q-196)*h

end MomentAlgebra
#print axioms reward_mono
#print axioms gap_le_total
#print axioms total_append
#print axioms gap_singletons_prefix
#print axioms gap_all_twos
#print axioms first_special
#print axioms weighted_append
#print axioms indices_succ
#print axioms twice_indices
#print axioms indices_add
#print axioms weighted_le_indices
#print axioms block_length
#print axioms block_weighted
#print axioms encode_length
#print axioms encode_append
#print axioms excess_append
#print axioms reward_bound
#print axioms block_excess_bound
#print axioms encoded_bound
#print axioms sentinel_bound
#print axioms ordinary_envelope
#print axioms decode_ones
#print axioms decode_encode
#print axioms encode_inj
#print axioms decode_sound
#print axioms middle_insertion
#print axioms no00_tail
#print axioms decode_exists
#print axioms every_admissible_encoded
#print axioms reward_even
#print axioms reward_odd
#print axioms rational_series_values
#print axioms run_moment_G
#print axioms run_moment_G2
#print axioms run_moment_RG
#print axioms run_moment_R
#print axioms run_moment_R2
#print axioms mean_constant
#print axioms variance_constant
end LazyBlock
