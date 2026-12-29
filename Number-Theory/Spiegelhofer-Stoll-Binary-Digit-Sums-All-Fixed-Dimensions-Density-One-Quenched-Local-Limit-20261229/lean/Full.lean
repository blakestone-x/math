import Mathlib.Tactic
namespace CarryResetFormal

def bits : ℕ → ℕ → ℕ
  | 0,_ => 0
  | k+1,n => n%2 + bits k (n/2)

theorem bits_periodic (k n : ℕ) :
    bits k (n % 2^k) = bits k n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    rw [bits,bits,pow_succ]
    have hd : (n % (2^k*2))/2 = (n/2) % 2^k := by
      rw [mul_comm (2^k) 2,Nat.mod_mul_right_div_self]
    have hm : n % (2^k*2) % 2 = n%2 := by
      exact Nat.mod_mod_of_dvd _ (dvd_mul_left 2 (2^k))
    rw [hd,hm,ih]

theorem bits_split (r k n : ℕ) :
    bits (r+k) n = bits r n + bits k (n / 2^r) := by
  induction r generalizing n with
  | zero => simp [bits]
  | succ r ih =>
    rw [Nat.succ_add,bits,bits,ih]
    rw [Nat.div_div_eq_div_mul,pow_succ,mul_comm (2^r) 2]
    omega

theorem bits_high_zero (k n : ℕ) (h : n<2^k) :
    bits (k+1) n = bits k n := by
  rw [bits_split]
  have hd : n/2^k=0 := Nat.div_eq_of_lt h
  simp [hd,bits]

theorem bits_pow_add (k q : ℕ) (h : q<2^k) :
    bits (k+1) (2^k+q) = bits k q + 1 := by
  rw [bits_split]
  have hd : (2^k+q)/2^k=1 := by
    rw [Nat.add_comm,Nat.add_div_of_dvd_left (dvd_refl (2^k))]
    simp [Nat.div_eq_of_lt h]
  have hm : (2^k+q)%2^k=q := by
    simp [Nat.mod_eq_of_lt h]
  rw [hd]
  have he := bits_periodic k (2^k+q)
  rw [hm] at he
  rw [← he]
  rfl

theorem bits_complement (k q : ℕ) (h : q<2^k) :
    bits k (2^k-1-q) + bits k q = k := by
  induction k generalizing q with
  | zero => simp [bits]
  | succ k ih =>
    rw [pow_succ] at h ⊢
    rw [bits,bits]
    have hq : q/2 < 2^k := by omega
    have hd : (2^k*2-1-q)/2=2^k-1-q/2 := by omega
    have hm : (2^k*2-1-q)%2+q%2=1 := by omega
    rw [hd]
    have hi := ih (q/2) hq
    omega

theorem bits_two_pad (a n : ℕ) (h : n<2^a) :
    bits (a+2) n = bits a n := by
  have h' : n<2^(a+1) := by
    rw [pow_succ]
    omega
  rw [show a+2=(a+1)+1 by omega,bits_high_zero _ _ h',bits_high_zero _ _ h]

theorem high_word_difference (a j l : ℕ) (hj : 0<j) (hjA : j<2^a) (hlA : l<2^a) :
    ((bits (a+2) (2^(a+1)-j+l):ℤ) - bits (a+2) (2^(a+1)-j)) -
      ((bits (a+2) (2^a-j+l):ℤ) - bits (a+2) (2^a-j)) =
      if j≤l then -1 else 0 := by
  have hp : 0<2^a := by positivity
  have h1 : 2^a-j<2^a := by omega
  have h2 : 2^(a+1)-j<2^(a+1) := by rw [pow_succ]; omega
  have hbase1 := bits_complement a (j-1) (by omega)
  have hbase2 := bits_complement (a+1) (j-1) (by rw [pow_succ]; omega)
  have hb1 : 2^a-1-(j-1)=2^a-j := by omega
  have hb2 : 2^(a+1)-1-(j-1)=2^(a+1)-j := by omega
  rw [hb1] at hbase1
  rw [hb2] at hbase2
  have hq : bits (a+1) (j-1)=bits a (j-1) := bits_high_zero _ _ (by omega)
  rw [hq] at hbase2
  rw [bits_two_pad _ _ h1,bits_high_zero _ _ h2]
  by_cases hjl : j≤l
  · simp only [if_pos hjl]
    have he1 : 2^a-j+l=2^a+(l-j) := by omega
    have he2 : 2^(a+1)-j+l=2^(a+1)+(l-j) := by omega
    have hn : l-j<2^a := by omega
    have hn' : l-j<2^(a+1) := by rw [pow_succ]; omega
    rw [he1,he2,bits_pow_add _ _ hn',bits_high_zero (a+1) _ (by rw [pow_succ]; omega),bits_pow_add _ _ hn,bits_high_zero _ _ hn]
    omega
  · simp only [if_neg hjl]
    have he1 : 2^a-j+l=2^a-1-(j-l-1) := by omega
    have he2 : 2^(a+1)-j+l=2^(a+1)-1-(j-l-1) := by omega
    have hn : j-l-1<2^a := by omega
    have hn' : j-l-1<2^(a+1) := by rw [pow_succ]; omega
    have hh1 := bits_complement a (j-l-1) hn
    have hh2 := bits_complement (a+1) (j-l-1) hn'
    rw [bits_high_zero _ _ hn] at hh2
    have hlow : 2^a-1-(j-l-1)<2^a := by omega
    have hhigh : 2^(a+1)-1-(j-l-1)<2^(a+1) := by rw [pow_succ]; omega
    rw [he1,he2,bits_two_pad a _ hlow,bits_high_zero (a+1) _ hhigh]
    omega

theorem scaled_word (r a x z : ℕ) (hx : x<2^a) (hz : z<2^r) :
    (2^r*x+z) / 2^(r+a)=0 ∧
    bits (r+a) ((2^r*x+z) % 2^(r+a)) = bits r z + bits a x := by
  have hp : 0<2^r := by positivity
  have hlt : 2^r*x+z < 2^(r+a) := by
    rw [pow_add]
    calc
      2^r*x+z < 2^r*x+2^r := Nat.add_lt_add_left hz _
      _ = 2^r*(x+1) := by ring
      _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
  refine ⟨Nat.div_eq_of_lt hlt,?_⟩
  rw [Nat.mod_eq_of_lt hlt,bits_split]
  have hd : (2^r*x+z)/2^r=x := by
    rw [Nat.add_comm,Nat.add_mul_div_left _ _ hp]
    simp [Nat.div_eq_of_lt hz]
  have hm : (2^r*x+z)%2^r=z := by simp [Nat.mod_eq_of_lt hz]
  rw [hd]
  have he := bits_periodic r (2^r*x+z)
  rw [hm] at he
  rw [← he]

theorem bits_zero (k : ℕ) : bits k 0=0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [bits,ih]

def blockOut (b W beta c : ℕ) : ℕ := (W+beta+c)/2^b
def blockDiff (b W beta c : ℕ) : ℤ :=
  (bits b ((W+beta+c)%2^b) : ℤ)-bits b W

theorem favorable_reset (m r a j l kap c : ℕ)
    (hr : m<2^r) (ha : m<2^a) (hj : 0<j ∧ j≤m)
    (hl : 0<l ∧ l≤m) (hk : kap<l) (hc : c≤1) :
    let b := r+(a+2)
    let W := 2^r*(2^a-j)
    let W' := 2^r*(2^(a+1)-j)
    let beta := l*2^r+kap
    W<2^b ∧ W'<2^b ∧ W≠W' ∧
    blockOut b W beta c=0 ∧ blockOut b W' beta c=0 ∧
    blockDiff b W' beta c-blockDiff b W beta c = if j≤l then -1 else 0 := by
  dsimp only
  have hp : 0<2^r := by positivity
  have hA : 0<2^a := by positivity
  have hpow : 2^(a+2)=4*2^a := by rw [pow_add]; norm_num; ring
  have hpow' : 2^(a+1)=2*2^a := by rw [pow_succ]; ring
  have hz : kap+c<2^r := by omega
  have h0 : 2^a-j<2^(a+2) := by omega
  have h1 : 2^(a+1)-j<2^(a+2) := by omega
  have h2 : 2^a-j+l<2^(a+2) := by omega
  have h3 : 2^(a+1)-j+l<2^(a+2) := by omega
  have he0 := scaled_word r (a+2) (2^a-j) 0 h0 hp
  have he1 := scaled_word r (a+2) (2^(a+1)-j) 0 h1 hp
  have he2 := scaled_word r (a+2) (2^a-j+l) (kap+c) h2 hz
  have he3 := scaled_word r (a+2) (2^(a+1)-j+l) (kap+c) h3 hz
  have hs0 : 2^r*(2^a-j)<2^(r+(a+2)) := by
    rw [pow_add 2 r (a+2)]; exact Nat.mul_lt_mul_of_pos_left h0 hp
  have hs1 : 2^r*(2^(a+1)-j)<2^(r+(a+2)) := by
    rw [pow_add 2 r (a+2)]; exact Nat.mul_lt_mul_of_pos_left h1 hp
  have hd : 2^r*(2^a-j) ≠ 2^r*(2^(a+1)-j) := by
    apply ne_of_lt
    exact Nat.mul_lt_mul_of_pos_left (by omega) hp
  have e2 : 2^r*(2^a-j)+(l*2^r+kap)+c = 2^r*(2^a-j+l)+(kap+c) := by ring
  have e3 : 2^r*(2^(a+1)-j)+(l*2^r+kap)+c = 2^r*(2^(a+1)-j+l)+(kap+c) := by ring
  refine ⟨hs0,hs1,hd,?_,?_,?_⟩
  · unfold blockOut
    rw [e2]
    exact he2.1
  · unfold blockOut
    rw [e3]
    exact he3.1
  · unfold blockDiff
    rw [e2,e3,he2.2,he3.2]
    have hb0 : bits (r+(a+2)) (2^r*(2^a-j)) = bits (a+2) (2^a-j) := by
      simpa [Nat.mod_eq_of_lt hs0,bits_zero] using he0.2
    have hb1 : bits (r+(a+2)) (2^r*(2^(a+1)-j)) = bits (a+2) (2^(a+1)-j) := by
      simpa [Nat.mod_eq_of_lt hs1,bits_zero] using he1.2
    rw [hb0,hb1]
    have hh := high_word_difference a j l hj.1 (by omega) (by omega)
    push_cast
    linarith

theorem multiplication_block (t h b j r : ℕ) (hj : 0<j)
    (hword : (t / 2^h) % 2^b = 2^r)
    (hfit : j*2^r+j < 2^b) :
    let kap := (j*(t%2^h))/2^h
    kap<j ∧ (j*t/2^h)%2^b = j*2^r+kap := by
  dsimp only
  have hp : 0<2^h := by positivity
  have hrem : t%2^h<2^h := Nat.mod_lt _ hp
  have hk : (j*(t%2^h))/2^h<j := by
    apply (Nat.div_lt_iff_lt_mul hp).2
    exact Nat.mul_lt_mul_of_pos_left hrem hj
  refine ⟨hk,?_⟩
  have ht : t = t%2^h+2^h*(t/2^h) := (Nat.mod_add_div _ _).symm
  have hdiv : j*t/2^h = j*(t/2^h)+(j*(t%2^h))/2^h := by
    conv_lhs => rw [ht]
    rw [Nat.mul_add]
    have he : j*(2^h*(t/2^h)) = 2^h*(j*(t/2^h)) := by ring
    rw [he,Nat.add_mul_div_left _ _ hp]
    omega
  rw [hdiv]
  have he : (j*(t/2^h))%2^b = (j*2^r)%2^b := by
    have hsmall : 2^r<2^b := by
      rw [← hword]; exact Nat.mod_lt _ (by positivity)
    calc
      _ = ((j%2^b)*((t/2^h)%2^b))%2^b := Nat.mul_mod _ _ _
      _ = ((j%2^b)*(2^r%2^b))%2^b := by rw [hword,Nat.mod_eq_of_lt hsmall]
      _ = _ := (Nat.mul_mod _ _ _).symm
  rw [Nat.add_mod,he,← Nat.add_mod]
  exact Nat.mod_eq_of_lt (by omega)

theorem actual_favorable_block (t h m r a j l c : ℕ)
    (hr : m<2^r) (ha : m<2^a) (hj : 0<j ∧ j≤m)
    (hl : 0<l ∧ l≤m) (hc : c≤1)
    (hword : (t/2^h)%2^(r+(a+2))=2^r) :
    let b := r+(a+2)
    let W := 2^r*(2^a-j)
    let W' := 2^r*(2^(a+1)-j)
    let beta := (l*t/2^h)%2^b
    W<2^b ∧ W'<2^b ∧ W≠W' ∧
    blockOut b W beta c=0 ∧ blockOut b W' beta c=0 ∧
    blockDiff b W' beta c-blockDiff b W beta c = if j≤l then -1 else 0 := by
  have hpa : 0<2^a := by positivity
  have hpr : 0<2^r := by positivity
  have hpow : 2^(a+2)=4*2^a := by rw [pow_add]; norm_num; ring
  have hf : l*2^r+l<2^(r+(a+2)) := by
    rw [pow_add 2 r (a+2)]
    calc
      l*2^r+l ≤ l*2^r+2^r := Nat.add_le_add_left (by omega) _
      _ = 2^r*(l+1) := by ring
      _ < _ := Nat.mul_lt_mul_of_pos_left (by omega) hpr
  obtain ⟨hk,hbeta⟩ := multiplication_block t h (r+(a+2)) l r hl.1 hword hf
  dsimp only at hbeta ⊢
  rw [hbeta]
  exact favorable_reset m r a j l _ c hr ha hj hl hk hc

end CarryResetFormal
#print axioms CarryResetFormal.bits_periodic
#print axioms CarryResetFormal.bits_split
#print axioms CarryResetFormal.bits_high_zero
#print axioms CarryResetFormal.bits_pow_add
#print axioms CarryResetFormal.bits_complement
#print axioms CarryResetFormal.bits_two_pad
#print axioms CarryResetFormal.high_word_difference
#print axioms CarryResetFormal.scaled_word
#print axioms CarryResetFormal.bits_zero
#print axioms CarryResetFormal.favorable_reset
#print axioms CarryResetFormal.multiplication_block
#print axioms CarryResetFormal.actual_favorable_block
