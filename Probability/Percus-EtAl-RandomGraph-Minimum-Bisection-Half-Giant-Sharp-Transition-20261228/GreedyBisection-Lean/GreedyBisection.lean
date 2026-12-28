import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic

namespace GreedyBisection
open Finset
open scoped BigOperators
noncomputable section
variable {I : Type} [DecidableEq I]

def volume (S : Finset I) (size : I→ℕ) : ℕ := ∑ i∈S,size i

def tail (S : Finset I) (size : I→ℕ) (t : ℕ) : Finset I :=
  S.filter (fun i=>t≤size i)

def excess (S : Finset I) (size : I→ℕ) (t : ℕ) : ℕ :=
  ∑ i∈S,(size i-t)

omit [DecidableEq I] in
theorem volume_mono (size : I→ℕ) {S T : Finset I} (h : S⊆T) :
    volume S size≤volume T size := sum_le_sum_of_subset h

omit [DecidableEq I] in
theorem excess_mono (size : I→ℕ) (t : ℕ) {S T : Finset I} (h : S⊆T) :
    excess S size t≤excess T size t := sum_le_sum_of_subset h

omit [DecidableEq I] in
theorem volume_excess_upper (S : Finset I) (size : I→ℕ) (t : ℕ) :
    volume S size≤t*S.card+excess S size t := by
  unfold volume excess
  have hs : ∑ i∈S,t=t*S.card := by simp [mul_comm]
  rw [←hs,←sum_add_distrib]
  exact sum_le_sum fun i hi=>by omega

omit [DecidableEq I] in
theorem volume_exact_of_selected (S T : Finset I) (size : I→ℕ) (t : ℕ)
    (hS : S⊆T) (hmin : ∀ i∈S,t≤size i)
    (hall : ∀ i∈T,t<size i→i∈S) :
    volume S size=t*S.card+excess T size t := by
  have he : excess S size t=excess T size t := by
    unfold excess
    apply sum_subset hS
    intro i hi hn
    exact Nat.sub_eq_zero_of_le (by by_contra! h; exact hn (hall i hi h))
  rw [←he]
  unfold volume excess
  have hs : ∑ i∈S,t=t*S.card := by simp [mul_comm]
  rw [←hs,←sum_add_distrib]
  apply sum_congr rfl
  intro i hi
  have h := hmin i hi
  omega

omit [DecidableEq I] in
theorem tail_decreasing (S : Finset I) (size : I→ℕ) {t u : ℕ} (htu : t≤u) :
    tail S size u⊆tail S size t := by
  intro i hi
  exact mem_filter.mpr ⟨(mem_filter.mp hi).1,htu.trans (mem_filter.mp hi).2⟩

omit [DecidableEq I] in
theorem exists_threshold (S : Finset I) (size : I→ℕ) (positive : ∀ i∈S,0<size i)
    (d : ℕ) (hd : 0<d) (hcapacity : d≤volume S size) :
    ∃ t : ℕ, 0<t ∧ volume (tail S size (t+1)) size<d ∧ d≤volume (tail S size t) size := by
  let M := ∑ i∈S,size i
  have hM : ∀ i∈S,size i≤M := fun i hi=>single_le_sum (f := size) (fun _ _=>Nat.zero_le _) hi
  have hzero : tail S size (M+1)=∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro i hi
    have hh := hM i (mem_filter.mp hi).1
    have h1 := (mem_filter.mp hi).2
    omega
  let P : ℕ→Prop := fun t=>volume (tail S size t) size<d
  have hex : ∃ t,P t := ⟨M+1,by simp [P,hzero,volume,hd]⟩
  classical
  let u := Nat.find hex
  have hu : P u := Nat.find_spec hex
  have h1 : tail S size 1=S := by
    ext i
    simp only [tail,mem_filter]
    exact ⟨fun h=>h.1,fun h=>⟨h,positive i h⟩⟩
  have hu' : 1<u := by
    by_contra! hn
    have hsub := tail_decreasing S size hn
    have hb := volume_mono size hsub
    rw [h1] at hb
    dsimp [P] at hu
    omega
  let t := u-1
  have htu : t+1=u := by dsimp [t]; omega
  refine ⟨t,by dsimp [t]; omega,by rw [htu]; exact hu,?_⟩
  exact le_of_not_gt (Nat.find_min hex (show t<u by dsimp [t]; omega))

theorem tail_split (S : Finset I) (size : I→ℕ) (t : ℕ) :
    tail S size t = tail S size (t+1) ∪ S.filter (fun i=>size i=t) := by
  ext i
  by_cases h : i∈S <;> simp [tail,h]
  omega

omit [DecidableEq I] in
theorem tail_tie_disjoint (S : Finset I) (size : I→ℕ) (t : ℕ) :
    Disjoint (tail S size (t+1)) (S.filter (fun i=>size i=t)) := by
  rw [disjoint_left]
  intro i hi hj
  have h1 := (mem_filter.mp hi).2
  have h2 := (mem_filter.mp hj).2
  omega

omit [DecidableEq I] in
theorem const_volume (S : Finset I) (size : I→ℕ) (t : ℕ)
    (h : ∀ i∈S,size i=t) : volume S size=t*S.card := by
  unfold volume
  rw [sum_congr rfl h]
  simp [mul_comm]

theorem greedy_selection (S : Finset I) (size : I→ℕ)
    (positive : ∀ i∈S,0<size i) (d : ℕ) (hd : 0<d) (hcapacity : d≤volume S size) :
    ∃ (G : Finset I) (t : ℕ), G⊆S ∧ 0<t ∧
      (∀ i∈G,t≤size i) ∧ (∀ i∈S,t<size i→i∈G) ∧
      d≤volume G size ∧ volume G size<d+t ∧
      volume G size=t*G.card+excess S size t ∧
      (∀ T⊆S,d≤volume T size→G.card≤T.card) := by
  obtain ⟨t,ht,hbelow,habove⟩ := exists_threshold S size positive d hd hcapacity
  let L := tail S size (t+1)
  let E := S.filter (fun i=>size i=t)
  have hdis : Disjoint L E := tail_tie_disjoint S size t
  have hcap : d≤volume L size+t*E.card := by
    rw [tail_split S size t,volume,sum_union hdis] at habove
    rw [←const_volume E size t (fun i hi=>(mem_filter.mp hi).2)]
    exact habove
  let r := d-volume L size
  have hr : 0<r := by dsimp [r,L]; omega
  have hrcap : r≤t*E.card := by dsimp [r]; omega
  classical
  let P : ℕ→Prop := fun k=>r≤t*k
  have hex : ∃ k,P k := ⟨E.card,hrcap⟩
  let k := Nat.find hex
  have hk : k≤E.card := Nat.find_min' hex hrcap
  have hkr : r≤t*k := Nat.find_spec hex
  have hkpos : 0<k := by
    by_contra! h
    have hz : k=0 := by omega
    rw [hz,mul_zero] at hkr
    omega
  have hklt : t*(k-1)<r := lt_of_not_ge (Nat.find_min hex (show k-1<k by omega))
  have hovershoot : t*k<r+t := by
    have he : (k-1)+1=k := by omega
    have hh : t*k=t*(k-1)+t := by
      calc
        t*k=t*((k-1)+1) := congrArg (fun x=>t*x) he.symm
        _ = _ := by rw [Nat.mul_add,Nat.mul_one]
    omega
  obtain ⟨K,hK,hKc⟩ := exists_subset_card_eq hk
  let G := L∪K
  have hLK : Disjoint L K := hdis.mono_right hK
  have hGsub : G⊆S := union_subset (filter_subset _ _) (hK.trans (filter_subset _ _))
  have hGmin : ∀ i∈G,t≤size i := by
    intro i hi
    rcases mem_union.mp hi with hi|hi
    · have hh := (mem_filter.mp hi).2
      omega
    · exact le_of_eq (mem_filter.mp (hK hi)).2.symm
  have hGlarge : ∀ i∈S,t<size i→i∈G := by
    intro i hi hh
    exact mem_union.mpr (Or.inl (mem_filter.mpr ⟨hi,hh⟩))
  have hvol : volume G size=volume L size+t*k := by
    unfold G volume
    rw [sum_union hLK,←volume,←volume,const_volume K size t (fun i hi => (mem_filter.mp (hK hi)).2),hKc]
  have hfit : d≤volume G size := by rw [hvol]; dsimp [r] at hkr; omega
  have hfit' : volume G size<d+t := by rw [hvol]; dsimp [r] at hovershoot; omega
  have hexact := volume_exact_of_selected G S size t hGsub hGmin hGlarge
  refine ⟨G,t,hGsub,ht,hGmin,hGlarge,hfit,hfit',hexact,?_⟩
  intro T hT hcover
  have hupper := volume_excess_upper T size t
  have hexcess := excess_mono size t hT
  by_contra! hsmall
  have hmul : t*T.card+t≤t*G.card := by
    rw [←Nat.mul_succ]
    exact Nat.mul_le_mul_left _ (by omega)
  omega

omit [DecidableEq I] in
theorem packed_excess (S : Finset I) (size : I→ℕ) (t v : ℕ)
    (hcap : volume S size≤v) : excess S size t≤v-t := by
  classical
  by_cases h : ∃ i∈S,t≤size i
  · obtain ⟨i,hi,hti⟩ := h
    have he : excess S size t=excess (S.erase i) size t+(size i-t) := by
      unfold excess
      exact (sum_erase_add (f := fun j=>size j-t) _ hi).symm
    have hv : volume S size=volume (S.erase i) size+size i := by
      unfold volume
      exact (sum_erase_add (f := size) _ hi).symm
    have hlt : excess (S.erase i) size t≤volume (S.erase i) size := by
      exact sum_le_sum fun j _=>Nat.sub_le _ _
    omega
  · have hz : excess S size t=0 := by
      unfold excess
      apply sum_eq_zero
      intro i hi
      exact Nat.sub_eq_zero_of_le (by by_contra! hh; exact h ⟨i,hi,hh.le⟩)
    simp [hz]

omit [DecidableEq I] in
theorem branch_charge {V J : Type} [DecidableEq V] [DecidableEq J]
    (C : Finset I) (B : Finset J) (comp : I→Finset V) (branch : J→Finset V)
    (assign : I→J) (hassign : ∀ i∈C,assign i∈B)
    (hdis : (C : Set I).PairwiseDisjoint comp)
    (hcontain : ∀ i∈C,comp i⊆branch (assign i)) (t : ℕ) :
    excess C (fun i=>(comp i).card) t≤excess B (fun j=>(branch j).card) t := by
  let fiber := fun j : J=>C.filter (fun i=>assign i=j)
  have hcap (j : J) : volume (fiber j) (fun i=>(comp i).card)≤(branch j).card := by
    have hsub : (fiber j).biUnion comp⊆branch j := by
      intro x hx
      obtain ⟨i,hi,hxi⟩ := mem_biUnion.mp hx
      obtain ⟨hC,he⟩ := mem_filter.mp hi
      exact he ▸ hcontain i hC hxi
    have hc := card_le_card hsub
    rw [card_biUnion] at hc
    · exact hc
    · intro i hi k hk hik
      exact hdis (mem_filter.mp hi).1 (mem_filter.mp hk).1 hik
  have heq : excess C (fun i=>(comp i).card) t =
    ∑ j∈B,excess (fiber j) (fun i=>(comp i).card) t := by
    unfold excess fiber
    exact (sum_fiberwise_of_maps_to hassign (fun i=>(comp i).card-t)).symm
  rw [heq]
  exact sum_le_sum fun j _=>packed_excess (fiber j) (fun i=>(comp i).card) t _ (hcap j)

def boundaryExcess (S : Finset I) (size boundary : I→ℕ) (t : ℕ) : ℕ :=
  ∑ i∈S,(size i-t*boundary i)

omit [DecidableEq I] in
theorem boundary_volume_upper (S : Finset I) (size boundary : I→ℕ) (t : ℕ) :
    volume S size≤t*volume S boundary+boundaryExcess S size boundary t := by
  unfold volume boundaryExcess
  rw [mul_sum,←sum_add_distrib]
  exact sum_le_sum fun i _=>by omega

theorem arbitrary_cut_charge {V J : Type} [DecidableEq V] [DecidableEq J]
    (C E : Finset I) (B : Finset J) (comp : I→Finset V) (branch : J→Finset V)
    (assign : I→J) (boundary : I→ℕ) (t total : ℕ)
    (hdisCE : Disjoint C E)
    (hassign : ∀ i∈C,assign i∈B)
    (hdis : (C : Set I).PairwiseDisjoint comp)
    (hcontain : ∀ i∈C,comp i⊆branch (assign i))
    (hordinary : ∀ i∈C,boundary i=1)
    (htotal : volume (C∪E) boundary≤total) :
    volume (C∪E) (fun i=>(comp i).card)≤
      t*total+excess B (fun j=>(branch j).card) t+
        boundaryExcess E (fun i=>(comp i).card) boundary t := by
  have hupper := boundary_volume_upper (C∪E) (fun i=>(comp i).card) boundary t
  have hsplit : boundaryExcess (C∪E) (fun i=>(comp i).card) boundary t =
      excess C (fun i=>(comp i).card) t+boundaryExcess E (fun i=>(comp i).card) boundary t := by
    unfold boundaryExcess excess
    rw [sum_union hdisCE]
    congr 1
    apply sum_congr rfl
    intro i hi
    rw [hordinary i hi,mul_one]
  rw [hsplit] at hupper
  have hcharge := branch_charge C B comp branch assign hassign hdis hcontain t
  have hmul := Nat.mul_le_mul_left t htotal
  omega

omit [DecidableEq I] in
theorem excess_greedy_comparison (S G : Finset I) (size : I→ℕ) (d t B error : ℕ)
    (hG : volume G size=t*G.card+excess S size t)
    (hfit : d≤volume G size) (hover : volume G size<d+t)
    (hlower : d≤t*B+excess S size t+error)
    (hB : B≤G.card) :
    t*(G.card-B)≤volume G size-d+error ∧ t*(G.card-B)<t+error := by
  rw [Nat.mul_sub_left_distrib]
  have hm := Nat.mul_le_mul_left t hB
  omega

section GraphCertificate
variable {V : Type} [DecidableEq V]

def cutEdges (E : Finset (V×V)) (A : Finset V) : Finset (V×V) :=
  E.filter (fun e=>(e.1∈A ∧ e.2∉A) ∨ (e.2∈A ∧ e.1∉A))

omit [DecidableEq I] in
theorem cut_biUnion_subset (E : Finset (V×V)) (G : Finset I) (branch : I→Finset V) :
    cutEdges E (G.biUnion branch) ⊆ G.biUnion (fun i=>cutEdges E (branch i)) := by
  intro e he
  obtain ⟨hem,h⟩ := mem_filter.mp he
  rcases h with ⟨h1,h2⟩|⟨h1,h2⟩
  · obtain ⟨i,hi,hxi⟩ := mem_biUnion.mp h1
    exact mem_biUnion.mpr ⟨i,hi,mem_filter.mpr ⟨hem,Or.inl ⟨hxi,fun h=>h2 (mem_biUnion.mpr ⟨i,hi,h⟩)⟩⟩⟩
  · obtain ⟨i,hi,hxi⟩ := mem_biUnion.mp h1
    exact mem_biUnion.mpr ⟨i,hi,mem_filter.mpr ⟨hem,Or.inr ⟨hxi,fun h=>h2 (mem_biUnion.mpr ⟨i,hi,h⟩)⟩⟩⟩

omit [DecidableEq I] in
theorem cut_biUnion_upper (E : Finset (V×V)) (G : Finset I) (branch : I→Finset V)
    (h : ∀ i∈G,(cutEdges E (branch i)).card≤1) :
    (cutEdges E (G.biUnion branch)).card≤G.card := by
  calc
    _ ≤ (G.biUnion (fun i=>cutEdges E (branch i))).card := card_le_card (cut_biUnion_subset E G branch)
    _ ≤ ∑ i∈G,(cutEdges E (branch i)).card := card_biUnion_le
    _ ≤ ∑ _i∈G,1 := sum_le_sum h
    _ = _ := by simp

theorem cut_closed_diff (E : Finset (V×V)) (Γ U : Finset V)
    (hΓ : cutEdges E Γ=∅) :
    cutEdges E (Γ\U) ⊆ cutEdges E U := by
  intro e he
  obtain ⟨hem,h⟩ := mem_filter.mp he
  rcases h with ⟨h1,h2⟩|⟨h1,h2⟩
  · obtain ⟨hΓ1,hU1⟩ := mem_sdiff.mp h1
    have hΓ2 : e.2∈Γ := by
      by_contra hn
      have he' : e∈cutEdges E Γ := mem_filter.mpr ⟨hem,Or.inl ⟨hΓ1,hn⟩⟩
      rw [hΓ] at he'
      exact notMem_empty e he'
    have hU2 : e.2∈U := by
      by_contra hn
      exact h2 (mem_sdiff.mpr ⟨hΓ2,hn⟩)
    exact mem_filter.mpr ⟨hem,Or.inr ⟨hU2,hU1⟩⟩
  · obtain ⟨hΓ2,hU2⟩ := mem_sdiff.mp h1
    have hΓ1 : e.1∈Γ := by
      by_contra hn
      have he' : e∈cutEdges E Γ := mem_filter.mpr ⟨hem,Or.inr ⟨hΓ2,hn⟩⟩
      rw [hΓ] at he'
      exact notMem_empty e he'
    have hU1 : e.1∈U := by
      by_contra hn
      exact h2 (mem_sdiff.mpr ⟨hΓ1,hn⟩)
    exact mem_filter.mpr ⟨hem,Or.inl ⟨hU1,hU2⟩⟩

theorem cut_add_isolates (E : Finset (V×V)) (A K : Finset V)
    (hisol : ∀ v∈K,∀ e∈E,v≠e.1 ∧ v≠e.2) :
    cutEdges E (A∪K)=cutEdges E A := by
  ext e
  by_cases he : e∈E
  · have h1 : e.1∉K := fun h => (hisol e.1 h e he).1 rfl
    have h2 : e.2∉K := fun h => (hisol e.2 h e he).2 rfl
    simp [cutEdges,he,h1,h2]
  · simp [cutEdges,he]

omit [DecidableEq I] in
theorem selected_branch_bisection [Fintype V] (E : Finset (V×V)) (Γ K : Finset V)
    (G : Finset I) (branch : I→Finset V) (half : ℕ)
    (hn : Fintype.card V=2*half) (hΓbig : half≤Γ.card)
    (hΓclosed : cutEdges E Γ=∅)
    (hK : Disjoint Γ K) (hisol : ∀ v∈K,∀ e∈E,v≠e.1 ∧ v≠e.2)
    (hsub : ∀ i∈G,branch i⊆Γ)
    (hdis : (G : Set I).PairwiseDisjoint branch)
    (hboundary : ∀ i∈G,(cutEdges E (branch i)).card≤1)
    (hcover : Γ.card-half≤volume G (fun i=>(branch i).card))
    (hpad : volume G (fun i=>(branch i).card)-(Γ.card-half)≤K.card) :
    ∃ A : Finset V,A.card=half ∧ (univ\A).card=half ∧
      (cutEdges E A).card≤G.card := by
  let U := G.biUnion branch
  have hUs : U⊆Γ := by
    intro x hx
    obtain ⟨i,hi,hxi⟩ := mem_biUnion.mp hx
    exact hsub i hi hxi
  have hUc : U.card=volume G (fun i=>(branch i).card) := card_biUnion hdis
  have hUc' : U.card≤Γ.card := card_le_card hUs
  let base := Γ\U
  have hbase : base.card=Γ.card-U.card := card_sdiff_of_subset hUs
  let k := half-base.card
  have hk : k≤K.card := by
    dsimp [k]
    rw [hbase,hUc]
    omega
  obtain ⟨pad,hpadsub,hpadc⟩ := exists_subset_card_eq hk
  let A := base∪pad
  have hdis' : Disjoint base pad := hK.mono (sdiff_subset) hpadsub
  have hAc : A.card=half := by
    rw [card_union_of_disjoint hdis',hpadc]
    dsimp [k]
    omega
  refine ⟨A,hAc,?_,?_⟩
  · rw [card_sdiff_of_subset (subset_univ _),card_univ,hn,hAc]
    omega
  · rw [cut_add_isolates E base pad (fun v hv=>hisol v (hpadsub hv))]
    exact (card_le_card (cut_closed_diff E Γ U hΓclosed)).trans
      (cut_biUnion_upper E G branch hboundary)

theorem actual_greedy_bisection [Fintype V] (E : Finset (V×V)) (Γ K : Finset V)
    (S : Finset I) (branch : I→Finset V) (half : ℕ)
    (hn : Fintype.card V=2*half) (hΓbig : half<Γ.card)
    (hΓclosed : cutEdges E Γ=∅)
    (hK : Disjoint Γ K) (hisol : ∀ v∈K,∀ e∈E,v≠e.1 ∧ v≠e.2)
    (hsub : ∀ i∈S,branch i⊆Γ)
    (hdis : (S : Set I).PairwiseDisjoint branch)
    (hboundary : ∀ i∈S,(cutEdges E (branch i)).card≤1)
    (hpositive : ∀ i∈S,0<(branch i).card)
    (hpadmax : ∀ i∈S,(branch i).card≤K.card)
    (hcover : Γ.card-half≤volume S (fun i=>(branch i).card)) :
    ∃ (G : Finset I) (t : ℕ) (A : Finset V),
      G⊆S ∧ 0<t ∧ A.card=half ∧ (univ\A).card=half ∧
      (cutEdges E A).card≤G.card ∧
      Γ.card-half≤volume G (fun i=>(branch i).card) ∧
      volume G (fun i=>(branch i).card)<Γ.card-half+t ∧
      volume G (fun i=>(branch i).card)=t*G.card+excess S (fun i=>(branch i).card) t ∧
      (∀ T⊆S,Γ.card-half≤volume T (fun i=>(branch i).card)→G.card≤T.card) := by
  let d := Γ.card-half
  have hd : 0<d := by dsimp [d]; omega
  obtain ⟨G,t,hGsub,ht,hmin,hall,hfit,hover,heq,hopt⟩ :=
    greedy_selection S (fun i=>(branch i).card) hpositive d hd hcover
  have hGnon : G.Nonempty := by
    by_contra! h
    rw [h] at hfit
    simp [volume] at hfit
    omega
  obtain ⟨i,hi⟩ := hGnon
  have htk : t≤K.card := (hmin i hi).trans (hpadmax i (hGsub hi))
  have hpad : volume G (fun i=>(branch i).card)-d≤K.card := by omega
  obtain ⟨A,hAc,hAc',hcut⟩ := selected_branch_bisection E Γ K G branch half hn hΓbig.le
    hΓclosed hK hisol (fun i hi=>hsub i (hGsub hi))
    (fun i hi j hj hne=>hdis (hGsub hi) (hGsub hj) hne) (fun i hi=>hboundary i (hGsub hi)) hfit hpad
  exact ⟨G,t,A,hGsub,ht,hAc,hAc',hcut,hfit,hover,heq,hopt⟩

end GraphCertificate

section Profile

def H (A q φ z : ℝ) : ℝ := A*q^(z-φ)/(1-q)

def piece (A q x φ : ℝ) (j : ℤ) : ℝ :=
  (j : ℝ)-φ+A*q^((j : ℝ)+1-φ)/(x*(1-q)^2)

def ζ (A q x : ℝ) : ℝ := Real.log (x*(1-q)/A)/Real.log q

def shape (q f : ℝ) : ℝ := -f+q^(1-f)/(1-q)

def profile (A q x φ : ℝ) : ℝ :=
  ζ A q x+shape q (Int.fract (φ+ζ A q x))

theorem H_antitone (A q φ : ℝ) (hA : 0<A) (hq : 0<q) (hq1 : q<1) :
    StrictAnti (H A q φ) := by
  intro a b hab
  unfold H
  exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left
    (Real.rpow_lt_rpow_of_exponent_gt hq hq1 (by linarith)) hA) (by linarith)

theorem H_exact (A q x φ : ℝ) (hA : 0<A) (hq : 0<q) (hq1 : q<1) (hx : 0<x) :
    H A q φ (φ+ζ A q x)=x := by
  have hl : Real.log q≠0 := (Real.log_neg hq hq1).ne
  have ht : 0<x*(1-q)/A := div_pos (mul_pos hx (by linarith)) hA
  have he : q^(ζ A q x)=x*(1-q)/A := by
    rw [Real.rpow_def_of_pos hq,ζ]
    have hh : Real.log q*(Real.log (x*(1-q)/A)/Real.log q)=Real.log (x*(1-q)/A) := by field_simp
    rw [hh,Real.exp_log ht]
  unfold H
  rw [add_sub_cancel_left,he]
  have hden : 1-q≠0 := by linarith
  field_simp [hden,hA.ne']

theorem lattice_threshold_exists (A q x φ : ℝ) (hA : 0<A) (hq : 0<q) (hq1 : q<1) (hx : 0<x) :
    ∃ j : ℤ,H A q φ ((j:ℝ)+1)≤x ∧ x≤H A q φ j := by
  let j := ⌊φ+ζ A q x⌋
  have hanti := H_antitone A q φ hA hq hq1
  have hlo : (j:ℝ)≤φ+ζ A q x := Int.floor_le _
  have hhi : φ+ζ A q x<(j:ℝ)+1 := Int.lt_floor_add_one _
  refine ⟨j,?_,?_⟩
  · rw [←H_exact A q x φ hA hq hq1 hx]
    exact (hanti hhi).le
  · rw [←H_exact A q x φ hA hq hq1 hx]
    exact hanti.antitone hlo

theorem shape_endpoints (q : ℝ) (hq : q<1) : shape q 0=shape q 1 := by
  unfold shape
  simp
  have hden : 1-q≠0 := by linarith
  field_simp [hden]
  ring

theorem shape_continuous (q : ℝ) (hq : 0<q) : Continuous (shape q) := by
  unfold shape
  have hc : Continuous (fun f : ℝ => q^(1-f:ℝ)) :=
    (Real.continuous_const_rpow (by exact hq.ne')).comp (continuous_const.sub continuous_id)
  exact continuous_neg.add (hc.div_const _)

theorem glued_shape_continuous (q : ℝ) (hq : 0<q) (hq1 : q<1) :
    Continuous (fun y : ℝ=>shape q (Int.fract y)) :=
  (shape_continuous q hq).continuousOn.comp_fract'' (shape_endpoints q hq1)

theorem profile_periodic (A q x : ℝ) : Function.Periodic (profile A q x) 1 := by
  intro φ
  unfold profile
  rw [show φ+1+ζ A q x=(φ+ζ A q x)+1 by ring,Int.fract_add_one]

theorem ζ_continuous (A q : ℝ) (hA : 0<A) (hq1 : q<1) :
    ContinuousOn (ζ A q) (Set.Ioi 0) := by
  unfold ζ
  apply ContinuousOn.div_const
  have h : Continuous (fun x : ℝ=>x*(1-q)/A) := (continuous_id.mul continuous_const).div_const _
  apply h.continuousOn.log
  intro x hx
  have hx' : 0<x := hx
  exact (div_pos (mul_pos hx' (by linarith)) hA).ne'

theorem profile_continuous (A q : ℝ) (hA : 0<A) (hq : 0<q) (hq1 : q<1) :
    ContinuousOn (fun p : ℝ×ℝ => profile A q p.1 p.2) (Set.Ioi 0 ×ˢ Set.univ) := by
  have hz : ContinuousOn (fun p : ℝ×ℝ=>ζ A q p.1) (Set.Ioi 0 ×ˢ Set.univ) :=
    (ζ_continuous A q hA hq1).comp continuous_fst.continuousOn (fun _ hp=>hp.1)
  have hf := glued_shape_continuous q hq hq1
  exact hz.add (hf.continuousOn.comp (continuous_snd.continuousOn.add hz) (fun _ _=>Set.mem_univ _))

theorem piece_shape (A q x φ : ℝ) (j : ℤ) (hA : 0<A) (hq : 0<q) (hq1 : q<1) (hx : 0<x) :
    piece A q x φ j =
      ζ A q x+shape q (φ+ζ A q x-(j:ℝ)) := by
  have he := H_exact A q x φ hA hq hq1 hx
  unfold H at he
  rw [add_sub_cancel_left] at he
  have hpow : q^((j:ℝ)+1-φ)=q^(ζ A q x)*q^(1-(φ+ζ A q x-(j:ℝ))) := by
    rw [←Real.rpow_add hq]
    congr 1
    ring
  unfold piece shape
  rw [hpow]
  have hh : A*q^(ζ A q x)=x*(1-q) := (div_eq_iff (show 1-q≠0 by linarith)).mp he
  rw [←mul_assoc,hh]
  field_simp
  ring

theorem interval_piece_eq_profile (A q x φ : ℝ) (j : ℤ)
    (hA : 0<A) (hq : 0<q) (hq1 : q<1) (hx : 0<x)
    (hlo : H A q φ ((j:ℝ)+1)≤x) (hhi : x≤H A q φ j) :
    piece A q x φ j=profile A q x φ := by
  let y := φ+ζ A q x
  have hy : H A q φ y=x := H_exact A q x φ hA hq hq1 hx
  have hanti := H_antitone A q φ hA hq hq1
  have hj : (j:ℝ)≤y := by
    by_contra! hn
    have hh := hanti hn
    rw [hy] at hh
    linarith
  have hj' : y≤(j:ℝ)+1 := by
    by_contra! hn
    have hh := hanti hn
    rw [hy] at hh
    linarith
  rw [piece_shape A q x φ j hA hq hq1 hx]
  change ζ A q x+shape q (y-(j:ℝ))=ζ A q x+shape q (Int.fract y)
  by_cases he : y=(j:ℝ)+1
  · have hf : Int.fract y=0 := by rw [he,Int.fract_add_one,Int.fract_intCast]
    rw [hf,he,add_sub_cancel_left,shape_endpoints q hq1]
  · have hlt : y<(j:ℝ)+1 := lt_of_le_of_ne hj' he
    have hf : ⌊y⌋=j := Int.floor_eq_iff.mpr ⟨hj,hlt⟩
    simp only [Int.fract,hf]

theorem adjacent_tie (A q x φ : ℝ) (j : ℤ)
    (hA : 0<A) (hq : 0<q) (hq1 : q<1) (hx : 0<x)
    (h : H A q φ ((j:ℝ)+1)=x) :
    piece A q x φ j=piece A q x φ (j+1) := by
  have hanti := H_antitone A q φ hA hq hq1
  have h1 : x≤H A q φ j := by rw [←h]; exact (hanti (by linarith)).le
  have h2 : H A q φ (((j+1:ℤ):ℝ)+1)≤x := by
    rw [←h]
    exact (hanti (by push_cast; linarith)).le
  have h3 : x≤H A q φ (j+1:ℤ) := by push_cast; rw [h]
  exact (interval_piece_eq_profile A q x φ j hA hq hq1 hx h.le h1).trans
    (interval_piece_eq_profile A q x φ (j+1) hA hq hq1 hx h2 h3).symm

theorem shape_bounds (q f : ℝ) (hq : 0<q) (hq1 : q<1)
    (hf : 0≤f) (hf1 : f≤1) :
    -1≤shape q f ∧ shape q f≤1/(1-q) := by
  have hden : 0<1-q := by linarith
  have hp : 0≤q^(1-f:ℝ)/(1-q) := div_nonneg (Real.rpow_nonneg hq.le _) hden.le
  have hh : q^(1-f:ℝ)≤1 := by
    calc
      _ ≤ q^(0:ℝ) := Real.rpow_le_rpow_of_exponent_ge hq hq1.le (by linarith)
      _ = 1 := Real.rpow_zero q
  have hu := div_le_div_of_nonneg_right hh hden.le
  unfold shape
  constructor <;> linarith

theorem ζ_antitone (A q : ℝ) (hA : 0<A) (hq : 0<q) (hq1 : q<1) :
    AntitoneOn (ζ A q) (Set.Ioi 0) := by
  intro a ha b hb hab
  have ha' : 0<a := ha
  have hb' : 0<b := hb
  have hden : 0<1-q := by linarith
  have hpos : 0<a*(1-q)/A := div_pos (mul_pos ha' hden) hA
  have hpos' : 0<b*(1-q)/A := div_pos (mul_pos hb' hden) hA
  have hle := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hab hden.le) hA.le
  have hh := Real.log_le_log hpos hle
  exact div_le_div_of_nonpos_of_le (Real.log_neg hq hq1).le hh

theorem profile_uniform_bounds (A q δ M x φ : ℝ) (hA : 0<A) (hq : 0<q) (hq1 : q<1)
    (hδ : 0<δ) (hδx : δ≤x) (hxM : x≤M) :
    ζ A q M-1≤profile A q x φ ∧ profile A q x φ≤ζ A q δ+1/(1-q) := by
  have hx : 0<x := by linarith
  have hM : 0<M := by linarith
  have hanti := ζ_antitone A q hA hq hq1
  have hl := hanti hx hM hxM
  have hu := hanti hδ hx hδx
  have hh := shape_bounds q (Int.fract (φ+ζ A q x)) hq hq1
    (Int.fract_nonneg _) (Int.fract_lt_one _).le
  unfold profile
  constructor <;> linarith [hh.1,hh.2]

theorem shape_half_smaller (q : ℝ) (hq : 0<q) (hq1 : q<1) :
    shape q (1/2)<shape q 0 := by
  have hden : 0<1-q := by linarith
  have hs : (Real.sqrt q)^2=q := Real.sq_sqrt hq.le
  have hs0 : 0≤Real.sqrt q := Real.sqrt_nonneg _
  have hs1 : Real.sqrt q<1 := by
    by_contra! hn
    nlinarith
  have hp : q^(1-(1/2:ℝ))=Real.sqrt q := by rw [Real.sqrt_eq_rpow]; norm_num
  unfold shape
  rw [hp]
  simp
  have hlt : 0<(Real.sqrt q-1)^2 := sq_pos_of_ne_zero (by linarith)
  have hh : Real.sqrt q<(1-q)/2+q := by nlinarith
  have hd := div_lt_div_of_pos_right hh hden
  have he : ((1-q)/2+q)/(1-q) = 1/2+q/(1-q) := by field_simp
  rw [he] at hd
  simpa using hd

theorem profile_nonconstant (A q x : ℝ) (hq : 0<q) (hq1 : q<1) :
    ∃ φ ψ : ℝ,profile A q x φ≠profile A q x ψ := by
  refine ⟨1/2-ζ A q x,-ζ A q x,?_⟩
  unfold profile
  rw [sub_add_cancel,neg_add_cancel,Int.fract_zero,Int.fract_eq_self.mpr (by norm_num : (0:ℝ)≤1/2 ∧ (1/2:ℝ)<1)]
  exact ne_of_lt (add_lt_add_right (shape_half_smaller q hq hq1) _)

end Profile

#print axioms volume_mono
#print axioms excess_mono
#print axioms volume_excess_upper
#print axioms volume_exact_of_selected
#print axioms tail_decreasing
#print axioms exists_threshold
#print axioms tail_split
#print axioms tail_tie_disjoint
#print axioms const_volume
#print axioms greedy_selection
#print axioms packed_excess
#print axioms branch_charge
#print axioms boundary_volume_upper
#print axioms arbitrary_cut_charge
#print axioms excess_greedy_comparison
#print axioms cut_biUnion_subset
#print axioms cut_biUnion_upper
#print axioms cut_closed_diff
#print axioms cut_add_isolates
#print axioms selected_branch_bisection
#print axioms actual_greedy_bisection
#print axioms H_antitone
#print axioms H_exact
#print axioms lattice_threshold_exists
#print axioms shape_endpoints
#print axioms shape_continuous
#print axioms glued_shape_continuous
#print axioms profile_periodic
#print axioms profile_continuous
#print axioms piece_shape
#print axioms interval_piece_eq_profile
#print axioms adjacent_tie
#print axioms shape_bounds
#print axioms profile_uniform_bounds
#print axioms shape_half_smaller
#print axioms profile_nonconstant

end
end GreedyBisection
