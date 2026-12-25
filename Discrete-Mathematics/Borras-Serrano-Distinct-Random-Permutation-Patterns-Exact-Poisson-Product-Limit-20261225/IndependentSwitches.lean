import Std

namespace DistinctPatterns

def strictlyBetween (a b c : Nat) : Prop :=
  (a<c ∧ c<b) ∨ (b<c ∧ c<a)

def separatedIntervals (a b c d : Nat) : Prop :=
  (a<c ∧ a<d ∧ b<c ∧ b<d) ∨
  (c<a ∧ c<b ∧ d<a ∧ d<b)

theorem local_move_comparison (a b c : Nat) (ha : a≠c) (hb : b≠c)
    (h : ¬ strictlyBetween a b c) : (a<c ↔ b<c) := by
  unfold strictlyBetween at h
  omega

theorem disjoint_move_comparison (a b c d : Nat)
    (h : separatedIntervals a b c d) : (a<c ↔ b<d) := by
  unfold separatedIntervals at h
  omega

/-- A hloc-switch family preserves an arbitrary rank order. The retained
    labels are fixed, each moved label has an empty selected interior,
    and the closed intervals of two moves are disjoint. -/
theorem simultaneous_switch_order (S : List Nat) (rank f : Nat → Nat)
    (rankInj : ∀ ⦃a b⦄, rank a=rank b → a=b)
    (newInj : ∀ s ∈ S, ∀ t ∈ S, f s=f t → s=t)
    (hloc : ∀ s ∈ S, f s≠s → ∀ t ∈ S, s≠t →
      ¬ strictlyBetween (rank s) (rank (f s)) (rank t))
    (disjoint : ∀ s ∈ S, ∀ t ∈ S, s≠t → f s≠s → f t≠t →
      separatedIntervals (rank s) (rank (f s)) (rank t) (rank (f t))) :
    ∀ s ∈ S, ∀ t ∈ S, rank s<rank t ↔ rank (f s)<rank (f t) := by
  intro s hs t ht
  by_cases he : s=t
  · subst t
    simp
  · by_cases hsf : f s=s
    · by_cases htf : f t=t
      · rw [hsf,htf]
      · rw [hsf]
        have h1 : rank t≠rank s := fun h => he (rankInj h).symm
        have h2 : rank (f t)≠rank s := by
          intro h
          have heq : f t=f s := by rw [hsf]; exact rankInj h
          exact he (newInj t ht s hs heq).symm
        have h := local_move_comparison (rank t) (rank (f t)) (rank s) h1 h2
          (hloc t ht htf s hs (Ne.symm he))
        omega
    · by_cases htf : f t=t
      · rw [htf]
        have h1 : rank s≠rank t := fun h => he (rankInj h)
        have h2 : rank (f s)≠rank t := by
          intro h
          have heq : f s=f t := by rw [htf]; exact rankInj h
          exact he (newInj s hs t ht heq)
        exact local_move_comparison _ _ _ h1 h2 (hloc s hs hsf t ht he)
      · exact disjoint_move_comparison _ _ _ _ (disjoint s hs t ht he hsf htf)

/-- Two rank orders define a permutation pattern. This proposition
    explicitly states that the map preserves both, is injective on the
    chosen subset, and is onto its image. -/
def sameTwoOrders (S T : List Nat) (x y : Nat → Nat) : Prop :=
  ∃ f : Nat → Nat,
    (∀ s ∈ S, f s ∈ T) ∧
    (∀ t ∈ T, ∃ s ∈ S, f s=t) ∧
    (∀ s ∈ S, ∀ t ∈ S, f s=f t → s=t) ∧
    (∀ s ∈ S, ∀ t ∈ S, (x s<x t ↔ x (f s)<x (f t)) ∧
      (y s<y t ↔ y (f s)<y (f t)))

theorem simultaneous_switch_two_orders (S : List Nat) (x y f : Nat → Nat)
    (hx : ∀ ⦃a b⦄, x a=x b → a=b) (hy : ∀ ⦃a b⦄, y a=y b → a=b)
    (hnew : ∀ s ∈ S, ∀ t ∈ S, f s=f t → s=t)
    (hlocalX : ∀ s ∈ S, f s≠s → ∀ t ∈ S, s≠t →
      ¬ strictlyBetween (x s) (x (f s)) (x t))
    (hlocalY : ∀ s ∈ S, f s≠s → ∀ t ∈ S, s≠t →
      ¬ strictlyBetween (y s) (y (f s)) (y t))
    (hdisX : ∀ s ∈ S, ∀ t ∈ S, s≠t → f s≠s → f t≠t →
      separatedIntervals (x s) (x (f s)) (x t) (x (f t)))
    (hdisY : ∀ s ∈ S, ∀ t ∈ S, s≠t → f s≠s → f t≠t →
      separatedIntervals (y s) (y (f s)) (y t) (y (f t))) :
    sameTwoOrders S (S.map f) x y := by
  refine ⟨f,?_,?_,hnew,?_⟩
  · intro s hs
    exact List.mem_map.mpr ⟨s,hs,rfl⟩
  · intro t ht
    exact List.mem_map.mp ht
  · intro s hs t ht
    exact ⟨simultaneous_switch_order S x f hx hnew hlocalX hdisX s hs t ht,
      simultaneous_switch_order S y f hy hnew hlocalY hdisY s hs t ht⟩


def endpointList : List (Nat × Nat) → List Nat
  | [] => []
  | (a,b)::t => a::b::endpointList t

def choiceLists : List (Nat × Nat) → List (List Nat)
  | [] => [[]]
  | (a,b)::t => (choiceLists t).map (fun v => a::v) ++
      (choiceLists t).map (fun v => b::v)

def sameSet (v w : List Nat) : Prop := ∀ z : Nat, z∈v ↔ z∈w

theorem choices_count (pairs : List (Nat × Nat)) :
    (choiceLists pairs).length=2^pairs.length := by
  induction pairs with
  | nil => rfl
  | cons p t ih =>
    rcases p with ⟨a,b⟩
    simp [choiceLists,ih,Nat.pow_succ,Nat.mul_comm,Nat.two_mul]

theorem variant_endpoint (pairs : List (Nat × Nat)) (v : List Nat)
    (hv : v∈choiceLists pairs) (z : Nat) (hz : z∈v) :
    z∈endpointList pairs := by
  induction pairs generalizing v with
  | nil => simp [choiceLists] at hv; subst v; simp at hz
  | cons p t ih =>
    rcases p with ⟨a,b⟩
    simp only [choiceLists,List.mem_append,List.mem_map] at hv
    rcases hv with ⟨w,hw,rfl⟩ | ⟨w,hw,rfl⟩
    · rcases List.mem_cons.mp hz with h | h
      · exact List.mem_cons.mpr (Or.inl h)
      · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (ih w hw h))
    · rcases List.mem_cons.mp hz with h | h
      · exact List.mem_cons_of_mem _ (List.mem_cons.mpr (Or.inl h))
      · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (ih w hw h))

theorem same_head_strip (a : Nat) (v w : List Nat)
    (hav : a∉v) (haw : a∉w) (h : sameSet (a::v) (a::w)) :
    sameSet v w := by
  intro z
  constructor
  · intro hz
    have hm := (h z).mp (List.mem_cons_of_mem a hz)
    rcases List.mem_cons.mp hm with he | hh
    · subst z; exact False.elim (hav hz)
    · exact hh
  · intro hz
    have hm := (h z).mpr (List.mem_cons_of_mem a hz)
    rcases List.mem_cons.mp hm with he | hh
    · subst z; exact False.elim (haw hz)
    · exact hh

/-- Distinct choices give distinct subsets, not merely distinct output
    list orders. Pairwise disjoint endpoints are expressed by Nodup. -/
theorem choices_distinct_sets (pairs : List (Nat × Nat))
    (hnd : (endpointList pairs).Nodup) :
    List.Pairwise (fun v w => ¬ sameSet v w) (choiceLists pairs) := by
  induction pairs with
  | nil => simp [choiceLists,List.pairwise_cons]
  | cons p t ih =>
    rcases p with ⟨a,b⟩
    have hnd' : (a::b::endpointList t).Nodup := hnd
    obtain ⟨han,hrest⟩ := List.nodup_cons.mp hnd'
    obtain ⟨hbn,ht⟩ := List.nodup_cons.mp hrest
    have hab : a≠b := by
      intro he
      exact han (List.mem_cons.mpr (Or.inl he))
    have ha : ∀ v ∈ choiceLists t, a∉v := by
      intro v hv hav
      exact han (List.mem_cons_of_mem _ (variant_endpoint t v hv a hav))
    have hb : ∀ v ∈ choiceLists t, b∉v := by
      intro v hv hbv
      exact hbn (variant_endpoint t v hv b hbv)
    have hbase := ih ht
    -- Strengthen the pairwise relation with membership in the underlying
    -- list by an elementary induction on that list.
    have map_preserves (c : Nat) (l : List (List Nat))
        (havoid : ∀ v ∈ l, c∉v)
        (hp : List.Pairwise (fun v w => ¬ sameSet v w) l) :
        List.Pairwise (fun v w => ¬ sameSet v w) (l.map (fun v => c::v)) := by
      induction l with
      | nil => simp
      | cons v l ihl =>
        simp only [List.map_cons,List.pairwise_cons] at hp ⊢
        constructor
        · intro z hz hsame
          obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hz
          exact hp.1 w hw (same_head_strip c v w
            (havoid v List.mem_cons_self) (havoid w (List.mem_cons_of_mem _ hw)) hsame)
        · exact ihl (fun w hw => havoid w (List.mem_cons_of_mem _ hw)) hp.2
    simp only [choiceLists,List.pairwise_append]
    refine ⟨map_preserves a _ ha hbase,map_preserves b _ hb hbase,?_⟩
    intro v hv w hw hs
    obtain ⟨v',hv',rfl⟩ := List.mem_map.mp hv
    obtain ⟨w',hw',rfl⟩ := List.mem_map.mp hw
    have h := (hs a).mp List.mem_cons_self
    rcases List.mem_cons.mp h with he | ha'
    · exact hab he
    · exact ha w' hw' ha'

theorem sameSet_append_strip (v w fixed : List Nat)
    (hv : ∀ z∈v, z∉fixed) (hw : ∀ z∈w, z∉fixed)
    (h : sameSet (v++fixed) (w++fixed)) : sameSet v w := by
  intro z
  constructor
  · intro hz
    have hh := List.mem_append.mp ((h z).mp (List.mem_append.mpr (Or.inl hz)))
    exact hh.resolve_right (hv z hz)
  · intro hz
    have hh := List.mem_append.mp ((h z).mpr (List.mem_append.mpr (Or.inl hz)))
    exact hh.resolve_right (hw z hz)

def switchedSubsets (pairs : List (Nat × Nat)) (fixed : List Nat) : List (List Nat) :=
  (choiceLists pairs).map (fun v => v++fixed)

/-- Exact cardinal of independently switchable subsets with retained
    anchors disjoint from all endpoints. -/
theorem independently_switched_count (pairs : List (Nat × Nat)) (fixed : List Nat)
    (hnd : (endpointList pairs).Nodup)
    (hfix : ∀ z ∈ endpointList pairs, z∉fixed) :
    (switchedSubsets pairs fixed).length=2^pairs.length ∧
    List.Pairwise (fun v w => ¬sameSet v w) (switchedSubsets pairs fixed) := by
  constructor
  · simp [switchedSubsets,choices_count]
  · have hbase := choices_distinct_sets pairs hnd
    unfold switchedSubsets
    have map_preserves (l : List (List Nat))
        (havoid : ∀ v∈l, ∀ z∈v, z∉fixed)
        (hp : List.Pairwise (fun v w => ¬sameSet v w) l) :
        List.Pairwise (fun v w => ¬sameSet v w) (l.map (fun v => v++fixed)) := by
      induction l with
      | nil => simp
      | cons v t ih =>
        simp only [List.map_cons,List.pairwise_cons] at hp ⊢
        constructor
        · intro z hz hsame
          obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hz
          exact hp.1 w hw (sameSet_append_strip v w fixed
            (havoid v List.mem_cons_self) (havoid w (List.mem_cons_of_mem _ hw)) hsame)
        · exact ih (fun w hw => havoid w (List.mem_cons_of_mem _ hw)) hp.2
    exact map_preserves _ (fun v hv z hz => hfix z (variant_endpoint pairs v hv z hz)) hbase


/-- Every edge of an order-preserving partial map lies on the same side
    of every retained fixed anchor. -/
theorem fixed_anchor_not_between (S : List Nat) (rank f : Nat → Nat)
    (order : ∀ s∈S, ∀ t∈S, rank s<rank t ↔ rank (f s)<rank (f t))
    (s a : Nat) (hs : s∈S) (ha : a∈S) (hfix : f a=a) :
    ¬strictlyBetween (rank s) (rank (f s)) (rank a) := by
  have h1 := order s hs a ha
  have h2 := order a ha s hs
  rw [hfix] at h1 h2
  unfold strictlyBetween
  omega

def iterate (f : Nat → Nat) (s : Nat) : Nat → Nat
  | 0 => s
  | n+1 => f (iterate f s n)

theorem successive_rank_increase (S : List Nat) (rank f : Nat → Nat)
    (order : ∀ s∈S, ∀ t∈S, rank s<rank t ↔ rank (f s)<rank (f t))
    (s : Nat) (N : Nat) (hmem : ∀ i, i<N → iterate f s i∈S)
    (hstart : rank s<rank (f s)) :
    ∀ i, i<N → rank (iterate f s i)<rank (iterate f s (i+1)) := by
  intro i
  induction i with
  | zero => intro hi; exact hstart
  | succ i ih =>
    intro hi
    have h0 := ih (by omega)
    have h := (order (iterate f s i) (hmem i (by omega))
      (iterate f s (i+1)) (hmem (i+1) hi)).mp h0
    exact h

theorem successive_rank_decrease (S : List Nat) (rank f : Nat → Nat)
    (order : ∀ s∈S, ∀ t∈S, rank s<rank t ↔ rank (f s)<rank (f t))
    (s : Nat) (N : Nat) (hmem : ∀ i, i<N → iterate f s i∈S)
    (hstart : rank (f s)<rank s) :
    ∀ i, i<N → rank (iterate f s (i+1))<rank (iterate f s i) := by
  intro i
  induction i with
  | zero => intro hi; exact hstart
  | succ i ih =>
    intro hi
    have h0 := ih (by omega)
    have h := (order (iterate f s (i+1)) (hmem (i+1) hi)
      (iterate f s i) (hmem i (by omega))).mp h0
    exact h

theorem strictly_increasing_end (g : Nat → Nat) (N : Nat)
    (h : ∀ i, i<N → g i<g (i+1)) (hN : 0<N) : g 0<g N := by
  induction N with
  | zero => omega
  | succ N ih =>
    by_cases hz : N=0
    · subst N; exact h 0 (by omega)
    · have hprev := ih (fun i hi => h i (by omega)) (by omega)
      exact Nat.lt_trans hprev (h N (by omega))

theorem strictly_decreasing_end (g : Nat → Nat) (N : Nat)
    (h : ∀ i, i<N → g (i+1)<g i) (hN : 0<N) : g N<g 0 := by
  induction N with
  | zero => omega
  | succ N ih =>
    by_cases hz : N=0
    · subst N; exact h 0 (by omega)
    · have hprev := ih (fun i hi => h i (by omega)) (by omega)
      exact Nat.lt_trans (h N (by omega)) hprev

/-- Every directed periodic orbit of an order-preserving partial bijection
    consists of a fixed point. No acyclicity assumption is smuggled in. -/
theorem no_nontrivial_periodic_orbit (S : List Nat) (rank f : Nat → Nat)
    (rankInj : ∀ ⦃a b⦄, rank a=rank b → a=b)
    (order : ∀ s∈S, ∀ t∈S, rank s<rank t ↔ rank (f s)<rank (f t))
    (s N : Nat) (hmem : ∀ i, i<N → iterate f s i∈S)
    (hN : 0<N) (hcycle : iterate f s N=s) : f s=s := by
  by_cases h : f s=s
  · exact h
  · have hne : rank (f s)≠rank s := fun he => h (rankInj he)
    rcases Nat.lt_or_gt_of_ne hne with hd | hi
    · have hsteps := successive_rank_decrease S rank f order s N hmem hd
      have hlt := strictly_decreasing_end (fun i => rank (iterate f s i)) N hsteps hN
      simp [iterate,hcycle] at hlt
    · have hsteps := successive_rank_increase S rank f order s N hmem hi
      have hlt := strictly_increasing_end (fun i => rank (iterate f s i)) N hsteps hN
      simp [iterate,hcycle] at hlt


def selectedBase (pairs : List (Nat × Nat)) (fixed : List Nat) : List Nat :=
  pairs.map Prod.fst ++ fixed

theorem source_member_endpoint (pairs : List (Nat×Nat)) (p : Nat×Nat)
    (hp : p∈pairs) : p.1∈endpointList pairs := by
  induction pairs with
  | nil => simp at hp
  | cons q t ih =>
    rcases q with ⟨a,b⟩
    rcases List.mem_cons.mp hp with h | ht
    · subst p; exact List.mem_cons_self
    · exact List.mem_cons_of_mem a (List.mem_cons_of_mem b (ih ht))

theorem realize_choice (pairs : List (Nat×Nat)) (fixed v : List Nat)
    (hnd : (endpointList pairs).Nodup)
    (hfix : ∀ z∈endpointList pairs, z∉fixed)
    (hv : v∈choiceLists pairs) :
    ∃ f : Nat → Nat,
      (selectedBase pairs fixed).map f=v++fixed ∧
      (∀ z∈fixed, f z=z) ∧
      (∀ p∈pairs, f p.1=p.1 ∨ f p.1=p.2) := by
  induction pairs generalizing v with
  | nil =>
    simp [choiceLists] at hv
    subst v
    exact ⟨id,by simp [selectedBase],fun z hz => rfl,by simp⟩
  | cons p t ih =>
    rcases p with ⟨a,b⟩
    have hnd' : (a::b::endpointList t).Nodup := hnd
    obtain ⟨ha,hrest⟩ := List.nodup_cons.mp hnd'
    obtain ⟨hb,ht⟩ := List.nodup_cons.mp hrest
    have hta : a∉endpointList t := fun h => ha (List.mem_cons_of_mem b h)
    have haf : a∉fixed := hfix a List.mem_cons_self
    have htf : ∀ z∈endpointList t, z∉fixed :=
      fun z hz => hfix z (List.mem_cons_of_mem a (List.mem_cons_of_mem b hz))
    have hex : ∃ c w, (c=a ∨ c=b) ∧ w∈choiceLists t ∧ v=c::w := by
      simp only [choiceLists,List.mem_append,List.mem_map] at hv
      rcases hv with ⟨w,hw,rfl⟩ | ⟨w,hw,rfl⟩
      · exact ⟨a,w,Or.inl rfl,hw,rfl⟩
      · exact ⟨b,w,Or.inr rfl,hw,rfl⟩
    obtain ⟨c,w,hc,hw,rfl⟩ := hex
    obtain ⟨g,hmap,hgf,hgp⟩ := ih w ht htf hw
    let f := fun z => if z=a then c else g z
    have hnot : ∀ z∈selectedBase t fixed, z≠a := by
      intro z hz he
      subst z
      simp only [selectedBase,List.mem_append,List.mem_map] at hz
      rcases hz with ⟨p,hp,hp1⟩ | hf
      · exact hta (hp1 ▸ source_member_endpoint t p hp)
      · exact haf hf
    have hmap' : (selectedBase t fixed).map f=(selectedBase t fixed).map g :=
      List.map_congr_left (fun z hz => by simp [f,hnot z hz])
    refine ⟨f,?_,?_,?_⟩
    · change f a :: (selectedBase t fixed).map f = c::(w++fixed)
      rw [hmap',hmap]
      simp [f]
    · intro z hz
      have hn : z≠a := by intro he; subst z; exact haf hz
      simp [f,hn,hgf z hz]
    · intro p hp
      rcases List.mem_cons.mp hp with he | hp
      · subst p
        simpa [f] using hc
      · have hn : p.1≠a := by
          intro he
          exact hta (he ▸ source_member_endpoint t p hp)
        simpa [f,hn] using hgp p hp

theorem choice_nodup (pairs : List (Nat×Nat)) (v : List Nat)
    (hnd : (endpointList pairs).Nodup) (hv : v∈choiceLists pairs) : v.Nodup := by
  induction pairs generalizing v with
  | nil => simp [choiceLists] at hv; subst v; simp
  | cons p t ih =>
    rcases p with ⟨a,b⟩
    have hnd' : (a::b::endpointList t).Nodup := hnd
    obtain ⟨ha,hrest⟩ := List.nodup_cons.mp hnd'
    obtain ⟨hb,ht⟩ := List.nodup_cons.mp hrest
    simp only [choiceLists,List.mem_append,List.mem_map] at hv
    rcases hv with ⟨w,hw,rfl⟩ | ⟨w,hw,rfl⟩
    · exact List.nodup_cons.mpr ⟨fun h =>
        ha (List.mem_cons_of_mem b (variant_endpoint t w hw a h)),ih w ht hw⟩
    · exact List.nodup_cons.mpr ⟨fun h =>
        hb (variant_endpoint t w hw b h),ih w ht hw⟩

theorem map_nodup_injective_on (S : List Nat) (f : Nat→Nat) (h : (S.map f).Nodup) :
    ∀ a∈S, ∀ b∈S, f a=f b → a=b := by
  induction S with
  | nil => simp
  | cons s t ih =>
    have hn : (f s::t.map f).Nodup := h
    obtain ⟨hs,ht⟩ := List.nodup_cons.mp hn
    intro a ha b hb he
    rcases List.mem_cons.mp ha with ha | ha <;> rcases List.mem_cons.mp hb with hb | hb
    · exact ha.trans hb.symm
    · subst a
      exact False.elim (hs (List.mem_map.mpr ⟨b,hb,he.symm⟩))
    · subst b
      exact False.elim (hs (List.mem_map.mpr ⟨a,ha,he⟩))
    · exact ih ht a ha b hb he

theorem realized_map_injective (pairs : List (Nat×Nat)) (fixed v : List Nat)
    (hnd : (endpointList pairs).Nodup) (hnf : fixed.Nodup)
    (hfix : ∀ z∈endpointList pairs, z∉fixed)
    (hv : v∈choiceLists pairs) (f : Nat→Nat)
    (hm : (selectedBase pairs fixed).map f=v++fixed) :
    ∀ a∈selectedBase pairs fixed, ∀ b∈selectedBase pairs fixed, f a=f b → a=b := by
  apply map_nodup_injective_on
  rw [hm]
  apply List.pairwise_append.mpr
  exact ⟨choice_nodup pairs v hnd hv,hnf,fun a ha b hb he =>
    hfix a (variant_endpoint pairs v hv a ha) (he ▸ hb)⟩

theorem moved_has_pair (pairs : List (Nat×Nat)) (fixed : List Nat) (f : Nat→Nat)
    (hgf : ∀ z∈fixed, f z=z)
    (hgp : ∀ p∈pairs, f p.1=p.1 ∨ f p.1=p.2)
    (s : Nat) (hs : s∈selectedBase pairs fixed) (hmove : f s≠s) :
    ∃ p∈pairs, p.1=s ∧ p.2=f s := by
  simp only [selectedBase,List.mem_append,List.mem_map] at hs
  rcases hs with ⟨p,hp,rfl⟩ | hf
  · exact ⟨p,hp,rfl,((hgp p hp).resolve_left hmove).symm⟩
  · exact False.elim (hmove (hgf s hf))

/-- Complete deterministic independent-switch lower construction: the
    2^m distinct switched subsets all have the original pattern in both
    rank orders, under exactly the empty-interior and disjoint-interval
    conditions used in the random-permutation argument. -/
theorem independently_switched_patterns
    (pairs : List (Nat×Nat)) (fixed : List Nat) (x y : Nat→Nat)
    (hnd : (endpointList pairs).Nodup) (hnf : fixed.Nodup)
    (hfix : ∀ z∈endpointList pairs, z∉fixed)
    (hx : ∀ ⦃a b⦄, x a=x b → a=b)
    (hy : ∀ ⦃a b⦄, y a=y b → a=b)
    (helX : ∀ p∈pairs, ∀ t∈selectedBase pairs fixed, p.1≠t →
      ¬ strictlyBetween (x p.1) (x p.2) (x t))
    (helY : ∀ p∈pairs, ∀ t∈selectedBase pairs fixed, p.1≠t →
      ¬ strictlyBetween (y p.1) (y p.2) (y t))
    (hdisX : ∀ p∈pairs, ∀ q∈pairs, p.1≠q.1 →
      separatedIntervals (x p.1) (x p.2) (x q.1) (x q.2))
    (hdisY : ∀ p∈pairs, ∀ q∈pairs, p.1≠q.1 →
      separatedIntervals (y p.1) (y p.2) (y q.1) (y q.2)) :
    (switchedSubsets pairs fixed).length=2^pairs.length ∧
      List.Pairwise (fun v w => ¬sameSet v w) (switchedSubsets pairs fixed) ∧
      ∀ V∈switchedSubsets pairs fixed,
        sameTwoOrders (selectedBase pairs fixed) V x y := by
  have hcnt := independently_switched_count pairs fixed hnd hfix
  refine ⟨hcnt.1,hcnt.2,?_⟩
  intro V hV
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hV
  obtain ⟨f,hm,hgf,hgp⟩ := realize_choice pairs fixed v hnd hfix hv
  rw [←hm]
  apply simultaneous_switch_two_orders _ x y f hx hy
    (realized_map_injective pairs fixed v hnd hnf hfix hv f hm)
  · intro s hs hm t ht hne
    obtain ⟨p,hp,hps,hpf⟩ := moved_has_pair pairs fixed f hgf hgp s hs hm
    simpa [hps,hpf] using helX p hp t ht (hps ▸ hne)
  · intro s hs hm t ht hne
    obtain ⟨p,hp,hps,hpf⟩ := moved_has_pair pairs fixed f hgf hgp s hs hm
    simpa [hps,hpf] using helY p hp t ht (hps ▸ hne)
  · intro s hs t ht hne hms hmt
    obtain ⟨p,hp,hps,hpf⟩ := moved_has_pair pairs fixed f hgf hgp s hs hms
    obtain ⟨q,hq,hqs,hqf⟩ := moved_has_pair pairs fixed f hgf hgp t ht hmt
    have hn : p.1≠q.1 := by rw [hps,hqs]; exact hne
    simpa [hps,hpf,hqs,hqf] using hdisX p hp q hq hn
  · intro s hs t ht hne hms hmt
    obtain ⟨p,hp,hps,hpf⟩ := moved_has_pair pairs fixed f hgf hgp s hs hms
    obtain ⟨q,hq,hqs,hqf⟩ := moved_has_pair pairs fixed f hgf hgp t ht hmt
    have hn : p.1≠q.1 := by rw [hps,hqs]; exact hne
    simpa [hps,hpf,hqs,hqf] using hdisY p hp q hq hn

#print axioms independently_switched_patterns
#print axioms no_nontrivial_periodic_orbit
#print axioms fixed_anchor_not_between
#print axioms independently_switched_count
#print axioms simultaneous_switch_two_orders
end DistinctPatterns
