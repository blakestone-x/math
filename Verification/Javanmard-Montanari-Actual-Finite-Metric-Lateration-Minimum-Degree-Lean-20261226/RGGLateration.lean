import Mathlib
open Finset
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace RGGLateration
variable {V M C : Type*} [Fintype V] [DecidableEq V] [MetricSpace M]
def adjacent (pos : V → M) (r : ℝ) (x y : V) : Prop := x≠y ∧ dist (pos x) (pos y) ≤ r
noncomputable def neighbors (pos : V → M) (r : ℝ) (s : Finset V) (x : V) : Finset V := by
  classical
  exact s.filter (adjacent pos r x)
lemma mem_neighbors (pos : V → M) (r : ℝ) (s : Finset V) (x y : V) :
    y∈neighbors pos r s x ↔ y∈s ∧ adjacent pos r x y := by
  classical
  simp [neighbors]
lemma adjacent_symm (pos : V → M) (r : ℝ) (x y : V) (h : adjacent pos r x y) :
    adjacent pos r y x := ⟨h.1.symm,by rw [dist_comm]; exact h.2⟩
lemma neighbors_mono (pos : V → M) {r r' : ℝ} (hr : r ≤ r') {s s' : Finset V} (hs : s⊆s') (x : V) :
    neighbors pos r s x ⊆ neighbors pos r' s' x := by
  intro y hy
  obtain ⟨hmem,hadj⟩ := (mem_neighbors pos r s x y).mp hy
  exact (mem_neighbors pos r' s' x y).mpr ⟨hs hmem,hadj.1,hadj.2.trans hr⟩
inductive LaterationOrder (pos : V → M) (r : ℝ) (k : ℕ) : List V → Prop
  | nil : LaterationOrder pos r k []
  | append {l : List V} {x : V} :
      LaterationOrder pos r k l → x∉l →
      (if l.length < k then ∀y∈l, adjacent pos r x y else k ≤ (neighbors pos r l.toFinset x).card) →
      LaterationOrder pos r k (x::l)
lemma order_nodup {pos : V → M} {r : ℝ} {k : ℕ} {l : List V}
    (h : LaterationOrder pos r k l) : l.Nodup := by
  induction h with
  | nil => simp
  | append hl hx hy ih => exact List.nodup_cons.mpr ⟨hx,ih⟩
lemma order_radius_mono {pos : V → M} {r r' : ℝ} {k : ℕ} {l : List V}
    (hr : r ≤ r') (h : LaterationOrder pos r k l) : LaterationOrder pos r' k l := by
  induction h with
  | nil => exact .nil
  | @append l x hl hx hy ih =>
    apply LaterationOrder.append ih hx
    split_ifs with hs
    · rw [if_pos hs] at hy
      exact fun y hmem => ⟨(hy y hmem).1,(hy y hmem).2.trans hr⟩
    · rw [if_neg hs] at hy
      exact hy.trans (Finset.card_le_card (neighbors_mono pos hr (Subset.rfl) x))
noncomputable def outsideBall (pos : V → M) (x : V) (h : ℝ) : Finset V := by
  classical
  exact univ.filter (fun y => h < dist (pos x) (pos y))
lemma mem_outsideBall (pos : V → M) (x : V) (h : ℝ) (y : V) :
    y∈outsideBall pos x h ↔ h < dist (pos x) (pos y) := by
  classical
  simp [outsideBall]
def pairExclusion (pos : V → M) (r0 D : ℝ) (k : ℕ) : Prop :=
    ∀ x y : V, x≠y → dist (pos x) (pos y) ≤ D →
      k ≤ (neighbors pos r0 (outsideBall pos x (dist (pos x) (pos y))) x).card ∨
      k ≤ (neighbors pos r0 (outsideBall pos x (dist (pos x) (pos y))) y).card
theorem deterministic_residual_completion (pos : V → M) (hinj : Function.Injective pos)
    (r0 r D : ℝ) (hr : r0 ≤ r) (k : ℕ) (core : List V)
    (hcore : LaterationOrder pos r0 k core) (hkcore : k ≤ core.length)
    (cluster : V → C)
    (hsep : ∀ x y : V, x∉core → y∉core → cluster x≠cluster y → ¬adjacent pos r x y)
    (hdiam : ∀ x y : V, x∉core → y∉core → cluster x=cluster y → dist (pos x) (pos y) ≤ D)
    (hdegree : ∀ x : V, k ≤ (neighbors pos r univ x).card)
    (hpair : pairExclusion pos r0 D k) :
    ∃ l : List V, LaterationOrder pos r k l ∧ l.toFinset=univ := by
  classical
  let good : Finset (Finset V) := univ.filter (fun s =>
      core.toFinset⊆s ∧ ∃ l : List V, LaterationOrder pos r k l ∧ l.toFinset=s)
  have hgood : good.Nonempty := by
    refine ⟨core.toFinset, mem_filter.mpr ⟨mem_univ _,Subset.rfl,core,order_radius_mono hr hcore,rfl⟩⟩
  obtain ⟨s,hs,hmax⟩ := Finset.exists_max_image good Finset.card hgood
  obtain ⟨hcores,l,hl,hls⟩ := (mem_filter.mp hs).2
  have hklen : k ≤ l.length := by
    have h := Finset.card_le_card hcores
    rw [List.toFinset_card_of_nodup (order_nodup hcore),← hls,List.toFinset_card_of_nodup (order_nodup hl)] at h
    exact hkcore.trans h
  by_cases hfull : s=univ
  · exact ⟨l,hl,hls.trans hfull⟩
  have hstop : ∀ x∉s, (neighbors pos r s x).card < k := by
    intro x hx
    by_contra! h
    have hx' : x∉l := by simpa [← hls] using hx
    have hn : LaterationOrder pos r k (x::l) := by
      apply LaterationOrder.append hl hx'
      rw [if_neg (by omega),hls]
      exact h
    have hnew : insert x s∈good := by
      exact mem_filter.mpr ⟨mem_univ _,hcores.trans (subset_insert _ _),x::l,hn,by simp [hls]⟩
    have hh := hmax _ hnew
    rw [card_insert_of_notMem hx] at hh
    omega
  have hrest : ∃ x : V, x∉s := by
    by_contra! h
    exact hfull (Finset.eq_univ_iff_forall.mpr h)
  obtain ⟨v,hv⟩ := hrest
  have hncore : ∀ x∉s, x∉core := by
    intro x hx hmem
    exact hx (hcores (List.mem_toFinset.mpr hmem))
  let J : Finset V := univ.filter (fun x => x∉s ∧ cluster x=cluster v)
  have hJ : ∀ x : V, x∈J ↔ x∉s ∧ cluster x=cluster v := by intro x; simp [J]
  have hvJ : v∈J := (hJ v).mpr ⟨hv,rfl⟩
  have hneighbor : ∃ u : V, u∉s ∧ adjacent pos r v u := by
    by_contra! hh
    have hsub : neighbors pos r univ v ⊆ neighbors pos r s v := by
      intro u hu
      have hadj := (mem_neighbors pos r univ v u).mp hu
      exact (mem_neighbors pos r s v u).mpr ⟨by by_contra! hs'; exact hh u hs' hadj.2,hadj.2⟩
    have hle := (hdegree v).trans (Finset.card_le_card hsub)
    exact (not_le_of_gt (hstop v hv)) hle
  obtain ⟨u,hu,hvu⟩ := hneighbor
  have hcu : cluster u=cluster v := by
    by_contra! hh
    exact hsep v u (hncore v hv) (hncore u hu) (Ne.symm hh) hvu
  have huJ : u∈J := (hJ u).mpr ⟨hu,hcu⟩
  obtain ⟨p,hp,hpmax⟩ := Finset.exists_max_image (J ×ˢ J) (fun p => dist (pos p.1) (pos p.2))
      ⟨(v,u),mem_product.mpr ⟨hvJ,huJ⟩⟩
  rcases p with ⟨x,y⟩
  obtain ⟨hxJ,hyJ⟩ := mem_product.mp hp
  have hx := ((hJ x).mp hxJ).1
  have hy := ((hJ y).mp hyJ).1
  have hxy : x≠y := by
    have hd : dist (pos v) (pos u) ≤ dist (pos x) (pos y) :=
      hpmax (v,u) (mem_product.mpr ⟨hvJ,huJ⟩)
    intro he
    subst y
    rw [dist_self] at hd
    exact (not_le_of_gt (dist_pos.mpr (fun he => hvu.1 (hinj he)))) hd
  have hD : dist (pos x) (pos y) ≤ D := hdiam x y (hncore x hx) (hncore y hy)
    (((hJ x).mp hxJ).2.trans (((hJ y).mp hyJ).2.symm))
  have hball : ∀ z∈J, dist (pos x) (pos z) ≤ dist (pos x) (pos y) := by
    intro z hz
    exact hpmax (x,z) (mem_product.mpr ⟨hxJ,hz⟩)
  have hout : ∀ z∈J,
      neighbors pos r0 (outsideBall pos x (dist (pos x) (pos y))) z ⊆ neighbors pos r s z := by
    intro z hz w hw
    obtain ⟨hwout,hadj⟩ := (mem_neighbors pos r0 _ z w).mp hw
    have hNotJ : w∉J := by
      intro hwJ
      exact (not_lt_of_ge (hball w hwJ)) ((mem_outsideBall pos x _ w).mp hwout)
    have hAdj : adjacent pos r z w := ⟨hadj.1,hadj.2.trans hr⟩
    have hWs : w∈s := by
      by_contra! hW
      have hcc : cluster z≠cluster w := by
        intro he
        exact hNotJ ((hJ w).mpr ⟨hW,he.symm.trans ((hJ z).mp hz).2⟩)
      exact hsep z w (hncore z ((hJ z).mp hz).1) (hncore w hW) hcc hAdj
    exact (mem_neighbors pos r s z w).mpr ⟨hWs,hAdj⟩
  rcases hpair x y hxy hD with h | h
  · exact False.elim ((not_le_of_gt (hstop x hx)) (h.trans (Finset.card_le_card (hout x hxJ))))
  · exact False.elim ((not_le_of_gt (hstop y hy)) (h.trans (Finset.card_le_card (hout y hyJ))))
#print axioms deterministic_residual_completion
end RGGLateration

namespace RGGLateration
variable {V M : Type*} [Fintype V] [DecidableEq V] [MetricSpace M]
lemma order_seed_clique {pos : V → M} {r : ℝ} {k : ℕ} {l : List V}
    (h : LaterationOrder pos r k l) (hsize : l.length ≤ k) :
    ∀ x∈l, ∀ y∈l, x≠y → adjacent pos r x y := by
  induction h with
  | nil => simp
  | @append l v hl hv hnew ih =>
    have hlt : l.length < k := by simp at hsize; omega
    rw [if_pos hlt] at hnew
    intro x hx y hy hxy
    simp only [List.mem_cons] at hx hy
    rcases hx with rfl | hx <;> rcases hy with rfl | hy
    · exact False.elim (hxy rfl)
    · exact hnew y hy
    · exact adjacent_symm pos r _ _ (hnew x hx)
    · exact ih (by omega) x hx y hy hxy
lemma neighbors_subset (pos : V → M) (r : ℝ) (s : Finset V) (x : V) :
    neighbors pos r s x⊆s := by
  intro y hy; exact (mem_neighbors pos r s x y).mp hy |>.1
theorem order_min_degree {pos : V → M} {r : ℝ} {k : ℕ} {l : List V}
    (h : LaterationOrder pos r k l) (hsize : k < l.length) :
    ∀ x∈l, k ≤ (neighbors pos r l.toFinset x).card := by
  classical
  induction h with
  | nil => simp at hsize
  | @append l v hl hv hnew ih =>
    have hkl : k ≤ l.length := by simp at hsize; omega
    rw [if_neg (by omega)] at hnew
    intro x hx
    have hsub : l.toFinset⊆(v::l).toFinset := by simp
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hnew.trans (Finset.card_le_card (neighbors_mono pos le_rfl hsub _))
    · by_cases he : k < l.length
      · exact (ih he x hx).trans (Finset.card_le_card (neighbors_mono pos le_rfl hsub _))
      · have hk : l.length=k := by omega
        have hcard : l.toFinset.card=k := (List.toFinset_card_of_nodup (order_nodup hl)).trans hk
        have hN : neighbors pos r l.toFinset v=l.toFinset := by
          apply Finset.eq_of_subset_of_card_le (neighbors_subset pos r _ _)
          rw [hcard]
          exact hnew
        have hxv : adjacent pos r x v := by
          have h' : x∈neighbors pos r l.toFinset v := by rw [hN]; exact List.mem_toFinset.mpr hx
          exact adjacent_symm pos r _ _ ((mem_neighbors pos r _ _ _).mp h').2
        have hclique := order_seed_clique hl hk.le
        have hSel : insert v (l.toFinset.erase x) ⊆ neighbors pos r (v::l).toFinset x := by
          intro z hz
          rcases mem_insert.mp hz with rfl | hz
          · exact (mem_neighbors pos r _ _ _).mpr ⟨by simp,hxv⟩
          · have hz' := mem_erase.mp hz
            exact (mem_neighbors pos r _ _ _).mpr
              ⟨hsub hz'.2,hclique x hx z (List.mem_toFinset.mp hz'.2) hz'.1.symm⟩
        have hnv : v∉l.toFinset.erase x := by simp [hv]
        have hC := Finset.card_le_card hSel
        rw [card_insert_of_notMem hnv,card_erase_of_mem (List.mem_toFinset.mpr hx),hcard] at hC
        omega
theorem full_order_min_degree (pos : V → M) (r : ℝ) (k : ℕ) (l : List V)
    (h : LaterationOrder pos r k l) (hfull : l.toFinset=univ) (hn : k < Fintype.card V) :
    ∀ x : V, k ≤ (neighbors pos r univ x).card := by
  have hcard : l.length=Fintype.card V := by
    rw [← List.toFinset_card_of_nodup (order_nodup h),hfull,card_univ]
  intro x
  rw [← hfull]
  exact order_min_degree h (by omega) x (List.mem_toFinset.mp (by simp [hfull]))
#print axioms order_seed_clique
#print axioms full_order_min_degree
end RGGLateration

namespace RGGLateration
open Finset
variable {V M C : Type*} [Fintype V] [DecidableEq V] [MetricSpace M]
theorem clique_has_order (pos : V → M) (r : ℝ) (k : ℕ) (s : Finset V)
    (hcl : ∀ x∈s, ∀ y∈s, x≠y → adjacent pos r x y) :
    ∃ l : List V, LaterationOrder pos r k l ∧ l.toFinset=s := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨[],.nil,by simp⟩
  | @insert x s hx ih =>
    obtain ⟨l,hl,hls⟩ := ih fun u hu v hv huv => hcl u (mem_insert_of_mem hu) v (mem_insert_of_mem hv) huv
    have hx' : x∉l := by simpa [← hls] using hx
    have hnew : ∀ y∈l, adjacent pos r x y := by
      intro y hy
      apply hcl x (mem_insert_self _ _) y (mem_insert_of_mem (by rwa [← hls,List.mem_toFinset]))
      exact fun he => hx' (he ▸ hy)
    refine ⟨x::l,LaterationOrder.append hl hx' ?_,by simp [hls]⟩
    split_ifs with hh
    · exact hnew
    · have he : neighbors pos r l.toFinset x=l.toFinset := by
        ext y
        rw [mem_neighbors]
        constructor
        · exact And.left
        · intro hy
          exact ⟨hy,hnew y (List.mem_toFinset.mp hy)⟩
      rw [he,List.toFinset_card_of_nodup (order_nodup hl)]
      omega
theorem dense_cells_core_order [Fintype C] [DecidableEq C] (pos : V → M) (r : ℝ) (k : ℕ)
    (cells : C → Finset V) (root : C) (rank : C→ℕ)
    (hroot : k ≤ (cells root).card)
    (hclique : ∀ x∈cells root, ∀ y∈cells root, x≠y → adjacent pos r x y)
    (hparent : ∀ c≠root, ∃ p : C, rank p < rank c ∧ k ≤ (cells p).card ∧
      ∀ x∈cells c, ∀ y∈cells p, adjacent pos r x y) :
    ∃ l : List V, LaterationOrder pos r k l ∧ k ≤ l.length ∧
        l.toFinset=(univ : Finset C).biUnion cells := by
  classical
  let U := (univ : Finset C).biUnion cells
  have hcU : ∀ c, cells c⊆U := by intro c x hx; exact mem_biUnion.mpr ⟨c,mem_univ _,hx⟩
  obtain ⟨l0,hl0,hl0s⟩ := clique_has_order pos r k (cells root) hclique
  let good : Finset (Finset V) := univ.filter (fun s =>
     cells root⊆s ∧ s⊆U ∧ ∃ l : List V, LaterationOrder pos r k l ∧ l.toFinset=s)
  have hgood : good.Nonempty := ⟨cells root,mem_filter.mpr ⟨mem_univ _,Subset.rfl,hcU root,l0,hl0,hl0s⟩⟩
  obtain ⟨s,hs,hmax⟩ := Finset.exists_max_image good Finset.card hgood
  obtain ⟨hrs,hsU,l,hl,hls⟩ := (mem_filter.mp hs).2
  have hklen : k ≤ l.length := by
    have h := Finset.card_le_card hrs
    rw [← hls,List.toFinset_card_of_nodup (order_nodup hl)] at h
    exact hroot.trans h
  refine ⟨l,hl,hklen,?_⟩
  change l.toFinset=U
  rw [hls]
  apply Finset.Subset.antisymm hsU
  by_contra! h
  obtain ⟨x,hxU,hxs⟩ := Finset.not_subset.mp h
  have hex : ∃ c : C, ¬cells c⊆s := by
    obtain ⟨c,_,hc⟩ := mem_biUnion.mp hxU
    exact ⟨c,fun h => hxs (h hc)⟩
  let bad : Finset C := univ.filter (fun c => ¬cells c⊆s)
  have hb : bad.Nonempty := by
    obtain ⟨c,hc⟩ := hex
    exact ⟨c,mem_filter.mpr ⟨mem_univ _,hc⟩⟩
  obtain ⟨c,hc,hmin⟩ := Finset.exists_min_image bad rank hb
  have hcs : ¬cells c⊆s := (mem_filter.mp hc).2
  have hcr : c≠root := by intro he; subst c; exact hcs hrs
  obtain ⟨p,hpr,hkp,hadj⟩ := hparent c hcr
  have hps : cells p⊆s := by
    by_contra! hh
    exact (not_le_of_gt hpr) (hmin p (mem_filter.mpr ⟨mem_univ _,hh⟩))
  obtain ⟨v,hvc,hvs⟩ := Finset.not_subset.mp hcs
  have hNeigh : cells p⊆neighbors pos r s v := by
    intro w hw
    exact (mem_neighbors pos r s v w).mpr ⟨hps hw,hadj v hvc w hw⟩
  have hv' : v∉l := by simpa [← hls] using hvs
  have hn : LaterationOrder pos r k (v::l) := by
    apply LaterationOrder.append hl hv'
    rw [if_neg (by omega),hls]
    exact hkp.trans (Finset.card_le_card hNeigh)
  have hnew : insert v s∈good := by
    refine mem_filter.mpr ⟨mem_univ _,hrs.trans (subset_insert _ _),?_,v::l,hn,by simp [hls]⟩
    exact insert_subset (hcU c hvc) hsU
  have hh := hmax _ hnew
  rw [card_insert_of_notMem hvs] at hh
  omega
#print axioms clique_has_order
#print axioms dense_cells_core_order
end RGGLateration

namespace RGGLateration
open Finset
variable {V M C DCell : Type*} [Fintype V] [DecidableEq V] [MetricSpace M]
    [Fintype DCell] [DecidableEq DCell]
theorem deterministic_cells_lateration_iff_min_degree (pos : V → M) (hinj : Function.Injective pos)
    (r0 r D : ℝ) (hr : r0 ≤ r) (k : ℕ) (hn : k < Fintype.card V)
    (cells : DCell → Finset V) (root : DCell) (rank : DCell→ℕ)
    (hroot : k ≤ (cells root).card)
    (hclique : ∀ x∈cells root, ∀ y∈cells root, x≠y → adjacent pos r0 x y)
    (hparent : ∀ c≠root, ∃ p : DCell, rank p < rank c ∧ k ≤ (cells p).card ∧
      ∀ x∈cells c, ∀ y∈cells p, adjacent pos r0 x y)
    (cluster : V → C)
    (hsep : ∀ x y : V, x∉(univ : Finset DCell).biUnion cells →
      y∉(univ : Finset DCell).biUnion cells → cluster x≠cluster y → ¬adjacent pos r x y)
    (hdiam : ∀ x y : V, x∉(univ : Finset DCell).biUnion cells →
      y∉(univ : Finset DCell).biUnion cells → cluster x=cluster y → dist (pos x) (pos y) ≤ D)
    (hpair : pairExclusion pos r0 D k) :
    (∃ l : List V, LaterationOrder pos r k l ∧ l.toFinset=univ) ↔
    ∀ x : V, k ≤ (neighbors pos r univ x).card := by
  constructor
  · rintro ⟨l,hl,hfull⟩
    exact full_order_min_degree pos r k l hl hfull hn
  · intro hdegree
    obtain ⟨core,hcore,hkcore,hcoreeq⟩ := dense_cells_core_order pos r0 k cells root rank hroot hclique hparent
    have hsep' : ∀ x y : V, x∉core → y∉core → cluster x≠cluster y → ¬adjacent pos r x y := by
      intro x y hx hy hxy
      exact hsep x y (by simpa [← hcoreeq] using hx) (by simpa [← hcoreeq] using hy) hxy
    have hdiam' : ∀ x y : V, x∉core → y∉core → cluster x=cluster y → dist (pos x) (pos y) ≤ D := by
      intro x y hx hy hxy
      exact hdiam x y (by simpa [← hcoreeq] using hx) (by simpa [← hcoreeq] using hy) hxy
    exact deterministic_residual_completion pos hinj r0 r D hr k core hcore hkcore cluster hsep' hdiam' hdegree hpair
#print axioms deterministic_cells_lateration_iff_min_degree
end RGGLateration
