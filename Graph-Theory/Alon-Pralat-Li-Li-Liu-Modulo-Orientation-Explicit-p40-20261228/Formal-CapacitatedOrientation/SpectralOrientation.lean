import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Card
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

open Finset Matrix BigOperators
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
noncomputable section
namespace SpectralOrientation
variable {V : Type*} [Fintype V] [DecidableEq V]
abbrev Vec := V → ℝ
def n : ℝ := Fintype.card V
def total (x : V → ℝ) := ∑ v, x v
def normSq (x : V → ℝ) := ∑ v, x v ^ 2
def ones : V → ℝ := fun _ => 1
def sig (X : Finset V) : V → ℝ := fun v => if v ∈ X then 1 else -1
def ind (X : Finset V) : V → ℝ := fun v => if v ∈ X then 1 else 0
def center (x : V → ℝ) : V → ℝ := x-(total x/n (V:=V)) • ones
def bilin (M : Matrix V V ℝ) (x y : V → ℝ) : ℝ := x ⬝ᵥ (M *ᵥ y)
def cut (M : Matrix V V ℝ) (X : Finset V) : ℝ := ∑ v ∈ X, ∑ u ∈ univ \ X, M v u
def qcut (M : Matrix V V ℝ) (d : ℝ) (X : Finset V) : ℝ := (n (V:=V)*d-bilin M (sig X) (sig X))/4
def discrepancy (L X : Finset V) : ℝ := ∑ v ∈ X, sig L v

def Spectral (M : Matrix V V ℝ) (lam : ℝ) : Prop :=
  ∀ x y : V → ℝ, total x=0 → total y=0 →
    |bilin M x y| ≤ lam*Real.sqrt (normSq x*normSq y)

theorem normSq_nonneg (x : V → ℝ) : 0≤normSq x := sum_nonneg fun _ _ => sq_nonneg _

theorem normSq_eq_dot (x : V → ℝ) : normSq x = x ⬝ᵥ x := by simp [normSq,dotProduct,pow_two]

theorem total_eq_dot (x : V → ℝ) : total x = x ⬝ᵥ ones := by simp [total,ones,dotProduct]

theorem sig_relation (X : Finset V) : sig X = (2:ℝ) • ind X - ones := by
  funext v
  by_cases h : v∈X <;> norm_num [sig,ind,ones,h]

theorem total_ind (X : Finset V) : total (ind X) = X.card := by
  simp [total,ind]

theorem total_ones : total (ones : V → ℝ) = n (V:=V) := by simp [total,ones,n]

theorem total_add (x y : V → ℝ) : total (x+y) = total x+total y := by simp [total,sum_add_distrib]
theorem total_sub (x y : V → ℝ) : total (x-y) = total x-total y := by simp [total,sum_sub_distrib]
theorem total_smul (r : ℝ) (x : V → ℝ) : total (r • x) = r * total x := by simp [total,mul_sum]

theorem total_sig (X : Finset V) : total (sig X) = 2*(X.card:ℝ)-n (V:=V) := by
  rw [sig_relation,total_sub,total_smul,total_ind,total_ones]

theorem normSq_sig (X : Finset V) : normSq (sig X) = n (V:=V) := by
  unfold normSq n
  have h : ∀ v, sig X v ^ 2 = 1 := by intro v; by_cases hv : v∈X <;> norm_num [sig,hv]
  simp [h]

theorem center_sum (hn : 0<n (V:=V)) (x : V → ℝ) : total (center x)=0 := by
  rw [center,total_sub,total_smul,total_ones]
  field_simp [ne_of_gt hn]
  ring

theorem norm_center (hn : 0<n (V:=V)) (x : V → ℝ) :
    normSq (center x) = normSq x-(total x)^2/n (V:=V) := by
  rw [normSq_eq_dot,normSq_eq_dot]
  unfold center
  rw [sub_dotProduct,dotProduct_sub,dotProduct_sub,smul_dotProduct,dotProduct_smul,
    smul_dotProduct,dotProduct_smul,← total_eq_dot, dotProduct_comm ones x,← total_eq_dot,← total_eq_dot,total_ones]
  simp only [smul_eq_mul]
  field_simp [ne_of_gt hn]
  ring

theorem bilin_add_left (M : Matrix V V ℝ) (x y z : V → ℝ) :
    bilin M (x+y) z=bilin M x z+bilin M y z := by simp [bilin,add_dotProduct]
theorem bilin_add_right (M : Matrix V V ℝ) (x y z : V → ℝ) :
    bilin M x (y+z)=bilin M x y+bilin M x z := by simp [bilin,mulVec_add,dotProduct_add]
theorem bilin_sub_left (M : Matrix V V ℝ) (x y z : V → ℝ) :
    bilin M (x-y) z=bilin M x z-bilin M y z := by simp [bilin,sub_dotProduct]
theorem bilin_sub_right (M : Matrix V V ℝ) (x y z : V → ℝ) :
    bilin M x (y-z)=bilin M x y-bilin M x z := by simp [bilin,mulVec_sub,dotProduct_sub]
theorem bilin_smul_left (M : Matrix V V ℝ) (r : ℝ) (x y : V → ℝ) :
    bilin M (r • x) y=r*bilin M x y := by simp [bilin,smul_dotProduct]
theorem bilin_smul_right (M : Matrix V V ℝ) (r : ℝ) (x y : V → ℝ) :
    bilin M x (r • y)=r*bilin M x y := by simp [bilin,mulVec_smul,dotProduct_smul]

theorem bilin_symm (M : Matrix V V ℝ) (hs : ∀ i j, M i j=M j i) (x y : V → ℝ) :
    bilin M x y=bilin M y x := by
  simp only [bilin,dotProduct,mulVec,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  rw [hs j i]
  ring

theorem mulVec_ones (M : Matrix V V ℝ) (d : ℝ) (hd : ∀ v, ∑ u, M v u=d) :
    M *ᵥ ones=d • ones := by
  funext v
  simp [mulVec,dotProduct,ones,hd v]

theorem bilin_ones (M : Matrix V V ℝ) (d : ℝ) (hd : ∀ v, ∑ u, M v u=d) (x : V → ℝ) :
    bilin M x ones=d*total x := by
  rw [bilin,mulVec_ones M d hd,dotProduct_smul,← total_eq_dot]
  rfl

theorem center_bilin (M : Matrix V V ℝ) (d : ℝ) (hd : ∀ v, ∑ u, M v u=d)
    (hs : ∀ i j, M i j=M j i) (hn : 0<n (V:=V)) (x y : V → ℝ) :
    bilin M (center x) (center y)=bilin M x y-d*(total x)*(total y)/n (V:=V) := by
  unfold center
  rw [bilin_sub_left,bilin_sub_right,bilin_sub_right,
    bilin_smul_left,bilin_smul_left,bilin_smul_right,bilin_smul_right,
    bilin_ones M d hd x,bilin_symm M hs ones y,bilin_ones M d hd y,bilin_ones M d hd ones,total_ones]
  field_simp [ne_of_gt hn]
  ring

theorem quad_upper (M : Matrix V V ℝ) (d lam : ℝ) (hd : ∀ v, ∑ u, M v u=d)
    (hs : ∀ i j, M i j=M j i) (hn : 0<n (V:=V)) (sp : Spectral M lam) (x : V → ℝ) :
    bilin M x x ≤ lam*normSq x+(d-lam)*(total x)^2/n (V:=V) := by
  have h := sp (center x) (center x) (center_sum hn x) (center_sum hn x)
  rw [Real.sqrt_mul_self (normSq_nonneg _),center_bilin M d hd hs hn,norm_center hn] at h
  have h' := (le_abs_self _).trans h
  calc
    bilin M x x ≤ lam*(normSq x-total x^2/n (V:=V))+d*total x*total x/n (V:=V) := by linarith
    _ = _ := by ring

theorem cut_eq_qcut (M : Matrix V V ℝ) (d : ℝ) (hd : ∀ v, ∑ u, M v u=d)
    (hs : ∀ i j, M i j=M j i) (X : Finset V) : cut M X=qcut M d X := by
  -- actual weighted crossing sum = x^T M(1−x)
  have hcut : cut M X = bilin M (ind X) (ones-ind X) := by
    unfold cut bilin dotProduct mulVec
    simp only [dotProduct]
    have he : (univ : Finset V) \ X = univ.filter (fun u => u∉X) := by ext u; simp
    rw [he]
    have hinner (v : V) :
        (∑ u, M v u * ((ones : V → ℝ)-ind X) u) = ∑ u ∈ univ.filter (fun u => u∉X), M v u := by
      rw [sum_filter]
      apply sum_congr rfl
      intro u _
      by_cases hu : u∈X <;> simp [ones,ind,hu]
    simp_rw [hinner]
    have hx : X = univ.filter (fun u => u∈X) := by ext u; simp
    nth_rewrite 1 [hx]
    rw [sum_filter]
    apply sum_congr rfl
    intro v _
    by_cases hv : v∈X <;> simp [ind,hv]
  rw [hcut,bilin_sub_right,bilin_ones M d hd,total_ind,qcut,sig_relation,
    bilin_sub_left,bilin_sub_right,bilin_sub_right,bilin_smul_left,bilin_smul_left,
    bilin_smul_right,bilin_smul_right,bilin_ones M d hd (ind X),
    bilin_symm M hs ones (ind X),bilin_ones M d hd (ind X),bilin_ones M d hd ones,total_ind,total_ones]
  ring

theorem cut_lower (M : Matrix V V ℝ) (d lam : ℝ) (hd : ∀ v, ∑ u, M v u=d)
    (hs : ∀ i j, M i j=M j i) (hn : 0<n (V:=V)) (sp : Spectral M lam) (X : Finset V) :
    (d-lam)*(X.card:ℝ)*(1-(X.card:ℝ)/n (V:=V)) ≤ cut M X := by
  have h := quad_upper M d lam hd hs hn sp (sig X)
  rw [normSq_sig,total_sig] at h
  rw [cut_eq_qcut M d hd hs,qcut]
  calc
    (d-lam)*(X.card:ℝ)*(1-(X.card:ℝ)/n (V:=V)) =
      (n (V:=V)*d - (lam*n (V:=V)+(d-lam)*(2*(X.card:ℝ)-n (V:=V))^2/n (V:=V)))/4 := by
        field_simp [ne_of_gt hn]
        ring
    _ ≤ _ := by linarith

theorem sig_compl (X : Finset V) : sig (univ \ X) = (-1:ℝ) • sig X := by
  funext v
  by_cases h : v∈X <;> simp [sig,h]

theorem cut_compl (M : Matrix V V ℝ) (d : ℝ) (hd : ∀ v, ∑ u, M v u=d)
    (hs : ∀ i j, M i j=M j i) (X : Finset V) : cut M (univ \ X)=cut M X := by
  rw [cut_eq_qcut M d hd hs,cut_eq_qcut M d hd hs,qcut,qcut,sig_compl,
    bilin_smul_left,bilin_smul_right]
  ring

theorem discrepancy_dot (L X : Finset V) : discrepancy L X=sig L ⬝ᵥ ind X := by
  unfold discrepancy dotProduct
  have hx : X = univ.filter (fun v => v∈X) := by ext v; simp
  nth_rewrite 1 [hx]
  rw [sum_filter]
  apply sum_congr rfl
  intro v _
  by_cases hv : v∈X <;> simp [ind,hv]

theorem discrepancy_bound (L X : Finset V) : discrepancy L X ≤ (X.card:ℝ) := by
  unfold discrepancy
  calc
    ∑ v ∈ X, sig L v ≤ ∑ _v ∈ X, (1:ℝ) := sum_le_sum fun v _ => by by_cases hv : v∈L <;> norm_num [sig,hv]
    _ = _ := by simp

theorem discrepancy_compl_left (L X : Finset V) :
    discrepancy (univ \ L) X = -discrepancy L X := by
  rw [discrepancy_dot,discrepancy_dot,sig_compl,smul_dotProduct]
  simp [smul_eq_mul]

theorem discrepancy_compl_right (L X : Finset V) (hbal : total (sig L)=0) :
    discrepancy L (univ \ X) = -discrepancy L X := by
  have hi : ind (univ \ X) = ones - ind X := by
    funext v
    by_cases hv : v∈X <;> simp [ind,ones,hv]
  rw [discrepancy_dot,discrepancy_dot,hi,dotProduct_sub,← total_eq_dot,hbal,zero_sub]

def changeVec (L X : Finset V) : V → ℝ := (1/2:ℝ) • (sig L-sig X)

theorem changeVec_total (L X : Finset V) (hbal : total (sig L)=0) :
    total (changeVec L X)=n (V:=V)/2-(X.card:ℝ) := by
  rw [changeVec,total_smul,total_sub,hbal,total_sig]
  ring

theorem changeVec_norm (L X : Finset V) (hbal : total (sig L)=0) :
    normSq (changeVec L X)=n (V:=V)/2-discrepancy L X := by
  have h := discrepancy_dot L X
  have hdot : sig L ⬝ᵥ sig X=2*discrepancy L X := by
    rw [sig_relation X,dotProduct_sub,dotProduct_smul,← total_eq_dot,hbal,sub_zero,h]
    rfl
  rw [normSq_eq_dot,changeVec,smul_dotProduct,dotProduct_smul,sub_dotProduct,
    dotProduct_sub,dotProduct_sub,dotProduct_comm (sig X) (sig L),hdot,
    ← normSq_eq_dot,← normSq_eq_dot,normSq_sig,normSq_sig]
  simp [smul_eq_mul]
  ring

theorem changeVec_total_le_norm (L X : Finset V) :
    total (changeVec L X) ≤ normSq (changeVec L X) := by
  unfold total normSq
  apply sum_le_sum
  intro v _
  by_cases hL : v∈L <;> by_cases hX : v∈X <;> norm_num [changeVec,sig,hL,hX]

theorem sign_change (L X : Finset V) : sig X = sig L - (2:ℝ) • changeVec L X := by
  funext v
  simp [changeVec]

theorem cut_change (M : Matrix V V ℝ) (d : ℝ) (hd : ∀ v, ∑ u, M v u=d)
    (hs : ∀ i j, M i j=M j i) (L X : Finset V) :
    cut M X = cut M L + bilin M (changeVec L X) (sig L) - bilin M (changeVec L X) (changeVec L X) := by
  rw [cut_eq_qcut M d hd hs X,cut_eq_qcut M d hd hs L,qcut,qcut]
  conv_lhs => rw [sign_change L X]
  rw [bilin_sub_left,bilin_sub_right,bilin_sub_right,
    bilin_smul_left,bilin_smul_left,bilin_smul_right,bilin_smul_right,
    bilin_symm M hs (sig L) (changeVec L X)]
  ring

theorem cross_bound (M : Matrix V V ℝ) (d lam : ℝ) (hd : ∀ v, ∑ u, M v u=d)
    (hs : ∀ i j, M i j=M j i) (hn : 0<n (V:=V)) (hlam : 0≤lam)
    (sp : Spectral M lam) (L : Finset V) (hbal : total (sig L)=0) (g : V → ℝ) :
    -lam*Real.sqrt (normSq g*n (V:=V)) ≤ bilin M g (sig L) := by
  have h := sp (center g) (center (sig L)) (center_sum hn g) (center_sum hn (sig L))
  rw [center_bilin M d hd hs hn,norm_center hn,norm_center hn,normSq_sig,hbal] at h
  simp only [mul_zero,zero_div,sub_zero,zero_pow (by decide : (2:ℕ)≠0)] at h
  have hle : (normSq g - (total g)^2/n (V:=V))*n (V:=V) ≤ normSq g*n (V:=V) :=
    mul_le_mul_of_nonneg_right (sub_le_self _ (div_nonneg (sq_nonneg _) hn.le)) hn.le
  have h' := h.trans (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hle) hlam)
  have h'' := neg_abs_le (bilin M g (sig L))
  linarith

theorem sqrt_margin (n s lam B : ℝ) (hn : 0<n) (hs : 0≤s) (hB : 0<B) :
    lam*Real.sqrt (s*n) ≤ B*s + lam^2*n/(4*B) := by
  have hy : (Real.sqrt (s*n))^2=s*n := Real.sq_sqrt (mul_nonneg hs hn.le)
  have h : 0 ≤ (2*B*Real.sqrt (s*n)-lam*n)^2 := sq_nonneg _
  have hmul : 0 ≤ 4*B^2*s*n - 4*B*lam*n*Real.sqrt (s*n) + lam^2*n^2 := by
    calc
      0 ≤ (2*B*Real.sqrt (s*n)-lam*n)^2 := h
      _ = _ := by linear_combination (4*B^2)*hy
  have h' : (lam*Real.sqrt (s*n)-B*s)*(4*B*n) ≤ lam^2*n^2 := by nlinarith
  have h'' : lam*Real.sqrt (s*n)-B*s ≤ (lam^2*n^2)/(4*B*n) :=
    (le_div_iff₀ (show 0<4*B*n by positivity)).2 h'
  have he : (lam^2*n^2)/(4*B*n) = lam^2*n/(4*B) := by field_simp [ne_of_gt hn,ne_of_gt hB]
  rw [he] at h''
  linarith

theorem normalized_cut_criterion (M : Matrix V V ℝ) (d lam : ℝ)
    (hd : ∀ v, ∑ u, M v u=d) (hs : ∀ i j, M i j=M j i)
    (hn : 0<n (V:=V)) (hlam : 0≤lam) (hgap : 3*lam<d)
    (sp : Spectral M lam) (L X : Finset V) (hbal : total (sig L)=0)
    (hsmall : (X.card:ℝ)≤n (V:=V)/2) (hdisc : 0≤discrepancy L X)
    (hdeep : n (V:=V)*d/4+(1/4+lam^2/(2*(d-3*lam)))*n (V:=V) ≤ cut M L) :
    (d+1)/2*discrepancy L X ≤ cut M X := by
  by_contra hh
  have hfail : cut M X < (d+1)/2*discrepancy L X := lt_of_not_ge hh
  have hdl : 0<d-lam := by linarith
  have hdp : 0<(d+1)/2 := by linarith
  let g := changeVec L X
  let s := normSq g
  let t := total g
  let N := n (V:=V)
  have hs0 : 0≤s := normSq_nonneg _
  have ht0 : 0≤t := by
    dsimp [t,g]
    rw [changeVec_total L X hbal]
    linarith
  have hts : t≤s := changeVec_total_le_norm L X
  have ht_eq : t=N/2-(X.card:ℝ) := changeVec_total L X hbal
  have hs_eq : s=N/2-discrepancy L X := changeVec_norm L X hbal
  have hc := cut_lower M d lam hd hs hn sp X
  have hcd := discrepancy_bound L X
  have ha0 : 0<(X.card:ℝ) := by
    have hc0 : 0≤(X.card:ℝ) := by positivity
    by_contra ha
    have haz : (X.card:ℝ)=0 := by linarith
    rw [haz] at hc hcd
    simp at hc
    have hd0 : discrepancy L X=0 := by linarith
    rw [hd0,mul_zero] at hfail
    linarith
  have hlt : (d-lam)*(1-(X.card:ℝ)/N)<(d+1)/2 := by
    apply (mul_lt_mul_iff_right₀ ha0).mp
    calc
      _ = (d-lam)*(X.card:ℝ)*(1-(X.card:ℝ)/N) := by ring
      _ ≤ cut M X := hc
      _ < (d+1)/2*discrepancy L X := hfail
      _ ≤ (X.card:ℝ)*((d+1)/2) := by simpa [mul_comm] using mul_le_mul_of_nonneg_left hcd hdp.le
  have htbound : (d-lam)*t/N < (lam+1)/2 := by
    rw [ht_eq]
    have he : (d-lam)*(N/2-(X.card:ℝ))/N =
       (d-lam)*(1-(X.card:ℝ)/N)-(d-lam)/2 := by
      field_simp [ne_of_gt (show 0<N from hn)]
      ring
    rw [he]
    linarith
  have htsq : (d-lam)*t^2/N ≤ ((lam+1)/2)*s := by
    calc
      _ = ((d-lam)*t/N)*t := by ring
      _ ≤ ((lam+1)/2)*t := mul_le_mul_of_nonneg_right htbound.le ht0
      _ ≤ _ := mul_le_mul_of_nonneg_left hts (by positivity)
  have hquad := quad_upper M d lam hd hs hn sp g
  change bilin M g g ≤ lam*s+(d-lam)*t^2/N at hquad
  have hquad' : bilin M g g ≤ ((3*lam+1)/2)*s := by
    calc
      _ ≤ lam*s+(d-lam)*t^2/N := hquad
      _ ≤ lam*s+((lam+1)/2)*s := add_le_add_right htsq _ |>.trans_eq (by ring)
      _ = _ := by ring
  have hcross := cross_bound M d lam hd hs hn hlam sp L hbal g
  change -lam*Real.sqrt (s*N) ≤ bilin M g (sig L) at hcross
  have hchange := cut_change M d hd hs L X
  change cut M X = cut M L+bilin M g (sig L)-bilin M g g at hchange
  let B := (d-3*lam)/2
  have hB : 0<B := by dsimp [B]; linarith
  have hYoung := sqrt_margin N s lam B hn hs0 hB
  have hYoung' : lam*Real.sqrt (s*N) ≤ B*s+lam^2*N/(2*(d-3*lam)) := by
    convert hYoung using 1 <;> dsimp [B] <;> ring_nf
  have htarget : (d+1)/2*discrepancy L X = (d+1)/2*(N/2-s) := by rw [hs_eq]; ring
  have hdeep' : N*d/4+(1/4+lam^2/(2*(d-3*lam)))*N ≤ cut M L := hdeep
  have hdeficit : cut M X-(d+1)/2*(N/2-s) ≥
    cut M L - (N*d/4+N/4) - lam*Real.sqrt (s*N) + B*s := by
    rw [hchange]
    have he : (d+1)/2*(N/2-s) + B*s + ((3*lam+1)/2)*s = N*d/4+N/4 := by
      dsimp [B]
      ring
    linarith
  rw [htarget] at hfail
  have hnonneg : 0 ≤ cut M L-(N*d/4+N/4)-lam*Real.sqrt (s*N)+B*s := by
    have he : N*d/4+(1/4+lam^2/(2*(d-3*lam)))*N =
      N*d/4+N/4+lam^2*N/(2*(d-3*lam)) := by ring
    rw [he] at hdeep'
    linarith
  linarith

theorem balanced_compl (L : Finset V) (hbal : total (sig L)=0) :
    total (sig (univ \ L))=0 := by
  rw [sig_compl,total_smul,hbal,mul_zero]

theorem smaller_compl (X : Finset V) (h : n (V:=V)/2 < (X.card:ℝ)) :
    ((univ \ X).card:ℝ)≤n (V:=V)/2 := by
  rw [Finset.card_sdiff_of_subset (subset_univ X),card_univ,Nat.cast_sub (Finset.card_le_univ X)]
  unfold n at *
  linarith

theorem spectral_cut_criterion (M : Matrix V V ℝ) (d lam : ℝ)
    (hd : ∀ v, ∑ u, M v u=d) (hs : ∀ i j, M i j=M j i)
    (hn : 0<n (V:=V)) (hlam : 0≤lam) (hgap : 3*lam<d)
    (sp : Spectral M lam) (L : Finset V) (hbal : total (sig L)=0)
    (hdeep : n (V:=V)*d/4+(1/4+lam^2/(2*(d-3*lam)))*n (V:=V) ≤ cut M L) :
    ∀ X : Finset V, (d+1)/2*|discrepancy L X|≤cut M X := by
  have core (X : Finset V) (hX : (X.card:ℝ)≤n (V:=V)/2) :
      (d+1)/2*|discrepancy L X|≤cut M X := by
    by_cases h : 0≤discrepancy L X
    · rw [abs_of_nonneg h]
      exact normalized_cut_criterion M d lam hd hs hn hlam hgap sp L X hbal hX h hdeep
    · have h' : 0≤discrepancy (univ \ L) X := by rw [discrepancy_compl_left]; linarith
      have hd' : n (V:=V)*d/4+(1/4+lam^2/(2*(d-3*lam)))*n (V:=V) ≤ cut M (univ \ L) := by
        rw [cut_compl M d hd hs]; exact hdeep
      have hc := normalized_cut_criterion M d lam hd hs hn hlam hgap sp (univ \ L) X
        (balanced_compl L hbal) hX h' hd'
      rw [discrepancy_compl_left] at hc
      rwa [abs_of_nonpos (le_of_not_ge h)]
  intro X
  by_cases h : (X.card:ℝ)≤n (V:=V)/2
  · exact core X h
  · have hc := core (univ \ X) (smaller_compl X (lt_of_not_ge h))
    rw [discrepancy_compl_right L X hbal,abs_neg,cut_compl M d hd hs] at hc
    exact hc

end SpectralOrientation

#print axioms SpectralOrientation.n
#print axioms SpectralOrientation.total
#print axioms SpectralOrientation.normSq
#print axioms SpectralOrientation.ones
#print axioms SpectralOrientation.sig
#print axioms SpectralOrientation.ind
#print axioms SpectralOrientation.center
#print axioms SpectralOrientation.bilin
#print axioms SpectralOrientation.cut
#print axioms SpectralOrientation.qcut
#print axioms SpectralOrientation.discrepancy
#print axioms SpectralOrientation.Spectral
#print axioms SpectralOrientation.normSq_nonneg
#print axioms SpectralOrientation.normSq_eq_dot
#print axioms SpectralOrientation.total_eq_dot
#print axioms SpectralOrientation.sig_relation
#print axioms SpectralOrientation.total_ind
#print axioms SpectralOrientation.total_ones
#print axioms SpectralOrientation.total_add
#print axioms SpectralOrientation.total_sub
#print axioms SpectralOrientation.total_smul
#print axioms SpectralOrientation.total_sig
#print axioms SpectralOrientation.normSq_sig
#print axioms SpectralOrientation.center_sum
#print axioms SpectralOrientation.norm_center
#print axioms SpectralOrientation.bilin_add_left
#print axioms SpectralOrientation.bilin_add_right
#print axioms SpectralOrientation.bilin_sub_left
#print axioms SpectralOrientation.bilin_sub_right
#print axioms SpectralOrientation.bilin_smul_left
#print axioms SpectralOrientation.bilin_smul_right
#print axioms SpectralOrientation.bilin_symm
#print axioms SpectralOrientation.mulVec_ones
#print axioms SpectralOrientation.bilin_ones
#print axioms SpectralOrientation.center_bilin
#print axioms SpectralOrientation.quad_upper
#print axioms SpectralOrientation.cut_eq_qcut
#print axioms SpectralOrientation.cut_lower
#print axioms SpectralOrientation.sig_compl
#print axioms SpectralOrientation.cut_compl
#print axioms SpectralOrientation.discrepancy_dot
#print axioms SpectralOrientation.discrepancy_bound
#print axioms SpectralOrientation.discrepancy_compl_left
#print axioms SpectralOrientation.discrepancy_compl_right
#print axioms SpectralOrientation.changeVec
#print axioms SpectralOrientation.changeVec_total
#print axioms SpectralOrientation.changeVec_norm
#print axioms SpectralOrientation.changeVec_total_le_norm
#print axioms SpectralOrientation.sign_change
#print axioms SpectralOrientation.cut_change
#print axioms SpectralOrientation.cross_bound
#print axioms SpectralOrientation.sqrt_margin
#print axioms SpectralOrientation.normalized_cut_criterion
#print axioms SpectralOrientation.balanced_compl
#print axioms SpectralOrientation.smaller_compl
#print axioms SpectralOrientation.spectral_cut_criterion
