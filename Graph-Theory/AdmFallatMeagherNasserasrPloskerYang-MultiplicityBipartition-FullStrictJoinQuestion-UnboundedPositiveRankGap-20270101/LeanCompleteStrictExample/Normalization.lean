import Charpoly
import Mathlib.Analysis.Matrix.Spectrum
noncomputable section
namespace MBGap
open Matrix BigOperators Unitary
theorem normalized_projection {ι:Type*} [Fintype ι] [DecidableEq ι] {A:Matrix ι ι ℝ}
    (h:A.IsHermitian) {l r:ℝ} (hlr:l<r) (he:∀ i,h.eigenvalues i=l∨h.eigenvalues i=r) :
    ∃ P:Matrix ι ι ℝ,Projection P ∧ A=l•(1:Matrix ι ι ℝ)+(r-l)•P ∧
      P.rank=(Finset.univ.filter (fun i=>h.eigenvalues i=r)).card := by
  classical
  let d:ι→ℝ:=fun i=>if h.eigenvalues i=r then 1 else 0
  let E:=conjStarAlgAut ℝ (Matrix ι ι ℝ) h.eigenvectorUnitary
  let P:=E (diagonal d)
  have hd (i:ι) : d i*d i=d i:=by unfold d;split <;> norm_num
  have hdd:diagonal d*diagonal d=diagonal d := by
    rw [diagonal_mul_diagonal]
    congr 1;funext i;exact hd i
  have hP:Projection P := by
    constructor
    · have H:star P=P:=by
        change star (E (diagonal d))=E (diagonal d)
        rw [← map_star]
        congr 1
        ext i j
        by_cases hij:i=j
        · subst j;simp
        · simp [diagonal_apply_ne _ hij,diagonal_apply_ne _ (Ne.symm hij)]
      simpa [Matrix.star_eq_conjTranspose,Matrix.conjTranspose_eq_transpose_of_trivial] using H
    · change E (diagonal d)*E (diagonal d)=E (diagonal d)
      rw [← map_mul,hdd]
  have hdE : diagonal (RCLike.ofReal ∘ h.eigenvalues)=l•(1:Matrix ι ι ℝ)+(r-l)•diagonal d := by
    ext i j
    by_cases hij:i=j
    · subst j
      simp only [diagonal_apply_eq,Function.comp_apply,RCLike.ofReal_real_eq_id,id_eq,Matrix.add_apply,Matrix.smul_apply,smul_eq_mul,Matrix.one_apply_eq]
      rcases he i with H|H
      · simp [d,H,ne_of_lt hlr]
      · simp [d,H]
    · simp [Matrix.one_apply_ne hij,hij]
  have hA:A=l•(1:Matrix ι ι ℝ)+(r-l)•P:=by
    calc
      A=E (diagonal (RCLike.ofReal ∘ h.eigenvalues)) := h.spectral_theorem
      _=E (l•(1:Matrix ι ι ℝ)+(r-l)•diagonal d) := by rw [hdE]
      _=_:=by rw [map_add,map_smul,map_one,map_smul]
  have Htrace:P.trace=(diagonal d).trace := by
    unfold P E
    rw [conjStarAlgAut_apply,trace_mul_comm,← mul_assoc]
    simp
  have Hr:(P.rank:ℝ)=((Finset.univ.filter (fun i=>h.eigenvalues i=r)).card:ℝ) := by
    rw [matrix_rank_eq_trace hP.idem,Htrace,Matrix.trace_diagonal]
    simp [d]
  exact ⟨P,hP,hA,by exact_mod_cast Hr⟩
theorem normalize_exact_support {ι:Type*} [Fintype ι] [DecidableEq ι] {A P:Matrix ι ι ℝ}
    {G:ι→ι→Prop} {l r:ℝ} (hlr:l<r)
    (hA:A=l•(1:Matrix ι ι ℝ)+(r-l)•P) (hs:ExactSupport G A) : ExactSupport G P := by
  intro u v huv
  have H:=hs u v huv
  rw [hA,Matrix.add_apply,Matrix.smul_apply,Matrix.smul_apply,smul_eq_mul,smul_eq_mul,Matrix.one_apply_ne huv,mul_zero,zero_add,mul_ne_zero_iff] at H
  exact (by simpa [sub_ne_zero.mpr hlr.ne'] using H)
theorem projection_complement {ι:Type*} [Fintype ι] [DecidableEq ι] {P:Matrix ι ι ℝ}
    (h:Projection P) : Projection (1-P) := by
  constructor
  · rw [transpose_sub,transpose_one,h.symmetric]
  · calc
      (1-P)*(1-P)=1-P-P+P*P:=by noncomm_ring
      _=1-P:=by rw [h.idem];abel
theorem complement_support {ι:Type*} [Fintype ι] [DecidableEq ι] {P:Matrix ι ι ℝ}
    {G:ι→ι→Prop} (hs:ExactSupport G P) : ExactSupport G (1-P) := by
  intro u v huv
  rw [sub_apply,one_apply_ne huv,zero_sub,neg_ne_zero]
  exact hs u v huv
theorem rank_complement {ι:Type*} [Fintype ι] [DecidableEq ι] {P:Matrix ι ι ℝ}
    (h:Projection P) : (1-P).rank+P.rank=Fintype.card ι := by
  have H : ((1-P).rank:ℝ)+(P.rank:ℝ)=(Fintype.card ι:ℝ):=by
    rw [matrix_rank_eq_trace (projection_complement h).idem,matrix_rank_eq_trace h.idem,trace_sub,trace_one]
    ring
  exact_mod_cast H
theorem counts_two_eigenvalues {ι:Type*} [Fintype ι] [DecidableEq ι] {A:Matrix ι ι ℝ}
    (h:A.IsHermitian) {l r:ℝ} (hlr:l<r) (he:∀ i,h.eigenvalues i=l∨h.eigenvalues i=r) :
    (Finset.univ.filter (fun i=>h.eigenvalues i=l)).card+
      (Finset.univ.filter (fun i=>h.eigenvalues i=r)).card=Fintype.card ι := by
  classical
  have H:(Finset.univ.filter (fun i=>h.eigenvalues i=l))=Finset.univ.filter (fun i=>¬h.eigenvalues i=r):=by
    ext i
    simp only [Finset.mem_filter,Finset.mem_univ,true_and]
    constructor
    · intro H;rw [H];exact hlr.ne
    · intro H;exact (he i).resolve_right H
  rw [H,add_comm,Finset.card_filter_add_card_filter_not,Finset.card_univ]
theorem every_two_eigenvalue_G {A:Matrix V V ℝ} (h:A.IsHermitian) (hs:ExactSupport GraphAdj A)
    {l r:ℝ} (hlr:l<r) (he:∀ i,h.eigenvalues i=l∨h.eigenvalues i=r) :
    (Finset.univ.filter (fun i=>h.eigenvalues i=l)).card=5 ∧
      (Finset.univ.filter (fun i=>h.eigenvalues i=r)).card=5 := by
  obtain ⟨P,hP,hrel,hcount⟩:=normalized_projection h hlr he
  have hp:=projection_rank_five hP (normalize_exact_support hlr hrel hs)
  rw [hp] at hcount
  have H:=counts_two_eigenvalues h hlr he
  norm_num [V] at H
  exact ⟨by omega,hcount.symm⟩
theorem every_two_eigenvalue_join {A:Matrix J J ℝ} (h:A.IsHermitian) (hs:ExactSupport JoinAdj A)
    {l r:ℝ} (hlr:l<r) (he:∀ i,h.eigenvalues i=l∨h.eigenvalues i=r) :
    3≤(Finset.univ.filter (fun i=>h.eigenvalues i=l)).card ∧
      3≤(Finset.univ.filter (fun i=>h.eigenvalues i=r)).card := by
  obtain ⟨P,hP,hrel,hcount⟩:=normalized_projection h hlr he
  have hps:=normalize_exact_support hlr hrel hs
  have hR:=join_projection_rank_lower hP hps
  have hL:=join_projection_rank_lower (projection_complement hP) (complement_support hps)
  have hsum:=rank_complement hP
  rw [hcount] at hR hsum
  have H:=counts_two_eigenvalues h hlr he
  norm_num [J,V] at H hsum
  exact ⟨by omega,hR⟩
end MBGap

#print axioms MBGap.normalized_projection
#print axioms MBGap.normalize_exact_support
#print axioms MBGap.projection_complement
#print axioms MBGap.complement_support
#print axioms MBGap.rank_complement
#print axioms MBGap.counts_two_eigenvalues
#print axioms MBGap.every_two_eigenvalue_G
#print axioms MBGap.every_two_eigenvalue_join
