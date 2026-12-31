import Mathlib.Tactic
open scoped BigOperators
namespace GoldbachIncidence
noncomputable section
section General
variable {Q E A : Type*} [Fintype Q] [Fintype E] [Fintype A]
variable [DecidableEq Q] [DecidableEq E] [DecidableEq A]

def misses (F : Q→E→A) (q : Q) (t : E→A) : Prop := ∀ e,t e≠F q e

def covers (F : Q→E→A) (t : E→A) : Prop := ∀ q,∃ e,t e=F q e

instance misses_decidable (F : Q→E→A) (q : Q) : DecidablePred (misses F q) :=
  fun t=>by unfold misses; infer_instance

instance covers_decidable (F : Q→E→A) : DecidablePred (covers F) :=
  fun t=>by unfold covers; infer_instance

def missEquiv (F : Q→E→A) (q : Q) :
    {t : E→A // misses F q t} ≃ ((e : E)→{a : A // a≠F q e}) where
  toFun t e := ⟨t.val e,t.property e⟩
  invFun g := ⟨fun e=>(g e).val,fun e=>(g e).property⟩
  left_inv t := rfl
  right_inv g := by funext e; rfl

omit [Fintype Q] [DecidableEq Q] in
theorem miss_card (F : Q→E→A) (q : Q) :
    Fintype.card {t : E→A // misses F q t}=(Fintype.card A-1)^Fintype.card E := by
  classical
  rw [Fintype.card_congr (missEquiv F q),Fintype.card_pi]
  simp only [ne_eq,Fintype.card_subtype_compl,Fintype.card_subtype_eq,Finset.prod_const,Finset.card_univ]

omit [Fintype Q] [Fintype E] [Fintype A] [DecidableEq Q] [DecidableEq E] [DecidableEq A] in
theorem not_cover_iff_miss (F : Q→E→A) (t : E→A) :
    ¬covers F t ↔ ∃ q,misses F q t := by
  classical
  unfold covers misses
  push Not
  rfl

def missesToBad (F : Q→E→A) :
    (Σ q : Q,{t : E→A // misses F q t}) → {t : E→A // ¬covers F t} :=
  fun v=>⟨v.2.val,(not_cover_iff_miss F v.2.val).2 ⟨v.1,v.2.property⟩⟩

omit [Fintype Q] [Fintype E] [Fintype A] [DecidableEq Q] [DecidableEq E] [DecidableEq A] in
theorem missesToBad_surj (F : Q→E→A) : Function.Surjective (missesToBad F) := by
  intro t
  obtain ⟨q,hq⟩ := (not_cover_iff_miss F t.val).1 t.property
  exact ⟨⟨q,⟨t.val,hq⟩⟩,Subtype.ext rfl⟩

omit [DecidableEq Q] in
theorem bad_cover_card (F : Q→E→A) :
    Fintype.card {t : E→A // ¬covers F t}≤
      Fintype.card Q*(Fintype.card A-1)^Fintype.card E := by
  classical
  have h := Fintype.card_le_of_surjective (missesToBad F) (missesToBad_surj F)
  rwa [Fintype.card_sigma,show (∑ q : Q,Fintype.card {t : E→A // misses F q t})=
      Fintype.card Q*(Fintype.card A-1)^Fintype.card E by simp only [miss_card,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,Nat.cast_id]] at h

omit [DecidableEq Q] in
theorem good_cover_card (F : Q→E→A) :
    Fintype.card A^Fintype.card E-Fintype.card Q*(Fintype.card A-1)^Fintype.card E≤
      Fintype.card {t : E→A // covers F t} := by
  classical
  have hb := bad_cover_card F
  have htot := Fintype.card_subtype_compl (covers F)
  rw [Fintype.card_fun] at htot
  have hcard : Fintype.card {t : E→A // covers F t}≤Fintype.card (E→A) :=
    Fintype.card_le_of_injective Subtype.val Subtype.val_injective
  rw [Fintype.card_fun] at hcard
  omega

omit [DecidableEq Q] in
theorem universal_cover_exists (F : Q→E→A)
    (h : Fintype.card Q*(Fintype.card A-1)^Fintype.card E<
       Fintype.card A^Fintype.card E) :
    ∃ t : E→A,covers F t := by
  have hh := good_cover_card F
  have hpos : 0<Fintype.card {t : E→A // covers F t} := by omega
  obtain ⟨v⟩ := Fintype.card_pos_iff.1 hpos
  exact ⟨v.val,v.property⟩

end General
section Group
variable (G : Type*) [Fintype G] [AddCommGroup G] [DecidableEq G]

abbrev Labels (m n : ℕ) := (Fin m→G)×(Fin n→G)×(G×G)
abbrev Table (m n : ℕ) := Fin m×Fin n→G×G

def requested (m n : ℕ) (q : Labels G m n) (e : Fin m×Fin n) : G×G :=
  (q.2.2.1-q.1 e.1,q.2.2.2-q.2.1 e.2)

def universalTable (m n : ℕ) (t : Table G m n) : Prop :=
  ∀ (x : Fin m→G) (y : Fin n→G) (u v : G), ∃ i j,
    x i+(t (i,j)).1=u ∧ y j+(t (i,j)).2=v

instance universalTable_decidable (m n : ℕ) : DecidablePred (universalTable G m n) :=
  fun t=>by unfold universalTable; infer_instance

omit [Fintype G] [DecidableEq G] in
theorem requested_iff (m n : ℕ) (q : Labels G m n) (e : Fin m×Fin n) (t : Table G m n) :
    t e=requested G m n q e ↔ q.1 e.1+(t e).1=q.2.2.1 ∧ q.2.1 e.2+(t e).2=q.2.2.2 := by
  unfold requested
  constructor
  · intro h
    rw [h]
    constructor <;> simp [sub_eq_add_neg,add_left_comm]
  · intro h
    apply Prod.ext
    · change (t e).1=q.2.2.1-q.1 e.1
      rw [← h.1]; abel
    · change (t e).2=q.2.2.2-q.2.1 e.2
      rw [← h.2]; abel

omit [Fintype G] [DecidableEq G] in
theorem cover_iff_universal (m n : ℕ) (t : Table G m n) :
    covers (requested G m n) t ↔ universalTable G m n t := by
  constructor
  · intro h x y u v
    obtain ⟨e,he⟩ := h (x,y,u,v)
    exact ⟨e.1,e.2,(requested_iff G m n _ _ _).1 he⟩
  · intro h q
    obtain ⟨i,j,hi,hj⟩ := h q.1 q.2.1 q.2.2.1 q.2.2.2
    exact ⟨(i,j),(requested_iff G m n q (i,j) t).2 ⟨hi,hj⟩⟩

omit [AddCommGroup G] [DecidableEq G] in
theorem query_card (m n : ℕ) :
    Fintype.card (Labels G m n)=Fintype.card G^(m+n+2) := by
  simp only [Labels,Fintype.card_prod,Fintype.card_fun,Fintype.card_fin]
  rw [pow_add,pow_add,pow_two]
  ac_rfl

omit [AddCommGroup G] [DecidableEq G] in
theorem table_card (m n : ℕ) :
    Fintype.card (Table G m n)=(Fintype.card G^2)^(m*n) := by
  simp only [Table,Fintype.card_fun,Fintype.card_prod,Fintype.card_fin,pow_two]

theorem universal_table_count (m n : ℕ) :
    (Fintype.card G^2)^(m*n)-Fintype.card G^(m+n+2)*(Fintype.card G^2-1)^(m*n)≤
      Fintype.card {t : Table G m n // universalTable G m n t} := by
  classical
  let eqv : {t : Table G m n // covers (requested G m n) t}≃{t : Table G m n // universalTable G m n t} :=
    {toFun := fun t=>⟨t.val,(cover_iff_universal G m n t.val).1 t.property⟩
     invFun := fun t=>⟨t.val,(cover_iff_universal G m n t.val).2 t.property⟩
     left_inv := fun _=>rfl
     right_inv := fun _=>rfl}
  have h := good_cover_card (requested G m n)
  rw [Fintype.card_congr eqv,query_card G m n] at h
  simpa only [Fintype.card_prod,Fintype.card_fin,pow_two] using h

theorem universal_table_exists (m n : ℕ)
    (h : Fintype.card G^(m+n+2)*(Fintype.card G^2-1)^(m*n)<
      (Fintype.card G^2)^(m*n)) :
    ∃ t : Table G m n,universalTable G m n t := by
  have hcard := universal_table_count G m n
  have hpos : 0<Fintype.card {t : Table G m n // universalTable G m n t} := by omega
  obtain ⟨t⟩ := Fintype.card_pos_iff.1 hpos
  exact ⟨t.val,t.property⟩

theorem square_table_exists (m : ℕ)
    (h : Fintype.card G^(2*m+2)*(Fintype.card G^2-1)^(m^2)<
      (Fintype.card G^2)^(m^2)) :
    ∃ t : Table G m m,universalTable G m m t := by
  apply universal_table_exists G m m
  simpa only [two_mul,pow_two] using h

omit [Fintype G] [AddCommGroup G] [DecidableEq G] in
theorem universal_square_card_parameter (q : ℕ) (hq : 0<q) :
    ∃ m>0,q^(2*m+2)*(q^2-1)^(m^2)<(q^2)^(m^2) := by
  let Q := (q:ℝ)
  have hQ : 0<Q := by dsimp [Q]; exact_mod_cast hq
  have hQ1 : 1≤Q := by dsimp [Q]; exact_mod_cast (show 1≤q by omega)
  let r := (Q^2-1)/Q^2
  have hr0 : 0≤r := div_nonneg (by nlinarith) (sq_nonneg Q)
  have hr1 : r<1 := (div_lt_iff₀ (sq_pos_of_pos hQ)).2 (by linarith)
  have h₁ := (tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1).eventually_lt_const
    (show 0<1/(2*Q^2) by positivity)
  have h₂ := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ)≤1/2)
    (by norm_num : (1:ℝ)/2<1)).eventually_lt_const (show 0<1/Q^2 by positivity)
  obtain ⟨m,hm⟩ := ((h₁.and h₂).and (Filter.eventually_ge_atTop (1:ℕ))).exists
  have hm1 := hm.1.1
  have hm2 := hm.1.2
  have hm3 := hm.2
  refine ⟨m,by omega,?_⟩
  have hmr : Q^2*r^m<1/2 := by
    have h := (lt_div_iff₀ (show 0<2*Q^2 by positivity)).1 hm1
    nlinarith
  have hmp := pow_le_pow_left₀ (mul_nonneg (sq_nonneg Q) (pow_nonneg hr0 _)) hmr.le m
  have hlast : Q^2*(1/2:ℝ)^m<1 := by
    have h := (lt_div_iff₀ (sq_pos_of_pos hQ)).1 hm2
    nlinarith
  have hmid : Q^(2*m+2)*r^(m^2)<1 := by
    calc
      _ = Q^2*(Q^2*r^m)^m := by rw [show m^2=m*m by ring,pow_mul r m m,pow_add Q (2*m) 2,pow_mul Q 2 m,mul_pow]; ring
      _ ≤ Q^2*(1/2:ℝ)^m := mul_le_mul_of_nonneg_left hmp (sq_nonneg _)
      _ < _ := hlast
  dsimp [r] at hmid
  rw [div_pow] at hmid
  have hdiv : 0<(Q^2)^(m^2) := pow_pos (sq_pos_of_pos hQ) _
  rw [← mul_div_assoc] at hmid
  have hfinal := (div_lt_iff₀ hdiv).1 hmid
  rw [one_mul] at hfinal
  have hq2 : 1≤q^2 := by nlinarith
  have hc : ((q^2-1:ℕ):ℝ)=Q^2-1 := by simp [Nat.cast_sub hq2,Q]
  apply (Nat.cast_lt (α:=ℝ)).1
  push_cast
  rw [hc]
  exact hfinal

theorem universal_square_table (G : Type*) [Fintype G] [AddCommGroup G] [DecidableEq G] :
    ∃ m>0,∃ t : Table G m m,universalTable G m m t := by
  obtain ⟨m,hm,hineq⟩ := universal_square_card_parameter (Fintype.card G) Fintype.card_pos
  exact ⟨m,hm,square_table_exists G m hineq⟩

end Group

section Valuation
def ExactVal (p : ℤ) (e : ℕ) (z : ℤ) : Prop :=
  ∃ k : ℤ,z=p^e*k ∧ ¬p∣k

theorem exactVal_dvd (p : ℤ) (e : ℕ) (z : ℤ) (h : ExactVal p e z) : p^e∣z := by
  obtain ⟨k,hk,_⟩ := h
  exact ⟨k,hk⟩

theorem exactVal_not_next (p : ℤ) (e : ℕ) (z : ℤ) (hp : p≠0) (h : ExactVal p e z) :
    ¬p^(e+1)∣z := by
  obtain ⟨k,hk,hk0⟩ := h
  intro he
  obtain ⟨l,hl⟩ := he
  have hh : p^e*k=p^e*(p*l) := by rw [← hk,hl,pow_succ]; ring
  exact hk0 ⟨l,mul_left_cancel₀ (pow_ne_zero _ hp) hh⟩

theorem exactVal_of_dvd_not_next (p : ℤ) (e : ℕ) (z : ℤ)
    (h : p^e∣z) (hn : ¬p^(e+1)∣z) : ExactVal p e z := by
  obtain ⟨k,hk⟩ := h
  refine ⟨k,hk,?_⟩
  intro hd
  obtain ⟨l,hl⟩ := hd
  exact hn ⟨l,by rw [hk,hl,pow_succ]; ring⟩

theorem exactVal_neg (p : ℤ) (e : ℕ) (z : ℤ) (h : ExactVal p e z) : ExactVal p e (-z) := by
  obtain ⟨k,hk,hk0⟩ := h
  refine ⟨-k,by rw [hk]; ring,?_⟩
  intro hd
  obtain ⟨l,hl⟩ := hd
  exact hk0 ⟨-l,by linarith only [hl]⟩

theorem exactVal_add_high (p : ℤ) (e : ℕ) (x y : ℤ) (hx : ExactVal p e x)
    (hy : p^(e+1)∣y) : ExactVal p e (x+y) := by
  obtain ⟨k,hk,hn⟩ := hx
  obtain ⟨l,hl⟩ := hy
  refine ⟨k+p*l,by rw [hk,hl,pow_succ]; ring,?_⟩
  intro hh
  exact hn (by convert dvd_sub hh (dvd_mul_right p l) using 1; ring)

theorem exactVal_congr (p : ℤ) (e : ℕ) (x y : ℤ) (hx : ExactVal p e x)
    (hy : p^(e+1)∣y-x) : ExactVal p e y := by
  have h := exactVal_add_high p e x (y-x) hx hy
  convert h using 1; ring

theorem exactVal_mul (p : ℤ) (e f : ℕ) (x y : ℤ) (hp : Prime p)
    (hx : ExactVal p e x) (hy : ExactVal p f y) : ExactVal p (e+f) (x*y) := by
  obtain ⟨k,hk,hk0⟩ := hx
  obtain ⟨l,hl,hl0⟩ := hy
  refine ⟨k*l,by rw [hk,hl,pow_add]; ring,?_⟩
  intro h
  exact (hp.dvd_or_dvd h).elim hk0 hl0

theorem exactVal_prime_power (p : ℤ) (e : ℕ) (hp : Prime p) : ExactVal p e (p^e) :=
  ⟨1,by ring,hp.not_dvd_one⟩

theorem exactVal_scaled_unit (p : ℤ) (e : ℕ) (N D : ℤ) (hp : Prime p) (hN : ¬p∣N)
    (hD : ExactVal p e D) : ExactVal p e (N*D) := by
  have h0 : ExactVal p 0 N := ⟨N,by simp,hN⟩
  simpa only [zero_add] using exactVal_mul p 0 e N D hp h0 hD

theorem exactVal_higher_dvd (p : ℤ) (e f : ℕ) (x : ℤ) (h : e≤f) (hx : ExactVal p f x) :
    p^e∣x := by
  obtain ⟨k,hk,_⟩ := hx
  refine ⟨p^(f-e)*k,?_⟩
  rw [hk,← mul_assoc,← pow_add,Nat.add_sub_cancel' h]

theorem left_private_switch (p N L R X : ℤ) (j : ℕ) (hp : Prime p) (hN : ¬p∣N)
    (hD : ExactVal p 1 (R-L)) (hj : 2≤j)
    (hX : p^(j+1)∣X-(N*L+p^j)) :
    ExactVal p j (X-N*L) ∧ ExactVal p 1 (N*R-X) := by
  have hA : ExactVal p j (X-N*L) := exactVal_congr p j (p^j) (X-N*L) (exactVal_prime_power p j hp)
    (by convert hX using 1; ring)
  have hB0 := exactVal_scaled_unit p 1 N (R-L) hp hN hD
  have hdiv : p^(1+1)∣ -(X-N*L) := exactVal_higher_dvd p 2 j _ hj (exactVal_neg p j _ hA)
  have hB := exactVal_add_high p 1 (N*(R-L)) (-(X-N*L)) hB0 hdiv
  exact ⟨hA,by convert hB using 1; ring⟩

theorem right_private_switch (p N L R X : ℤ) (j : ℕ) (hp : Prime p) (hN : ¬p∣N)
    (hD : ExactVal p 1 (R-L)) (hj : 2≤j)
    (hX : p^(j+1)∣X-(N*R+p^j)) :
    ExactVal p 1 (X-N*L) ∧ ExactVal p j (N*R-X) := by
  have hB' : ExactVal p j (X-N*R) := exactVal_congr p j (p^j) (X-N*R) (exactVal_prime_power p j hp)
    (by convert hX using 1; ring)
  have hB : ExactVal p j (N*R-X) := by convert exactVal_neg p j _ hB' using 1; ring
  have hA0 := exactVal_scaled_unit p 1 N (R-L) hp hN hD
  have hdiv : p^(1+1)∣X-N*R := exactVal_higher_dvd p 2 j _ hj hB'
  have hA := exactVal_add_high p 1 (N*(R-L)) (X-N*R) hA0 hdiv
  exact ⟨by convert hA using 1; ring,hB⟩

theorem baseline_private_switch (p N L R : ℤ) (e : ℕ) (hp : Prime p) (hp2 : ¬p∣(2:ℤ))
    (hD : ExactVal p e (R-L)) :
    ∃ X0 : ℤ,∀ X : ℤ,p^(e+1)∣X-X0→ExactVal p e (X-N*L) ∧ ExactVal p e (N*R-X) := by
  obtain ⟨k,hk,hk0⟩ := hD
  have ht : ∃ t : ℤ,¬p∣t ∧ ¬p∣N*k-t := by
    by_cases h : p∣N*k-1
    · refine ⟨2,hp2,?_⟩
      intro h2
      exact hp.not_dvd_one (by convert dvd_sub h h2 using 1; ring)
    · exact ⟨1,hp.not_dvd_one,h⟩
  obtain ⟨t,ht1,ht2⟩ := ht
  let X0 := N*L+p^e*t
  have hA : ExactVal p e (X0-N*L) := ⟨t,by dsimp [X0]; ring,ht1⟩
  have hB : ExactVal p e (N*R-X0) := ⟨N*k-t,by
    have hh := congrArg (fun z:ℤ=>N*z) hk
    dsimp [X0]; nlinarith only [hh],ht2⟩
  refine ⟨X0,?_⟩
  intro X hX
  exact ⟨exactVal_congr p e (X0-N*L) (X-N*L) hA (by convert hX using 1; ring),
    exactVal_congr p e (N*R-X0) (N*R-X) hB (by convert dvd_neg.mpr hX using 1; ring)⟩

end Valuation

section CRT
open Function
theorem finite_nat_crt {I : Type*} (S : Finset I) (m r : I→ℕ)
    (hm : ∀ i∈S,0<m i) (hc : ∀ i∈S,∀ j∈S,i≠j→Nat.Coprime (m i) (m j)) :
    ∃ X<∏ i∈S,m i, ∀ i∈S,X≡r i [MOD m i] := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨0,by simp,by simp⟩
  | insert i S hi ih =>
    have hSpos : ∀ j∈S,0<m j := fun j hj=>hm j (Finset.mem_insert_of_mem hj)
    have hScop : ∀ j∈S,∀ k∈S,j≠k→Nat.Coprime (m j) (m k) :=
      fun j hj k hk hne=>hc j (Finset.mem_insert_of_mem hj) k (Finset.mem_insert_of_mem hk) hne
    obtain ⟨Y,hY,hYr⟩ := ih hSpos hScop
    have hcop : Nat.Coprime (m i) (∏ j∈S,m j) := Nat.Coprime.prod_right
      (fun j hj=>hc i (Finset.mem_insert_self _ _) j (Finset.mem_insert_of_mem hj) (by intro h; subst j; exact hi hj))
    let X := Nat.chineseRemainder hcop (r i) Y
    refine ⟨X.val,?_,?_⟩
    · rw [Finset.prod_insert hi]
      exact Nat.chineseRemainder_lt_mul hcop _ _ (hm i (Finset.mem_insert_self _ _)).ne'
        (Finset.prod_ne_zero_iff.2 (fun j hj=>(hSpos j hj).ne'))
    · intro j hj
      rcases Finset.mem_insert.1 hj with rfl|hj
      · exact X.property.1
      · exact (X.property.2.of_dvd (Finset.dvd_prod_of_mem m hj)).trans (hYr j hj)

theorem finite_integer_crt {I : Type*} (S : Finset I) (m : I→ℕ) (r : I→ℤ)
    (hm : ∀ i∈S,0<m i) (hc : ∀ i∈S,∀ j∈S,i≠j→Nat.Coprime (m i) (m j)) :
    ∃ X : ℕ,X<∏ i∈S,m i ∧ ∀ i∈S,(m i:ℤ)∣(X:ℤ)-r i := by
  let a : I→ℕ := fun i=>(r i % (m i:ℤ)).toNat
  have ha : ∀ i∈S, (a i:ℤ)=r i % (m i:ℤ) := by
    intro i hi
    dsimp [a]
    exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast (hm i hi).ne'))
  obtain ⟨X,hX,h⟩ := finite_nat_crt S m a hm hc
  refine ⟨X,hX,?_⟩
  intro i hi
  have h1 : (X:ℤ)≡(a i:ℤ) [ZMOD (m i:ℤ)] := Int.natCast_modEq_iff.2 (h i hi)
  have h2 : (a i:ℤ)≡r i [ZMOD (m i:ℤ)] := by
    rw [ha i hi]
    change r i % ↑(m i) % ↑(m i)=r i % ↑(m i)
    exact Int.emod_emod _ _
  exact (h1.trans h2).symm.dvd

theorem prime_power_crt {I : Type*} (S : Finset I) (p e : I→ℕ) (r : I→ℤ)
    (hp : ∀ i∈S,Nat.Prime (p i)) (hneq : ∀ i∈S,∀ j∈S,i≠j→p i≠p j) :
    ∃ X : ℕ,X<∏ i∈S,(p i)^(e i) ∧ ∀ i∈S,(p i:ℤ)^(e i)∣(X:ℤ)-r i := by
  have hm : ∀ i∈S,0<(p i)^(e i) := fun i hi=>pow_pos (hp i hi).pos _
  have hc : ∀ i∈S,∀ j∈S,i≠j→Nat.Coprime (p i ^ e i) (p j ^ e j) := by
    intro i hi j hj hij
    have hbase : Nat.Coprime (p i) (p j) := (hp i hi).coprime_iff_not_dvd.mpr (fun hd=>
      hneq i hi j hj hij ((Nat.dvd_prime (hp j hj)).1 hd |>.resolve_left (hp i hi).ne_one))
    exact hbase.pow _ _
  obtain ⟨X,hX,h⟩ := finite_integer_crt S (fun i=>p i^e i) r hm hc
  refine ⟨X,hX,?_⟩
  intro i hi
  exact_mod_cast h i hi

inductive SwitchChoice where
  | baseline (e : ℕ)
  | left (j : ℕ)
  | right (j : ℕ)

def SwitchChoice.modulusExp : SwitchChoice→ℕ
  | .baseline e => e+1
  | .left j => j+1
  | .right j => j+1

def SwitchChoice.denominatorExp : SwitchChoice→ℕ
  | .baseline e => e
  | .left _ => 1
  | .right _ => 1

def SwitchChoice.valid (p N : ℤ) : SwitchChoice→Prop
  | .baseline _ => True
  | .left j => 2≤j ∧ ¬p∣N
  | .right j => 2≤j ∧ ¬p∣N

def SwitchChoice.output (p A B : ℤ) : SwitchChoice→Prop
  | .baseline e => ExactVal p e A ∧ ExactVal p e B
  | .left j => ExactVal p j A ∧ ExactVal p 1 B
  | .right j => ExactVal p 1 A ∧ ExactVal p j B

theorem switch_choice_realized (s : SwitchChoice) (p N L R : ℤ) (hp : Prime p) (hp2 : ¬p∣(2:ℤ))
    (hD : ExactVal p s.denominatorExp (R-L)) (hs : s.valid p N) :
    ∃ X0 : ℤ,∀ X : ℤ,p^s.modulusExp∣X-X0→s.output p (X-N*L) (N*R-X) := by
  cases s with
  | baseline e => exact baseline_private_switch p N L R e hp hp2 hD
  | left j => exact ⟨N*L+p^j,fun X hx=>left_private_switch p N L R X j hp hs.2 hD hs.1 hx⟩
  | right j => exact ⟨N*R+p^j,fun X hx=>right_private_switch p N L R X j hp hs.2 hD hs.1 hx⟩

theorem all_private_switches_crt {I : Type*} (S : Finset I) (p : I→ℕ)
    (s : I→SwitchChoice) (N : ℤ) (L R : I→ℤ)
    (hp : ∀ i∈S,Nat.Prime (p i) ∧ 3≤p i)
    (hneq : ∀ i∈S,∀ j∈S,i≠j→p i≠p j)
    (hD : ∀ i∈S,ExactVal (p i:ℤ) (s i).denominatorExp (R i-L i))
    (hs : ∀ i∈S,(s i).valid (p i:ℤ) N) :
    ∃ X0 : ℕ,X0<∏ i∈S,p i^(s i).modulusExp ∧
      ∀ X : ℤ,((∏ i∈S,p i^(s i).modulusExp:ℕ):ℤ)∣X-(X0:ℤ) →
        ∀ i∈S,(s i).output (p i:ℤ) (X-N*L i) (N*R i-X) := by
  classical
  have hr : ∀ i∈S,∃ X0 : ℤ,∀ X : ℤ,(p i:ℤ)^(s i).modulusExp∣X-X0→(s i).output (p i:ℤ) (X-N*L i) (N*R i-X) := by
    intro i hi
    have hpi : Prime (p i:ℤ) := Int.prime_iff_natAbs_prime.2 (by simpa using (hp i hi).1)
    have hp2 : ¬(p i:ℤ)∣(2:ℤ) := by
      intro h
      have h' : p i∣2 := Int.natCast_dvd_natCast.1 h
      have hle := Nat.le_of_dvd (by decide : 0<2) h'
      linarith [(hp i hi).2]
    exact switch_choice_realized (s i) _ N (L i) (R i) hpi hp2 (hD i hi) (hs i hi)
  let r : I→ℤ := fun i=>if hi : i∈S then Classical.choose (hr i hi) else 0
  obtain ⟨X0,hX0,hX⟩ := prime_power_crt S p (fun i=>(s i).modulusExp) r (fun i hi=>(hp i hi).1) hneq
  refine ⟨X0,hX0,?_⟩
  intro X hX' i hi
  have hdvd : (p i:ℤ)^(s i).modulusExp∣((∏ i∈S,p i^(s i).modulusExp:ℕ):ℤ) := by
    exact_mod_cast Finset.dvd_prod_of_mem (fun i=>p i^(s i).modulusExp) hi
  have hsum := dvd_add (hdvd.trans hX') (hX i hi)
  have hreq : (p i:ℤ)^(s i).modulusExp∣X-r i := by convert hsum using 1; ring
  have hri : r i=Classical.choose (hr i hi) := dif_pos hi
  rw [hri] at hreq
  exact Classical.choose_spec (hr i hi) X hreq

end CRT

section AdditiveLabels
variable {G : Type*} [AddCommGroup G]

def CoprimeAdditive (f : ℕ→G) : Prop :=
  ∀ a b,0<a→0<b→Nat.Coprime a b→f (a*b)=f a+f b

theorem coprime_label_one (f : ℕ→G) (hf : CoprimeAdditive f) : f 1=0 := by
  have h := hf 1 1 (by decide) (by decide) (by decide)
  simpa using (add_left_cancel (show f 1+f 1=f 1+0 by simpa using h.symm))

theorem coprime_label_prime_product (f : ℕ→G) (hf : CoprimeAdditive f)
    (S : Finset ℕ) (e : ℕ→ℕ) (hS : ∀ p∈S,Nat.Prime p) :
    f (∏ p∈S,p^(e p))=∑ p∈S,f (p^(e p)) := by
  classical
  induction S using Finset.induction_on with
  | empty => simpa only [Finset.prod_empty,Finset.sum_empty] using coprime_label_one f hf
  | insert p S hpS ih =>
    have hp := hS p (Finset.mem_insert_self _ _)
    have hS' : ∀ q∈S,Nat.Prime q := fun q hq=>hS q (Finset.mem_insert_of_mem hq)
    have hcop : Nat.Coprime (p^e p) (∏ q∈S,q^e q) := Nat.Coprime.prod_right (fun q hq=>by
      have hbase : Nat.Coprime p q := hp.coprime_iff_not_dvd.2 (fun hd=>by
        rcases (Nat.dvd_prime (hS' q hq)).1 hd with h|h
        · exact hp.ne_one h
        · subst q; exact hpS hq)
      exact hbase.pow _ _)
    have hpos : 0<∏ q∈S,q^e q := Nat.pos_of_ne_zero (Finset.prod_ne_zero_iff.2 (fun q hq=>pow_ne_zero _ (hS' q hq).ne_zero))
    rw [Finset.prod_insert hpS,Finset.sum_insert hpS,hf _ _ (pow_pos hp.pos _) hpos hcop,ih hS']

theorem label_factorization_sum (f : ℕ→G) (hf : CoprimeAdditive f) (n : ℕ)
    (hn : 0<n) (S : Finset ℕ) (hS : ∀ p∈S,Nat.Prime p) (hsub : n.primeFactors⊆S) :
    f n=∑ p∈S,f (p^n.factorization p) := by
  have hprod : ∏ p∈n.primeFactors,p^n.factorization p=n := Nat.prod_factorization_pow_eq_self hn.ne'
  have hprod' : ∏ p∈n.primeFactors,p^n.factorization p=∏ p∈S,p^n.factorization p := by
    apply Finset.prod_subset hsub
    intro p hp hn
    have hn' : n.factorization p=0 := by
      by_contra h; exact hn (Finsupp.mem_support_iff.2 h : p∈n.factorization.support)
    rw [hn',pow_zero]
  calc
    f n=f (∏ p∈S,p^n.factorization p) := congrArg f (hprod.symm.trans hprod')
    _ = _ := coprime_label_prime_product f hf S (fun p=>n.factorization p) hS

theorem label_divisor_shift (f : ℕ→G) (hf : CoprimeAdditive f) (n d : ℕ)
    (hn : 0<n) (hd : 0<d) (hdiv : d∣n) :
    f (n/d)=f n+∑ p∈d.primeFactors,(f (p^(n.factorization p-d.factorization p))-f (p^n.factorization p)) := by
  classical
  have hnd : 0<n/d := Nat.div_pos (Nat.le_of_dvd hn hdiv) hd
  have hpr : ∀ p∈n.primeFactors,Nat.Prime p := fun p hp=>Nat.prime_of_mem_primeFactors hp
  have hsub : (n/d).primeFactors⊆n.primeFactors := by
    intro p hp
    obtain ⟨hprime,hpdiv,_⟩ := Nat.mem_primeFactors.1 hp
    exact Nat.mem_primeFactors.2 ⟨hprime,hpdiv.trans (Nat.div_dvd_of_dvd hdiv),hn.ne'⟩
  have hdsub : d.primeFactors⊆n.primeFactors := by
    intro p hp
    obtain ⟨hprime,hpdiv,_⟩ := Nat.mem_primeFactors.1 hp
    exact Nat.mem_primeFactors.2 ⟨hprime,hpdiv.trans hdiv,hn.ne'⟩
  have h1 := label_factorization_sum f hf n hn n.primeFactors hpr (Finset.Subset.refl _)
  have h2 := label_factorization_sum f hf (n/d) hnd n.primeFactors hpr hsub
  rw [Nat.factorization_div hdiv] at h2
  simp only [Finsupp.tsub_apply] at h2
  have hsum : ∑ p∈d.primeFactors,(f (p^(n.factorization p-d.factorization p))-f (p^n.factorization p))=
      ∑ p∈n.primeFactors,(f (p^(n.factorization p-d.factorization p))-f (p^n.factorization p)) := by
    apply Finset.sum_subset hdsub
    intro p hp hpd
    have hzero : d.factorization p=0 := by
      by_contra hh
      exact hpd (Finsupp.mem_support_iff.2 hh : p∈d.factorization.support)
    simp [hzero]
  rw [hsum,Finset.sum_sub_distrib,← h2,← h1]
  abel

theorem exactVal_factorization (p n e : ℕ) (hp : Nat.Prime p) (hn : 0<n)
    (h : ExactVal (p:ℤ) e (n:ℤ)) : n.factorization p=e := by
  have hpow : p^e∣n := by exact_mod_cast exactVal_dvd (p:ℤ) e (n:ℤ) h
  have hnot : ¬p^(e+1)∣n := by
    intro hh
    exact exactVal_not_next (p:ℤ) e (n:ℤ) (by exact_mod_cast hp.ne_zero) h (by exact_mod_cast hh)
  have hle := (hp.pow_dvd_iff_le_factorization hn.ne').1 hpow
  by_contra hne
  have hlt : e+1≤n.factorization p := by omega
  exact hnot ((hp.pow_dvd_iff_le_factorization hn.ne').2 hlt)

def primeDefect (f : ℕ→G) (p j : ℕ) : G := f p+f (p^(j-1))-f (p^j)

theorem prime_division_label_shift (f : ℕ→G) (hf : CoprimeAdditive f) (p n j : ℕ)
    (hp : Nat.Prime p) (hn : 0<n) (hj : 1≤j) (hval : ExactVal (p:ℤ) j (n:ℤ)) :
    f (n/p)-f n= -f p+primeDefect f p j := by
  have hfac := exactVal_factorization p n j hp hn hval
  have hpdiv : p∣n := by
    have h : p^1∣n := (hp.pow_dvd_iff_le_factorization hn.ne').2 (hfac ▸ hj)
    simpa only [pow_one] using h
  have hshift := label_divisor_shift f hf n p hn hp.pos hpdiv
  have hps : p.primeFactors={p} := by ext q; simp [hp]
  rw [hps,Finset.sum_singleton,hfac,hp.factorization,Finsupp.single_eq_same] at hshift
  rw [hshift]
  unfold primeDefect
  abel

theorem baseline_prime_label_shift (f : ℕ→G) (hf : CoprimeAdditive f) (p n : ℕ)
    (hp : Nat.Prime p) (hn : 0<n) (hval : ExactVal (p:ℤ) 1 (n:ℤ)) :
    f (n/p)-f n= -f p := by
  rw [prime_division_label_shift f hf p n 1 hp hn (by decide) hval]
  unfold primeDefect
  simp [coprime_label_one f hf]

end AdditiveLabels

section Weighted
variable {G : Type*} [AddCommGroup G]

def edgeSolution (c d N : ℤ) {m n : ℕ} (L : Fin m→ℤ) (R : Fin n→ℤ)
    (X : ℤ) (e : Fin m×Fin n) : ℤ×ℤ :=
  ((X-N*L e.1)/(c*(R e.2-L e.1)),(N*R e.2-X)/(d*(R e.2-L e.1)))

theorem edge_solution_positive_sum (c d N : ℤ) {m n : ℕ} (L : Fin m→ℤ) (R : Fin n→ℤ)
    (X : ℤ) (e : Fin m×Fin n) (hc : 0<c) (hd : 0<d)
    (hD : L e.1<R e.2) (hA : N*L e.1<X) (hB : X<N*R e.2)
    (ha : c*(R e.2-L e.1)∣X-N*L e.1) (hb : d*(R e.2-L e.1)∣N*R e.2-X) :
    0<(edgeSolution c d N L R X e).1 ∧ 0<(edgeSolution c d N L R X e).2 ∧
      c*(edgeSolution c d N L R X e).1+d*(edgeSolution c d N L R X e).2=N := by
  let D := R e.2-L e.1
  have hDp : 0<D := sub_pos.2 hD
  let a := (edgeSolution c d N L R X e).1
  let b := (edgeSolution c d N L R X e).2
  have hap : 0<a := Int.ediv_pos_of_pos_of_dvd (sub_pos.2 hA) (mul_nonneg hc.le hDp.le) ha
  have hbp : 0<b := Int.ediv_pos_of_pos_of_dvd (sub_pos.2 hB) (mul_nonneg hd.le hDp.le) hb
  have h1 : a*(c*D)=X-N*L e.1 := Int.ediv_mul_cancel ha
  have h2 : b*(d*D)=N*R e.2-X := Int.ediv_mul_cancel hb
  have hh : (c*a+d*b)*D=N*D := by dsimp [D] at *; nlinarith only [h1,h2]
  exact ⟨hap,hbp,mul_right_cancel₀ hDp.ne' hh⟩

theorem edge_solution_injective_x (c d N : ℤ) {m n : ℕ} (L : Fin m→ℤ) (R : Fin n→ℤ)
    (X Y : ℤ) (e : Fin m×Fin n)
    (hx : c*(R e.2-L e.1)∣X-N*L e.1) (hy : c*(R e.2-L e.1)∣Y-N*L e.1)
    (he : edgeSolution c d N L R X e=edgeSolution c d N L R Y e) : X=Y := by
  have h1 : (edgeSolution c d N L R X e).1*(c*(R e.2-L e.1))=X-N*L e.1 := Int.ediv_mul_cancel hx
  have h2 : (edgeSolution c d N L R Y e).1*(c*(R e.2-L e.1))=Y-N*L e.1 := Int.ediv_mul_cancel hy
  rw [he] at h1
  linarith

theorem weighted_incidence_transfer {m n : ℕ} (t : Table G m n) (ht : universalTable G m n t)
    (f : ℕ→G) (c d N : ℤ) (hc : 0<c) (hd : 0<d)
    (L : Fin m→ℤ) (R : Fin n→ℤ) (S : Finset ℤ) (u v : G)
    (hD : ∀ i j,L i<R j)
    (hgap : ∀ X∈S, (∀ i,N*L i<X) ∧ (∀ j,X<N*R j))
    (hdiv : ∀ X∈S,∀ e : Fin m×Fin n,
      c*(R e.2-L e.1)∣X-N*L e.1 ∧ d*(R e.2-L e.1)∣N*R e.2-X)
    (hshift : ∀ X∈S,∀ e : Fin m×Fin n,
      f ((edgeSolution c d N L R X e).1.toNat)=f (X-N*L e.1).toNat+(t e).1 ∧
      f ((edgeSolution c d N L R X e).2.toNat)=f (N*R e.2-X).toNat+(t e).2) :
    ∃ W : Finset (ℤ×ℤ),S.card≤m*n*W.card ∧
      ∀ a∈W,0<a.1 ∧ 0<a.2 ∧ c*a.1+d*a.2=N ∧ f a.1.toNat=u ∧ f a.2.toNat=v := by
  classical
  let T := {X : ℤ // X∈S}
  have hwit : ∀ X : T,∃ e : Fin m×Fin n,
      f ((edgeSolution c d N L R X.val e).1.toNat)=u ∧
      f ((edgeSolution c d N L R X.val e).2.toNat)=v := by
    intro X
    obtain ⟨i,j,hi,hj⟩ := ht (fun i=>f (X.val-N*L i).toNat) (fun j=>f (N*R j-X.val).toNat) u v
    obtain ⟨hl,hr⟩ := hshift X.val X.property (i,j)
    exact ⟨(i,j),hl.trans hi,hr.trans hj⟩
  choose e he using hwit
  let sol : T→ℤ×ℤ := fun X=>edgeSolution c d N L R X.val (e X)
  let W := S.attach.image sol
  let g : T→(Fin m×Fin n)×(ℤ×ℤ) := fun X=>(e X,sol X)
  have hg : Function.Injective g := by
    intro X Y h
    apply Subtype.ext
    have hedge : e X=e Y := congrArg Prod.fst h
    have hsol : sol X=sol Y := congrArg Prod.snd h
    dsimp [sol] at hsol
    rw [← hedge] at hsol
    exact edge_solution_injective_x c d N L R X.val Y.val (e X)
      (hdiv X.val X.property (e X)).1 (hdiv Y.val Y.property (e X)).1 hsol
  have hmaps : Set.MapsTo g (↑S.attach : Set T) (↑((Finset.univ : Finset (Fin m×Fin n))×ˢW) : Set ((Fin m×Fin n)×(ℤ×ℤ))) := by
    intro X hX
    exact Finset.mem_product.2 ⟨Finset.mem_univ _,Finset.mem_image.2 ⟨X,hX,rfl⟩⟩
  have hcard := Finset.card_le_card_of_injOn g hmaps hg.injOn
  rw [Finset.card_attach,Finset.card_product,Finset.card_univ,Fintype.card_prod,Fintype.card_fin,Fintype.card_fin] at hcard
  refine ⟨W,hcard,?_⟩
  intro a ha
  obtain ⟨X,hX,rfl⟩ := Finset.mem_image.1 ha
  obtain ⟨ha,hb,hs⟩ := edge_solution_positive_sum c d N L R X.val (e X) hc hd (hD _ _)
    ((hgap X.val X.property).1 _) ((hgap X.val X.property).2 _)
    (hdiv X.val X.property (e X)).1 (hdiv X.val X.property (e X)).2
  exact ⟨ha,hb,hs,(he X).1,(he X).2⟩

end Weighted

theorem crt_interval_count (P L U r : ℤ) (hP : 0<P) (hgap : L<U) :
    ∃ S : Finset ℤ, ((U-L:ℤ):ℝ)/(P:ℝ)-1≤(S.card:ℝ) ∧
      ∀ X∈S,L<X ∧ X<U ∧ P∣X-r := by
  classical
  let a := r+P*((L-r)/P+1)
  have hrem := Int.emod_add_mul_ediv (L-r) P
  have hrem0 := Int.emod_nonneg (L-r) hP.ne'
  have hreml := Int.emod_lt_of_pos (L-r) hP
  have ha1 : L<a := by dsimp [a]; nlinarith
  have ha2 : a≤L+P := by dsimp [a]; nlinarith
  let K := ((U-L-1)/P).toNat
  have hK : (K:ℤ)=(U-L-1)/P := Int.toNat_of_nonneg (Int.ediv_nonneg (by omega) hP.le)
  have hK1 : (K:ℤ)*P≤U-L-1 := by rw [hK]; exact Int.ediv_mul_le _ hP.ne'
  have hkrem := Int.emod_add_mul_ediv (U-L-1) P
  have hkreml := Int.emod_lt_of_pos (U-L-1) hP
  have hK2 : U-L≤(K:ℤ)*P+P := by rw [hK]; nlinarith
  let f : ℕ→ℤ := fun k=>a+P*k
  have hinj : Function.Injective f := by
    intro i j hij
    have hh : P*(i:ℤ)=P*(j:ℤ) := by dsimp [f] at hij; linarith
    exact Int.natCast_inj.1 (mul_left_cancel₀ hP.ne' hh)
  let S := (Finset.range K).image f
  have hcard : S.card=K := by rw [Finset.card_image_of_injective _ hinj,Finset.card_range]
  refine ⟨S,?_,?_⟩
  · rw [hcard]
    have hPr : 0<(P:ℝ) := by exact_mod_cast hP
    have hr : ((U:ℝ)-(L:ℝ))≤(K:ℝ)*(P:ℝ)+(P:ℝ) := by exact_mod_cast hK2
    have hh : ((U:ℝ)-(L:ℝ))/(P:ℝ)≤(K:ℝ)+1 := (div_le_iff₀ hPr).2 (by nlinarith)
    push_cast
    linarith
  · intro X hX
    obtain ⟨k,hk,rfl⟩ := Finset.mem_image.1 hX
    have hk0 : 0≤(k:ℤ) := by positivity
    have hkK : (k:ℤ)+1≤(K:ℤ) := by exact_mod_cast (show k+1≤K from Finset.mem_range.1 hk)
    have h1 : L<f k := by dsimp [f]; nlinarith [mul_nonneg hP.le hk0]
    have h2 : f k<U := by
      dsimp [f]
      have hh := mul_le_mul_of_nonneg_right hkK hP.le
      nlinarith only [ha2,hK1,hh]
    exact ⟨h1,h2,⟨(L-r)/P+1+(k:ℤ),by dsimp [f,a]; ring⟩⟩

def SwitchChoice.within (J : ℕ) : SwitchChoice→Prop
  | .baseline _=>True
  | .left j=>j≤J
  | .right j=>j≤J

theorem switch_modulus_bound (s : SwitchChoice) (J : ℕ) (hJ : 1≤J)
    (hden : 1≤s.denominatorExp)
    (hcap : s.within J) :
    s.modulusExp≤(J+1)*s.denominatorExp := by
  cases s with
  | baseline e =>
    change e+1≤(J+1)*e
    change 1≤e at hden
    have h := Nat.mul_le_mul hJ hden
    nlinarith
  | left j => change j+1≤(J+1)*1; change j≤J at hcap; omega
  | right j => change j+1≤(J+1)*1; change j≤J at hcap; omega

theorem crt_modulus_product_bound {I : Type*} (S : Finset I) (p : I→ℕ) (s : I→SwitchChoice) (J : ℕ)
    (hJ : 1≤J) (hp : ∀ i∈S,1≤p i)
    (hden : ∀ i∈S,1≤(s i).denominatorExp)
    (hcap : ∀ i∈S,(s i).within J) :
    ∏ i∈S,p i^(s i).modulusExp≤(∏ i∈S,p i^(s i).denominatorExp)^(J+1) := by
  rw [← Finset.prod_pow]
  apply Finset.prod_le_prod' 
  intro i hi
  rw [← pow_mul,mul_comm ((s i).denominatorExp) (J+1)]
  exact Nat.pow_le_pow_right (hp i hi) (switch_modulus_bound (s i) J hJ (hden i hi) (hcap i hi))

theorem weighted_crt_count {G : Type*} [AddCommGroup G] {m n : ℕ}
    (t : Table G m n) (ht : universalTable G m n t) (f : ℕ→G)
    (c d N : ℤ) (hc : 0<c) (hd : 0<d)
    (L : Fin m→ℤ) (R : Fin n→ℤ) (P low high r : ℤ) (hP : 0<P) (hgap : low<high)
    (hD : ∀ i j,L i<R j)
    (hlow : ∀ i,N*L i≤low) (hhigh : ∀ j,high≤N*R j)
    (hdiv : ∀ X : ℤ,low<X→X<high→P∣X-r→∀ e : Fin m×Fin n,
      c*(R e.2-L e.1)∣X-N*L e.1 ∧ d*(R e.2-L e.1)∣N*R e.2-X)
    (hshift : ∀ X : ℤ,low<X→X<high→P∣X-r→∀ e : Fin m×Fin n,
      f ((edgeSolution c d N L R X e).1.toNat)=f (X-N*L e.1).toNat+(t e).1 ∧
      f ((edgeSolution c d N L R X e).2.toNat)=f (N*R e.2-X).toNat+(t e).2) :
    ∀ u v : G,∃ W : Finset (ℤ×ℤ), ((high-low:ℤ):ℝ)/(P:ℝ)-1≤(m:ℝ)*(n:ℝ)*(W.card:ℝ) ∧
      ∀ a∈W,0<a.1 ∧ 0<a.2 ∧ c*a.1+d*a.2=N ∧ f a.1.toNat=u ∧ f a.2.toNat=v := by
  intro u v
  obtain ⟨S,hcount,hS⟩ := crt_interval_count P low high r hP hgap
  obtain ⟨W,hW,hWS⟩ := weighted_incidence_transfer t ht f c d N hc hd L R S u v hD
    (fun X hX=>⟨fun i=>(hlow i).trans_lt (hS X hX).1,fun j=>(hS X hX).2.1.trans_le (hhigh j)⟩)
    (fun X hX e=>hdiv X (hS X hX).1 (hS X hX).2.1 (hS X hX).2.2 e)
    (fun X hX e=>hshift X (hS X hX).1 (hS X hX).2.1 (hS X hX).2.2 e)
  exact ⟨W,hcount.trans (by exact_mod_cast hW),hWS⟩

end
end GoldbachIncidence

#print axioms GoldbachIncidence.miss_card
#print axioms GoldbachIncidence.not_cover_iff_miss
#print axioms GoldbachIncidence.missesToBad_surj
#print axioms GoldbachIncidence.bad_cover_card
#print axioms GoldbachIncidence.good_cover_card
#print axioms GoldbachIncidence.universal_cover_exists
#print axioms GoldbachIncidence.requested_iff
#print axioms GoldbachIncidence.cover_iff_universal
#print axioms GoldbachIncidence.query_card
#print axioms GoldbachIncidence.table_card
#print axioms GoldbachIncidence.universal_table_count
#print axioms GoldbachIncidence.universal_table_exists
#print axioms GoldbachIncidence.square_table_exists
#print axioms GoldbachIncidence.universal_square_card_parameter
#print axioms GoldbachIncidence.universal_square_table
#print axioms GoldbachIncidence.exactVal_dvd
#print axioms GoldbachIncidence.exactVal_not_next
#print axioms GoldbachIncidence.exactVal_of_dvd_not_next
#print axioms GoldbachIncidence.exactVal_neg
#print axioms GoldbachIncidence.exactVal_add_high
#print axioms GoldbachIncidence.exactVal_congr
#print axioms GoldbachIncidence.exactVal_mul
#print axioms GoldbachIncidence.exactVal_prime_power
#print axioms GoldbachIncidence.exactVal_scaled_unit
#print axioms GoldbachIncidence.exactVal_higher_dvd
#print axioms GoldbachIncidence.left_private_switch
#print axioms GoldbachIncidence.right_private_switch
#print axioms GoldbachIncidence.baseline_private_switch
#print axioms GoldbachIncidence.finite_nat_crt
#print axioms GoldbachIncidence.finite_integer_crt
#print axioms GoldbachIncidence.prime_power_crt
#print axioms GoldbachIncidence.switch_choice_realized
#print axioms GoldbachIncidence.all_private_switches_crt
#print axioms GoldbachIncidence.coprime_label_one
#print axioms GoldbachIncidence.coprime_label_prime_product
#print axioms GoldbachIncidence.label_factorization_sum
#print axioms GoldbachIncidence.label_divisor_shift
#print axioms GoldbachIncidence.exactVal_factorization
#print axioms GoldbachIncidence.prime_division_label_shift
#print axioms GoldbachIncidence.baseline_prime_label_shift
#print axioms GoldbachIncidence.edge_solution_positive_sum
#print axioms GoldbachIncidence.edge_solution_injective_x
#print axioms GoldbachIncidence.weighted_incidence_transfer
#print axioms GoldbachIncidence.crt_interval_count
#print axioms GoldbachIncidence.switch_modulus_bound
#print axioms GoldbachIncidence.crt_modulus_product_bound
#print axioms GoldbachIncidence.weighted_crt_count
