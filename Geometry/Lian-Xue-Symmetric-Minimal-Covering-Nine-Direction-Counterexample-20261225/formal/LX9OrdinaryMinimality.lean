module
public import LX9PairedCapLocal
@[expose] public section
namespace LX9

open Set

def trim (P : Set Point) (l : Point→L[ℝ]ℝ) (v : Point) (η : ℝ) : Set Point :=
  P∩l ⁻¹' Set.Icc (-l v+η) (l v-η)

theorem trim_cover {P Q : Set Point} {v : Point} (l : Point→L[ℝ]ℝ)
    (hPQ : Q⊆P) (hpsym : Symmetric P) (hqcov : Cover Q)
    (hlmax : ∀ x∈P,l x≤l v) (huniq : ∀ x∈P,l x=l v→x=v)
    {η r : ℝ} (hr : 0<r)
    (hQbound : ∀ x∈Q,l x≤l v-η)
    (hcap : ∀ x∈P,l v-η<l x → dist x v<r/3)
    (hisol : ∀ x∈LatticePoints,dist x (v+v)<r→x=v+v)
    (hretain : v+v∈LatticePoints→∃ w∈trim P l v η,v-w∈LatticePoints) :
    Cover (trim P l v η) := by
  intro p
  by_contra hn
  push_neg at hn
  obtain ⟨z1,hz1⟩:=hqcov p
  obtain ⟨z2,hz2⟩:=hqcov (-p)
  let b := p-castZ z1
  let a := -(-p-castZ z2)
  have hbP : b∈P := hPQ hz1
  have haP : a∈P := hpsym _ (hPQ hz2)
  have hbUpper : l b≤l v-η := hQbound b hz1
  have haLower : -l v+η≤l a := by
    have h := hQbound _ hz2
    unfold a
    rw [map_neg]
    linarith
  have hbNot : b∉trim P l v η := hn z1
  have haEq : a=p-castZ (-z2) := by
    unfold a
    rw [castZ_neg]
    abel
  have haNot : a∉trim P l v η := haEq ▸ hn (-z2)
  have hbLow : l b < -l v+η := by
    by_contra h
    exact hbNot ⟨hbP,le_of_not_gt h,hbUpper⟩
  have haHigh : l v-η<l a := by
    by_contra h
    exact haNot ⟨haP,haLower,le_of_not_gt h⟩
  have hdistA := hcap a haP haHigh
  have hdistB : dist (-b) v<r/3 := by
    apply hcap (-b) (hpsym b hbP)
    rw [map_neg]
    linarith
  have hlatdiff : a-b∈LatticePoints := by
    have he : a-b=castZ z1-castZ (-z2) := by
      rw [haEq]
      unfold b
      abel
    rw [he]
    exact lattice_sub_mem ⟨z1,rfl⟩ ⟨-z2,rfl⟩
  have hdist : dist (a-b) (v+v)<r := by
    have he : (a-b)-(v+v)=(a-v)+(-b-v) := by abel
    rw [dist_eq_norm,he]
    calc
      ‖(a-v)+(-b-v)‖≤‖a-v‖+‖-b-v‖ := norm_add_le _ _
      _<r := by rw [←dist_eq_norm,←dist_eq_norm]; linarith
  have he := hisol _ hlatdiff hdist
  have heL : l a-l b=l v+l v := by
    have hh:=congrArg l he
    simpa only [map_sub,map_add] using hh
  have haL := hlmax a haP
  have hbL := hlmax (-b) (hpsym b hbP)
  rw [map_neg] at hbL
  have haV : a=v := by
    apply huniq a haP
    linarith
  have hbV : -b=v := by
    apply huniq (-b) (hpsym b hbP)
    rw [map_neg]
    linarith
  have hlat : v+v∈LatticePoints := he ▸ hlatdiff
  obtain ⟨w,hw,hvw⟩:=hretain hlat
  have hpv : p-v=castZ (-z2) := by
    rw [←haV,haEq]
    abel
  have hpw : p-w∈LatticePoints := by
    have hh : p-w=(p-v)+(v-w) := by abel
    rw [hh,hpv]
    exact lattice_add_mem ⟨-z2,rfl⟩ hvw
  obtain ⟨z,hz⟩:=hpw
  have he' : p-castZ z=w := by rw [hz]; abel
  exact hn z (he' ▸ hw)

/-- Any symmetric inclusion-minimal covering subbody of the formal
compact K is ordinary inclusion-minimal among closed convex covers. -/
theorem symmetric_minimal_is_ordinary {P : Set Point}
    (hp : SymCoverInside P)
    (hmin : ∀ Q,SymCoverInside Q → Q⊆P → Q=P) :
    ∀ Q, Q⊆P → IsClosed Q → Convex ℝ Q → Cover Q → Q=P := by
  intro Q hQsub hQcl hQcv hQcov
  by_contra hne
  obtain ⟨hPsub,hPcl,hPcv,hPsym,hPcov⟩:=hp
  have hPcomp := K_compact.of_isClosed_subset hPcl hPsub
  obtain ⟨v,hv,hvQ,l,hlmax,huniq⟩:=
    exposed_outside hPsub hPcomp hQsub hQcv hQcl hne
  have hQcomp := hPcomp.of_isClosed_subset hQcl hQsub
  have hQne : Q.Nonempty := by
    obtain ⟨z,hz⟩:=hQcov 0
    exact ⟨_,hz⟩
  obtain ⟨q,hq,hqmax⟩:=hQcomp.exists_isMaxOn hQne l.continuous.continuousOn
  have hgap : 0<l v-l q := by
    have h:=hlmax q (hQsub hq)
    have hne' : l q≠l v := fun he=>hvQ (huniq q (hQsub hq) he ▸ hq)
    exact sub_pos.mpr (lt_of_le_of_ne h hne')
  obtain ⟨r,hr,hisol⟩:=lattice_isolation (v+v)
  obtain ⟨δ,hδ,hcapδ⟩:=cap_close hPcomp l hlmax huniq (r/3) (by positivity)
  have hη : ∃ η>0,η≤δ ∧ η≤l v-l q ∧
      (v+v∈LatticePoints→∃ w∈trim P l v η,v-w∈LatticePoints) := by
    by_cases hlat : v+v∈LatticePoints
    · obtain ⟨w,hw,hvw,hwneg,hlatw⟩:=third_rep hPcomp hPsym hPcov hv l huniq hlat
      have hwlt : l w<l v :=
        lt_of_le_of_ne (hlmax w hw) (fun he=>hvw (huniq w hw he))
      have hwgt : -l v<l w := by
        have hh := hlmax (-w) (hPsym w hw)
        have hn : l (-w)≠l v := by
          intro he
          have hh' := huniq (-w) (hPsym w hw) he
          apply hwneg
          calc
            w = -(-w) := (neg_neg w).symm
            _ = -v := congrArg Neg.neg hh'
        have hlt := lt_of_le_of_ne hh hn
        rw [map_neg] at hlt
        linarith
      let η := min δ (min (l v-l q) (min (l v-l w) (l w+l v)))
      have he1 : η≤δ := min_le_left _ _
      have he2 : η≤l v-l q := (min_le_right _ _).trans (min_le_left _ _)
      have he3 : η≤l v-l w := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
      have he4 : η≤l w+l v := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
      refine ⟨η,?_,he1,he2,fun _=>⟨w,⟨hw,?_⟩,hlatw⟩⟩
      · unfold η
        exact lt_min hδ (lt_min hgap (lt_min (by linarith) (by linarith)))
      · exact ⟨by linarith,by linarith⟩
    · let η:=min δ (l v-l q)
      exact ⟨η,lt_min hδ hgap,min_le_left _ _,min_le_right _ _,fun h=>False.elim (hlat h)⟩
  obtain ⟨η,hηpos,hηδ,hηq,hretain⟩:=hη
  have hQbound : ∀ x∈Q,l x≤l v-η := by
    intro x hx
    have hh := hqmax hx
    change l x≤l q at hh
    linarith
  have hcap : ∀ x∈P,l v-η<l x→dist x v<r/3 :=
    fun x hx hh=>hcapδ x hx (by linarith)
  have htrimcov := trim_cover l hQsub hPsym hQcov hlmax huniq hr hQbound hcap hisol hretain
  have htrim : SymCoverInside (trim P l v η) := by
    refine ⟨inter_subset_left.trans hPsub,hPcl.inter (isClosed_Icc.preimage l.continuous),
      hPcv.inter ((convex_Icc _ _).linear_preimage l.toLinearMap),?_,htrimcov⟩
    intro x hx
    refine ⟨hPsym _ hx.1,?_⟩
    change (-l v+η≤l (-x)) ∧ (l (-x)≤l v-η)
    rw [map_neg]
    exact ⟨by linarith [hx.2.2],by linarith [hx.2.1]⟩
  have he := hmin _ htrim inter_subset_left
  have hmem : v∈trim P l v η := by rw [he]; exact hv
  have hh := hmem.2.2
  change l v ≤ l v-η at hh
  linarith

theorem symmetric_minimal_no_Kuhn_counterexample :
    ∃ P : Set Point,
      IsCompact P ∧ Convex ℝ P ∧ (interior P).Nonempty ∧ Symmetric P ∧ Cover P ∧
      (∀ Q,Q⊆P→IsClosed Q→Convex ℝ Q→Cover Q→Q=P) ∧
      (∀ a b c : ZTriple,|det3 a b c|=1 →
        ¬ (∀ t∈family a b c,∃ p : Point,∀ v∈t,p+castZ v∈P)) := by
  obtain ⟨P,hP,hmin⟩:=exists_minimal_symmetric
  obtain ⟨hsub,hcl,hcv,hsy,hcov⟩:=hP
  refine ⟨P,K_compact.of_isClosed_subset hcl hsub,hcv,cover_nonempty_interior hcl hcov,hsy,hcov,
    symmetric_minimal_is_ordinary ⟨hsub,hcl,hcv,hsy,hcov⟩ hmin,?_⟩
  intro a b c hd h
  apply no_Kuhn a b c hd
  intro t ht
  obtain ⟨p,hp⟩:=h t ht
  exact ⟨p,fun v hv=>hsub (hp v hv)⟩

#print axioms trim_cover
#print axioms symmetric_minimal_is_ordinary
#print axioms symmetric_minimal_no_Kuhn_counterexample

end LX9
