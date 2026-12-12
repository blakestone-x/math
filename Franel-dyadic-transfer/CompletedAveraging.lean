import WeightedAveraging

/-!
Coefficientwise completion at 2 via canonical compatible residues.
No topology instance, external package, or field of fractions is assumed.
-/
namespace WiesnerCompletion
open WiesnerAveraging

set_option maxHeartbeats 1000000

def modulus (k : Nat) : Int := (2:Int)^k

theorem modulus_pos (k : Nat) : 0 < modulus k := Int.pow_pos (by decide)
theorem modulus_ne (k : Nat) : modulus k ≠ 0 := Int.ne_of_gt (modulus_pos k)

theorem modulus_dvd {k l : Nat} (h : k≤l) : modulus k ∣ modulus l := by
  refine ⟨modulus (l-k),?_⟩
  unfold modulus
  rw [← Int.pow_add,show k+(l-k)=l by omega]

theorem congr_residue {m x y : Int} (h : m∣ x-y) : x % m = y % m :=
  Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd h)

/-- The inverse limit of the canonical integer residue rings modulo 2^k. -/
structure Z2 where
  res : Nat → Int
  bounds : ∀ k, 0 ≤ res k ∧ res k < modulus k
  coherent : ∀ {k l : Nat}, k≤l → res l % modulus k = res k

namespace Z2
theorem ext {x y : Z2} (h : ∀ k, x.res k = y.res k) : x=y := by
  cases x with
  | mk x xb xc =>
    cases y with
    | mk y yb yc =>
      have he : x=y := funext h
      subst y
      rfl

theorem canonical (x : Z2) (k : Nat) : x.res k % modulus k = x.res k :=
  Int.emod_eq_of_lt (x.bounds k).1 (x.bounds k).2

/-- A compatible raw sequence, normalized at its own precision. -/
def ofRaw (f : Nat→Int)
    (h : ∀ {k l : Nat}, k≤l → f l % modulus k = f k % modulus k) : Z2 where
  res := fun k => f k % modulus k
  bounds k := ⟨Int.emod_nonneg _ (modulus_ne k),Int.emod_lt_of_pos _ (modulus_pos k)⟩
  coherent hh := by rw [Int.emod_emod_of_dvd _ (modulus_dvd hh),h hh]

@[simp] theorem ofRaw_res (f : Nat→Int) (h) (k : Nat) :
    (ofRaw f h).res k = f k % modulus k := rfl

def ofInt (a : Int) : Z2 := ofRaw (fun _ => a) (fun _ => rfl)

@[simp] theorem ofInt_res (a : Int) (k : Nat) : (ofInt a).res k = a % modulus k := rfl

def add (x y : Z2) : Z2 :=
  ofRaw (fun l => x.res l+y.res l) (by
    intro k l h
    rw [Int.add_emod,x.coherent h,y.coherent h])

def sub (x y : Z2) : Z2 :=
  ofRaw (fun l => x.res l-y.res l) (by
    intro k l h
    rw [Int.sub_emod,x.coherent h,y.coherent h])

def mul (x y : Z2) : Z2 :=
  ofRaw (fun l => x.res l*y.res l) (by
    intro k l h
    rw [Int.mul_emod,x.coherent h,y.coherent h])

@[simp] theorem add_res (x y : Z2) (k : Nat) :
    (add x y).res k = (x.res k+y.res k)%modulus k := rfl
@[simp] theorem sub_res (x y : Z2) (k : Nat) :
    (sub x y).res k = (x.res k-y.res k)%modulus k := rfl
@[simp] theorem mul_res (x y : Z2) (k : Nat) :
    (mul x y).res k = (x.res k*y.res k)%modulus k := rfl

theorem integer_dense (x : Z2) (k : Nat) :
    ∃ a : Int, (ofInt a).res k = x.res k := ⟨x.res k,x.canonical k⟩

theorem agree_lower {x y : Z2} {k l : Nat} (h : k≤l) (hxy : x.res l=y.res l) :
    x.res k=y.res k := by rw [← x.coherent h,← y.coherent h,hxy]

def Cauchy (f : Nat→Z2) : Prop :=
  ∀ k, ∃ n, ∀ u v, n≤u → n≤v → (f u).res k=(f v).res k

def Tendsto (f : Nat→Z2) (x : Z2) : Prop :=
  ∀ k, ∃ n, ∀ u, n≤u → (f u).res k=x.res k

private noncomputable def cut (f : Nat→Z2) (hf : Cauchy f) (k : Nat) : Nat :=
  Classical.choose (hf k)

private theorem cut_spec (f : Nat→Z2) (hf : Cauchy f) (k u v : Nat)
    (hu : cut f hf k≤u) (hv : cut f hf k≤v) :
    (f u).res k=(f v).res k := Classical.choose_spec (hf k) u v hu hv

/-- Every Cauchy sequence in the precision filtration has a genuine compatible
residue limit. -/
noncomputable def limit (f : Nat→Z2) (hf : Cauchy f) : Z2 where
  res := fun k => (f (cut f hf k)).res k
  bounds k := (f (cut f hf k)).bounds k
  coherent {k l} h := by
    let n := max (cut f hf k) (cut f hf l)
    have hnk : cut f hf k≤n := Nat.le_max_left _ _
    have hnl : cut f hf l≤n := Nat.le_max_right _ _
    change (f (cut f hf l)).res l % modulus k = (f (cut f hf k)).res k
    rw [cut_spec f hf l (cut f hf l) n (by omega) hnl,
      (f n).coherent h,cut_spec f hf k n (cut f hf k) hnk (by omega)]

theorem limit_tends (f : Nat→Z2) (hf : Cauchy f) : Tendsto f (limit f hf) := by
  intro k
  refine ⟨cut f hf k,?_⟩
  intro n hn
  exact cut_spec f hf k n (cut f hf k) hn (by omega)

theorem limit_unique {f : Nat→Z2} {x y : Z2} (hx : Tendsto f x) (hy : Tendsto f y) :
    x=y := by
  apply ext
  intro k
  obtain ⟨n,hn⟩ := hx k
  obtain ⟨m,hm⟩ := hy k
  exact (hn (max n m) (Nat.le_max_left _ _)).symm.trans (hm _ (Nat.le_max_right _ _))

end Z2

/-- A coefficientwise completed weighted module at filtration level h. -/
structure WSeries (h : Nat) where
  coeff : Nat → Z2
  weighted : ∀ d, (coeff d).res (weight d+h)=0

namespace WSeries

/-- Every canonical representative has the coefficient divisibility bound
as an integer, even at precisions below that bound (the residue is then zero). -/
theorem representative_dvd {h : Nat} (a : WSeries h) (k d : Nat) :
    modulus (weight d+h) ∣ (a.coeff d).res k := by
  by_cases hl : weight d+h≤k
  · apply Int.dvd_iff_emod_eq_zero.mpr
    rw [(a.coeff d).coherent hl,a.weighted]
  · have hr := (a.coeff d).coherent (show k≤weight d+h by omega)
    rw [a.weighted,Int.zero_emod] at hr
    rw [← hr]
    exact Int.dvd_zero _

def truncAt {h : Nat} (a : WSeries h) (k : Nat) : P :=
  truncPoly (fun d => (a.coeff d).res k) (2*k)

theorem truncAt_filtered {h : Nat} (a : WSeries h) (k : Nat) : Filtered h (truncAt a k) := by
  intro d
  rw [truncAt,coeff_truncPoly]
  split
  · exact representative_dvd a k d
  · exact Int.dvd_zero _

private theorem cutoff_weight (k : Nat) : weight (2*k)=k := by unfold weight; omega

/-- Compatibility of full finite representatives, simultaneously in every coefficient. -/
theorem truncAt_sameMod {h : Nat} (a : WSeries h) {k l : Nat} (hl : k≤l) :
    SameMod (modulus k) (truncAt a l) (truncAt a k) := by
  have hp := truncPoly_sameMod h (fun d => (a.coeff d).res l)
    (representative_dvd a l) (2*k) (2*l) (by omega)
  have he : SameMod (modulus k) (truncAt a l)
      (truncPoly (fun d => (a.coeff d).res l) (2*k)) := by
    intro d
    have hh := hp d
    rw [cutoff_weight] at hh
    exact Int.dvd_trans (modulus_dvd (by omega : k≤k+h)) hh
  intro d
  have h1 := he d
  have h2 : modulus k ∣
      WiesnerAveraging.coeff (truncPoly (fun d => (a.coeff d).res l) (2*k)) d -
      WiesnerAveraging.coeff (truncAt a k) d := by
    rw [truncAt,coeff_truncPoly,coeff_truncPoly]
    by_cases hd : d<2*k
    · rw [if_pos hd,if_pos hd]
      exact Int.dvd_self_sub_of_emod_eq ((a.coeff d).coherent hl)
    · simp [hd]
  have hw := Int.dvd_add h1 h2
  rwa [show (WiesnerAveraging.coeff (truncAt a l) d-
      WiesnerAveraging.coeff (truncPoly (fun d => (a.coeff d).res l) (2*k)) d)+
      (WiesnerAveraging.coeff (truncPoly (fun d => (a.coeff d).res l) (2*k)) d-
        WiesnerAveraging.coeff (truncAt a k) d)=WiesnerAveraging.coeff (truncAt a l) d-WiesnerAveraging.coeff (truncAt a k) d by grind only] at hw

/-- Any integer polynomial observable preserving common congruences lifts
canonically to the completed weighted coefficient module. -/
def liftScalar {h : Nat} (a : WSeries h) (F : P→Int)
    (hF : ∀ m p q, SameMod m p q → m∣F p-F q) : Z2 :=
  Z2.ofRaw (fun k => F (truncAt a k)) (fun hl =>
    congr_residue (hF _ _ _ (truncAt_sameMod a hl)))

/-- The local continuity statement is sharper than global simultaneous
agreement: precision k uses only the first 2k coefficient residues. -/
theorem liftScalar_local {h : Nat} (a b : WSeries h) (F : P→Int) (hF) (k : Nat)
    (he : ∀ d<2*k, (a.coeff d).res k=(b.coeff d).res k) :
    (liftScalar a F hF).res k=(liftScalar b F hF).res k := by
  have hh : SameMod (modulus k) (truncAt a k) (truncAt b k) := by
    intro d
    rw [truncAt,truncAt,coeff_truncPoly,coeff_truncPoly]
    by_cases hd : d<2*k
    · rw [if_pos hd,if_pos hd,he d hd,Int.sub_self]
      exact Int.dvd_zero _
    · simp [hd]
  exact congr_residue (hF _ _ _ hh)

/-- A congruence-preserving polynomial map lifts coefficientwise. -/
def liftPoly {h : Nat} (a : WSeries h) (T : P→P)
    (hT : ∀ m p q, SameMod m p q → SameMod m (T p) (T q)) (d : Nat) : Z2 :=
  liftScalar a (fun p => WiesnerAveraging.coeff (T p) d) (fun m p q hp => hT m p q hp d)

def liftFilteredPoly {h : Nat} (a : WSeries h) (T : P→P)
    (hT : ∀ m p q, SameMod m p q → SameMod m (T p) (T q))
    (hF : ∀ p, Filtered h p → Filtered h (T p)) : WSeries h where
  coeff := liftPoly a T hT
  weighted d := by
    apply Int.emod_eq_zero_of_dvd
    exact hF _ (truncAt_filtered a (weight d+h)) d

/-- Completed evaluation at an integer argument. -/
def evaluate {h : Nat} (a : WSeries h) (t : Int) : Z2 :=
  liftScalar a (fun p => eval p t) (fun m p q hp => eval_sameMod m t p q hp)

/-- Completed translation by an integer shift. -/
def translateComplete {h : Nat} (a : WSeries h) (c : Int) : WSeries h :=
  liftFilteredPoly a (translate c) (fun m p q hp => translate_sameMod m c p q hp)
    (fun p hp => filtered_translate h p c hp)

private theorem numerator_filtered (h : Nat) (p : P) (hp : Filtered h p) :
    Filtered h (averageNumerator p) :=
  filtered_dilate h _ _ (filtered_add h _ _ hp (filtered_translate h p 1 hp))

/-- Completed unnormalized average g(2t)+g(2t+1). -/
def numeratorComplete {h : Nat} (a : WSeries h) : WSeries h :=
  liftFilteredPoly a averageNumerator numerator_sameMod (numerator_filtered h)

theorem evaluate_local {h : Nat} (a b : WSeries h) (t : Int) (k : Nat)
    (he : ∀ d<2*k, (a.coeff d).res k=(b.coeff d).res k) :
    (evaluate a t).res k=(evaluate b t).res k :=
  liftScalar_local a b _ _ k he

theorem translate_local {h : Nat} (a b : WSeries h) (c : Int) (d k : Nat)
    (he : ∀ j<2*k, (a.coeff j).res k=(b.coeff j).res k) :
    ((translateComplete a c).coeff d).res k=((translateComplete b c).coeff d).res k :=
  liftScalar_local a b (fun p => WiesnerAveraging.coeff (translate c p) d)
    (fun m p q hp => translate_sameMod m c p q hp d) k he

theorem numerator_local {h : Nat} (a b : WSeries h) (d k : Nat)
    (he : ∀ j<2*k, (a.coeff j).res k=(b.coeff j).res k) :
    ((numeratorComplete a).coeff d).res k=((numeratorComplete b).coeff d).res k :=
  liftScalar_local a b (fun p => WiesnerAveraging.coeff (averageNumerator p) d)
    (fun m p q hp => numerator_sameMod m p q hp d) k he

private theorem add_length (p q : P) : (WiesnerAveraging.add p q).length = max p.length q.length := by
  induction p generalizing q with
  | nil => simp [WiesnerAveraging.add]
  | cons a p ih =>
    cases q with
    | nil => simp [WiesnerAveraging.add]
    | cons b q =>
      simp only [WiesnerAveraging.add,List.length_cons,ih]
      omega

private theorem translate_length (c : Int) (p : P) : (translate c p).length=p.length := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    simp only [translate,add_length,scale,List.length_map,List.length_cons,List.length_nil,ih]
    omega

private theorem dilate_length (c : Int) (p : P) : (dilate c p).length=p.length := by
  induction p with
  | nil => rfl
  | cons a p ih => simp [dilate,scale,ih]

private theorem numerator_length (p : P) : (averageNumerator p).length=p.length := by
  rw [averageNumerator,dilate_length,add_length,translate_length,Nat.max_self]

private theorem truncAt_length {h : Nat} (a : WSeries h) (k : Nat) :
    (truncAt a k).length=2*k := by simp [truncAt,truncPoly]

private theorem coeff_oob (p : P) (i : Nat) (hp : p.length≤i) :
    WiesnerAveraging.coeff p i=0 := by
  simp only [WiesnerAveraging.coeff,List.getD_eq_getElem?_getD,
    List.getElem?_eq_none hp,Option.getD_none]

private theorem truncation_lift_congr {h : Nat} (a : WSeries h) (T : P→P) (hT) (hF)
    (hl : ∀ p, (T p).length≤p.length) (k : Nat) :
    SameMod (modulus k) (truncAt (liftFilteredPoly a T hT hF) k) (T (truncAt a k)) := by
  intro d
  rw [truncAt,coeff_truncPoly]
  by_cases hd : d<2*k
  · rw [if_pos hd]
    change modulus k ∣ (WiesnerAveraging.coeff (T (truncAt a k)) d % modulus k)-
        WiesnerAveraging.coeff (T (truncAt a k)) d
    have hh := Int.dvd_self_sub_of_emod_eq
      (show WiesnerAveraging.coeff (T (truncAt a k)) d % modulus k =
        WiesnerAveraging.coeff (T (truncAt a k)) d % modulus k from rfl)
    simpa only [Int.neg_sub] using Int.dvd_neg.mpr hh
  · have hlen := hl (truncAt a k)
    rw [truncAt_length] at hlen
    rw [if_neg hd,coeff_oob _ _ (by omega),Int.sub_zero]
    exact Int.dvd_zero _

private theorem eval_lift {h : Nat} (a : WSeries h) (T : P→P) (hT) (hF)
    (hl : ∀ p, (T p).length≤p.length) (t : Int) (k : Nat) :
    (evaluate (liftFilteredPoly a T hT hF) t).res k =
      (eval (T (truncAt a k)) t)%modulus k :=
  congr_residue (eval_sameMod _ _ _ _ (truncation_lift_congr a T hT hF hl k))

/-- Evaluating a translated completed coefficient sequence equals evaluating
the original sequence at the translated integer argument. -/
theorem evaluate_translation {h : Nat} (a : WSeries h) (c t : Int) :
    evaluate (translateComplete a c) t = evaluate a (t+c) := by
  apply Z2.ext
  intro k
  rw [translateComplete,eval_lift a _ _ _ (fun p => by simp [translate_length]),eval_translate]
  rfl

/-- Exact averaging numerator identity after completion. -/
theorem evaluate_numerator {h : Nat} (a : WSeries h) (t : Int) :
    evaluate (numeratorComplete a) t =
      Z2.add (evaluate a (2*t)) (evaluate a (2*t+1)) := by
  apply Z2.ext
  intro k
  rw [numeratorComplete,eval_lift a _ _ _ (fun p => by simp [numerator_length]),numerator_eval,Z2.add_res]
  exact Int.add_emod _ _ _

/-- The completion of the weighted coefficient module is coefficientwise
Cauchy complete, with its weighted divisibility constraints closed. -/
def CoefficientCauchy {h : Nat} (f : Nat→WSeries h) : Prop :=
  ∀ d, Z2.Cauchy (fun n => (f n).coeff d)

noncomputable def coefficientLimit {h : Nat} (f : Nat→WSeries h)
    (hf : CoefficientCauchy f) : WSeries h where
  coeff := fun d => Z2.limit (fun n => (f n).coeff d) (hf d)
  weighted d := by
    obtain ⟨n,hn⟩ := Z2.limit_tends (fun n => (f n).coeff d) (hf d) (weight d+h)
    exact (hn n (by omega)).symm.trans ((f n).weighted d)

theorem coefficientLimit_tends {h : Nat} (f : Nat→WSeries h) (hf : CoefficientCauchy f)
    (d : Nat) : Z2.Tendsto (fun n => (f n).coeff d) ((coefficientLimit f hf).coeff d) :=
  Z2.limit_tends _ (hf d)

end WSeries

#print axioms Z2.limit_tends
#print axioms WSeries.truncAt_sameMod
#print axioms WSeries.liftScalar_local
#print axioms WSeries.evaluate_translation
#print axioms WSeries.evaluate_numerator
#print axioms WSeries.coefficientLimit_tends


namespace Z2
private theorem mul_rem_left (a b m : Int) : ((a%m)*b)%m=(a*b)%m := by
  rw [Int.mul_emod (a%m) b m,Int.emod_emod,← Int.mul_emod]
private theorem mul_rem_right (a b m : Int) : (a*(b%m))%m=(a*b)%m := by
  rw [Int.mul_emod a (b%m) m,Int.emod_emod,← Int.mul_emod]

theorem add_assoc (a b c : Z2) : add (add a b) c=add a (add b c) := by
  apply ext
  intro k
  simp only [add_res,Int.emod_add_emod,Int.add_emod_emod,Int.add_assoc]

theorem add_comm (a b : Z2) : add a b=add b a := by
  apply ext
  intro k
  simp only [add_res,Int.add_comm]

theorem add_zero (a : Z2) : add a (ofInt 0)=a := by
  apply ext
  intro k
  simp only [add_res,ofInt_res,Int.zero_emod,Int.add_zero,canonical]

theorem sub_self (a : Z2) : sub a a=ofInt 0 := by
  apply ext
  intro k
  simp only [sub_res,ofInt_res,Int.sub_self]

theorem mul_assoc (a b c : Z2) : mul (mul a b) c=mul a (mul b c) := by
  apply ext
  intro k
  simp only [mul_res,mul_rem_left,mul_rem_right,Int.mul_assoc]

theorem mul_comm (a b : Z2) : mul a b=mul b a := by
  apply ext
  intro k
  simp only [mul_res,Int.mul_comm]

theorem one_mul (a : Z2) : mul (ofInt 1) a=a := by
  apply ext
  intro k
  simp only [mul_res,ofInt_res,mul_rem_left,Int.one_mul,canonical]

theorem mul_add (a b c : Z2) : mul a (add b c)=add (mul a b) (mul a c) := by
  apply ext
  intro k
  simp only [mul_res,add_res,mul_rem_right,Int.emod_add_emod,Int.add_emod_emod,Int.mul_add]

theorem add_mul (a b c : Z2) : mul (add a b) c=add (mul a c) (mul b c) := by
  rw [mul_comm (add a b) c,mul_add,mul_comm c a,mul_comm c b]

end Z2

namespace WSeries

theorem ext {h : Nat} {a b : WSeries h} (he : ∀ d, a.coeff d=b.coeff d) : a=b := by
  cases a with
  | mk ca wa =>
    cases b with
    | mk cb wb =>
      have hh : ca=cb := funext he
      subst cb
      rfl

/-- The finite integer polynomial embedded into the completed module. -/
def ofPolynomial {h : Nat} (p : P) (hp : Filtered h p) : WSeries h where
  coeff d := Z2.ofInt (WiesnerAveraging.coeff p d)
  weighted d := Int.emod_eq_zero_of_dvd (hp d)

private theorem truncate_polynomial_sameMod {h : Nat} (p : P) (hp : Filtered h p) (k : Nat) :
    SameMod (modulus k) (truncAt (ofPolynomial p hp) k) p := by
  intro d
  rw [truncAt,coeff_truncPoly]
  by_cases hd : d<2*k
  · rw [if_pos hd]
    change modulus k ∣ WiesnerAveraging.coeff p d%modulus k-WiesnerAveraging.coeff p d
    have hh := Int.dvd_self_sub_of_emod_eq
      (show WiesnerAveraging.coeff p d%modulus k=WiesnerAveraging.coeff p d%modulus k from rfl)
    simpa only [Int.neg_sub] using Int.dvd_neg.mpr hh
  · rw [if_neg hd,Int.zero_sub,Int.dvd_neg]
    exact Int.dvd_trans (modulus_dvd (show k≤weight d+h by unfold weight; omega)) (hp d)

theorem evaluate_ofPolynomial {h : Nat} (p : P) (hp : Filtered h p) (t : Int) :
    evaluate (ofPolynomial p hp) t=Z2.ofInt (eval p t) := by
  apply Z2.ext
  intro k
  exact congr_residue (eval_sameMod _ _ _ _ (truncate_polynomial_sameMod p hp k))

theorem translate_ofPolynomial {h : Nat} (p : P) (hp : Filtered h p) (c : Int) :
    translateComplete (ofPolynomial p hp) c =
      ofPolynomial (translate c p) (filtered_translate h p c hp) := by
  apply ext
  intro d
  apply Z2.ext
  intro k
  exact congr_residue (translate_sameMod _ c _ _ (truncate_polynomial_sameMod p hp k) d)

theorem numerator_ofPolynomial {h : Nat} (p : P) (hp : Filtered h p) :
    numeratorComplete (ofPolynomial p hp) =
      ofPolynomial (averageNumerator p) (numerator_filtered h p hp) := by
  apply ext
  intro d
  apply Z2.ext
  intro k
  exact congr_residue (numerator_sameMod _ _ _ (truncate_polynomial_sameMod p hp k) d)

/-- A finite polynomial agrees with a given completed series at each
coefficient simultaneously up to the requested residue precision. -/
theorem polynomial_dense {h : Nat} (a : WSeries h) (k : Nat) :
    ∃ p : P, ∃ hp : Filtered h p,
      ∀ d, ((ofPolynomial p hp).coeff d).res k=(a.coeff d).res k := by
  refine ⟨truncAt a k,truncAt_filtered a k,?_⟩
  intro d
  change WiesnerAveraging.coeff (truncAt a k) d % modulus k=(a.coeff d).res k
  rw [truncAt,coeff_truncPoly]
  by_cases hd : d<2*k
  · rw [if_pos hd,(a.coeff d).canonical]
  · rw [if_neg hd,Int.zero_emod]
    have he := (a.coeff d).coherent (show k≤weight d+h by unfold weight; omega)
    rw [a.weighted,Int.zero_emod] at he
    exact he

/-- Coefficientwise module addition. -/
def add (h : Nat) (a b : WSeries h) : WSeries h where
  coeff d := Z2.add (a.coeff d) (b.coeff d)
  weighted d := by rw [Z2.add_res,a.weighted,b.weighted,Int.zero_add,Int.zero_emod]

/-- Coefficientwise module subtraction. -/
def sub (h : Nat) (a b : WSeries h) : WSeries h where
  coeff d := Z2.sub (a.coeff d) (b.coeff d)
  weighted d := by rw [Z2.sub_res,a.weighted,b.weighted,Int.sub_self,Int.zero_emod]

/-- Scalar multiplication by a completed residue. -/
def smul (h : Nat) (x : Z2) (a : WSeries h) : WSeries h where
  coeff d := Z2.mul x (a.coeff d)
  weighted d := by rw [Z2.mul_res,a.weighted,Int.mul_zero,Int.zero_emod]

def zero (h : Nat) : WSeries h where
  coeff _ := Z2.ofInt 0
  weighted _ := Int.zero_emod _

theorem add_assoc {h : Nat} (a b c : WSeries h) :
    add h (add h a b) c=add h a (add h b c) := by
  apply ext
  intro d
  exact Z2.add_assoc _ _ _

theorem add_comm {h : Nat} (a b : WSeries h) : add h a b=add h b a := by
  apply ext
  intro d
  exact Z2.add_comm _ _

theorem add_zero {h : Nat} (a : WSeries h) : add h a (zero h)=a := by
  apply ext
  intro d
  exact Z2.add_zero _

theorem sub_self {h : Nat} (a : WSeries h) : sub h a a=zero h := by
  apply ext
  intro d
  exact Z2.sub_self _

theorem smul_add {h : Nat} (x : Z2) (a b : WSeries h) :
    smul h x (add h a b)=add h (smul h x a) (smul h x b) := by
  apply ext
  intro d
  exact Z2.mul_add _ _ _

theorem add_smul {h : Nat} (x y : Z2) (a : WSeries h) :
    smul h (Z2.add x y) a=add h (smul h x a) (smul h y a) := by
  apply ext
  intro d
  exact Z2.add_mul _ _ _

theorem smul_assoc {h : Nat} (x y : Z2) (a : WSeries h) :
    smul h (Z2.mul x y) a=smul h x (smul h y a) := by
  apply ext
  intro d
  exact Z2.mul_assoc _ _ _

theorem one_smul {h : Nat} (a : WSeries h) : smul h (Z2.ofInt 1) a=a := by
  apply ext
  intro d
  exact Z2.one_mul _

end WSeries

#print axioms WSeries.polynomial_dense
#print axioms WSeries.evaluate_ofPolynomial
#print axioms WSeries.smul_add

end WiesnerCompletion
