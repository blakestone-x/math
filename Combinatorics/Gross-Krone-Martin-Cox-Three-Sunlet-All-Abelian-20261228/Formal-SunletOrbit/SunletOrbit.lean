import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic
open Finset
open scoped BigOperators
namespace SunletOrbit
variable {G K : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G] [Field K] [CharZero K]
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

def d (δ : K) (b : G) : K := if b=0 then δ else 1
def q (δ : K) (a b : G) : K := d δ b / d δ (b+a)
theorem d_ne (δ : K) (hδ : δ ≠ 0) (b : G) : d δ b ≠ 0 := by
  unfold d; split <;> simp_all
theorem q_formula (δ : K) (a b : G) (ha : a ≠ 0) (hδ : δ ≠ 0) :
    q δ a b= 1 + (if b=0 then δ-1 else 0) +
      (if b=-a then δ⁻¹-1 else 0) := by
  by_cases h0 : b=0
  · subst b
    simp [q,d,ha]
  by_cases hn : b=-a
  · subst b
    simp [q,d,ha,div_eq_mul_inv]
  · have hb : b+a ≠ 0 := by
      intro hh; apply hn
      exact eq_neg_of_add_eq_zero_left hh
    simp [q,d,h0,hn,hb]
theorem sum_q (δ : K) (a : G) (ha : a ≠ 0) (hδ : δ ≠ 0) :
    (∑ b : G, q δ a b)= (Fintype.card G : K)+(δ-1)+(δ⁻¹-1) := by
  simp only [q_formula δ a _ ha hδ,sum_add_distrib,sum_const,card_univ,nsmul_eq_mul,mul_one]
  simp
theorem sum_shift (v : G → K) (a : G) : (∑ b : G,v (b+a))=∑ b : G,v b :=
  Equiv.sum_comp (Equiv.addRight a) v
theorem curl (δ : K) (a a' : G) (ha : a ≠ 0) (ha' : a' ≠ 0) (haa : a' ≠ a)
    (hδ : δ ≠ 0) :
    q δ a (-a)+q δ a' (-a+a)-q δ a' (-a)-q δ a (-a+a')=
      δ⁻¹+δ-2 := by
  have h1 : -a+a' ≠ 0 := by
    intro h
    apply haa
    exact eq_of_sub_eq_zero (by simpa [sub_eq_add_neg,add_comm] using h)
  have h2 : -a+a'+a=a' := by abel
  simp [q,d,ha,ha',h1,h2,div_eq_mul_inv]
  ring
theorem curl_nonzero (δ : K) (h0 : δ ≠ 0) (h1 : δ ≠ 1) : δ⁻¹+δ-2 ≠ 0 := by
  intro he
  have hh : (δ-1)^2=0 := by
    have h := congrArg (fun x : K => x*δ) he
    simp only [zero_mul,add_mul,sub_mul,inv_mul_cancel₀ h0] at h
    linear_combination h
  exact h1 (sub_eq_zero.mp (eq_zero_of_pow_eq_zero hh))

/-- Pure first orbit row, with an actual nonidentity automorphism preserving
    row constants. The nontrivial automorphism either yields a curl or a
    translation cycle disjoint from the two exceptional shift sites. -/
theorem pure_row (e : G ≃+ G) (hmove : ∃ b, e b ≠ b)
    (v : G → K) (a : G) (ha : a ≠ 0) (δ C T : K) (hδ : δ ≠ 0) (hδ1 : δ ≠ 1)
    (h : ∀ b, v b-v (b+a)+C+q δ a b*T=0)
    (h' : ∀ b, v b-v (b+e a)+C+q δ (e a) b*T=0) :
    C=0 ∧ T=0 ∧ ∀ b, v (b+a)=v b := by
  have hδ2 := curl_nonzero δ hδ hδ1
  have he0 : e a ≠ 0 := by
    intro hz
    apply ha
    exact e.injective (by simpa using hz)
  have hsum : (Fintype.card G : K)*C +
      ((Fintype.card G : K)+(δ-1)+(δ⁻¹-1))*T=0 := by
    have hh : (∑ b : G,(v b-v (b+a)+C+q δ a b*T))=0 :=
      Finset.sum_eq_zero (fun b _ => h b)
    simp only [sum_add_distrib,sum_sub_distrib,sum_const,card_univ,nsmul_eq_mul,← sum_mul,
      sum_shift,sub_self,zero_add,sum_q δ a ha hδ] at hh
    exact hh
  have hT : T=0 := by
    by_cases hea : e a=a
    · obtain ⟨b,hb⟩ := hmove
      have hnf : ∀ n : ℕ, e (b+n • a) ≠ b+n • a := by
        intro n h_eq
        apply hb
        simpa [map_add,map_nsmul,hea] using h_eq
      have hq : ∀ n : ℕ, q δ a (b+n•a)=1 := by
        intro n
        have h0 : b+n•a ≠ 0 := by
          intro hr
          exact hnf n (by simp [hr])
        have h1 : b+n•a+a ≠ 0 := by
          intro hr
          apply hnf (n+1)
          rw [succ_nsmul,← add_assoc,hr,map_zero]
        simp [q,d,h0,h1]
      have hrec : ∀ n : ℕ, v (b+n•a)=v b+(n:K)*(C+T) := by
        intro n
        induction n with
        | zero => simp
        | succ n ih =>
          have hh := h (b+n•a)
          rw [hq n,one_mul,ih] at hh
          rw [succ_nsmul,← add_assoc,Nat.cast_succ]
          linear_combination -hh
      have hn := hrec (addOrderOf a)
      rw [addOrderOf_nsmul_eq_zero,add_zero] at hn
      have hz : (addOrderOf a : K)*(C+T)=0 := by linear_combination -hn
      have hN : (addOrderOf a : K) ≠ 0 := Nat.cast_ne_zero.mpr (addOrderOf_pos a).ne'
      have hCT := (mul_eq_zero.mp hz).resolve_left hN
      have hp : (δ⁻¹+δ-2)*T=0 := by
        linear_combination hsum-(Fintype.card G : K)*hCT
      exact (mul_eq_zero.mp hp).resolve_left hδ2
    · have hc : (q δ a (-a)+q δ (e a) (-a+a)-q δ (e a) (-a)-q δ a (-a+e a))*T=0 := by
        have h1 := h (-a)
        have h2 := h' (-a+a)
        have h3 := h' (-a)
        have h4 := h (-a+e a)
        rw [show -a+e a+a=-a+a+e a by abel] at h4
        linear_combination h1+h2-h3-h4
      rw [curl δ a (e a) ha he0 hea hδ] at hc
      exact (mul_eq_zero.mp hc).resolve_left hδ2
  have hC : C=0 := by
    rw [hT,mul_zero,add_zero] at hsum
    exact (mul_eq_zero.mp hsum).resolve_left (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
  refine ⟨hC,hT,?_⟩
  intro b
  have hh := h b
  rw [hC,hT,mul_zero,add_zero,add_zero] at hh
  exact (sub_eq_zero.mp hh).symm


theorem d_inv (δ : K) (hδ : δ ≠ 0) (b : G) :
    d δ⁻¹ b = (d δ b)⁻¹ := by
  by_cases hb : b=0 <;> simp [d,hb]
theorem q_inv (δ : K) (hδ : δ ≠ 0) (a b : G) :
    q δ⁻¹ a b = (q δ a b)⁻¹ := by
  unfold q
  rw [d_inv δ hδ,d_inv δ hδ]
  field_simp [d_ne δ hδ b,d_ne δ hδ (b+a)]
theorem q_ne (δ : K) (hδ : δ ≠ 0) (a b : G) : q δ a b ≠ 0 :=
  div_ne_zero (d_ne δ hδ b) (d_ne δ hδ (b+a))

def periods (v : G → K) : AddSubgroup G where
  carrier := {a | ∀ b, v (b+a)=v b}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb c
    change ∀ c : G, v (c+a)=v c at ha
    change ∀ c : G, v (c+b)=v c at hb
    change v (c+(a+b))=v c
    rw [← add_assoc,hb,ha]
  neg_mem' := by
    intro a ha b
    change ∀ c : G, v (c+a)=v c at ha
    have h := ha (b-a)
    rw [sub_add_cancel] at h
    simpa [sub_eq_add_neg] using h.symm
theorem generating_periods (v : G → K) (P : Set G)
    (hgen : AddSubgroup.closure P=⊤) (hP : ∀ a ∈ P, ∀ b, v (b+a)=v b) :
    ∀ a, v a=v 0 := by
  have h : AddSubgroup.closure P ≤ periods v := (AddSubgroup.closure_le (periods v)).mpr hP
  rw [hgen] at h
  intro a
  have ha : a ∈ periods v := h (Set.mem_univ _)
  simpa using ha 0

/-- Actual differential of the five reduced polynomial arrays evaluated at
    B=C=1, relative D perturbation z, additive E/F perturbations S,T. -/
def jacRow (δ : K) (E F v w z S T : G → K) (a b : G) : K :=
  (v b+w (b+a))*(d δ (b+a)*E a+d δ b*F a) +
  d δ (b+a)*(z (b+a)*E a+S a)+d δ b*(z b*F a+T a)

theorem normalized_row (δ : K) (hδ : δ ≠ 0) (E F v w z S T : G → K)
    (hE : E 0=1) (hF : F 0=0) (hJ : ∀ a b, jacRow δ E F v w z S T a b=0) :
    ∀ a b, E a*(v b-v (b+a))+
      q δ a b*F a*((v b+z b)-(v (b+a)+z (b+a)))+
      (E a*(-S 0-T 0)+S a)+q δ a b*(F a*(-S 0-T 0)+T a)=0 := by
  have hzero : ∀ b, w b=(-S 0-T 0)-(v b+z b) := by
    intro b
    have hh := hJ 0 b
    simp [jacRow,hE,hF] at hh
    have hn : d δ b ≠ 0 := d_ne δ hδ b
    have eq : d δ b*(w b-((-S 0-T 0)-(v b+z b)))=0 := by linear_combination hh
    exact sub_eq_zero.mp ((mul_eq_zero.mp eq).resolve_left hn)
  intro a b
  have hh := hJ a b
  unfold jacRow at hh
  rw [hzero (b+a)] at hh
  unfold q
  field_simp [d_ne δ hδ (b+a)]
  linear_combination hh

/-- Exact kernel mechanism in the two generating pure-orbit partition.
    A single nonidentity automorphism suffices; all arrays may be invariant
    under the entire specified subgroup in the source model. -/
theorem pure_partition_kernel (e : G ≃+ G) (hmove : ∃ b, e b ≠ b)
    (E F v w z S T : G → K)
    (hE0 : E 0=1) (hF0 : F 0=0)
    (hE : ∀ a, E (e a)=E a) (hF : ∀ a, F (e a)=F a)
    (hS : ∀ a, S (e a)=S a) (hT : ∀ a, T (e a)=T a)
    (hPure : ∀ a, a ≠ 0 → (E a=1 ∧ F a=0) ∨ (E a=0 ∧ F a=1))
    (hgen1 : AddSubgroup.closure {a | a ≠ 0 ∧ E a=1 ∧ F a=0}=⊤)
    (hgen2 : AddSubgroup.closure {a | a ≠ 0 ∧ E a=0 ∧ F a=1}=⊤)
    (hJ : ∀ a b, jacRow 2 E F v w z S T a b=0) :
    (∀ a, v a=v 0) ∧ (∀ a, v a+z a=v 0+z 0) ∧
    (∀ a, w a=w 0) ∧
    (∀ a, a ≠ 0 → (E a=1 ∧ F a=0 → S a=S 0+T 0 ∧ T a=0) ∧
      (E a=0 ∧ F a=1 → S a=0 ∧ T a=S 0+T 0)) := by
  let H := -S 0-T 0
  have hN := normalized_row (2:K) (by norm_num) E F v w z S T hE0 hF0 hJ
  have hfirst : ∀ a, a ≠ 0 → E a=1 → F a=0 →
      S a=S 0+T 0 ∧ T a=0 ∧ ∀ b, v (b+a)=v b := by
    intro a ha he hf
    have h : ∀ b, v b-v (b+a)+(H+S a)+q 2 a b*T a=0 := by
      intro b
      simpa [he,hf,H] using hN a b
    have h' : ∀ b, v b-v (b+e a)+(H+S a)+q 2 (e a) b*T a=0 := by
      intro b
      simpa [hE a,hF a,hS a,hT a,he,hf,H] using hN (e a) b
    obtain ⟨hC,hT',hper⟩ := pure_row e hmove v a ha (2:K) (H+S a) (T a) (by norm_num) (by norm_num) h h'
    exact ⟨by dsimp [H] at hC; linear_combination hC,hT',hper⟩
  let x := fun a => v a+z a
  have hsecond : ∀ a, a ≠ 0 → E a=0 → F a=1 →
      S a=0 ∧ T a=S 0+T 0 ∧ ∀ b, x (b+a)=x b := by
    intro a ha he hf
    have haux : ∀ b a', q (2:K) a' b*(x b-x (b+a'))+
        S a+q 2 a' b*(H+T a)=0 →
        x b-x (b+a')+(H+T a)+q ((2:K)⁻¹) a' b*S a=0 := by
      intro b a' hh
      rw [q_inv (2:K) (by norm_num)]
      field_simp [q_ne (2:K) (by norm_num) a' b]
      linear_combination hh
    have h : ∀ b, x b-x (b+a)+(H+T a)+q ((2:K)⁻¹) a b*S a=0 := by
      intro b
      apply haux b a
      simpa [he,hf,H,x] using hN a b
    have h' : ∀ b, x b-x (b+e a)+(H+T a)+q ((2:K)⁻¹) (e a) b*S a=0 := by
      intro b
      apply haux b (e a)
      simpa [hE a,hF a,hS a,hT a,he,hf,H,x] using hN (e a) b
    obtain ⟨hC,hS',hper⟩ := pure_row e hmove x a ha ((2:K)⁻¹) (H+T a) (S a) (by norm_num) (by norm_num) h h'
    exact ⟨hS',by dsimp [H] at hC; linear_combination hC,hper⟩
  have hv : ∀ a, v a=v 0 := generating_periods v _ hgen1 (fun a ha => (hfirst a ha.1 ha.2.1 ha.2.2).2.2)
  have hx : ∀ a, x a=x 0 := generating_periods x _ hgen2 (fun a ha => (hsecond a ha.1 ha.2.1 ha.2.2).2.2)
  have hw : ∀ a, w a=H-x a := by
    intro a
    have hh := hJ 0 a
    simp [jacRow,hE0,hF0] at hh
    have eq : d (2:K) a*(w a-(H-x a))=0 := by dsimp [H,x]; linear_combination hh
    exact sub_eq_zero.mp ((mul_eq_zero.mp eq).resolve_left (d_ne (2:K) (by norm_num) a))
  refine ⟨hv,hx,fun a => by rw [hw a,hw 0,hx a],?_⟩
  intro a ha
  exact ⟨fun h => ⟨(hfirst a ha h.1 h.2).1,(hfirst a ha h.1 h.2).2.1⟩,
    fun h => ⟨(hsecond a ha h.1 h.2).1,(hsecond a ha h.1 h.2).2.1⟩⟩


open Polynomial
noncomputable def line (a b : K) : K[X] := C a + C b * X

/-- The actual reduced five-array polynomial source map along a line
    of parameter variations, not a surrogate linear row system. -/
noncomputable def curve (δ : K) (E F v w z S T : G → K) (a b : G) : K[X] :=
  line 1 (v b)*line 1 (w (b+a))*
    (line (d δ (b+a)) (d δ (b+a)*z (b+a))*line (E a) (S a)+
     line (d δ b) (d δ b*z b)*line (F a) (T a))
theorem coeff_line_zero (a b : K) : (line a b).coeff 0=a := by simp [line]
theorem coeff_line_one (a b : K) : (line a b).coeff 1=b := by simp [line,coeff_C_mul]
theorem coeff_mul_zero' (p q : K[X]) : (p*q).coeff 0=p.coeff 0*q.coeff 0 := by
  simp [← coeff_zero_eq_eval_zero]
theorem coeff_mul_one' (p q : K[X]) : (p*q).coeff 1=p.coeff 0*q.coeff 1+p.coeff 1*q.coeff 0 := by
  rw [coeff_mul]
  norm_num [Nat.antidiagonal_succ,Nat.antidiagonal_zero,Finset.sum_insert]
theorem actual_differential (δ : K) (E F v w z S T : G → K) (a b : G) :
    (curve δ E F v w z S T a b).coeff 1 = jacRow δ E F v w z S T a b := by
  simp only [curve,coeff_mul_one',coeff_mul_zero',coeff_add,coeff_line_zero,coeff_line_one,jacRow]
  ring

/-- Exact four-scalar kernel parametrization of the actual reduced
    differential, with all coefficients and row functions explicit. -/
theorem exact_actual_kernel (e : G ≃+ G) (hmove : ∃ b, e b ≠ b)
    (E F v w z S T : G → K)
    (hE0 : E 0=1) (hF0 : F 0=0)
    (hE : ∀ a, E (e a)=E a) (hF : ∀ a, F (e a)=F a)
    (hS : ∀ a, S (e a)=S a) (hT : ∀ a, T (e a)=T a)
    (hPure : ∀ a, a ≠ 0 → (E a=1 ∧ F a=0) ∨ (E a=0 ∧ F a=1))
    (hgen1 : AddSubgroup.closure {a | a ≠ 0 ∧ E a=1 ∧ F a=0}=⊤)
    (hgen2 : AddSubgroup.closure {a | a ≠ 0 ∧ E a=0 ∧ F a=1}=⊤) :
    (∀ a b, (curve 2 E F v w z S T a b).coeff 1=0) ↔
    ∃ V X H U : K, ∀ a,
      v a=V ∧ z a=X-V ∧ w a=H-X ∧
      S a=(if a=0 then U else -H*E a) ∧
      T a=(if a=0 then -H-U else -H*F a) := by
  simp only [actual_differential]
  constructor
  · intro hJ
    obtain ⟨hv,hx,hw,hs⟩ := pure_partition_kernel e hmove E F v w z S T hE0 hF0 hE hF hS hT hPure hgen1 hgen2 hJ
    let H := -S 0-T 0
    have h0 : w 0 = H-(v 0+z 0) := by
      have hh := hJ 0 0
      simp [jacRow,hE0,hF0,d,H] at hh ⊢
      linear_combination hh/2
    refine ⟨v 0,v 0+z 0,H,S 0,?_⟩
    intro a
    have hz : z a=v 0+z 0-v 0 := by linear_combination hx a-hv a
    refine ⟨hv a,hz,(hw a).trans h0,?_,?_⟩
    · by_cases ha : a=0
      · simp [ha]
      · rcases hPure a ha with h | h
        · simp [ha,h.1,H,(hs a ha).1 h |>.1,add_comm]
        · simp [ha,h.1,(hs a ha).2 h |>.1]
    · by_cases ha : a=0
      · simp [ha,H]
      · rcases hPure a ha with h | h
        · simp [ha,h.2,(hs a ha).1 h |>.2]
        · simp [ha,h.2,H,(hs a ha).2 h |>.2,add_comm]
  · rintro ⟨V,X,H,U,h⟩ a b
    unfold jacRow
    rw [(h b).1,(h (b+a)).2.2.1,(h (b+a)).2.1,(h b).2.1,(h a).2.2.2.1,(h a).2.2.2.2]
    by_cases ha : a=0
    · simp [ha,hE0,hF0]
      ring
    · simp [ha]
      ring


/-- Tangent arrays constant on every orbit of the given automorphism set.
    For a subgroup take its underlying set. -/
def orbitTangent (B : Set (G ≃+ G)) : Submodule K (Fin 5 → G → K) where
  carrier := {f | ∀ e ∈ B, ∀ i a, f i (e a)=f i a}
  zero_mem' := by simp
  add_mem' := by
    intro f g hf hg e he i a
    change ∀ e ∈ B, ∀ i a, f i (e a)=f i a at hf
    change ∀ e ∈ B, ∀ i a, g i (e a)=g i a at hg
    change f i (e a)+g i (e a)=f i a+g i a
    rw [hf e he,hg e he]
  smul_mem' := by
    intro c f hf e he i a
    change ∀ e ∈ B, ∀ i a, f i (e a)=f i a at hf
    change c*f i (e a)=c*f i a
    rw [hf e he]

noncomputable def jacMap (B : Set (G ≃+ G)) (E F : G → K) :
    orbitTangent (K:=K) B →ₗ[K] (G×G → K) where
  toFun f ab := jacRow 2 E F (f.val 0) (f.val 1) (f.val 2) (f.val 3) (f.val 4) ab.1 ab.2
  map_add' := by
    intro f g
    funext ab
    change jacRow 2 E F (fun a => f.val 0 a+g.val 0 a)
      (fun a => f.val 1 a+g.val 1 a) (fun a => f.val 2 a+g.val 2 a)
      (fun a => f.val 3 a+g.val 3 a) (fun a => f.val 4 a+g.val 4 a) ab.1 ab.2 =
      jacRow 2 E F (f.val 0) (f.val 1) (f.val 2) (f.val 3) (f.val 4) ab.1 ab.2+
      jacRow 2 E F (g.val 0) (g.val 1) (g.val 2) (g.val 3) (g.val 4) ab.1 ab.2
    unfold jacRow
    ring
  map_smul' := by
    intro c f
    funext ab
    change jacRow 2 E F (fun a => c*f.val 0 a) (fun a => c*f.val 1 a)
      (fun a => c*f.val 2 a) (fun a => c*f.val 3 a) (fun a => c*f.val 4 a) ab.1 ab.2 =
      c*jacRow 2 E F (f.val 0) (f.val 1) (f.val 2) (f.val 3) (f.val 4) ab.1 ab.2
    unfold jacRow
    ring
theorem jacMap_is_actual (B : Set (G ≃+ G)) (E F : G → K) (f : orbitTangent (K:=K) B) (a b : G) :
    jacMap B E F f (a,b) = (curve 2 E F (f.val 0) (f.val 1) (f.val 2) (f.val 3) (f.val 4) a b).coeff 1 := by
  rw [actual_differential]
  rfl

noncomputable def kernelArray (E F : G → K) (p : Fin 4 → K) : Fin 5 → G → K :=
  ![fun _ => p 0, fun _ => p 2-p 1, fun _ => p 1-p 0,
    fun a => if a=0 then p 3 else -p 2*E a,
    fun a => if a=0 then -p 2-p 3 else -p 2*F a]

theorem kernelArray_orbit (B : Set (G ≃+ G)) (E F : G → K)
    (hE : ∀ e ∈ B, ∀ a, E (e a)=E a) (hF : ∀ e ∈ B, ∀ a, F (e a)=F a)
    (p : Fin 4 → K) : kernelArray E F p ∈ orbitTangent (K:=K) B := by
  intro e he i a
  have hz : e a=0 ↔ a=0 := by
    constructor
    · intro h
      apply e.injective
      simpa using h
    · intro h
      simp [h]
  fin_cases i <;> simp [kernelArray,hz,hE e he,hF e he]

theorem kernelArray_jac (B : Set (G ≃+ G)) (E F : G → K)
    (hE0 : E 0=1) (hF0 : F 0=0)
    (hE : ∀ e ∈ B, ∀ a, E (e a)=E a) (hF : ∀ e ∈ B, ∀ a, F (e a)=F a)
    (p : Fin 4 → K) :
    (⟨kernelArray E F p,kernelArray_orbit B E F hE hF p⟩ : orbitTangent (K:=K) B) ∈ (jacMap B E F).ker := by
  rw [LinearMap.mem_ker]
  funext ab
  change jacRow 2 E F ((kernelArray E F p) 0) ((kernelArray E F p) 1) ((kernelArray E F p) 2)
    ((kernelArray E F p) 3) ((kernelArray E F p) 4) ab.1 ab.2=0
  by_cases ha : ab.1=0
  · simp [kernelArray,jacRow,ha,hE0,hF0]
    ring
  · simp [kernelArray,jacRow,ha]
    ring

noncomputable def kernelParamMap (B : Set (G ≃+ G)) (E F : G → K)
    (hE0 : E 0=1) (hF0 : F 0=0)
    (hE : ∀ e ∈ B, ∀ a, E (e a)=E a) (hF : ∀ e ∈ B, ∀ a, F (e a)=F a) :
    (Fin 4 → K) →ₗ[K] (jacMap B E F).ker where
  toFun p := ⟨⟨kernelArray E F p,kernelArray_orbit B E F hE hF p⟩,kernelArray_jac B E F hE0 hF0 hE hF p⟩
  map_add' := by
    intro p q
    apply Subtype.ext
    apply Subtype.ext
    funext i a
    change kernelArray E F (p+q) i a=kernelArray E F p i a+kernelArray E F q i a
    fin_cases i <;> by_cases h : a=0 <;> simp [kernelArray,h] <;> ring
  map_smul' := by
    intro c p
    apply Subtype.ext
    apply Subtype.ext
    funext i a
    change kernelArray E F (c • p) i a=c*kernelArray E F p i a
    fin_cases i <;> by_cases h : a=0 <;> simp [kernelArray,h] <;> ring

theorem kernelParam_injective (B : Set (G ≃+ G)) (E F : G → K)
    (hE0 : E 0=1) (hF0 : F 0=0)
    (hE : ∀ e ∈ B, ∀ a, E (e a)=E a) (hF : ∀ e ∈ B, ∀ a, F (e a)=F a) :
    Function.Injective (kernelParamMap B E F hE0 hF0 hE hF) := by
  intro p q hpq
  have hh : kernelArray E F p=kernelArray E F q :=
    congrArg (fun f : (jacMap B E F).ker => f.val.val) hpq
  have h0 := congrFun (congrFun hh 0) 0
  have h1 := congrFun (congrFun hh 1) 0
  have h2 := congrFun (congrFun hh 2) 0
  have h3 := congrFun (congrFun hh 3) 0
  simp [kernelArray] at h0 h1 h2 h3
  funext i
  fin_cases i
  · exact h0
  · change p 1=q 1
    linear_combination h2+h0
  · change p 2=q 2
    linear_combination h1+h2+h0
  · exact h3

theorem kernelParam_surjective (B : Set (G ≃+ G)) (e : G ≃+ G) (heB : e ∈ B)
    (hmove : ∃ b, e b ≠ b) (E F : G → K)
    (hE0 : E 0=1) (hF0 : F 0=0)
    (hE : ∀ e ∈ B, ∀ a, E (e a)=E a) (hF : ∀ e ∈ B, ∀ a, F (e a)=F a)
    (hPure : ∀ a, a ≠ 0 → (E a=1 ∧ F a=0) ∨ (E a=0 ∧ F a=1))
    (hgen1 : AddSubgroup.closure {a | a ≠ 0 ∧ E a=1 ∧ F a=0}=⊤)
    (hgen2 : AddSubgroup.closure {a | a ≠ 0 ∧ E a=0 ∧ F a=1}=⊤) :
    Function.Surjective (kernelParamMap B E F hE0 hF0 hE hF) := by
  intro f
  have hf : ∀ e ∈ B, ∀ i a, f.val.val i (e a)=f.val.val i a := f.val.property
  have hk : ∀ a b, (curve 2 E F (f.val.val 0) (f.val.val 1)
    (f.val.val 2) (f.val.val 3) (f.val.val 4) a b).coeff 1=0 := by
    intro a b
    rw [← jacMap_is_actual B E F f.val a b]
    exact congrFun (LinearMap.mem_ker.mp f.property) (a,b)
  obtain ⟨V,X,H,U,h⟩ := (exact_actual_kernel e hmove E F _ _ _ _ _
    hE0 hF0 (hE e heB) (hF e heB) (hf e heB 3) (hf e heB 4) hPure hgen1 hgen2).mp hk
  refine ⟨![V,X,H,U],?_⟩
  apply Subtype.ext
  apply Subtype.ext
  funext i a
  change kernelArray E F ![V,X,H,U] i a=f.val.val i a
  fin_cases i
  · simpa [kernelArray] using (h a).1.symm
  · simpa [kernelArray] using (h a).2.2.1.symm
  · simpa [kernelArray] using (h a).2.1.symm
  · simpa [kernelArray] using (h a).2.2.2.1.symm
  · simpa [kernelArray] using (h a).2.2.2.2.symm

/-- Kernel dimension exactly four for the actual orbit-constrained source
    map at the explicit rational pure-row specialization. -/
theorem actual_kernel_finrank (B : Set (G ≃+ G)) (e : G ≃+ G) (heB : e ∈ B)
    (hmove : ∃ b, e b ≠ b) (E F : G → K)
    (hE0 : E 0=1) (hF0 : F 0=0)
    (hE : ∀ e ∈ B, ∀ a, E (e a)=E a) (hF : ∀ e ∈ B, ∀ a, F (e a)=F a)
    (hPure : ∀ a, a ≠ 0 → (E a=1 ∧ F a=0) ∨ (E a=0 ∧ F a=1))
    (hgen1 : AddSubgroup.closure {a | a ≠ 0 ∧ E a=1 ∧ F a=0}=⊤)
    (hgen2 : AddSubgroup.closure {a | a ≠ 0 ∧ E a=0 ∧ F a=1}=⊤) :
    Module.finrank K (jacMap B E F).ker=4 := by
  let L := LinearEquiv.ofBijective (kernelParamMap B E F hE0 hF0 hE hF)
    ⟨kernelParam_injective B E F hE0 hF0 hE hF,
      kernelParam_surjective B e heB hmove E F hE0 hF0 hE hF hPure hgen1 hgen2⟩
  rw [← L.finrank_eq]
  simp


/-- Actual orbit quotient labels; no arbitrary row-count assumption is used.
    Surjectivity and fibers exactly the orbit relation identify invariant arrays. -/
noncomputable def orbitArrayMap {O : Type*} (B : Set (G ≃+ G)) (π : G → O)
    (hπ : ∀ x y, π x=π y ↔ ∃ e ∈ B, e x=y) :
    (Fin 5 → O → K) →ₗ[K] orbitTangent (K:=K) B where
  toFun f := ⟨fun i a => f i (π a),fun e he i a => by
    change f i (π (e a))=f i (π a)
    rw [← (hπ a (e a)).mpr ⟨e,he,rfl⟩]⟩
  map_add' := by intros; rfl
  map_smul' := by intros; rfl

theorem orbitArray_bijective {O : Type*} (B : Set (G ≃+ G)) (π : G → O)
    (hs : Function.Surjective π) (hπ : ∀ x y, π x=π y ↔ ∃ e ∈ B, e x=y) :
    Function.Bijective (orbitArrayMap (K:=K) B π hπ) := by
  constructor
  · intro f g h
    have hh := congrArg Subtype.val h
    funext i o
    obtain ⟨a,rfl⟩ := hs o
    exact congrFun (congrFun hh i) a
  · intro f
    choose repr hrepr using hs
    refine ⟨fun i o => f.val i (repr o),?_⟩
    apply Subtype.ext
    funext i a
    change f.val i (repr (π a))=f.val i a
    obtain ⟨e,he,hea⟩ := (hπ (repr (π a)) a).mp (hrepr (π a))
    calc
      f.val i (repr (π a)) = f.val i (e (repr (π a))) := (f.property e he i (repr (π a))).symm
      _ = f.val i a := congrArg (f.val i) hea

theorem orbitTangent_finrank {O : Type*} [Fintype O] (B : Set (G ≃+ G)) (π : G → O)
    (hs : Function.Surjective π) (hπ : ∀ x y, π x=π y ↔ ∃ e ∈ B, e x=y) :
    Module.finrank K (orbitTangent (K:=K) B)=5*Fintype.card O := by
  let L := LinearEquiv.ofBijective (orbitArrayMap (K:=K) B π hπ)
    (orbitArray_bijective (K:=K) B π hs hπ)
  rw [← L.finrank_eq]
  rw [Module.finrank_pi_fintype]
  simp [Module.finrank_pi]

theorem actual_pure_jacobian_rank {O : Type*} [Fintype O] (B : Set (G ≃+ G))
    (π : G → O) (hs : Function.Surjective π) (hπ : ∀ x y, π x=π y ↔ ∃ e ∈ B, e x=y)
    (e : G ≃+ G) (heB : e ∈ B)
    (hmove : ∃ b, e b ≠ b) (E F : G → K)
    (hE0 : E 0=1) (hF0 : F 0=0)
    (hE : ∀ e ∈ B, ∀ a, E (e a)=E a) (hF : ∀ e ∈ B, ∀ a, F (e a)=F a)
    (hPure : ∀ a, a ≠ 0 → (E a=1 ∧ F a=0) ∨ (E a=0 ∧ F a=1))
    (hgen1 : AddSubgroup.closure {a | a ≠ 0 ∧ E a=1 ∧ F a=0}=⊤)
    (hgen2 : AddSubgroup.closure {a | a ≠ 0 ∧ E a=0 ∧ F a=1}=⊤) :
    Module.finrank K (jacMap B E F).range=5*Fintype.card O-4 := by
  have hh := LinearMap.finrank_range_add_finrank_ker (jacMap B E F)
  rw [actual_kernel_finrank B e heB hmove E F hE0 hF0 hE hF hPure hgen1 hgen2,
    orbitTangent_finrank (K:=K) B π hs hπ] at hh
  omega

end SunletOrbit

#print axioms SunletOrbit.d
#print axioms SunletOrbit.q
#print axioms SunletOrbit.d_ne
#print axioms SunletOrbit.q_formula
#print axioms SunletOrbit.sum_q
#print axioms SunletOrbit.sum_shift
#print axioms SunletOrbit.curl
#print axioms SunletOrbit.curl_nonzero
#print axioms SunletOrbit.pure_row
#print axioms SunletOrbit.d_inv
#print axioms SunletOrbit.q_inv
#print axioms SunletOrbit.q_ne
#print axioms SunletOrbit.periods
#print axioms SunletOrbit.generating_periods
#print axioms SunletOrbit.jacRow
#print axioms SunletOrbit.normalized_row
#print axioms SunletOrbit.pure_partition_kernel
#print axioms SunletOrbit.line
#print axioms SunletOrbit.curve
#print axioms SunletOrbit.coeff_line_zero
#print axioms SunletOrbit.coeff_line_one
#print axioms SunletOrbit.coeff_mul_zero'
#print axioms SunletOrbit.coeff_mul_one'
#print axioms SunletOrbit.actual_differential
#print axioms SunletOrbit.exact_actual_kernel
#print axioms SunletOrbit.orbitTangent
#print axioms SunletOrbit.jacMap
#print axioms SunletOrbit.jacMap_is_actual
#print axioms SunletOrbit.kernelArray
#print axioms SunletOrbit.kernelArray_orbit
#print axioms SunletOrbit.kernelArray_jac
#print axioms SunletOrbit.kernelParamMap
#print axioms SunletOrbit.kernelParam_injective
#print axioms SunletOrbit.kernelParam_surjective
#print axioms SunletOrbit.actual_kernel_finrank
#print axioms SunletOrbit.orbitArrayMap
#print axioms SunletOrbit.orbitArray_bijective
#print axioms SunletOrbit.orbitTangent_finrank
#print axioms SunletOrbit.actual_pure_jacobian_rank
