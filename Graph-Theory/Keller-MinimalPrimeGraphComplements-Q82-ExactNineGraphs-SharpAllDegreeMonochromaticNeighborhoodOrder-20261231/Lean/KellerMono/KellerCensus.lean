import KellerMono
namespace KellerCensus
open KellerMono
def rows : Fin 16→ℕ := ![14,21841,39521,58241,43010,25604,8198,7176,2058,1036,674,404,134,120,42,28]
def edge (i j : Fin 16) : Bool := (rows i).testBit j.val
def actv (m : ℕ) (i : Fin 16) : Bool := if i.val<4 then true else m.testBit (i.val-4)
def active (m : ℕ) : List (Fin 16) := (List.finRange 16).filter (actv m)
def deg (m : ℕ) (i : Fin 16) : ℕ := ((active m).filter (edge i)).length
def minDeg (m : ℕ) : Bool := (active m).all (fun i=>decide (3≤deg m i))
def L1 : Label 3 := ⟨{0},by decide,by decide⟩
def L2 : Label 3 := ⟨{1},by decide,by decide⟩
def L3 : Label 3 := ⟨{0,1},by decide,by decide⟩
def L4 : Label 3 := ⟨{2},by decide,by decide⟩
def L5 : Label 3 := ⟨{0,2},by decide,by decide⟩
def L6 : Label 3 := ⟨{1,2},by decide,by decide⟩
def decV : Fin 16→Vertex 3 := ![.hub,.neigh 0,.neigh 1,.neigh 2,.priv false L1,.priv false L2,.priv false L3,.priv false L4,.priv false L5,.priv false L6,.priv true L1,.priv true L2,.priv true L3,.priv true L4,.priv true L5,.priv true L6]
theorem decV_inj : Function.Injective decV := by decide
theorem decV_edge : ∀ i j : Fin 16,edge i j=true↔Adj (decV i) (decV j) := by decide
theorem decV_card : Fintype.card (Vertex 3)=16 := by rw [full_card (by omega : 3≤3)]; decide
noncomputable def decV_equiv : Fin 16 ≃ Vertex 3 := Equiv.ofBijective decV ((Fintype.bijective_iff_injective_and_card decV).2 ⟨decV_inj,by rw [Fintype.card_fin,decV_card]⟩)
def perm : Fin 12→Fin 16→Fin 16 := ![
![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],
![0,1,2,3,10,11,12,13,14,15,4,5,6,7,8,9],
![0,1,3,2,4,7,8,5,6,9,10,13,14,11,12,15],
![0,1,3,2,10,13,14,11,12,15,4,7,8,5,6,9],
![0,2,1,3,5,4,6,7,9,8,11,10,12,13,15,14],
![0,2,1,3,11,10,12,13,15,14,5,4,6,7,9,8],
![0,2,3,1,5,7,9,4,6,8,11,13,15,10,12,14],
![0,2,3,1,11,13,15,10,12,14,5,7,9,4,6,8],
![0,3,1,2,7,4,8,5,9,6,13,10,14,11,15,12],
![0,3,1,2,13,10,14,11,15,12,7,4,8,5,9,6],
![0,3,2,1,7,5,9,4,8,6,13,11,15,10,14,12],
![0,3,2,1,13,11,15,10,14,12,7,5,9,4,8,6]]
theorem perm_inj : ∀ s:Fin 12,Function.Injective (perm s) := by decide
theorem perm_edge : ∀ s:Fin 12,∀ i j:Fin 16,edge (perm s i) (perm s j)=edge i j := by decide
def Compatible (m r : ℕ) (s : Fin 12) : Prop := ∀ i:Fin 16,actv m i=actv r (perm s i)
abbrev Present (m : ℕ) := {i : Fin 16 // actv m i=true}
def A (m : ℕ) (i j : Present m) : Prop := edge i.val j.val=true
instance (m : ℕ) : DecidableRel (A m) := fun i j=>inferInstanceAs (Decidable (edge i.val j.val=true))
theorem active_mem (m : ℕ) (i : Fin 16) : i∈active m↔actv m i=true := by simp [active]
theorem active_nodup (m : ℕ) : (active m).Nodup := by
  unfold active
  exact (List.nodup_finRange 16).filter _
theorem degree_eq (m : ℕ) (i : Present m) :
    (Neighborhood (A m) i).card=deg m i.val := by
  classical
  let T := (active m).filter (edge i.val)
  have hT : T.Nodup := (active_nodup m).filter _
  have he : ((Neighborhood (A m) i).image Subtype.val)=T.toFinset := by
    ext j
    constructor
    · intro hj
      obtain ⟨v,hv,rfl⟩ := Finset.mem_image.1 hj
      exact List.mem_toFinset.2 (List.mem_filter.2 ⟨(active_mem m _).2 v.property,(neighbor_mem (A m) i v).1 hv⟩)
    · intro hj
      obtain ⟨ha,he⟩ := List.mem_filter.1 (List.mem_toFinset.1 hj)
      exact Finset.mem_image.2 ⟨⟨j,(active_mem m j).1 ha⟩,(neighbor_mem (A m) i _).2 he,rfl⟩
  have hc := congrArg Finset.card he
  rw [Finset.card_image_of_injective _ Subtype.val_injective,List.toFinset_card_of_nodup hT] at hc
  exact hc
theorem minDeg_iff (m : ℕ) : minDeg m=true ↔ ∀ i : Present m,3≤(Neighborhood (A m) i).card := by
  unfold minDeg
  rw [List.all_eq_true]
  constructor
  · intro h i
    rw [degree_eq]
    exact of_decide_eq_true (h i.val ((active_mem m i.val).2 i.property))
  · intro h i hi
    exact decide_eq_true (by simpa [degree_eq] using h ⟨i,(active_mem m i).1 hi⟩)
noncomputable def compatibleEquiv (m r : ℕ) (s : Fin 12) (h : Compatible m r s) : Present m≃Present r := by
  let e : Fin 16≃Fin 16 := Equiv.ofBijective (perm s) (Finite.injective_iff_bijective.1 (perm_inj s))
  exact {
    toFun:=fun i=>⟨e i.val,(h i.val) ▸ i.property⟩
    invFun:=fun j=>⟨e.symm j.val,by
      have he := h (e.symm j.val)
      change actv m (e.symm j.val)=actv r (e (e.symm j.val)) at he
      simpa using he.trans (by simp [j.property])⟩
    left_inv:=fun i=>Subtype.ext (e.symm_apply_apply i.val)
    right_inv:=fun j=>Subtype.ext (e.apply_symm_apply j.val) }
theorem compatibleAdj (m r : ℕ) (s : Fin 12) (h : Compatible m r s) (i j : Present m) :
    A m i j↔A r (compatibleEquiv m r s h i) (compatibleEquiv m r s h j) := by
  unfold A
  change edge i.val j.val=true↔edge (perm s i.val) (perm s j.val)=true
  rw [perm_edge]
def canonical : List ℕ := [248,360,504,715,719,734,735,759,767,846,878,975,987,990,991,1019,1021,1023,1530,1950,1951,2015,2031,2046,2047,4095]
def witnesses : List (ℕ×ℕ×Fin 12) := [(248,248,0),(360,360,0),(408,360,4),(504,504,0),(614,248,2),(661,248,8),(715,715,0),(719,719,0),(731,719,2),(734,734,0),(735,735,0),(747,719,8),(749,734,4),(751,735,4),(755,734,6),(759,759,0),(763,735,6),(765,759,2),(766,759,8),(767,767,0),(846,846,0),(878,878,0),(909,846,1),(925,878,4),(971,719,1),(975,975,0),(987,987,0),(990,990,0),(991,991,0),(1003,987,4),(1005,990,4),(1007,991,4),(1019,1019,0),(1021,1021,0),(1022,1021,4),(1023,1023,0),(1122,360,2),(1242,846,2),(1274,878,2),(1354,248,9),(1386,504,9),(1498,878,7),(1530,1530,0),(1542,360,5),(1638,504,2),(1683,846,3),(1687,878,6),(1739,719,3),(1743,987,1),(1755,975,2),(1758,990,2),(1759,991,2),(1771,987,6),(1775,1019,2),(1779,990,6),(1783,1021,2),(1787,991,6),(1790,1021,6),(1791,1023,2),(1870,878,5),(1902,1530,2),(1931,734,1),(1935,990,1),(1947,990,3),(1950,1950,0),(1951,1951,0),(1995,735,1),(1999,991,1),(2011,991,3),(2014,1951,1),(2015,2015,0),(2027,1019,9),(2031,2031,0),(2043,2031,2),(2046,2046,0),(2047,2047,0),(2193,360,3),(2281,846,8),(2297,878,8),(2441,248,3),(2457,504,3),(2537,878,11),(2553,1530,4),(2565,360,1),(2659,846,9),(2663,878,10),(2709,504,8),(2763,719,9),(2767,987,5),(2779,987,7),(2783,1019,8),(2795,975,8),(2797,990,8),(2799,991,8),(2803,990,10),(2807,1021,8),(2811,991,10),(2813,1021,10),(2815,1023,8),(2891,734,5),(2895,990,5),(2923,990,9),(2925,1950,4),(2927,1951,4),(2957,878,1),(2973,1530,3),(3019,735,5),(3023,991,5),(3035,1019,3),(3039,2031,1),(3051,991,9),(3053,1951,5),(3055,2015,4),(3067,2031,8),(3069,2046,4),(3071,2047,4),(3275,734,7),(3291,990,7),(3307,990,11),(3315,1950,6),(3323,1951,6),(3531,759,1),(3547,1021,3),(3563,1021,9),(3579,2046,7),(3587,248,1),(3591,504,1),(3683,878,9),(3687,1530,5),(3731,878,3),(3735,1530,1),(3787,735,7),(3791,1019,1),(3803,991,7),(3807,2031,3),(3819,991,11),(3823,2031,9),(3827,1951,7),(3831,2046,6),(3835,2015,6),(3839,2047,6),(3915,759,3),(3919,1021,1),(3947,1021,11),(3951,2046,5),(3979,759,9),(3983,1021,5),(3995,1021,7),(3999,2046,1),(4043,767,1),(4047,1023,1),(4059,1023,3),(4063,2047,1),(4075,1023,9),(4079,2047,5),(4091,2047,7),(4095,4095,0)]
def population : List ℕ := witnesses.map Prod.fst
instance (m r : ℕ) (s : Fin 12) : Decidable (Compatible m r s) :=
  inferInstanceAs (Decidable (∀ i:Fin 16,actv m i=actv r (perm s i)))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem witness_valid : ∀ w : witnesses.toFinset, w.val.2.1∈canonical ∧ Compatible w.val.1 w.val.2.1 w.val.2.2 := by decide
def addEdge (i j : Fin 16) (u v : Fin 16) : Bool :=
  edge u v || (decide (u=i∧v=j)) || (decide (u=j∧v=i))
def colorSearch {k : ℕ} (e : Fin 16→Fin 16→Bool) :
    List (Fin 16) → List (Fin 16) → (Fin 16→Fin k) → Bool
  | [],_,_=>true
  | v::vs,done,f=>
    (List.finRange k).any (fun c=>
      (done.all (fun u=>!(e v u) || decide (c≠f u))) &&
      colorSearch e vs (v::done) (Function.update f v c))
theorem colorSearch_complete {k : ℕ} (e : Fin 16→Fin 16→Bool)
    (todo done : List (Fin 16)) (f g : Fin 16→Fin k)
    (hf : ∀ u∈todo++done,∀ v∈todo++done,e u v=true→f u≠f v)
    (hg : ∀ u∈done,g u=f u) : colorSearch e todo done g=true := by
  induction todo generalizing done g with
  | nil => rfl
  | cons v vs ih =>
    unfold colorSearch
    apply List.any_eq_true.2
    refine ⟨f v,by simp,?_⟩
    apply Bool.and_eq_true_iff.2
    constructor
    · apply List.all_eq_true.2
      intro u hu
      by_cases he:e v u=true
      · have hn := hf v (by simp) u (by simp [hu]) he
        simp [he,hg u hu,hn]
      · simp [Bool.eq_false_iff.2 he]
    · apply ih
      · intro i hi j hj he
        have hsub : ∀ x∈vs++v::done,x∈(v::vs)++done := by intro x hx; simp only [List.mem_append,List.mem_cons] at *; tauto
        exact hf i (hsub i hi) j (hsub j hj) he
      · intro i hi
        by_cases he:i=v
        · subst i; simp
        · simpa [Function.update_of_ne he] using hg i ((List.mem_cons.1 hi).resolve_left he)
def colorableB (k : ℕ) (hk : 0<k) (e : Fin 16→Fin 16→Bool) (m : ℕ) : Bool :=
    colorSearch e (active m) [] (fun _=>⟨0,hk⟩)
theorem colorableB_complete {k : ℕ} (hk : 0<k) (e : Fin 16→Fin 16→Bool) (m : ℕ)
    (f : Present m→Fin k) (hf : ∀ i j : Present m,e i.val j.val=true→f i≠f j) :
    colorableB k hk e m=true := by
  let g : Fin 16→Fin k := fun i=>if h:actv m i=true then f ⟨i,h⟩ else ⟨0,hk⟩
  apply colorSearch_complete e (active m) [] g
  · intro i hi j hj he
    simp only [List.append_nil] at hi hj
    have h1 := (active_mem m i).1 hi
    have h2 := (active_mem m j).1 hj
    simpa [g,h1,h2] using hf ⟨i,h1⟩ ⟨j,h2⟩ he
  · simp
def hasCommon (m : ℕ) (i j : Fin 16) : Bool := (active m).any (fun w=>edge i w && edge j w)
theorem common_iff (m : ℕ) (i j : Present m) :
    hasCommon m i.val j.val=true ↔ ∃ w : Present m,A m i w∧A m j w := by
  unfold hasCommon
  rw [List.any_eq_true]
  constructor
  · rintro ⟨w,hw,hwe⟩
    exact ⟨⟨w,(active_mem m w).1 hw⟩,(Bool.and_eq_true_iff.1 hwe).1,(Bool.and_eq_true_iff.1 hwe).2⟩
  · rintro ⟨w,h1,h2⟩
    exact ⟨w.val,(active_mem m w.val).2 w.property,Bool.and_eq_true_iff.2 ⟨h1,h2⟩⟩
def goodReps : List ℕ := [248,360,504,715,1530,2031,2046,2047,4095]
def checkMax (m : ℕ) : Bool :=
  (active m).all (fun i=>(active m).all (fun j=>
    decide (i=j) || edge i j || hasCommon m i j || !colorableB 3 (by decide) (addEdge i j) m))
theorem checkMax_sound (m : ℕ) (h : checkMax m=true) : Maximal (A m) := by
  intro u v hne hna
  have hh := (List.all_eq_true.1 ((List.all_eq_true.1 h) u.val ((active_mem m u.val).2 u.property))) v.val ((active_mem m v.val).2 v.property)
  by_cases hcommon:hasCommon m u.val v.val=true
  · exact Or.inl ((common_iff m u v).1 hcommon)
  · have hne' : u.val≠v.val := fun he=>hne (Subtype.ext he)
    have hna' : edge u.val v.val=false := Bool.eq_false_iff.2 hna
    have hsearch : colorableB 3 (by decide) (addEdge u.val v.val) m=false := by
      simpa [hne',hna',Bool.eq_false_iff.2 hcommon] using hh
    right
    intro f hf
    by_contra hn
    have hproper : ∀ i j : Present m,addEdge u.val v.val i.val j.val=true→f i≠f j := by
      intro i j he
      simp only [addEdge,Bool.or_eq_true,decide_eq_true_eq] at he
      rcases he with (he|⟨hi,hj⟩)|⟨hi,hj⟩
      · exact hf i j he
      · have ei : i=u := Subtype.ext hi
        have ej : j=v := Subtype.ext hj
        simpa [ei,ej] using hn
      · have ei : i=v := Subtype.ext hi
        have ej : j=u := Subtype.ext hj
        simpa [ei,ej] using (fun h=>hn h.symm : f v≠f u)
    exact Bool.noConfusion (hsearch.symm.trans (colorableB_complete (by decide) _ m f hproper))
def adjList : Fin 16→List (Fin 16) := ![[1,2,3],[0,4,6,8,10,12,14],[0,5,6,9,11,12,15],[0,7,8,9,13,14,15],[1,11,13,15],[2,10,13,14],[1,2,13],[3,10,11,12],[1,3,11],[2,3,10],[1,5,7,9],[2,4,7,8],[1,2,7],[3,4,5,6],[1,3,5],[2,3,4]]
theorem adjList_eq : ∀ i:Fin 16,adjList i=(List.finRange 16).filter (edge i) := by decide
def fastDeg (m : ℕ) (i : Fin 16) : ℕ := ((adjList i).filter (actv m)).length
theorem fastDeg_eq (m : ℕ) (i : Fin 16) : fastDeg m i=deg m i := by
  unfold fastDeg deg active
  rw [adjList_eq,List.filter_filter,List.filter_filter]
  congr 2
  funext j
  exact Bool.and_comm ..
def fastMin (m : ℕ) : Bool :=
    (List.finRange 16).all (fun i=> !(actv m i) || decide (3≤fastDeg m i))
theorem fastMin_iff (m : ℕ) : fastMin m=true ↔ minDeg m=true := by
  unfold fastMin minDeg
  rw [List.all_eq_true,List.all_eq_true]
  simp only [fastDeg_eq,List.mem_finRange,true_implies,Bool.or_eq_true,Bool.not_eq_true',decide_eq_true_eq,active_mem]
  constructor
  · intro h i hi
    exact (h i).resolve_left (by simp [hi])
  · intro h i
    by_cases hi:actv m i=true
    · exact Or.inr (h i hi)
    · exact Or.inl (Bool.eq_false_iff.2 hi)

def searchAll {k : ℕ} (e : Fin 16→Fin 16→Bool) (p : (Fin 16→Fin k)→Bool) :
    List (Fin 16)→List (Fin 16)→(Fin 16→Fin k)→Bool
  | [],_,f=>p f
  | v::vs,done,f=>(List.finRange k).all (fun c=>
    if done.all (fun u=>!(e v u) || decide (c≠f u)) then
      searchAll e p vs (v::done) (Function.update f v c) else true)
theorem searchAll_sound {k : ℕ} (e : Fin 16→Fin 16→Bool) (p : (Fin 16→Fin k)→Bool)
    (todo done : List (Fin 16)) (f g : Fin 16→Fin k)
    (hf : ∀ u∈todo++done,∀ v∈todo++done,e u v=true→f u≠f v)
    (hg : ∀ u∈done,g u=f u) (hgout : ∀ u,u∉todo→g u=f u)
    (hh : searchAll e p todo done g=true) : p f=true := by
  induction todo generalizing done g with
  | nil => have he : g=f := funext (fun i=>hgout i (by simp)); simpa [searchAll,he] using hh
  | cons v vs ih =>
    have h := List.all_eq_true.1 hh (f v) (by simp)
    have hcompat : (done.all (fun u=>!(e v u) || decide (f v≠g u)))=true := by
      apply List.all_eq_true.2
      intro u hu
      by_cases he:e v u=true
      · have hn := hf v (by simp) u (by simp [hu]) he
        simp [he,hg u hu,hn]
      · simp [Bool.eq_false_iff.2 he]
    have hstep : searchAll e p vs (v::done) (Function.update g v (f v))=true := by
      change (if done.all (fun u=>!(e v u) || decide (f v≠g u)) then searchAll e p vs (v::done) (Function.update g v (f v)) else true)=true at h
      rwa [hcompat,if_pos rfl] at h
    apply ih (done:=v::done) (g:=Function.update g v (f v)) _ _ _ hstep
    · intro i hi j hj he
      have hsub : ∀ x∈vs++v::done,x∈(v::vs)++done := by intro x hx; simp only [List.mem_append,List.mem_cons] at *; tauto
      exact hf i (hsub i hi) j (hsub j hj) he
    · intro i hi
      by_cases he:i=v
      · subst i; simp
      · simpa [Function.update_of_ne he] using hg i ((List.mem_cons.1 hi).resolve_left he)
    · intro i hi
      by_cases he:i=v
      · subst i; simp
      · simpa [Function.update_of_ne he] using hgout i (by simp [he,hi])
def missingPairs (m : ℕ) : List (Fin 16×Fin 16) :=
  ((active m).flatMap (fun i=>(active m).map (fun j=>(i,j)))).filter (fun p=>decide (p.1≠p.2) && !edge p.1 p.2 && !hasCommon m p.1 p.2)
def missingEqual (m : ℕ) (f : Fin 16→Fin 3) : Bool := (missingPairs m).all (fun p=>decide (f p.1=f p.2))
def checkAll (m : ℕ) : Bool := searchAll edge (missingEqual m)
    ((active m).filter (fun i=>decide (i≠0∧i≠1))) [0,1] (fun i=>if i=1 then 1 else 0)
theorem color_renaming (x y : Fin 3) (hxy:x≠y) : ∃ e:Fin 3≃Fin 3,e x=0∧e y=1 := by
  let p := Equiv.swap x (0:Fin 3)
  have hpx : p x=0 := Equiv.swap_apply_left x 0
  have hpy : p y≠0 := fun he=>hxy (p.injective (hpx.trans he.symm))
  let q := Equiv.swap (p y) (1:Fin 3)
  refine ⟨p.trans q,?_,Equiv.swap_apply_left _ _⟩
  change q (p x)=0
  rw [hpx]
  exact Equiv.swap_apply_of_ne_of_ne (fun h=>hpy h.symm) (by decide)
theorem checkAll_sound (m : ℕ) (h : checkAll m=true) : Maximal (A m) := by
  intro u v hne hna
  by_cases hc:hasCommon m u.val v.val=true
  · exact Or.inl ((common_iff m u v).1 hc)
  · right
    intro f hf
    let zero : Present m := ⟨0,by simp [actv]⟩
    let one : Present m := ⟨1,by simp [actv]⟩
    have h01 : A m zero one := by change edge 0 1=true; decide
    obtain ⟨e,h0,h1⟩ := color_renaming (f zero) (f one) (hf _ _ h01)
    let g : Fin 16→Fin 3 := fun i=>if hi:actv m i=true then e (f ⟨i,hi⟩) else 0
    let todo := (active m).filter (fun i=>decide (i≠0∧i≠1))
    have hga : ∀ i∈todo++[0,1],actv m i=true := by
      intro i hi
      rcases List.mem_append.1 hi with hi|hi
      · exact (active_mem m i).1 (List.mem_filter.1 hi).1
      · rcases List.mem_cons.1 hi with rfl|hi
        · simp [actv]
        · have he : i=1 := by simpa using hi
          subst i
          simp [actv]
    have hproper : ∀ i∈todo++[0,1],∀ j∈todo++[0,1],edge i j=true→g i≠g j := by
      intro i hi j hj he hge
      have ha := hga i hi
      have hb := hga j hj
      apply hf ⟨i,ha⟩ ⟨j,hb⟩ he
      exact e.injective (by simpa [g,ha,hb] using hge)
    have hg0 : g 0=0 := by simpa [g,actv,zero] using h0
    have hg1 : g 1=1 := by simpa [g,actv,one] using h1
    have hbase : ∀ i∈([0,1] : List (Fin 16)),(if i=1 then (1:Fin 3) else 0)=g i := by
      intro i hi
      rcases List.mem_cons.1 hi with rfl|hi
      · simpa using hg0.symm
      · have he : i=1 := by simpa using hi
        subst i
        simpa using hg1.symm
    have hout : ∀ i,i∉todo→(if i=1 then (1:Fin 3) else 0)=g i := by
      intro i hi
      by_cases ha:actv m i=true
      · have he : i=0∨i=1 := by
          by_contra! hn
          exact hi (List.mem_filter.2 ⟨(active_mem m i).2 ha,decide_eq_true ⟨hn.1,hn.2⟩⟩)
        exact hbase i (by simp [he])
      · have he : i≠1 := by intro he; subst i; simp [actv] at ha
        simp [he,g,ha]
    have hEq : missingEqual m g=true := searchAll_sound edge (missingEqual m) todo [0,1] g _ hproper hbase hout h
    have hu : actv m u.val=true := u.property
    have hv : actv m v.val=true := v.property
    have hp : (u.val,v.val)∈missingPairs m := by
      apply List.mem_filter.2
      constructor
      · apply List.mem_flatMap.2
        exact ⟨u.val,(active_mem m _).2 hu,List.mem_map.2 ⟨v.val,(active_mem m _).2 hv,rfl⟩⟩
      · have hne' : u.val≠v.val := fun he=>hne (Subtype.ext he)
        simp [hne',Bool.eq_false_iff.2 hna,Bool.eq_false_iff.2 hc]
    have he := of_decide_eq_true (List.all_eq_true.1 hEq (u.val,v.val) hp)
    exact e.injective (by simpa [g,hu,hv] using he)
def degreeAmong (U : Finset (Fin 16)) (i : Fin 16) : ℕ :=
    ((adjList i).filter (fun j=>j∈U)).length
theorem degreeAmong_eq (U : Finset (Fin 16)) (i : Fin 16) :
    degreeAmong U i=(U.filter (fun j=>edge i j=true)).card := by
  unfold degreeAmong
  have hn : (adjList i).Nodup := by rw [adjList_eq]; exact (List.nodup_finRange 16).filter _
  have he : ((adjList i).filter (fun j=>j∈U)).toFinset=U.filter (fun j=>edge i j=true) := by
    ext j
    simp [adjList_eq,and_comm]
  have h := congrArg Finset.card he
  rw [List.toFinset_card_of_nodup (hn.filter _)] at h
  exact h
theorem degreeAmong_mono (U W : Finset (Fin 16)) (h : U⊆W) (i : Fin 16) :
    degreeAmong U i≤degreeAmong W i := by
  rw [degreeAmong_eq,degreeAmong_eq]
  exact Finset.card_le_card (fun j hj=>Finset.mem_filter.2 ⟨h (Finset.mem_filter.1 hj).1,(Finset.mem_filter.1 hj).2⟩)
def possible (on : Finset (Fin 16)) (todo : List (Fin 16)) : Bool :=
    (List.finRange 16).all (fun i=>decide (i∈on → 3≤degreeAmong (on∪todo.toFinset) i))
def gen : List (Fin 16)→Finset (Fin 16)→List (Finset (Fin 16))
  | [],on=>if possible on [] then [on] else []
  | v::vs,on=>if possible on (v::vs) then gen vs on++gen vs (insert v on) else []
theorem gen_complete (todo : List (Fin 16)) (on U : Finset (Fin 16))
    (hOn : on⊆U) (hU : U⊆on∪todo.toFinset)
    (hdeg : ∀ i∈U,3≤degreeAmong U i) : U∈gen todo on := by
  have aux : ∀ (on : Finset (Fin 16)) (todo : List (Fin 16)), on⊆U → U⊆on∪todo.toFinset → possible on todo=true := by
    intro a t ha ht
    exact List.all_eq_true.2 (fun i _=>decide_eq_true (fun hi=>(hdeg i (ha hi)).trans (degreeAmong_mono U _ ht i)))
  induction todo generalizing on with
  | nil =>
    have he : U=on := Finset.Subset.antisymm (by simpa using hU) hOn
    simp [gen,aux on [] hOn hU,he]
  | cons v vs ih =>
    rw [gen,if_pos (aux on (v::vs) hOn hU)]
    by_cases hv:v∈U
    · apply List.mem_append_right
      apply ih (insert v on) (Finset.insert_subset hv hOn)
      intro i hi
      have hh := hU hi
      simp only [List.toFinset_cons,Finset.mem_union,Finset.mem_insert] at *
      tauto
    · apply List.mem_append_left
      apply ih on hOn
      intro i hi
      have hh := hU hi
      simp only [List.toFinset_cons,Finset.mem_union,Finset.mem_insert] at *
      exact hh.elim Or.inl (fun h=>Or.inr (h.resolve_left (fun he=>hv (he ▸ hi))))
def base : Finset (Fin 16) := {0,1,2,3}
def undecided : List (Fin 16) := [15,14,13,12,11,10,9,8,7,6,5,4]
def candidateSets : List (Finset (Fin 16)) := gen undecided base
def referenceSets : List (Finset (Fin 16)) := population.map (fun m=>(active m).toFinset)
theorem base_coverage : base∪undecided.toFinset=(Finset.univ:Finset (Fin 16)) := by decide
theorem base_active (m : ℕ) : base⊆(active m).toFinset := by
  intro i hi
  have hi' : i.val<4 := by
    have h : ∀ j∈base,j.val<4 := by decide
    exact h i hi
  exact List.mem_toFinset.2 ((active_mem m i).2 (by simp [actv,hi']))
theorem candidate_coverage (m : ℕ) (h : minDeg m=true) :
    (active m).toFinset∈candidateSets := by
  apply gen_complete undecided base (active m).toFinset (base_active m)
  · rw [base_coverage]; exact Finset.subset_univ _
  · intro i hi
    have hh := of_decide_eq_true (List.all_eq_true.1 h i (List.mem_toFinset.1 hi))
    have he : degreeAmong (active m).toFinset i=deg m i := by
      rw [degreeAmong_eq]
      unfold deg
      rw [←List.toFinset_card_of_nodup ((active_nodup m).filter _)]
      congr 1
      ext j
      simp
    rwa [he]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 16000000 in
theorem candidate_exact : candidateSets=referenceSets := by decide
def badMask : Fin 17→ℕ := ![719,734,735,759,767,846,878,975,987,990,991,1019,1021,1023,1950,1951,2015]
def badU : Fin 17→Fin 16 := ![6,5,5,4,4,6,6,6,5,5,5,12,6,6,5,5,5]
def badV : Fin 17→Fin 16 := ![7,8,8,9,9,7,7,7,8,8,8,13,7,7,7,7,8]
def badColor : Fin 17→Fin 16→Fin 3 := ![![1,0,0,2,1,1,1,0,0,0,2,2,0,0,0,0],![2,0,1,0,0,0,2,1,1,0,2,0,0,1,0,0],![2,0,1,0,2,0,2,1,1,0,2,0,0,1,0,0],![2,0,1,1,1,2,2,0,2,0,1,0,0,0,0,0],![2,0,1,1,1,2,2,2,2,0,1,0,0,0,0,0],![1,0,0,2,0,1,1,0,0,0,2,0,1,0,0,0],![2,0,0,1,0,2,1,0,0,2,1,0,1,0,0,0],![1,0,0,2,1,1,1,0,0,0,2,2,1,0,0,0],![2,0,1,0,1,0,0,1,1,0,2,0,2,2,0,0],![2,0,1,0,0,0,2,1,1,0,2,0,2,1,0,0],![2,0,1,0,2,0,2,1,1,0,2,0,2,1,0,0],![2,0,0,1,2,2,0,0,2,2,1,1,1,0,0,0],![2,0,0,1,2,0,1,0,2,2,1,1,1,0,0,0],![2,0,0,1,2,2,1,0,2,2,1,1,1,0,0,0],![1,0,0,0,0,1,1,2,2,0,0,1,1,2,2,0],![1,0,0,2,1,2,1,0,1,0,0,2,1,0,1,0],![2,0,1,0,2,0,2,1,1,0,2,0,2,1,1,0]]
theorem canonical_split : ∀ r:canonical.toFinset,r.val∈goodReps∨∃ i:Fin 17,badMask i=r.val := by decide
theorem bad_certificate : ∀ i : Fin 17, actv (badMask i) (badU i)=true ∧ actv (badMask i) (badV i)=true ∧ badU i≠badV i ∧ edge (badU i) (badV i)=false ∧ hasCommon (badMask i) (badU i) (badV i)=false ∧ badColor i (badU i)≠badColor i (badV i) ∧ (∀ u v:Fin 16,actv (badMask i) u=true → actv (badMask i) v=true → edge u v=true → badColor i u≠badColor i v) := by decide
theorem bad_not_maximal (i : Fin 17) : ¬Maximal (A (badMask i)) := by
  rcases bad_certificate i with ⟨hu,hv,hne,hn,hc,hcol,hproper⟩
  let u : Present (badMask i) := ⟨badU i,hu⟩
  let v : Present (badMask i) := ⟨badV i,hv⟩
  intro h
  rcases h u v (fun he=>hne (congrArg Subtype.val he)) (by exact Bool.eq_false_iff.1 hn) with hco|heq
  · exact Bool.noConfusion (hc.symm.trans ((common_iff _ u v).2 hco))
  · exact hcol (heq (fun a=>badColor i a.val) (fun a b he=>hproper a.val b.val a.property b.property he))
theorem maximal_transport {V W : Type*} {a : V→V→Prop} {b : W→W→Prop}
    (e : V≃W) (he : ∀ u v,a u v↔b (e u) (e v)) (h : Maximal a) : Maximal b := by
  intro u v hne hn
  have hc := h (e.symm u) (e.symm v) (fun hh=>hne (e.symm.injective hh)) (by simpa [he] using hn)
  rcases hc with ⟨w,hw,hz⟩|hh
  · exact Or.inl ⟨e w,by simpa using (he _ _).1 hw,by simpa using (he _ _).1 hz⟩
  · right
    intro f hf
    simpa using hh (f∘e) (fun a b h=>hf _ _ ((he a b).1 h))
theorem ref_canonical (m : ℕ) (hm : m∈population) :
    ∃ r∈canonical,∃ s:Fin 12, Compatible m r s := by
  obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hm
  have h := witness_valid ⟨w,List.mem_toFinset.2 hw⟩
  exact ⟨w.2.1,h.1,w.2.2,h.2⟩
theorem census_mask_upper (m : ℕ) (h : minDeg m=true) (hm : Maximal (A m)) :
    ∃ r∈goodReps,∃ e:Present m≃Present r,∀ i j,A m i j↔A r (e i) (e j) := by
  have hh := candidate_coverage m h
  rw [candidate_exact] at hh
  obtain ⟨n,hn,he⟩ := List.mem_map.1 hh
  obtain ⟨r,hr,s,hs⟩ := ref_canonical n hn
  have hmn : Compatible m n 0 := by
    intro i
    have h0 : ∀ j:Fin 16,perm 0 j=j := by decide
    rw [h0]
    have heq : actv m i=true↔actv n i=true := by
      rw [←active_mem,←active_mem,←List.mem_toFinset,←List.mem_toFinset,he]
    cases h1:actv m i <;> cases h2:actv n i <;> simp_all
  let e := (compatibleEquiv m n 0 hmn).trans (compatibleEquiv n r s hs)
  have hE : ∀ i j,A m i j↔ A r (e i) (e j) := fun i j=>(compatibleAdj m n 0 hmn i j).trans (compatibleAdj n r s hs _ _)
  rcases canonical_split ⟨r,List.mem_toFinset.2 hr⟩ with hg|⟨k,hk⟩
  · exact ⟨r,hg,e,hE⟩
  · exact False.elim (bad_not_maximal k (by rw [hk];exact maximal_transport e hE hm))
theorem induced_mask {V : Type*} [Fintype V] [DecidableEq V]
    (a : V→V→Prop) [DecidableRel a] (φ : V→Fin 16) (hinj : Function.Injective φ)
    (he : ∀ u v,a u v↔edge (φ u) (φ v)=true)
    (hbase : base⊆Finset.univ.image φ) (hdeg : ∀ v,3≤(Neighborhood a v).card) :
    ∃ m, minDeg m=true ∧ ∃ e:V≃Present m,∀ u v,a u v↔A m (e u) (e v) := by
  let U := Finset.univ.image φ
  have hd : ∀ i∈U,3≤degreeAmong U i := by
    intro i hi
    obtain ⟨v,hv,rfl⟩ := Finset.mem_image.1 hi
    rw [degreeAmong_eq]
    have hEq : U.filter (fun j=>edge (φ v) j=true)=(Neighborhood a v).image φ := by
      ext j
      constructor
      · intro hj
        obtain ⟨w,hw,rfl⟩ := Finset.mem_image.1 (Finset.mem_filter.1 hj).1
        exact Finset.mem_image.2 ⟨w,(neighbor_mem a v w).2 ((he v w).2 (Finset.mem_filter.1 hj).2),rfl⟩
      · intro hj
        obtain ⟨w,hw,rfl⟩:=Finset.mem_image.1 hj
        exact Finset.mem_filter.2 ⟨Finset.mem_image.2 ⟨w,Finset.mem_univ _,rfl⟩,(he v w).1 ((neighbor_mem a v w).1 hw)⟩
    rw [hEq,Finset.card_image_of_injective _ hinj]
    exact hdeg v
  have hg : U∈candidateSets := gen_complete _ _ U hbase (by rw [base_coverage]; exact Finset.subset_univ _) hd
  rw [candidate_exact] at hg
  obtain ⟨m,hm,hU⟩ := List.mem_map.1 hg
  have hmem : ∀ i,actv m i=true↔i∈U := fun i=>by rw [←active_mem,←List.mem_toFinset,hU]
  let g : V→Present m := fun v=>⟨φ v,(hmem _).2 (Finset.mem_image.2 ⟨v,Finset.mem_univ _,rfl⟩)⟩
  have hbij : Function.Bijective g := ⟨fun _ _ hh=>hinj (congrArg Subtype.val hh),by
    intro i
    obtain ⟨v,hv,hh⟩ := Finset.mem_image.1 ((hmem _).1 i.property)
    exact ⟨v,Subtype.ext hh⟩⟩
  let e := Equiv.ofBijective g hbij
  have hE : ∀ u v,a u v↔A m (e u) (e v) := he
  refine ⟨m,?_,e,hE⟩
  apply (minDeg_iff m).2
  intro i
  rw [degree_eq]
  have hh := hd i.val ((hmem _).1 i.property)
  rw [←hU] at hh
  have hEq : degreeAmong (active m).toFinset i.val=deg m i.val := by
      rw [degreeAmong_eq]
      unfold deg
      rw [←List.toFinset_card_of_nodup ((active_nodup m).filter _)]
      congr 1
      ext j
      simp
  rw [hEq] at hh
  exact hh
theorem arbitrary_census_upper {V : Type*} [Fintype V] [DecidableEq V]
    (a : V→V→Prop) [DecidableRel a] (x : V) (hx : (Neighborhood a x).card=3)
    (f : V→Fin 3) (hf : Proper a f) (hmono : ∀ y w,a x y→a x w→f y=f w)
    (hS : KellerMono.Symmetric a) (hI : KellerMono.Irreflexive a) (hT : TriangleFree a)
    (hM : Maximal a) (hTwin : TwinFree a) (hdeg : ∀ v,3≤(Neighborhood a v).card) :
    ∃ r∈goodReps,∃ e:V≃Present r,∀ u v,a u v↔A r (e u) (e v) := by
  obtain ⟨φ,hi,hφ,hAdj⟩ := full_type_embedding a x hx (by omega) f hf hmono hS hI hT hM hTwin
  let ψ := decV_equiv.symm∘φ
  have hp : Function.Injective ψ := decV_equiv.symm.injective.comp hi
  have he : ∀ u v,a u v↔edge (ψ u) (ψ v)=true := by
    intro u v
    rw [decV_edge,hAdj]
    change Adj (φ u) (φ v)↔Adj (decV_equiv (decV_equiv.symm (φ u))) (decV_equiv (decV_equiv.symm (φ v)))
    simp
  have hbase : base⊆Finset.univ.image ψ := by
    intro i hi'
    have hb : ∀ j∈base,j=0∨j=1∨j=2∨j=3 := by decide
    rcases hb i hi' with rfl|rfl|rfl|rfl
    · exact Finset.mem_image.2 ⟨x,Finset.mem_univ _,decV_equiv.injective (by simp [ψ,hφ,decV_equiv,decV])⟩
    · obtain ⟨v,hv⟩ := embedding_neigh_complete a x hx φ hi hφ hAdj 0
      exact Finset.mem_image.2 ⟨v,Finset.mem_univ _,decV_equiv.injective (by simp [ψ,hv,decV_equiv,decV])⟩
    · obtain ⟨v,hv⟩ := embedding_neigh_complete a x hx φ hi hφ hAdj 1
      exact Finset.mem_image.2 ⟨v,Finset.mem_univ _,decV_equiv.injective (by simp [ψ,hv,decV_equiv,decV])⟩
    · obtain ⟨v,hv⟩ := embedding_neigh_complete a x hx φ hi hφ hAdj 2
      exact Finset.mem_image.2 ⟨v,Finset.mem_univ _,decV_equiv.injective (by simp [ψ,hv,decV_equiv,decV])⟩
  obtain ⟨m,hm,e,hE⟩ := induced_mask a ψ hp he hbase hdeg
  obtain ⟨r,hr,g,hG⟩ := census_mask_upper m hm (maximal_transport e hE hM)
  exact ⟨r,hr,e.trans g,fun u v=>(hE u v).trans (hG _ _)⟩
theorem good_early : checkMax 248=true ∧ checkMax 360=true ∧ checkMax 504=true ∧ checkMax 715=true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 16000000 in
theorem good_middle : checkAll 1530=true ∧ checkAll 2031=true ∧ checkAll 2046=true ∧ checkAll 2047=true := by decide
theorem good_full : Maximal (A 4095) := by
  have ha : ∀ i:Fin 16,actv 4095 i=true := by decide
  let e : Vertex 3≃Present 4095 :=
    (decV_equiv.symm).trans (Equiv.ofBijective (fun i=>⟨i,ha i⟩) ⟨fun _ _ h=>congrArg Subtype.val h,fun i=>⟨i.val,rfl⟩⟩)
  have he : ∀ u v,Adj u v↔A 4095 (e u) (e v) := by
    intro u v
    change Adj u v↔edge (decV_equiv.symm u) (decV_equiv.symm v)=true
    rw [decV_edge]
    change Adj u v↔Adj (decV_equiv (decV_equiv.symm u)) (decV_equiv (decV_equiv.symm v))
    simp
  exact maximal_transport e he (full_maximal (by omega))
theorem good_maximal (r : ℕ) (hr:r∈goodReps) : Maximal (A r) := by
  rcases good_early with ⟨h1,h2,h3,h4⟩
  rcases good_middle with ⟨h5,h6,h7,h8⟩
  simp only [goodReps,List.mem_cons,List.not_mem_nil,or_false] at hr
  rcases hr with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact checkMax_sound _ h1
  · exact checkMax_sound _ h2
  · exact checkMax_sound _ h3
  · exact checkMax_sound _ h4
  · exact checkAll_sound _ h5
  · exact checkAll_sound _ h6
  · exact checkAll_sound _ h7
  · exact checkAll_sound _ h8
  · exact good_full
theorem iso_degree {V W : Type*} [Fintype V] [Fintype W]
    (a : V→V→Prop) (b : W→W→Prop) [DecidableRel a] [DecidableRel b]
    (e : V≃W) (he : ∀ u v,a u v↔b (e u) (e v)) (u : V) :
    (Neighborhood a u).card=(Neighborhood b (e u)).card := by
  classical
  have h : (Neighborhood a u).image e=Neighborhood b (e u) := by
    ext w
    constructor
    · intro hw
      obtain ⟨v,hv,rfl⟩ := Finset.mem_image.1 hw
      exact (neighbor_mem b _ _).2 ((he _ _).1 ((neighbor_mem a _ _).1 hv))
    · intro hw
      exact Finset.mem_image.2 ⟨e.symm w,(neighbor_mem a _ _).2 ((he _ _).2 (by simpa using (neighbor_mem b _ _).1 hw)),e.apply_symm_apply w⟩
  rw [←h,Finset.card_image_of_injective _ e.injective]
theorem iso_degree3 {V W : Type*} [Fintype V] [Fintype W]
    (a : V→V→Prop) (b : W→W→Prop) [DecidableRel a] [DecidableRel b]
    (e : V≃W) (he : ∀ u v,a u v↔b (e u) (e v)) :
    (Finset.univ.filter (fun u=>(Neighborhood a u).card=3)).card =
      (Finset.univ.filter (fun w=>(Neighborhood b w).card=3)).card := by
  classical
  have h : (Finset.univ.filter (fun u=>(Neighborhood a u).card=3)).image e =
    Finset.univ.filter (fun w=>(Neighborhood b w).card=3) := by
    ext w
    constructor
    · intro hw
      obtain ⟨u,hu,rfl⟩ := Finset.mem_image.1 hw
      exact Finset.mem_filter.2 ⟨Finset.mem_univ _,(iso_degree a b e he u).symm.trans (Finset.mem_filter.1 hu).2⟩
    · intro hw
      exact Finset.mem_image.2 ⟨e.symm w,Finset.mem_filter.2 ⟨Finset.mem_univ _,(iso_degree a b e he (e.symm w)).trans (by simpa using (Finset.mem_filter.1 hw).2)⟩,e.apply_symm_apply w⟩
  rw [←h,Finset.card_image_of_injective _ e.injective]
def fingerprint (m : ℕ) : ℕ×ℕ := ((active m).length,((active m).filter (fun i=>decide (fastDeg m i=3))).length)
theorem fingerprint_iso (m r : ℕ) (e : Present m≃Present r)
    (he : ∀ i j,A m i j↔A r (e i) (e j)) : fingerprint m=fingerprint r := by
  classical
  have hcard (n : ℕ) : Fintype.card (Present n)=(active n).length := by
    have h : (Finset.univ : Finset (Present n)).image Subtype.val=(active n).toFinset := by
      ext i
      simp [active_mem]
    have hh := congrArg Finset.card h
    rw [Finset.card_image_of_injective _ Subtype.val_injective,Finset.card_univ,List.toFinset_card_of_nodup (active_nodup n)] at hh
    exact hh
  have hnum (n : ℕ) : (Finset.univ.filter (fun i:Present n=>(Neighborhood (A n) i).card=3)).card =
      ((active n).filter (fun i=>decide (fastDeg n i=3))).length := by
    have h : (Finset.univ.filter (fun i:Present n=>(Neighborhood (A n) i).card=3)).image Subtype.val =
      ((active n).filter (fun i=>decide (fastDeg n i=3))).toFinset := by
      ext i
      simp [active_mem,degree_eq,fastDeg_eq,and_comm]
    have hh := congrArg Finset.card h
    rw [Finset.card_image_of_injective _ Subtype.val_injective,List.toFinset_card_of_nodup ((active_nodup n).filter _)] at hh
    exact hh
  unfold fingerprint
  congr 1
  · rw [←hcard,←hcard]; exact Fintype.card_congr e
  · rw [←hnum,←hnum]; exact iso_degree3 (A m) (A r) e he
theorem fingerprints_distinct : ∀ m r : goodReps.toFinset, fingerprint m.val=fingerprint r.val→m=r := by decide
theorem good_nonisomorphic {m r : ℕ} (hm:m∈goodReps) (hr:r∈goodReps) (hne:m≠r) :
    ¬∃ e:Present m≃Present r,∀ i j,A m i j↔A r (e i) (e j) := by
  rintro ⟨e,he⟩
  exact hne (congrArg Subtype.val (fingerprints_distinct ⟨m,List.mem_toFinset.2 hm⟩ ⟨r,List.mem_toFinset.2 hr⟩ (fingerprint_iso m r e he)))
def goodMask : Fin 9→ℕ := ![248,360,504,715,1530,2031,2046,2047,4095]
def goodCycle : Fin 9→Fin 5→Fin 16 := ![![0,1,8,11,2],![0,1,10,7,3],![0,1,8,11,2],![0,1,4,11,2],![0,1,8,11,2],![0,1,4,11,2],![0,1,6,13,3],![0,1,4,11,2],![0,1,4,11,2]]
theorem goodMask_range : ∀ r:goodReps.toFinset,∃ i:Fin 9,goodMask i=r.val := by decide
theorem cycle_cert : ∀ i:Fin 9,(∀ j:Fin 5,actv (goodMask i) (goodCycle i j)=true)∧(∀ j:Fin 5,edge (goodCycle i j) (goodCycle i (j+1))=true) := by decide
theorem good_not_bipartite (i : Fin 9) :
    ¬∃ f:Present (goodMask i)→Fin 2,∀ u v,A (goodMask i) u v→f u≠f v := by
  rintro ⟨f,hf⟩
  let v : Fin 5→Present (goodMask i) := fun j=>⟨goodCycle i j,(cycle_cert i).1 j⟩
  have h : ∀ j:Fin 5,f (v j)≠f (v (j+1)) := fun j=>hf _ _ ((cycle_cert i).2 j)
  have hodd : ∀ a b c d e : Fin 2,a≠b→b≠c→c≠d→d≠e→e≠a→False := by intro a b c d e; fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> fin_cases e <;> decide
  exact hodd (f (v 0)) (f (v 1)) (f (v 2)) (f (v 3)) (f (v 4)) (h 0) (h 1) (h 2) (h 3) (h 4)
theorem good_degree : ∀ r:goodReps.toFinset,minDeg r.val=true := by decide
theorem good_twin_cert : ∀ i:Fin 9,∀ u v:Fin 16,actv (goodMask i) u=true→actv (goodMask i) v=true→u≠v→∃ w:Fin 16,actv (goodMask i) w=true∧edge u w≠edge v w := by decide
theorem good_twinfree (r : ℕ) (hr:r∈goodReps) : TwinFree (A r) := by
  obtain ⟨i,hi⟩ := goodMask_range ⟨r,List.mem_toFinset.2 hr⟩
  change goodMask i=r at hi
  subst r
  intro u v h
  apply Subtype.ext
  by_contra hn
  obtain ⟨w,hw,he⟩ := good_twin_cert i u.val v.val u.property v.property hn
  have hh := h ⟨w,hw⟩
  unfold A at hh
  exact he (by cases h1:edge u.val w <;> cases h2:edge v.val w <;> simp_all)
theorem good_basic (m : ℕ) :
    KellerMono.Symmetric (A m) ∧ KellerMono.Irreflexive (A m) ∧ TriangleFree (A m) ∧
    ∃ f:Present m→Fin 3,Proper (A m) f ∧ ∀ y w, A m ⟨0,by simp [actv]⟩ y→A m ⟨0,by simp [actv]⟩ w→f y=f w := by
  have h : ∀ u v:Present m,A m u v↔Adj (decV u.val) (decV v.val) := fun u v=>decV_edge _ _
  refine ⟨fun u v=>(h u v).trans ((adj_symm _ _).trans (h v u).symm),fun v hv=>adj_irrefl _ ((h v v).1 hv),?_,?_⟩
  · intro u v w huv hvw huw
    exact adj_triangle_free 3 _ _ _ ((h u v).1 huv) ((h v w).1 hvw) ((h w u).1 huw)
  · refine ⟨fun u=>standardColor (decV u.val),fun u v huv=>standard_proper 3 _ _ ((h u v).1 huv),?_⟩
    intro y w hy hw
    have ho : ∀ i:Fin 16,edge 0 i=true→standardColor (decV i)=2 := by decide
    exact (ho y.val hy).trans (ho w.val hw).symm
theorem mask_hub_degree (m : ℕ) :
    (Neighborhood (A m) (⟨0,by simp [actv]⟩:Present m)).card=3 := by
  rw [degree_eq,←fastDeg_eq]
  have h : ∀ i∈adjList 0,i.val<4 := by decide
  have hfilter : (adjList 0).filter (actv m)=adjList 0 := List.filter_eq_self.2 (fun i hi=>by simp [actv,h i hi])
  rw [fastDeg,hfilter]
  decide
theorem good_representative (r : ℕ) (hr:r∈goodReps) :
    (∀ v:Present r,3≤(Neighborhood (A r) v).card) ∧ Maximal (A r) ∧ TwinFree (A r) ∧
    KellerMono.Symmetric (A r) ∧ KellerMono.Irreflexive (A r) ∧ TriangleFree (A r) ∧
    (¬∃ f:Present r→Fin 2,∀ u v,A r u v→f u≠f v) ∧
    ∃ x:Present r,(Neighborhood (A r) x).card=3 ∧ ∃ f:Present r→Fin 3,Proper (A r) f ∧ ∀ y w,A r x y→A r x w→f y=f w := by
  obtain ⟨hS,hI,hT,hF⟩ := good_basic r
  refine ⟨(minDeg_iff r).1 (good_degree ⟨r,List.mem_toFinset.2 hr⟩),good_maximal r hr,good_twinfree r hr,hS,hI,hT,?_,⟨⟨0,by simp [actv]⟩,mask_hub_degree r,hF⟩⟩
  obtain ⟨i,hi⟩:=goodMask_range ⟨r,List.mem_toFinset.2 hr⟩
  change goodMask i=r at hi
  subst r
  exact good_not_bipartite i
end KellerCensus

#print axioms KellerCensus.decV_inj
#print axioms KellerCensus.decV_edge
#print axioms KellerCensus.decV_card
#print axioms KellerCensus.perm_inj
#print axioms KellerCensus.perm_edge
#print axioms KellerCensus.active_mem
#print axioms KellerCensus.active_nodup
#print axioms KellerCensus.degree_eq
#print axioms KellerCensus.minDeg_iff
#print axioms KellerCensus.compatibleAdj
#print axioms KellerCensus.witness_valid
#print axioms KellerCensus.colorSearch_complete
#print axioms KellerCensus.colorableB_complete
#print axioms KellerCensus.common_iff
#print axioms KellerCensus.checkMax_sound
#print axioms KellerCensus.adjList_eq
#print axioms KellerCensus.fastDeg_eq
#print axioms KellerCensus.fastMin_iff
#print axioms KellerCensus.searchAll_sound
#print axioms KellerCensus.color_renaming
#print axioms KellerCensus.checkAll_sound
#print axioms KellerCensus.degreeAmong_eq
#print axioms KellerCensus.degreeAmong_mono
#print axioms KellerCensus.gen_complete
#print axioms KellerCensus.base_coverage
#print axioms KellerCensus.base_active
#print axioms KellerCensus.candidate_coverage
#print axioms KellerCensus.candidate_exact
#print axioms KellerCensus.canonical_split
#print axioms KellerCensus.bad_certificate
#print axioms KellerCensus.bad_not_maximal
#print axioms KellerCensus.maximal_transport
#print axioms KellerCensus.ref_canonical
#print axioms KellerCensus.census_mask_upper
#print axioms KellerCensus.induced_mask
#print axioms KellerCensus.arbitrary_census_upper
#print axioms KellerCensus.good_early
#print axioms KellerCensus.good_middle
#print axioms KellerCensus.good_full
#print axioms KellerCensus.good_maximal
#print axioms KellerCensus.iso_degree
#print axioms KellerCensus.iso_degree3
#print axioms KellerCensus.fingerprint_iso
#print axioms KellerCensus.fingerprints_distinct
#print axioms KellerCensus.good_nonisomorphic
#print axioms KellerCensus.goodMask_range
#print axioms KellerCensus.cycle_cert
#print axioms KellerCensus.good_not_bipartite
#print axioms KellerCensus.good_degree
#print axioms KellerCensus.good_twin_cert
#print axioms KellerCensus.good_twinfree
#print axioms KellerCensus.good_basic
#print axioms KellerCensus.mask_hub_degree
#print axioms KellerCensus.good_representative
