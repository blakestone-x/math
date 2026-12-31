import MRDRec.Recovery
import MRD.Rank

namespace MRDRec
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {F V P E : Type*} [Field F]

structure Data (P E F : Type*) [Field F] where
  purePos : P → ℕ
  hook : E → ℕ
  tail : E → ℕ
  eta : E → Fˣ

def dataRows (G : ℕ → V → F) (D : Data P E F) : P ⊕ E → V → F
  | .inl p => G (D.purePos p)
  | .inr e => G (D.hook e) + (D.eta e : F) • G (D.tail e)

def dataCode (G : ℕ → V → F) (D : Data P E F) : Submodule F (V → F) :=
  Submodule.span F (Set.range (dataRows G D))

structure Fits (D : Data P E F) (r L : ℕ) : Prop where
  pureBound : ∀ p, D.purePos p + r < L
  hookBound : ∀ e, D.hook e + r < L
  tailBound : ∀ e, D.tail e + r < L

def noncyclicGraph (D : Data P E F) (sigma : ℤ → F ≃+* F) (r L : ℕ)
    (hf : Fits D r L) : MRD.GainGraph (Fin L) (Fin (r+1) × E) F where
  tail e := ⟨D.hook e.2 + e.1.val,by have := hf.hookBound e.2; omega⟩
  head e := ⟨D.tail e.2 + e.1.val,by have := hf.tailBound e.2; omega⟩
  gain e := -(Units.map (sigma e.1.val : F →* F) (D.eta e.2))⁻¹
  pinned v := ∃ j : Fin (r+1), ∃ p, D.purePos p + j.val = v.val

def coeffMap (G : ℤ → V → F) (L : ℕ) : (Fin L → F) →ₗ[F] (V → F) where
  toFun x := ∑ i,x i • G i.val
  map_add' := by
    intro x y
    simp [add_smul,Finset.sum_add_distrib]
  map_smul' := by
    intro a x
    simp [smul_smul,Finset.smul_sum]

theorem coeffMap_injective (G : ℤ → V → F) (N L : ℕ)
    (hG : windowIndependent (F := F) G N) (hL : L ≤ N) :
    Function.Injective (coeffMap G L) := by
  apply LinearMap.ker_eq_bot.mp
  rw [LinearMap.ker_eq_bot']
  intro x hx
  change ∑ i : Fin L, x i • G i.val = 0 at hx
  exact funext ((Fintype.linearIndependent_iff.mp (envelope_independent G N L hG hL)) x hx)

theorem coeffMap_delta (G : ℤ → V → F) (L : ℕ) (i : Fin L) :
    coeffMap G L (MRD.delta i) = G i.val := by
  classical
  change ∑ j : Fin L, MRD.delta i j • G j.val = G i.val
  simp [MRD.delta,ite_smul]

theorem coeffMap_range (G : ℤ → V → F) (L : ℕ) :
    LinearMap.range (coeffMap G L) = envelope (F := F) (fun i => G i) L := by
  apply le_antisymm
  · rintro x ⟨a,rfl⟩
    change (∑ i : Fin L,a i • G i.val) ∈ _
    exact Submodule.sum_mem _ (fun i _ => Submodule.smul_mem _ _ (envelope_mem (fun i => G i) i.isLt))
  · apply Submodule.span_le.mpr
    rintro x ⟨i,rfl⟩
    exact ⟨MRD.delta i,coeffMap_delta G L i⟩

theorem graph_row_mixed (D : Data P E F) (sigma : ℤ → F ≃+* F) (r L : ℕ)
    (hf : Fits D r L) (j : Fin (r+1)) (e : E) :
    MRD.rows (noncyclicGraph D sigma r L hf) (.inr (j,e)) =
      MRD.delta ⟨D.hook e+j.val,by have := hf.hookBound e; omega⟩ +
      sigma j.val (D.eta e : F) • MRD.delta ⟨D.tail e+j.val,by have := hf.tailBound e; omega⟩ := by
  simp [MRD.rows,noncyclicGraph,sub_eq_add_neg,neg_smul]

theorem actual_data_row (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (g : V → F) (D : Data P E F) (j : ℕ) (e : P ⊕ E) :
    actVector (sigma j) (dataRows (fun i => moore sigma g i) D e) =
      match e with
      | .inl p => moore sigma g (D.purePos p+j : ℕ)
      | .inr e => moore sigma g (D.hook e+j : ℕ) + sigma j (D.eta e : F) • moore sigma g (D.tail e+j : ℕ) := by
  have hG (i : ℕ) : actVector (sigma j) (moore sigma g i) = moore sigma g (i+j : ℕ) := by
    rw [act_moore sigma hadd]
    congr 1; push_cast; omega
  cases e with
  | inl p => exact hG (D.purePos p)
  | inr e =>
    change actVector (sigma j) (moore sigma g (D.hook e) + (D.eta e : F) • moore sigma g (D.tail e)) = _
    have he : actVector (sigma j) (moore sigma g (D.hook e) + (D.eta e : F) • moore sigma g (D.tail e)) =
        actVector (sigma j) (moore sigma g (D.hook e)) +
          sigma j (D.eta e : F) • actVector (sigma j) (moore sigma g (D.tail e)) := by
      funext v; simp [actVector]
    rw [he,hG,hG]

theorem row_image_exact (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (g : V → F) (D : Data P E F) (r L : ℕ) (hf : Fits D r L) :
    coeffMap (moore sigma g) L '' Set.range (MRD.rows (noncyclicGraph D sigma r L hf)) =
      Set.range (fun x : Fin (r+1) × (P ⊕ E) =>
        actVector (sigma x.1.val) (dataRows (fun i => moore sigma g i) D x.2)) := by
  ext x
  constructor
  · rintro ⟨y,⟨p | ⟨j,e⟩,rfl⟩,rfl⟩
    · obtain ⟨j,p',hp⟩ := p.property
      refine ⟨(j,.inl p'),?_⟩
      dsimp only [Prod.fst,Prod.snd]
      rw [actual_data_row sigma hadd]
      change moore sigma g (D.purePos p'+j.val : ℕ) =
        coeffMap (moore sigma g) L (MRD.delta p.val)
      rw [coeffMap_delta,hp]
    · refine ⟨(j,.inr e),?_⟩
      dsimp only [Prod.fst,Prod.snd]
      rw [actual_data_row sigma hadd,graph_row_mixed,map_add,map_smul,coeffMap_delta,coeffMap_delta]
  · rintro ⟨⟨j,p | e⟩,rfl⟩
    · let v : Fin L := ⟨D.purePos p+j.val,by have := hf.pureBound p; omega⟩
      refine ⟨MRD.delta v,⟨.inl ⟨v,⟨j,p,rfl⟩⟩,rfl⟩,?_⟩
      dsimp only [Prod.fst,Prod.snd]
      rw [coeffMap_delta,actual_data_row sigma hadd]
    · refine ⟨_,⟨.inr (j,e),rfl⟩,?_⟩
      dsimp only [Prod.fst,Prod.snd]
      rw [graph_row_mixed,map_add,map_smul,coeffMap_delta,coeffMap_delta,
        actual_data_row sigma hadd]

theorem actual_noncyl_sum (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (g : V → F) (D : Data P E F) (r L : ℕ) (hf : Fits D r L) :
    (MRD.rowSpan (noncyclicGraph D sigma r L hf)).map (coeffMap (moore sigma g) L) =
      ⨆ j : Fin (r+1), actSubspace (sigma j.val) (dataCode (fun i => moore sigma g i) D) := by
  rw [MRD.rowSpan,Submodule.map_span,row_image_exact sigma hadd]
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro _ ⟨⟨j,p⟩,rfl⟩
    apply le_iSup (fun j : Fin (r+1) => actSubspace (sigma j.val)
      (dataCode (fun i => moore sigma g i) D)) j
    exact ⟨⟨_,Submodule.subset_span ⟨p,rfl⟩⟩,rfl⟩
  · apply iSup_le
    intro j
    rw [dataCode,act_span]
    apply Submodule.span_le.mpr
    rintro _ ⟨_,⟨p,rfl⟩,rfl⟩
    exact Submodule.subset_span ⟨(j,p),rfl⟩

theorem source_noncyl_rank (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (g : V → F) (D : Data P E F) (r L N : ℕ) (hf : Fits D r L)
    (hG : windowIndependent (F := F) (moore sigma g) N) (hL : L ≤ N) :
    Module.finrank F ((⨆ j : Fin (r+1), actSubspace (sigma j.val)
      (dataCode (fun i => moore sigma g i) D)) : Submodule F (V → F)) =
      L - Fintype.card (MRD.Good (noncyclicGraph D sigma r L hf)) := by
  rw [← actual_noncyl_sum sigma hadd g D r L hf]
  rw [← (Submodule.equivMapOfInjective (coeffMap (moore sigma g) L)
    (coeffMap_injective _ N L hG hL) _).finrank_eq]
  simpa using MRD.source_gain_rank (noncyclicGraph D sigma r L hf)


theorem source_noncyl_saturation [Fintype V] (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (g : V → F) (D : Data P E F) (r L N : ℕ) (hf : Fits D r L)
    (hG : windowIndependent (F := F) (moore sigma g) N) (hL : L ≤ N) (hp : 0 < L) :
    ((⨆ j : Fin (r+1), actSubspace (sigma j.val)
      (dataCode (fun i => moore sigma g i) D)) = envelope (fun i => moore sigma g i) L)
      ↔ IsEmpty (MRD.Good (noncyclicGraph D sigma r L hf)) := by
  classical
  let S : Submodule F (V → F) := ⨆ j : Fin (r+1), actSubspace (sigma j.val)
    (dataCode (fun i => moore sigma g i) D)
  let C := MRD.Good (noncyclicGraph D sigma r L hf)
  have hd : Module.finrank F S = L - Fintype.card C := source_noncyl_rank sigma hadd g D r L N hf hG hL
  have henv := envelope_dimension (moore sigma g) N L hG hL
  constructor
  · intro he
    change S = _ at he
    rw [he,henv] at hd
    have hc : Fintype.card C = 0 := by omega
    exact Fintype.card_eq_zero_iff.mp hc
  · intro hc
    have hzero : Fintype.card C = 0 := Fintype.card_eq_zero_iff.mpr hc
    rw [hzero,Nat.sub_zero] at hd
    change S = _
    apply Submodule.eq_of_le_of_finrank_eq
    · dsimp [S]
      rw [← coeffMap_range (moore sigma g) L,← actual_noncyl_sum sigma hadd g D r L hf]
      rintro x ⟨v,hv,rfl⟩
      exact ⟨v,rfl⟩
    · exact hd.trans henv.symm

theorem source_noncyl_recovery [Fintype V] (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (hzero : ∀ x, sigma 0 x = x)
    (g : V → F) (D : Data P E F) (r L N : ℕ) (hf : Fits D r L)
    (hG : windowIndependent (F := F) (moore sigma g) N) (hL : 0 < L ∧ L < N)
    (hc : IsEmpty (MRD.Good (noncyclicGraph D sigma r L hf))) :
    let S := ⨆ j : Fin (r+1), actSubspace (sigma j.val) (dataCode (fun i => moore sigma g i) D)
    Module.finrank F S = L ∧
      (⨅ j : Fin L, actSubspace (sigma (-(j.val:ℤ))) S) = Submodule.span F {g} := by
  dsimp
  rw [(source_noncyl_saturation sigma hadd g D r L N hf hG hL.2.le hL.1).mpr hc]
  exact ⟨envelope_dimension _ N L hG hL.2.le,source_recovery_line sigma hadd hzero g N L hL hG⟩


theorem source_multitwist_coverage (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (g : V → F) (D : Data P E F) (r L K : ℕ) (hf : Fits D r L)
    (hcover : ∀ i < L, i ≤ K → ∃ (p : P) (j : Fin (r+1)), D.purePos p+j.val=i)
    (hhook : ∀ e (j : Fin (r+1)), D.hook e+j.val ≤ K)
    (htail : ∀ i < L, K < i → ∃ (e : E) (j : Fin (r+1)), D.tail e+j.val=i) :
    (⨆ j : Fin (r+1), actSubspace (sigma j.val)
      (dataCode (fun i => moore sigma g i) D)) = envelope (fun i => moore sigma g i) L := by
  let S : Submodule F (V → F) := ⨆ j : Fin (r+1), actSubspace (sigma j.val)
    (dataCode (fun i => moore sigma g i) D)
  have hrow (j : Fin (r+1)) (p : P ⊕ E) :
      actVector (sigma j.val) (dataRows (fun i => moore sigma g i) D p) ∈ S := by
    apply le_iSup (fun j : Fin (r+1) => actSubspace (sigma j.val)
      (dataCode (fun i => moore sigma g i) D)) j
    exact ⟨⟨_,Submodule.subset_span ⟨p,rfl⟩⟩,rfl⟩
  have hpure (i : ℕ) (hi : i < L) (hk : i ≤ K) : moore sigma g i ∈ S := by
    obtain ⟨p,j,h⟩ := hcover i hi hk
    have hh := hrow j (.inl p)
    rw [actual_data_row sigma hadd] at hh
    change moore sigma g (D.purePos p+j.val : ℕ) ∈ S at hh
    rw [h] at hh
    exact hh
  have htailMem (i : ℕ) (hi : i < L) (hk : K < i) : moore sigma g i ∈ S := by
    obtain ⟨e,j,h⟩ := htail i hi hk
    have hm := hrow j (.inr e)
    rw [actual_data_row sigma hadd] at hm
    have hh := hpure (D.hook e+j.val) (by have := hf.hookBound e; omega) (hhook e j)
    have ht := S.sub_mem hm hh
    rw [add_sub_cancel_left] at ht
    have hn : sigma j.val (D.eta e : F) ≠ 0 := by
      simp
    have h' := S.smul_mem (sigma j.val (D.eta e : F))⁻¹ ht
    simpa [smul_smul,hn,h] using h'
  change S = _
  apply le_antisymm
  · dsimp [S]
    rw [← actual_noncyl_sum sigma hadd g D r L hf,← coeffMap_range (moore sigma g) L]
    rintro x ⟨v,hv,rfl⟩
    exact ⟨v,rfl⟩
  · apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    by_cases h : i.val ≤ K
    · exact hpure i.val i.isLt h
    · exact htailMem i.val i.isLt (by omega)

end MRDRec
#print axioms MRDRec.coeffMap_injective
#print axioms MRDRec.coeffMap_delta
#print axioms MRDRec.coeffMap_range
#print axioms MRDRec.graph_row_mixed
#print axioms MRDRec.actual_data_row
#print axioms MRDRec.row_image_exact
#print axioms MRDRec.actual_noncyl_sum
#print axioms MRDRec.source_noncyl_rank
#print axioms MRDRec.source_noncyl_saturation
#print axioms MRDRec.source_noncyl_recovery
#print axioms MRDRec.source_multitwist_coverage
