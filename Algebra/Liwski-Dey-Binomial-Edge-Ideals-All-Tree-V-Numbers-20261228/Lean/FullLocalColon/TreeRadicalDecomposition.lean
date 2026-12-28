import ColumnPartition
import Mathlib.Tactic
import Mathlib.RingTheory.Ideal.MinimalPrime.Basic

namespace TreeRadicalDecomposition
open MvPolynomial Finset TreePairCapacity RankOnePrime ColumnPartition SimpleGraph TreeCutSupport
variable {V K : Type*} [DecidableEq V] [Fintype V] [Field K]

def colTotal (m : Exp V) (v : V) : ℕ := m (v,0)+m (v,1)

def sameTotals (m n : Exp V) : Prop := ∀ v,colTotal m v=colTotal n v

def active (m : Exp V) : Finset V := univ.filter fun v => 0<colTotal m v

omit [DecidableEq V] in
theorem mem_active (m : Exp V) (v : V) : v∈active m ↔ 0<colTotal m v := by simp [active]

omit [Fintype V] in
theorem downExp_le_positive (m : Exp V) (a b : V) (ha : 0<m (a,0)) (hb : 0<m (b,1)) :
    downExp a b ≤ m := by
  intro z
  by_cases h0 : z=(a,0)
  · subst z
    simp [downExp]
    omega
  · by_cases h1 : z=(b,1)
    · subst z
      simp [downExp]
      omega
    · simp [downExp,h0,h1]

omit [Fintype V] in
theorem swap_totals {m : Exp V} {a b : V} (hne : a≠b)
    (ha : 0<m (a,0)) (hb : 0<m (b,1)) : sameTotals (swapExp m a b) m := by
  intro v
  unfold colTotal
  rw [swapExp_row0 m hne,swapExp_row1 m hne]
  by_cases hv : v=a
  · subst v
    simp
    omega
  · by_cases hv' : v=b
    · subst v
      simp [hne.symm]
      omega
    · simp [hv,hv']

theorem swap_active {m : Exp V} {a b : V} (hne : a≠b)
    (ha : 0<m (a,0)) (hb : 0<m (b,1)) :
    active (swapExp m a b)=active m := by
  ext v
  rw [mem_active,mem_active,swap_totals hne ha hb v]

-- Moving a token through a nonfull intermediate: send from a to c, then c to b.
omit [Fintype V] in
theorem swap_comp_nonfull {m : Exp V} {a c b : V}
    (hac : a≠c) (hcb : c≠b) (hab : a≠b)
    (_ha : 0<m (a,0)) (hc : 0<m (c,1)) (_hb : 0<m (b,1)) :
    swapExp (swapExp m a c) c b = swapExp m a b := by
  ext z
  obtain ⟨v,r⟩ := z
  have hr : r=0 ∨ r=1 := by omega
  rcases hr with rfl|rfl
  · rw [swapExp_row0 _ hcb,swapExp_row0 _ hab,swapExp_row0 _ hac]
    by_cases hv1 : v=a
    · subst v
      simp [hac,hab]
    · by_cases hv2 : v=c
      · subst v
        simp [hac.symm,hcb]
      · by_cases hv3 : v=b
        · subst v
          simp [hab.symm,Ne.symm hcb]
        · simp [hv1,hv2,hv3]
  · rw [swapExp_row1 _ hcb,swapExp_row1 _ hab,swapExp_row1 _ hac]
    by_cases hv1 : v=a
    · subst v
      simp [hac,hab]
    · by_cases hv2 : v=c
      · subst v
        simp [hac.symm,hcb]
        omega
      · by_cases hv3 : v=b
        · subst v
          simp [hab.symm,Ne.symm hcb]
        · simp [hv1,hv2,hv3]

-- Moving a token through a full intermediate: send from c to b, then a to c.
omit [Fintype V] in
theorem swap_comp_full {m : Exp V} {a c b : V}
    (hac : a≠c) (hcb : c≠b) (hab : a≠b)
    (_ha : 0<m (a,0)) (hc : 0<m (c,0)) (_hb : 0<m (b,1)) :
    swapExp (swapExp m c b) a c = swapExp m a b := by
  ext z
  obtain ⟨v,r⟩ := z
  have hr : r=0 ∨ r=1 := by omega
  rcases hr with rfl|rfl
  · rw [swapExp_row0 _ hac,swapExp_row0 _ hab,swapExp_row0 _ hcb]
    by_cases hv1 : v=a
    · subst v
      simp [hac,hab]
    · by_cases hv2 : v=c
      · subst v
        simp [hac.symm,hcb]
        omega
      · by_cases hv3 : v=b
        · subst v
          simp [hab.symm,Ne.symm hcb]
        · simp [hv1,hv2,hv3]
  · rw [swapExp_row1 _ hac,swapExp_row1 _ hab,swapExp_row1 _ hcb]
    by_cases hv1 : v=a
    · subst v
      simp [hac,hab]
    · by_cases hv2 : v=c
      · subst v
        simp [hac.symm,hcb]
      · by_cases hv3 : v=b
        · subst v
          simp [hab.symm,Ne.symm hcb]
        · simp [hv1,hv2,hv3]

omit [Fintype V] in
theorem edge_swap_mem (G : SimpleGraph V) {m : Exp V} {a b : V}
    (hadj : G.Adj a b) (ha : 0<m (a,0)) (hb : 0<m (b,1)) :
    (monomial m 1 : Poly V K) - monomial (swapExp m a b) 1 ∈ edgeIdeal G := by
  have he : m-downExp a b+downExp a b=m := tsub_add_cancel_of_le (downExp_le_positive m a b ha hb)
  have h1 : (monomial m 1 : Poly V K) =
      monomial (m-downExp a b) 1 * monomial (downExp a b) 1 := by
    rw [monomial_mul,mul_one,he]
  have h2 : (monomial (swapExp m a b) 1 : Poly V K) =
      monomial (m-downExp a b) 1 * monomial (upExp a b) 1 := by
    rw [monomial_mul,mul_one]
    rfl
  rw [h1,h2,← mul_sub,monomial_down,monomial_up]
  exact (edgeIdeal G).mul_mem_left _ (Ideal.subset_span ⟨a,b,hadj,rfl⟩)

omit [Fintype V] [DecidableEq V] in
theorem binomial_mem_trans (J : Ideal (Poly V K)) (a b c : Exp V)
    (hab : (monomial a 1 : Poly V K)-monomial b 1∈J)
    (hbc : (monomial b 1 : Poly V K)-monomial c 1∈J) :
    (monomial a 1 : Poly V K)-monomial c 1∈J := by
  have he : (monomial a 1 : Poly V K)-monomial c 1 =
      (monomial a 1-monomial b 1)+(monomial b 1-monomial c 1) := by abel
  rw [he]
  exact J.add_mem hab hbc

omit [Fintype V] in
theorem path_swap_mem (G : SimpleGraph V) {a b : V}
    (p : G.Walk a b) (hp : p.IsPath) (hab : a≠b) (m : Exp V)
    (hpos : ∀ v∈p.support,0<colTotal m v)
    (ha : 0<m (a,0)) (hb : 0<m (b,1)) :
    (monomial m 1 : Poly V K)-monomial (swapExp m a b) 1∈edgeIdeal G := by
  induction p generalizing m with
  | nil => exact False.elim (hab rfl)
  | @cons a c b hAdj p ih =>
    have hac := hAdj.ne
    rw [Walk.cons_isPath_iff] at hp
    have htail := hp.1
    by_cases hcb : c=b
    · subst b
      exact edge_swap_mem (K:=K) G hAdj ha hb
    · have hc := hpos c (List.mem_cons_of_mem _ p.start_mem_support)
      by_cases hcy : 0<m (c,1)
      · let m' := swapExp m a c
        have h1 := edge_swap_mem (K:=K) G hAdj ha hcy
        have hc' : 0<m' (c,0) := by simp [m',swapExp_row0 m hac,hac.symm]
        have hb' : 0<m' (b,1) := by simpa [m',swapExp_row1 m hac,hab.symm,Ne.symm hcb] using hb
        have ht' : ∀ v∈p.support,0<colTotal m' v := by
          intro v hv
          rw [show colTotal m' v=colTotal m v from swap_totals hac ha hcy v]
          exact hpos v (List.mem_cons_of_mem _ hv)
        have h2 := ih htail hcb m' ht' hc' hb'
        have h3 := binomial_mem_trans (edgeIdeal (K:=K) G) m m' (swapExp m' c b) h1 h2
        simpa [m',swap_comp_nonfull hac hcb hab ha hcy hb] using h3
      · have hcx : 0<m (c,0) := by unfold colTotal at hc; omega
        let m' := swapExp m c b
        have h1 := ih htail hcb m (fun v hv => hpos v (List.mem_cons_of_mem _ hv)) hcx hb
        have ha' : 0<m' (a,0) := by simpa [m',swapExp_row0 m hcb,hac,hab] using ha
        have hc' : 0<m' (c,1) := by simp [m',swapExp_row1 m hcb]
        have h2 := edge_swap_mem (K:=K) G hAdj ha' hc'
        have h3 := binomial_mem_trans (edgeIdeal (K:=K) G) m m' (swapExp m' a c) h1 h2
        simpa [m',swap_comp_full hac hcb hab ha hcx hb] using h3


theorem partition_surplus_deficit {p : V → V} {m n : Exp V}
    (h : PartitionFiber p m n) (hne : m≠n) :
    ∃ a b, p a=p b ∧ n (a,0)<m (a,0) ∧ m (b,0)<n (b,0) := by
  classical
  have hbad : (badBlocks p m n).Nonempty :=
    Finset.nonempty_iff_ne_empty.mpr (fun he => hne ((badBlocks_empty_iff p m n).mp he))
  obtain ⟨c,hc⟩ := hbad
  simp only [badBlocks,Finset.mem_univ,Finset.mem_filter,true_and] at hc
  obtain ⟨v,hv,r,hr⟩ := hc
  let q := restrictTo (block p c) m n
  have hq : m≠q := by
    intro he
    apply hr
    have hh := congrArg (fun e : Exp V => e (v,r)) he
    change m (v,r) = restrictTo (block p c) m n (v,r) at hh
    simpa [restrictTo_apply,hv] using hh
  obtain ⟨a,ha,b,hb,ha0,hb0⟩ := fiber_surplus_deficit (restrictTo_fiber h c) hq
  have ha' : n (a,0)<m (a,0) := by simpa [q,restrictTo_apply,ha] using ha0
  have hb' : m (b,0)<n (b,0) := by simpa [q,restrictTo_apply,hb] using hb0
  exact ⟨a,b,((mem_block p c a).mp ha).trans ((mem_block p c b).mp hb).symm,ha',hb'⟩

theorem partition_swap_fiber {p : V → V} {m n : Exp V} {a b : V}
    (h : PartitionFiber p m n) (hp : p a=p b)
    (ha : n (a,0)<m (a,0)) (hb : m (b,0)<n (b,0)) :
    PartitionFiber p (swapExp m a b) n := by
  have hne : a≠b := by intro he; subst b; omega
  have hma : 0<m (a,0) := by omega
  have hmb : 0<m (b,1) := by have hh := h.1 b; omega
  refine ⟨fun v => (swap_totals hne hma hmb v).trans (h.1 v),?_⟩
  intro c
  by_cases hc : c=p a
  · subst c
    let S := block p (p a)
    have haS : a∈S := (mem_block _ _ _).mpr rfl
    have hbS : b∈S := (mem_block _ _ _).mpr hp.symm
    let q := restrictTo S m n
    have ha' : q (a,0)<m (a,0) := by simpa [q,restrictTo_apply,haS] using ha
    have hb' : m (b,0)<q (b,0) := by simpa [q,restrictTo_apply,hbS] using hb
    have hh := (swap_fiber (restrictTo_fiber h (p a)) haS hbS ha' hb').2.2
    change (∑ v∈S, swapExp m a b (v,0)) = ∑ v∈S,n (v,0)
    rw [hh]
    apply Finset.sum_congr rfl
    intro v hv
    simp [restrictTo_apply,hv]
  · rw [← h.2 c]
    apply Finset.sum_congr rfl
    intro v hv
    have hpa := (mem_block p c v).mp hv
    have hva : v≠a := fun he => hc (he ▸ hpa).symm
    have hvb : v≠b := fun he => hc ((he ▸ hpa).symm.trans hp.symm)
    rw [swapExp_row0 m hne,if_neg hva,if_neg hvb]

theorem graphFiber_binomial (G : SimpleGraph V) (T : Finset V) {m n : Exp V}
    (hT : T=(active m)ᶜ) (h : PartitionFiber (graphLabel G T) m n) :
    (monomial m 1 : Poly V K)-monomial n 1∈edgeIdeal G := by
  classical
  induction he : surplus (univ : Finset V) m n using Nat.strong_induction_on generalizing m with
  | h N ih =>
    by_cases hmn : m=n
    · subst m
      simp
    · obtain ⟨a,b,hab,ha,hb⟩ := partition_surplus_deficit h hmn
      have hne : a≠b := by intro he'; subst b; omega
      have hma : 0<m (a,0) := by omega
      have hmb : 0<m (b,1) := by have hh := h.1 b; omega
      have haT : a∉T := by
        rw [hT,Finset.notMem_compl,mem_active]
        unfold colTotal
        omega
      have habConn := graphLabel_conn G haT hab
      obtain ⟨p,hp⟩ := conn_path G habConn
      have hpos : ∀ v∈p.val.support,0<colTotal m v := by
        intro v hv
        have hn := hp v hv
        rwa [hT,Finset.notMem_compl,mem_active] at hn
      have h1 := path_swap_mem (K:=K) G p.val p.property hne m hpos hma hmb
      have hT' : T=(active (swapExp m a b))ᶜ := by rw [swap_active hne hma hmb]; exact hT
      have hs := partition_swap_fiber h hab ha hb
      have hlt := swap_surplus_lt (Finset.mem_univ a) (Finset.mem_univ b) ha hb
      have h2 := ih (surplus univ (swapExp m a b) n) (by omega) hT' hs rfl
      exact binomial_mem_trans (edgeIdeal G) _ _ _ h1 h2


variable (G : SimpleGraph V) [DecidableRel G.Adj]

omit [DecidableRel G.Adj] in
theorem edgeIdeal_le_graphPrime (T : Finset V) : edgeIdeal (K:=K) G ≤ graphPrime G T := by
  classical
  apply Ideal.span_le.mpr
  rintro F ⟨a,b,hab,rfl⟩
  by_cases ha : a∈T
  · exact graphPrime_det_cut_mem G T (Or.inl ha)
  · by_cases hb : b∈T
    · exact graphPrime_det_cut_mem G T (Or.inr hb)
    · exact graphPrime_det_conn_mem G T (conn_adj G hab ha hb)

theorem active_eq_columns {m : Exp V} {d : V → ℕ} (hm : Finsupp.weight blockWeight m=d) :
    active m=supportColumns d := by
  ext v
  rw [mem_active,mem_supportColumns]
  have h := congrFun hm v
  rw [blockWeight_apply] at h
  change colTotal m v=d v at h
  rw [h]

omit [DecidableRel G.Adj] in
theorem monomial_graph_rep_difference {T : Finset V} {m : Exp V} (hT : T=(active m)ᶜ) (c : K) :
    (monomial m c : Poly V K) -
        paramRepMap (graphLabel G T) (partitionMap (graphLabel G T) (monomial m c)) ∈ edgeIdeal G := by
  rw [partitionMap_monomial,paramRepMap_monomial]
  have h := graphFiber_binomial (K:=K) G T hT (paramDegree_fiber (paramRep_grade (graphLabel G T) m).symm)
  have he : (monomial m c : Poly V K) - monomial (paramRep (graphLabel G T) (paramDegree (graphLabel G T) m)) c =
      C c * (monomial m 1 - monomial (paramRep (graphLabel G T) (paramDegree (graphLabel G T) m)) 1) := by
    rw [mul_sub,C_mul_monomial,C_mul_monomial,mul_one]
  rw [he]
  exact (edgeIdeal G).mul_mem_left _ h

omit [DecidableRel G.Adj] in
theorem homogeneous_mem_edgeIdeal {F : Poly V K} {d : V → ℕ}
    (hF : IsWeightedHomogeneous blockWeight F d)
    (hm : F ∈ graphPrime G (supportColumns d)ᶜ) :
    F ∈ edgeIdeal G := by
  classical
  let T := (supportColumns d)ᶜ
  have hd : ∀ v∈T,d v=0 := by
    intro v hv
    change v∈(supportColumns d)ᶜ at hv
    simpa [mem_supportColumns] using hv
  have hz : partitionMap (graphLabel G T) F=0 := by
    have hh : cutParamMap T (graphLabel G T) F=0 := by
      have he : F ∈ graphPrime G T := hm
      rw [graphPrime,cutPartition_kernel] at he
      exact he
    change partitionMap (graphLabel G T) (kill T F)=0 at hh
    rwa [homogeneous_kill_free hF hd] at hh
  have hdif : F-paramRepMap (graphLabel G T) (partitionMap (graphLabel G T) F)∈edgeIdeal G := by
    have h := MvPolynomial.as_sum F
    nth_rw 1 [h]
    rw [show partitionMap (graphLabel G T) F = ∑ m∈F.support,
      partitionMap (graphLabel G T) (monomial m (coeff m F)) by rw [← map_sum,← h]]
    rw [map_sum,← Finset.sum_sub_distrib]
    apply (edgeIdeal G).sum_mem
    intro m hmem
    exact monomial_graph_rep_difference G (by
      change (supportColumns d)ᶜ=(active m)ᶜ
      rw [active_eq_columns (hF (MvPolynomial.mem_support_iff.mp hmem))]) _
  simpa [hz] using hdif

omit [DecidableRel G.Adj] in
theorem allGraphPrimes_le_edgeIdeal :
    (⨅ T : Finset V, graphPrime (K:=K) G T) ≤ edgeIdeal G := by
  classical
  intro F h
  rw [Ideal.mem_iInf] at h
  have hcomponent : ∀ d : V → ℕ, weightedHomogeneousComponent blockWeight d F ∈ edgeIdeal G := by
    intro d
    apply homogeneous_mem_edgeIdeal G (weightedHomogeneousComponent_isWeightedHomogeneous _ _)
    exact projection_preserves_cutPartition (supportColumns d)ᶜ
      (graphLabel G (supportColumns d)ᶜ) F d (h _)
  rw [← sum_weightedHomogeneousComponent blockWeight F,
    finsum_eq_sum _ (weightedHomogeneousComponent_finsupp F)]
  exact (edgeIdeal G).sum_mem (fun d _ => hcomponent d)

omit [DecidableRel G.Adj] in
theorem radical_decomposition_all_sets :
    edgeIdeal (K:=K) G = ⨅ T : Finset V, graphPrime G T :=
  le_antisymm (le_iInf (edgeIdeal_le_graphPrime G)) (allGraphPrimes_le_edgeIdeal G)


theorem conn_erase_low_degree {T : Finset V} {t a b : V} (ht : t∈T)
    (hdeg : (outsideNeighbors G T t).card ≤ 1)
    (ha : a∉T) (hb : b∉T) (h : ConnectedOutside G (T.erase t) a b) :
    ConnectedOutside G T a b := by
  obtain ⟨p,hp⟩ := conn_path G h
  refine ⟨p.val,?_⟩
  intro v hv hvt
  have hvnot := hp v hv
  have he : v=t := by
    by_contra hn
    exact hvnot (Finset.mem_erase.mpr ⟨hn,hvt⟩)
  subst v
  obtain ⟨i,hi,hl⟩ := Walk.mem_support_iff_exists_getVert.mp hv
  have hi0 : 0 < i := by
    by_contra hn
    have hz : i=0 := by omega
    have he : p.val.getVert i ∈ T := hi ▸ ht
    exact ha (by simpa [hz] using he)
  have hiL : i < p.val.length := by
    by_contra hn
    have hz : i=p.val.length := by omega
    have he : p.val.getVert i ∈ T := hi ▸ ht
    exact hb (by simpa [hz] using he)
  obtain ⟨h1,h2,hneq⟩ := internal_path_neighbors G p hi0 hiL
  have h1' : G.Adj t (p.val.getVert (i-1)) := hi ▸ h1
  have h2' : G.Adj t (p.val.getVert (i+1)) := hi ▸ h2
  have hnot : ∀ z∈p.val.support, z≠t → z∉T := by
    intro z hz hn hzt
    exact hp z hz (Finset.mem_erase.mpr ⟨hn,hzt⟩)
  have hm1 : p.val.getVert (i-1) ∈ outsideNeighbors G T t :=
    mem_outsideNeighbors G |>.mpr ⟨h1',hnot _ (p.val.getVert_mem_support _) h1'.ne.symm⟩
  have hm2 : p.val.getVert (i+1) ∈ outsideNeighbors G T t :=
    mem_outsideNeighbors G |>.mpr ⟨h2',hnot _ (p.val.getVert_mem_support _) h2'.ne.symm⟩
  have hsub : {p.val.getVert (i-1),p.val.getVert (i+1)} ⊆ outsideNeighbors G T t := by
    simp [Finset.insert_subset_iff,hm1,hm2]
  have hh := Finset.card_le_card hsub
  simp [hneq] at hh
  omega

theorem graphPrime_erase_low_degree_le {T : Finset V} {t : V} (ht : t∈T)
    (hdeg : (outsideNeighbors G T t).card ≤ 1) :
    graphPrime (K:=K) G (T.erase t) ≤ graphPrime G T := by
  rw [graphPrime_generators G (T.erase t)]
  apply sup_le
  · apply Ideal.span_le.mpr
    rintro F ⟨⟨v,r⟩,hv,rfl⟩
    exact graphPrime_X_mem G T (Finset.mem_erase.mp hv).2 r
  · apply Ideal.span_le.mpr
    rintro F ⟨a,b,hab,rfl⟩
    by_cases ha : a∈T
    · exact graphPrime_det_cut_mem G T (Or.inl ha)
    · by_cases hb : b∈T
      · exact graphPrime_det_cut_mem G T (Or.inr hb)
      · exact graphPrime_det_conn_mem G T (conn_erase_low_degree G ht hdeg ha hb hab)

theorem exists_allowable_below (T : Finset V) :
    ∃ U, U⊆T ∧ Cutset G U ∧ graphPrime (K:=K) G U ≤ graphPrime G T := by
  classical
  induction he : T.card using Nat.strong_induction_on generalizing T with
  | h N ih =>
    by_cases h : Cutset G T
    · exact ⟨T,subset_rfl,h,le_rfl⟩
    · unfold Cutset at h
      push Not at h
      obtain ⟨t,ht,hdeg⟩ := h
      have hl : (T.erase t).card<N := by rw [← he]; exact Finset.card_erase_lt_of_mem ht
      obtain ⟨U,hU,hUc,hUl⟩ := ih _ hl (T.erase t) rfl
      exact ⟨U,hU.trans (erase_subset _ _),hUc,
        hUl.trans (graphPrime_erase_low_degree_le G ht (by omega))⟩

theorem decomposedIdeal_eq_all_sets :
    decomposedIdeal (K:=K) G = ⨅ T : Finset V, graphPrime G T := by
  apply le_antisymm
  · apply le_iInf
    intro T
    obtain ⟨U,hUT,hU,hle⟩ := exists_allowable_below (K:=K) G T
    exact (iInf_le (fun S : {S : Finset V // Cutset G S} => graphPrime (K:=K) G S.val) ⟨U,hU⟩).trans hle
  · apply le_iInf
    intro T
    exact iInf_le (fun S : Finset V => graphPrime (K:=K) G S) T.val

theorem radical_decomposition : edgeIdeal (K:=K) G = decomposedIdeal G :=
  (radical_decomposition_all_sets G).trans (decomposedIdeal_eq_all_sets G).symm

theorem edgeIdeal_radical : (edgeIdeal (K:=K) G).IsRadical := by
  rw [radical_decomposition G,decomposedIdeal]
  exact Ideal.isRadical_iInf _ (fun T => (graphPrime_isPrime G T.val).isRadical)

theorem local_v_number_threshold {T : Finset V}
    (hG : G.IsAcyclic) (hT : Cutset G T) (D : ℕ) :
    (∃ F : Poly V K, F.IsHomogeneous F.totalDegree ∧
      (edgeIdeal G).colon {F}=graphPrime G T ∧ F.totalDegree≤D) ↔
    ∃ P : V → Finset V, Selected (fullAttached G T) T P ∧ objective G T P≤D :=
  local_v_number_threshold_of_decomposition G hG hT (radical_decomposition G) D


theorem exists_graphPrime_le_prime {Q : Ideal (Poly V K)} (hQ : Q.IsPrime)
    (h : edgeIdeal G ≤ Q) :
    ∃ T, Cutset G T ∧ graphPrime G T ≤ Q := by
  classical
  rw [radical_decomposition G,decomposedIdeal,← Finset.inf_univ_eq_iInf] at h
  obtain ⟨T,_,hT⟩ := (hQ.inf_le').mp h
  exact ⟨T.val,T.property,hT⟩

theorem graphPrime_minimal_iff (hG : G.IsAcyclic) (Q : Ideal (Poly V K)) :
    Q ∈ (edgeIdeal G).minimalPrimes ↔ ∃ T, Cutset G T ∧ Q=graphPrime G T := by
  constructor
  · intro h
    obtain ⟨T,hT,hQT⟩ := exists_graphPrime_le_prime G h.1.1 h.1.2
    have hh := h.2 ⟨graphPrime_isPrime G T,edgeIdeal_le_graphPrime G T⟩ hQT
    exact ⟨T,hT,le_antisymm hh hQT⟩
  · rintro ⟨T,hT,rfl⟩
    refine ⟨⟨graphPrime_isPrime G T,edgeIdeal_le_graphPrime G T⟩,?_⟩
    intro I hI hle
    obtain ⟨U,hU,hUl⟩ := exists_graphPrime_le_prime G hI.1 hI.2
    have he : U=T := by
      by_contra hn
      exact graphPrimes_incomparable (K:=K) G hG hU hT hn (hUl.trans hle)
    exact he ▸ hUl

theorem prime_colon_graphPrime (F : Poly V K) (h : ((edgeIdeal G).colon {F}).IsPrime) :
    ∃ T, Cutset G T ∧ (edgeIdeal G).colon {F}=graphPrime G T := by
  classical
  let Q := (edgeIdeal G).colon {F}
  let J : {T : Finset V // Cutset G T} → Ideal (Poly V K) := fun T => (graphPrime G T.val).colon {F}
  have hQ : Q = ⨅ T,J T := by
    unfold Q J
    rw [radical_decomposition G,decomposedIdeal,Submodule.iInf_colon]
  have he : (univ.inf J)=Q := by rw [Finset.inf_univ_eq_iInf,← hQ]
  obtain ⟨T,_,hT⟩ := ((show Q.IsPrime from h).inf_le').mp (show univ.inf J ≤ Q from he.le)
  have hQT : Q ≤ J T := by rw [hQ]; exact iInf_le J T
  have hJ : J T = Q := le_antisymm hT hQT
  have hn : F∉graphPrime G T.val := by
    intro hF
    have htop : J T = ⊤ := by
      rw [Ideal.eq_top_iff_one]
      exact Submodule.mem_colon_singleton.mpr (by simpa using hF)
    exact h.ne_top (hJ.symm.trans htop)
  have hJP : J T = graphPrime G T.val := by
    ext E
    change E∈(graphPrime G T.val).colon {F} ↔ _
    rw [Submodule.mem_colon_singleton]
    constructor
    · intro hEF
      exact ((graphPrime_isPrime G T.val).mem_or_mem (show E*F∈graphPrime G T.val from hEF)).resolve_right hn
    · intro hE
      exact (graphPrime G T.val).mul_mem_right F hE
  exact ⟨T.val,T.property,hJ.symm.trans hJP⟩

theorem global_v_number_threshold (hG : G.IsAcyclic) (D : ℕ) :
    (∃ F : Poly V K, F.IsHomogeneous F.totalDegree ∧
      ((edgeIdeal G).colon {F}).IsPrime ∧ F.totalDegree≤D) ↔
    ∃ T, Cutset G T ∧ ∃ P : V → Finset V, Selected (fullAttached G T) T P ∧ objective G T P≤D := by
  constructor
  · rintro ⟨F,hF,hC,hD⟩
    obtain ⟨T,hT,hCT⟩ := prime_colon_graphPrime G F hC
    obtain ⟨P,hP,hobj⟩ := (local_v_number_threshold (K:=K) G hG hT D).mp ⟨F,hF,hCT,hD⟩
    exact ⟨T,hT,P,hP,hobj⟩
  · rintro ⟨T,hT,P,hP,hobj⟩
    obtain ⟨F,hF,hC,hD⟩ := (local_v_number_threshold (K:=K) G hG hT D).mpr ⟨P,hP,hobj⟩
    exact ⟨F,hF,hC.symm ▸ graphPrime_isPrime G T,hD⟩

theorem local_minimum_formula {T : Finset V} (hG : G.IsAcyclic) (hT : Cutset G T) :
    ∃ d : ℕ,
      (∃ F : Poly V K, F.IsHomogeneous d ∧ F.totalDegree=d ∧ (edgeIdeal G).colon {F}=graphPrime G T) ∧
      (∀ F : Poly V K, F.IsHomogeneous F.totalDegree → (edgeIdeal G).colon {F}=graphPrime G T → d≤F.totalDegree) ∧
      (∃ P : V → Finset V, Selected (fullAttached G T) T P ∧ objective G T P=d) ∧
      (∀ P : V → Finset V, Selected (fullAttached G T) T P → d≤objective G T P) := by
  classical
  have hEx : ∃ d, ∃ P : V → Finset V, Selected (fullAttached G T) T P ∧ objective G T P=d := by
    obtain ⟨P,hP⟩ := feasible_pairs_exist G T hG hT
    exact ⟨objective G T P,P,hP,rfl⟩
  let d := Nat.find hEx
  obtain ⟨P,hP,hPd⟩ := Nat.find_spec hEx
  have hmin : ∀ P : V → Finset V, Selected (fullAttached G T) T P → d≤objective G T P :=
    fun Q hQ => Nat.find_min' hEx ⟨Q,hQ,rfl⟩
  obtain ⟨F,hF,hsep,hdeg⟩ := separator_degree_upper (K:=K) G hG hP
  have hcolon : (edgeIdeal G).colon {F}=graphPrime G T := by
    rw [radical_decomposition G]
    exact (colon_iff_separator G T hG hT F).mpr hsep
  have hminF : ∀ E : Poly V K, E.IsHomogeneous E.totalDegree →
      (edgeIdeal G).colon {E}=graphPrime G T → d≤E.totalDegree := by
    intro E hE hEC
    obtain ⟨Q,hQ,hobj⟩ := (local_v_number_threshold (K:=K) G hG hT E.totalDegree).mp ⟨E,hE,hEC,le_rfl⟩
    exact le_trans (hmin Q hQ) hobj
  have hhomd : F.IsHomogeneous d := by
    dsimp [d]
    rw [← hPd]
    exact hF
  exact ⟨d,⟨F,hhomd,hdeg.trans hPd,hcolon⟩,hminF,⟨P,hP,hPd⟩,hmin⟩

end TreeRadicalDecomposition

#print axioms TreeRadicalDecomposition.colTotal
#print axioms TreeRadicalDecomposition.sameTotals
#print axioms TreeRadicalDecomposition.active
#print axioms TreeRadicalDecomposition.mem_active
#print axioms TreeRadicalDecomposition.downExp_le_positive
#print axioms TreeRadicalDecomposition.swap_totals
#print axioms TreeRadicalDecomposition.swap_active
#print axioms TreeRadicalDecomposition.swap_comp_nonfull
#print axioms TreeRadicalDecomposition.swap_comp_full
#print axioms TreeRadicalDecomposition.edge_swap_mem
#print axioms TreeRadicalDecomposition.binomial_mem_trans
#print axioms TreeRadicalDecomposition.path_swap_mem
#print axioms TreeRadicalDecomposition.partition_surplus_deficit
#print axioms TreeRadicalDecomposition.partition_swap_fiber
#print axioms TreeRadicalDecomposition.graphFiber_binomial
#print axioms TreeRadicalDecomposition.edgeIdeal_le_graphPrime
#print axioms TreeRadicalDecomposition.active_eq_columns
#print axioms TreeRadicalDecomposition.monomial_graph_rep_difference
#print axioms TreeRadicalDecomposition.homogeneous_mem_edgeIdeal
#print axioms TreeRadicalDecomposition.allGraphPrimes_le_edgeIdeal
#print axioms TreeRadicalDecomposition.radical_decomposition_all_sets
#print axioms TreeRadicalDecomposition.conn_erase_low_degree
#print axioms TreeRadicalDecomposition.graphPrime_erase_low_degree_le
#print axioms TreeRadicalDecomposition.exists_allowable_below
#print axioms TreeRadicalDecomposition.decomposedIdeal_eq_all_sets
#print axioms TreeRadicalDecomposition.radical_decomposition
#print axioms TreeRadicalDecomposition.edgeIdeal_radical
#print axioms TreeRadicalDecomposition.local_v_number_threshold
#print axioms TreeRadicalDecomposition.exists_graphPrime_le_prime
#print axioms TreeRadicalDecomposition.graphPrime_minimal_iff
#print axioms TreeRadicalDecomposition.prime_colon_graphPrime
#print axioms TreeRadicalDecomposition.global_v_number_threshold
#print axioms TreeRadicalDecomposition.local_minimum_formula
