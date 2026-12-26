import KComplete
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.ChineseRemainder
import Mathlib.Data.Nat.PrimeFin
open scoped BigOperators
namespace KCompleteEven
open KComplete
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unnecessarySeqFocus false
set_option linter.unnecessarySimpa false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {S : Type*} [Semigroup S] [Fintype S]
local instance : Fintype (WithOne S) := Fintype.ofEquiv (Option S) (Equiv.refl _)

theorem groupElement_period (x : S) (hx : GroupElement x) :
    ∃ d : ℕ,0<d ∧ (↑x:WithOne S)^(d+1)=(↑x:WithOne S) := by
  obtain ⟨e,y,hee,hex,hxe,hey,hye,hxy,hyx⟩ := hx
  let X : WithOne S := ↑x
  let Y : WithOne S := ↑y
  let E : WithOne S := ↑e
  have hEx : E*X=X := by rw [←WithOne.coe_mul,hex]
  have hYX : Y*X=E := by rw [←WithOne.coe_mul,hyx]
  have hEp : ∀ n : ℕ,E*X^(n+1)=X^(n+1) := by
    intro n; rw [pow_succ',←mul_assoc,hEx]
  have hcancel : ∀ m d : ℕ, X^(m+1)=X^(m+d+1)→X=X^(d+1) := by
    intro m; induction m with
    | zero => intro d h; simpa using h
    | succ m ih =>
      intro d h
      have he : X*(X^(m+1))=X*(X^(m+d+1)) := by
        rw [←pow_succ',←pow_succ']; convert h using 1 <;> congr 1 <;> omega
      have hh := congrArg (fun z=>Y*z) he
      change Y*(X*X^(m+1))=Y*(X*X^(m+d+1)) at hh
      rw [←mul_assoc,←mul_assoc,hYX,hEp,hEp] at hh
      exact ih d hh
  obtain ⟨m,n,hne,heq⟩ := Finite.exists_ne_map_eq_of_infinite (fun k : ℕ=>X^(k+1))
  wlog hm : m<n generalizing m n
  · exact this n m hne.symm heq.symm (by omega)
  refine ⟨n-m,by omega,?_⟩
  symm
  apply hcancel m (n-m)
  convert heq using 1 <;> congr 1 <;> omega

theorem positive_period_shift {M : Type*} [Monoid M] (x : M) (d : ℕ) (h : x^(d+1)=x) :
    ∀ n : ℕ,0<n→x^(d+n)=x^n := by
  intro n hn
  obtain ⟨r,hr⟩ := Nat.exists_eq_succ_of_ne_zero (ne_of_gt hn)
  subst n
  calc
    _ = x^(d+1)*x^r := by rw [←pow_add]; congr 1 <;> omega
    _ = x^(r+1) := by rw [h,pow_succ']

theorem positive_period_multiple {M : Type*} [Monoid M] (x : M) (d : ℕ) (h : x^(d+1)=x) :
    ∀ t : ℕ,x^(d*t+1)=x := by
  intro t
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Nat.mul_succ]
    have he : d*t+d+1=d+(d*t+1) := by omega
    rw [he,positive_period_shift x d h _ (by omega),ih]

theorem uniform_positive_period (h : CompletelyRegular (S:=S)) :
    ∃ E : ℕ,0<E ∧ ∀ x : S,(↑x:WithOne S)^(E+1)=↑x := by
  classical
  choose d hd hperiod using fun x=>groupElement_period x (h x)
  let E := ∏ x : S,d x
  have hE : 0<E := Finset.prod_pos (fun i hi=>hd i)
  refine ⟨E,hE,?_⟩
  intro x
  have he : d x∣E := Finset.dvd_prod_of_mem d (Finset.mem_univ x)
  obtain ⟨t,ht⟩ := he
  rw [ht]
  exact positive_period_multiple (↑x:WithOne S) (d x) (hperiod x) t

theorem positive_modular_inverse (l E : ℕ) (hl : 0<l) (hE : 0<E) (h : Nat.Coprime l E) :
    ∃ r t : ℕ,0<r ∧ l*r=1+E*t := by
  letI : NeZero E := ⟨ne_of_gt hE⟩
  let a : (ZMod E)ˣ := ZMod.unitOfCoprime l h
  let r : ℕ := ((↑a⁻¹ : ZMod E).val)+E
  have hr : 0<r := by dsimp [r]; omega
  have hrCast : (r:ZMod E)=(↑a⁻¹ : ZMod E) := by
    simp [r,ZMod.natCast_zmod_val]
  have hmul : ((l*r:ℕ):ZMod E)=((1:ℕ):ZMod E) := by
    rw [Nat.cast_mul,hrCast,←ZMod.coe_unitOfCoprime l h]
    simpa [a] using Units.mul_inv a
  have hmod : (1:ℕ)≡l*r [MOD E] := ((ZMod.natCast_eq_natCast_iff _ _ _).mp hmul).symm
  have hle : 1≤l*r := Nat.succ_le_of_lt (Nat.mul_pos hl hr)
  obtain ⟨t,ht⟩ := (Nat.modEq_iff_dvd' hle).mp hmod
  exact ⟨r,t,hr,by omega⟩

theorem coprime_power_bijective (E l : ℕ) (hE : 0<E) (hl : 0<l)
    (hperiod : ∀ x : S,(↑x:WithOne S)^(E+1)=↑x) (hc : Nat.Coprime l E) :
    Function.Bijective (fun x : S=>kp x l) := by
  obtain ⟨r,t,hr,he⟩ := positive_modular_inverse l E hl hE hc
  apply Finite.injective_iff_bijective.mp
  intro x y hxy
  have hx : (↑x:WithOne S)^l=(↑y:WithOne S)^l := by
    simpa only [coe_kp _ l hl] using congrArg (fun z : S=>(↑z:WithOne S)) hxy
  have hpow := congrArg (fun z : WithOne S=>z^r) hx
  simp only [←pow_mul] at hpow
  rw [he,add_comm 1 (E*t),positive_period_multiple _ E (hperiod x) t,
    positive_period_multiple _ E (hperiod y) t] at hpow
  exact WithOne.coe_injective hpow

theorem actual_power_map_kcomplete (k E l : ℕ) (hk : 0<k) (hE : 0<E) (hl : 0<l)
    (hperiod : ∀ x : S,(↑x:WithOne S)^(E+1)=↑x)
    (h1 : Nat.Coprime l E) (h2 : Nat.Coprime (1+k*l) E) :
    IsKComplete k (fun x : S=>kp x l) := by
  have hpow : Theta k (fun x : S=>kp x l)=(fun x : S=>kp x (1+k*l)) := by
    ext x
    apply WithOne.coe_injective
    rw [Theta,WithOne.coe_mul,coe_kp _ k hk,coe_kp x l hl,←pow_mul,
      coe_kp x (1+k*l) (by omega),Nat.mul_comm l k,pow_add,pow_one]
  exact ⟨coprime_power_bijective E l hE hl hperiod h1,
    hpow.symm ▸ coprime_power_bijective E (1+k*l) hE (by omega) hperiod h2⟩

theorem even_CRT_residues (k E : ℕ) (hk : Even k) (hE : 0<E) :
    ∃ l : ℕ,0<l ∧ Nat.Coprime l E ∧ Nat.Coprime (1+k*l) E := by
  classical
  let ps := E.primeFactors
  let r : ℕ→ℕ := fun p=>if p∣k+1 then 2 else 1
  have hprime : ∀ p∈ps,Nat.Prime p := fun p hp=>(Nat.mem_primeFactors.mp hp).1
  have hn : ∀ p∈ps,(id p:ℕ)≠0 := fun p hp=>(hprime p hp).ne_zero
  have hpair : Set.Pairwise (↑ps : Set ℕ) (Function.onFun Nat.Coprime id) := by
    intro p hp q hq hne
    exact (Nat.coprime_primes (hprime p hp) (hprime q hq)).mpr hne
  let t := Nat.chineseRemainderOfFinset r id ps hn hpair
  let l := t.val+E
  have hl : 0<l := by dsimp [l]; omega
  have hmod : ∀ p∈ps,l ≡ r p [MOD p] := by
    intro p hp
    have h := t.property p hp
    have hE' : E≡0 [MOD p] := Nat.modEq_zero_iff_dvd.mpr (Nat.mem_primeFactors.mp hp).2.1
    simpa [l] using h.add hE'
  have hresidue : ∀ p∈ps,¬p∣r p ∧ ¬p∣1+k*r p := by
    intro p hp
    have hpr := hprime p hp
    by_cases hdiv : p∣k+1
    · have hneq : p≠2 := by
        intro he; rw [he] at hdiv
        obtain ⟨j,hj⟩ := hk
        omega
      have hn2 : ¬p∣2 := by
        intro h
        exact hneq ((Nat.dvd_prime_two_le Nat.prime_two hpr.two_le).mp h)
      constructor
      · simpa [r,hdiv] using hn2
      · intro hh
        have h2 : p∣1+k*2 := by simpa [r,hdiv] using hh
        have h4 : p∣2*(k+1) := dvd_mul_of_dvd_right hdiv 2
        have hh' : p∣1 := by
          have h := Nat.dvd_sub h4 h2
          convert h using 1 <;> omega
        exact hpr.not_dvd_one hh'
    · constructor
      · simpa [r,hdiv] using hpr.not_dvd_one
      · simpa [r,hdiv,add_comm] using hdiv
  refine ⟨l,hl,?_,?_⟩
  · by_contra h
    obtain ⟨p,hp,hdl,hdE⟩ := Nat.Prime.not_coprime_iff_dvd.mp h
    have hm : p∈ps := Nat.mem_primeFactors.mpr ⟨hp,hdE,ne_of_gt hE⟩
    exact (hresidue p hm).1 ((hmod p hm).dvd_iff (dvd_refl p) |>.mp hdl)
  · by_contra h
    obtain ⟨p,hp,hdl,hdE⟩ := Nat.Prime.not_coprime_iff_dvd.mp h
    have hm : p∈ps := Nat.mem_primeFactors.mpr ⟨hp,hdE,ne_of_gt hE⟩
    have he : 1+k*l ≡ 1+k*r p [MOD p] := (Nat.ModEq.refl 1).add ((Nat.ModEq.refl k).mul (hmod p hm))
    exact (hresidue p hm).2 ((he.dvd_iff (dvd_refl p)).mp hdl)

theorem actual_even_k_complete_regular_sufficiency (k : ℕ) (hk : 2≤k) (heven : Even k)
    (h : CompletelyRegular (S:=S)) : ∃ l : ℕ,0<l ∧ IsKComplete k (fun x : S=>kp x l) := by
  obtain ⟨E,hE,hperiod⟩ := uniform_positive_period h
  obtain ⟨l,hl,h1,h2⟩ := even_CRT_residues k E heven hE
  exact ⟨l,hl,actual_power_map_kcomplete k E l (by omega) hE hl hperiod h1 h2⟩

theorem actual_even_k_classification (k : ℕ) (hk : 2≤k) (heven : Even k) :
    (∃ f : S→S,IsKComplete k f) ↔ CompletelyRegular (S:=S) := by
  constructor
  · rintro ⟨f,hf⟩; exact actual_complete_regular_necessity k hk f hf
  · intro h
    obtain ⟨l,hl,hm⟩ := actual_even_k_complete_regular_sufficiency k hk heven h
    exact ⟨_,hm⟩
end
end KCompleteEven
