import Mathlib.Data.Real.Basic
import Mathlib.Tactic

open scoped BigOperators
namespace AlvarezCubic
universe u
variable {V : Type u}
inductive Walk (E : V→V→Prop) : V→V→Type u
  | nil (v : V) : Walk E v v
  | cons {i j k : V} : E i j → Walk E j k → Walk E i k

namespace Walk
variable {E : V→V→Prop} {A : Type*} [AddCommGroup A]
def total (W : V→V→A) : {i j : V}→Walk E i j→A
  | _,_,nil _ => 0
  | i,_,@cons _ _ _ j _ _h q => W i j+total W q

def append : {i j k : V}→Walk E i j→Walk E j k→Walk E i k
  | _,_,_,nil _,q => q
  | _,_,_,cons h p,q => cons h (append p q)

theorem total_append (W : V→V→A) {i j k : V} (p : Walk E i j) (q : Walk E j k) :
    total W (append p q)=total W p+total W q := by
  induction p with
  | nil => simp [append,total]
  | cons h p ih => simp [append,total,ih,add_assoc]

def single {i j : V} (h : E i j) : Walk E i j := cons h (nil j)

theorem total_single (W : V→V→A) {i j : V} (h : E i j) :
    total W (single h)=W i j := by simp [single,total]

def rev (hE : Symmetric E) : {i j : V}→Walk E i j→Walk E j i
  | _,_,nil v => nil v
  | _,_,cons h p => append (rev hE p) (single (hE h))

theorem total_rev (W : V→V→A) (hE : Symmetric E)
    (hW : ∀ i j,E i j→W j i= -W i j) {i j : V} (p : Walk E i j) :
    total W (rev hE p)= -total W p := by
  induction p with
  | nil => simp [rev,total]
  | cons h p ih =>
    rw [rev,total_append,ih,total_single,hW _ _ h,total,neg_add_rev]

theorem total_potential (W : V→V→A) (B : V→A)
    (h : ∀ i j,E i j→W i j=B j-B i) {i j : V} (p : Walk E i j) :
    total W p=B j-B i := by
  induction p with
  | nil => simp [total]
  | cons he p ih =>
    rw [total,h _ _ he,ih]
    abel

-- One root path per vertex suffices: edge discrepancies along the induced
-- based closed walks vanish if and only if the edge data are exact.
theorem exact_iff_based (W : V→V→A) (hE : Symmetric E)
    (hW : ∀ i j,E i j→W j i= -W i j) (root : V)
    (P : ∀ i, Walk E root i) :
    (∀ i j (h : E i j), total W (append (append (P i) (single h)) (rev hE (P j)))=0) ↔
      ∃ B : V→A, (∀ i j,E i j→W i j=B j-B i) := by
  constructor
  · intro h
    refine ⟨fun i=>total W (P i),?_⟩
    intro i j he
    have hh := h i j he
    rw [total_append,total_append,total_single,total_rev W hE hW] at hh
    rw [←sub_eq_add_neg] at hh
    have hEq := eq_of_sub_eq_zero hh
    calc
      W i j = (total W (P i)+W i j)-total W (P i) := by abel
      _ = _ := by rw [hEq]
  · rintro ⟨B,hB⟩ i j h
    rw [total_potential W B hB,sub_self]

theorem exact_iff_cycles (W : V→V→A) (hE : Symmetric E)
    (hW : ∀ i j,E i j→W j i= -W i j) (root : V)
    (P : ∀ i, Walk E root i) :
    (∀ i (p : Walk E i i),total W p=0) ↔ ∃ B : V→A,∀ i j,E i j→W i j=B j-B i := by
  constructor
  · intro h
    exact (exact_iff_based W hE hW root P).1 fun _ _ he=>h _ _
  · rintro ⟨B,hB⟩ i p
    rw [total_potential W B hB,sub_self]

end Walk
section Maximum
variable [Fintype V] [Nonempty V]
noncomputable def maximum (f : V→ℝ) : ℝ := Finset.univ.sup' Finset.univ_nonempty f

def maximizer (f : V→ℝ) (i : V) : Prop := ∀ j,f j≤f i

theorem le_maximum (f : V→ℝ) (i : V) : f i≤maximum f :=
  Finset.le_sup' f (Finset.mem_univ _)

theorem maximum_le (f : V→ℝ) (t : ℝ) (h : ∀ i,f i≤t) : maximum f≤t :=
  Finset.sup'_le _ _ fun i _=>h i

theorem maximum_attain (f : V→ℝ) : ∃ i,maximum f=f i := by
  obtain ⟨i,_,hi⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty f
  exact ⟨i,hi⟩

theorem maximizer_iff (f : V→ℝ) (i : V) : maximizer f i ↔ maximum f=f i := by
  constructor
  · intro hi
    exact le_antisymm (maximum_le f _ hi) (le_maximum f i)
  · intro hi j
    exact (le_maximum f j).trans_eq hi

theorem maximum_eq_of_same_maximizer (f g : V→ℝ) (h : ∀ i,maximizer f i↔maximizer g i) :
    ∃ i, maximum f=f i ∧ maximum g=g i := by
  obtain ⟨i,hi⟩ := maximum_attain f
  exact ⟨i,hi,(maximizer_iff g i).1 ((h i).1 ((maximizer_iff f i).2 hi))⟩

theorem maximum_add_le (f g : V→ℝ) :
    maximum (fun i=>f i+g i) ≤ maximum f+maximum g :=
  maximum_le _ _ fun i=>add_le_add (le_maximum f i) (le_maximum g i)

theorem maximum_add_eq_iff (f g : V→ℝ) :
    maximum (fun i=>f i+g i)=maximum f+maximum g ↔
      ∃ i,maximizer f i ∧ maximizer g i := by
  constructor
  · intro h
    obtain ⟨i,hi⟩ := maximum_attain (fun i=>f i+g i)
    refine ⟨i,(maximizer_iff f i).2 ?_,(maximizer_iff g i).2 ?_⟩
    · have h1 := le_maximum f i
      have h2 := le_maximum g i
      rw [h] at hi
      change maximum f+maximum g=f i+g i at hi
      linarith
    · have h1 := le_maximum f i
      have h2 := le_maximum g i
      rw [h] at hi
      change maximum f+maximum g=f i+g i at hi
      linarith
  · rintro ⟨i,hf,hg⟩
    apply le_antisymm (maximum_add_le f g)
    rw [(maximizer_iff f i).1 hf,(maximizer_iff g i).1 hg]
    exact le_maximum (fun i=>f i+g i) i

theorem maximum_neg_anti (f : V→ℝ) (opp : V→V)
    (_hopp : Function.Involutive opp) (h : ∀ i,f (opp i)= -f i) :
    maximum (fun i=> -f i)=maximum f := by
  apply le_antisymm
  · apply maximum_le
    intro i
    rw [←h i]
    exact le_maximum f (opp i)
  · apply maximum_le
    intro i
    have hh := le_maximum (fun i=> -f i) (opp i)
    simpa [h i] using hh

end Maximum

-- Along a finite ascent walk each nonlinear potential increment has the
-- same order relation as the linear vertex score. Equal endpoint increments
-- force equality at every edge, and hence equal linear endpoints.
theorem walk_order {E : V→V→Prop} (f g : V→ℝ)
    (hE : Symmetric E)
    (h : ∀ i j,E i j → (f i≤f j ↔ g i≤g j))
    {i j : V} (p : Walk (fun i j=>E i j ∧ f i≤f j) i j) :
    g i≤g j ∧ (g i=g j → f i=f j) := by
  induction p with
  | nil => exact ⟨le_refl _,fun _=>rfl⟩
  | cons he p ih =>
    obtain ⟨heg,hef⟩ := he
    have h1 := (h _ _ heg).1 hef
    refine ⟨h1.trans ih.1,?_⟩
    intro heq
    have hmid : _ := le_antisymm h1 (by linarith [ih.1,heq])
    have hfmid := (h _ _ (hE heg)).2 (le_of_eq hmid.symm)
    have hfmid' := le_antisymm hef hfmid
    have hlast := ih.2 (by linarith [hmid,heq])
    exact hfmid'.trans hlast

section Metric
variable [Fintype V] [Nonempty V]
variable {X : Type*} [AddCommGroup X]

def ascent (E : V→V→Prop) (p : V→X→+ℝ) : Prop :=
  ∀ v i j, maximizer (fun w=>p w v) j →
    Nonempty (Walk (fun i j=>E i j ∧ p i v≤p j v) i j)

def strictRidge (E : V→V→Prop) (p : V→X→+ℝ) (F : V→X→ℝ) : Prop :=
  ∀ x y i j,E i j →
    (p i (y-x)≤p j (y-x) ↔ F i y-F i x≤F j y-F j x)

theorem ascent_maximizers {E : V→V→Prop} (p : V→X→+ℝ) (F : V→X→ℝ)
    (hE : Symmetric E) (ha : ascent E p) (hr : strictRidge E p F) (x y : X) (i : V) :
    maximizer (fun w=>p w (y-x)) i ↔ maximizer (fun w=>F w y-F w x) i := by
  constructor
  · intro hi j
    obtain ⟨w⟩ := ha (y-x) j i hi
    exact (walk_order (fun w=>p w (y-x)) (fun w=>F w y-F w x) hE (hr x y) w).1
  · intro hi
    obtain ⟨j,hj⟩ := maximum_attain (fun w=>p w (y-x))
    have hj' := (maximizer_iff _ _).2 hj
    obtain ⟨w⟩ := ha (y-x) i j hj'
    have hw := walk_order (fun w=>p w (y-x)) (fun w=>F w y-F w x) hE (hr x y) w
    have heq := hw.2 (le_antisymm hw.1 (hi j))
    intro k
    exact (hj' k).trans_eq heq.symm

noncomputable def distPotential (F : V→X→ℝ) (x y : X) : ℝ :=
  maximum (fun i=>F i y-F i x)

noncomputable def distLinear (p : V→X→+ℝ) (x y : X) : ℝ :=
  maximum (fun i=>p i (y-x))

omit [AddCommGroup X] in
theorem dist_potential_self (F : V→X→ℝ) (x : X) : distPotential F x x=0 := by
  unfold distPotential
  apply le_antisymm
  · exact maximum_le _ _ fun i=>by simp
  · obtain ⟨i⟩ := ‹Nonempty V›
    simpa using le_maximum (fun i=>F i x-F i x) i

omit [AddCommGroup X] in
theorem dist_potential_triangle (F : V→X→ℝ) (x y z : X) :
    distPotential F x z≤distPotential F x y+distPotential F y z := by
  unfold distPotential
  have h : (fun i=>F i z-F i x)=(fun i=> (F i y-F i x)+(F i z-F i y)) := by funext i; ring
  rw [h]
  exact maximum_add_le _ _

omit [AddCommGroup X] in
theorem dist_potential_symm (F : V→X→ℝ) (opp : V→V) (hopp : Function.Involutive opp)
    (h : ∀ i x,F (opp i) x= -F i x) (x y : X) :
    distPotential F x y=distPotential F y x := by
  unfold distPotential
  have he : (fun i=>F i x-F i y)=(fun i=> -(F i y-F i x)) := by funext i; ring
  rw [he,maximum_neg_anti _ opp hopp]
  intro i
  rw [h,h]
  ring

omit [AddCommGroup X] in
theorem dist_potential_triangle_eq_iff (F : V→X→ℝ) (x y z : X) :
    distPotential F x z=distPotential F x y+distPotential F y z ↔
    ∃ i,maximizer (fun i=>F i y-F i x) i ∧ maximizer (fun i=>F i z-F i y) i := by
  unfold distPotential
  have h : (fun i=>F i z-F i x)=(fun i=> (F i y-F i x)+(F i z-F i y)) := by funext i; ring
  rw [h,maximum_add_eq_iff]

theorem dist_linear_triangle_eq_iff (p : V→X→+ℝ) (x y z : X) :
    distLinear p x z=distLinear p x y+distLinear p y z ↔
    ∃ i,maximizer (fun i=>p i (y-x)) i ∧ maximizer (fun i=>p i (z-y)) i := by
  unfold distLinear
  have h : (fun i=>p i (z-x))=(fun i=>p i (y-x)+p i (z-y)) := by
    funext i
    rw [←map_add]
    congr 1
    abel
  rw [h,maximum_add_eq_iff]

theorem exact_triangle_equalities {E : V→V→Prop} (p : V→X→+ℝ) (F : V→X→ℝ)
    (hE : Symmetric E) (ha : ascent E p) (hr : strictRidge E p F) (x y z : X) :
    distPotential F x z=distPotential F x y+distPotential F y z ↔
    distLinear p x z=distLinear p x y+distLinear p y z := by
  rw [dist_potential_triangle_eq_iff,dist_linear_triangle_eq_iff]
  simp_rw [ascent_maximizers p F hE ha hr x y,ascent_maximizers p F hE ha hr y z]

theorem dist_potential_pos {E : V→V→Prop} (p : V→X→+ℝ) (F : V→X→ℝ)
    (hE : Symmetric E) (ha : ascent E p) (hr : strictRidge E p F)
    (opp : V→V) (hp : ∀ i x,p (opp i) x= -p i x)
    (hF : ∀ i x,F (opp i) x= -F i x)
    (hsep : ∀ v : X,v≠0→∃ i,0<p i v)
    {x y : X} (hne : x≠y) : 0<distPotential F x y := by
  obtain ⟨j,hj⟩ := hsep (y-x) (sub_ne_zero.mpr hne.symm)
  obtain ⟨i,hi⟩ := maximum_attain (fun i=>p i (y-x))
  have hpos : 0<p i (y-x) := hj.trans_le ((le_maximum _ j).trans_eq hi)
  have hm := (maximizer_iff _ _).2 hi
  have hmf := (ascent_maximizers p F hE ha hr x y i).1 hm
  have hn : ¬maximizer (fun i=>p i (y-x)) (opp i) := by
    intro h
    have h' := h i
    simp only at h'
    rw [hp] at h'
    linarith
  have hn' : ¬maximizer (fun i=>F i y-F i x) (opp i) := fun h=>
    hn ((ascent_maximizers p F hE ha hr x y (opp i)).2 h)
  have hle := hmf (opp i)
  have hne' : F (opp i) y-F (opp i) x≠F i y-F i x := by
    intro h
    apply hn'
    intro j
    change F j y-F j x≤F (opp i) y-F (opp i) x
    rw [h]
    exact hmf j
  change F (opp i) y-F (opp i) x≤F i y-F i x at hle
  rw [hF,hF] at hle hne'
  unfold distPotential
  rw [(maximizer_iff _ _).1 hmf]
  have hlt := lt_of_le_of_ne hle hne'
  linarith

theorem actual_metric {E : V→V→Prop} (p : V→X→+ℝ) (F : V→X→ℝ)
    (hE : Symmetric E) (ha : ascent E p) (hr : strictRidge E p F)
    (opp : V→V) (hopp : Function.Involutive opp)
    (hp : ∀ i x,p (opp i) x= -p i x) (hF : ∀ i x,F (opp i) x= -F i x)
    (hsep : ∀ v : X,v≠0→∃ i,0<p i v) :
    (∀ x y,0≤distPotential F x y) ∧
    (∀ x y,distPotential F x y=0 ↔ x=y) ∧
    (∀ x y,distPotential F x y=distPotential F y x) ∧
    (∀ x y z,distPotential F x z≤distPotential F x y+distPotential F y z) := by
  have hpos (x y : X) (hne : x≠y) := dist_potential_pos p F hE ha hr opp hp hF hsep hne
  refine ⟨?_,?_,dist_potential_symm F opp hopp hF,dist_potential_triangle F⟩
  · intro x y
    by_cases h : x=y
    · subst y; rw [dist_potential_self]
    · exact le_of_lt (hpos x y h)
  · intro x y
    constructor
    · intro h
      by_contra! hn
      exact (ne_of_gt (hpos x y hn)) h
    · rintro rfl; exact dist_potential_self F x

end Metric
section Cubic
variable {X : Type*} [AddCommGroup X]

def undirected (O : V→V→Prop) (i j : V) : Prop := O i j ∨ O j i

theorem undirected_symm (O : V→V→Prop) : Symmetric (undirected O) := fun _ _ h=>h.symm

noncomputable def edgeCubic (O : V→V→Prop) (u : V→V→X→+ℝ) (c : V→V→ℝ)
    (i j : V) (x : X) : ℝ := by
  classical
  exact if O i j then c i j*(u i j x)^3 else -c j i*(u j i x)^3

theorem edgeCubic_pos (O : V→V→Prop) (u : V→V→X→+ℝ) (c : V→V→ℝ)
    {i j : V} (h : O i j) (x : X) :
    edgeCubic O u c i j x=c i j*(u i j x)^3 := by
  classical
  simp [edgeCubic,h]

theorem edgeCubic_neg (O : V→V→Prop) (u : V→V→X→+ℝ) (c : V→V→ℝ)
    {i j : V} (h : ¬O i j) (x : X) :
    edgeCubic O u c i j x= -c j i*(u j i x)^3 := by
  classical
  simp [edgeCubic,h]

theorem edgeCubic_skew (O : V→V→Prop) (u : V→V→X→+ℝ) (c : V→V→ℝ)
    (hO : ∀ i j,O i j→¬O j i) :
    ∀ i j,undirected O i j → edgeCubic O u c j i= -edgeCubic O u c i j := by
  intro i j h
  funext x
  change edgeCubic O u c j i x= -edgeCubic O u c i j x
  rcases h with h|h
  · rw [edgeCubic_pos O u c h,edgeCubic_neg O u c (hO i j h)]
    ring
  · rw [edgeCubic_pos O u c h,edgeCubic_neg O u c (hO j i h)]
    ring

noncomputable def antiPotential (B : V→X→ℝ) (opp : V→V) (i : V) (x : X) : ℝ :=
  (B i x-B (opp i) x)/2

omit [AddCommGroup X] in
theorem antiPotential_anti (B : V→X→ℝ) (opp : V→V) (hopp : Function.Involutive opp) :
    ∀ i x,antiPotential B opp (opp i) x= -antiPotential B opp i x := by
  intro i x
  unfold antiPotential
  rw [hopp i]
  ring

theorem antiPotential_edge (O : V→V→Prop) (u : V→V→X→+ℝ) (c : V→V→ℝ)
    (B : V→X→ℝ) (opp : V→V)
    (hopp : ∀ i j,O i j→O (opp j) (opp i))
    (hu : ∀ i j,O i j→u (opp j) (opp i)=u i j)
    (hB : ∀ i j,undirected O i j→edgeCubic O u c i j=B j-B i)
    {i j : V} (he : O i j) (x : X) :
    antiPotential B opp j x-antiPotential B opp i x =
      ((c i j+c (opp j) (opp i))/2)*(u i j x)^3 := by
  have h1 := congrFun (hB i j (Or.inl he)) x
  have h2 := congrFun (hB (opp j) (opp i) (Or.inl (hopp i j he))) x
  change edgeCubic O u c i j x=B j x-B i x at h1
  change edgeCubic O u c (opp j) (opp i) x=B (opp i) x-B (opp j) x at h2
  rw [edgeCubic_pos O u c he] at h1
  rw [edgeCubic_pos O u c (hopp i j he),hu i j he] at h2
  unfold antiPotential
  linarith

theorem strict_cubic (L C : ℝ) (hL : 0<L) (hC : 0≤C) :
    StrictMono (fun t : ℝ=>L*t+C*t^3) := by
  intro x y hxy
  have h1 := mul_lt_mul_of_pos_left hxy hL
  have h2 := mul_le_mul_of_nonneg_left (le_of_lt ((show Odd (3:ℕ) by decide).strictMono_pow hxy)) hC
  exact add_lt_add_of_lt_of_le h1 h2

noncomputable def cubicPotential (p : V→X→+ℝ) (B : V→X→ℝ) (opp : V→V) (i : V) (x : X) : ℝ :=
  p i x+antiPotential B opp i x

theorem cubicPotential_anti (p : V→X→+ℝ) (B : V→X→ℝ) (opp : V→V)
    (hopp : Function.Involutive opp) (hp : ∀ i x,p (opp i) x= -p i x) :
    ∀ i x,cubicPotential p B opp (opp i) x= -cubicPotential p B opp i x := by
  intro i x
  unfold cubicPotential
  rw [hp,antiPotential_anti B opp hopp]
  ring

theorem cubic_strict_ridge (O : V→V→Prop) (p : V→X→+ℝ) (u : V→V→X→+ℝ)
    (L c : V→V→ℝ) (B : V→X→ℝ) (opp : V→V)
    (hopp : ∀ i j,O i j→O (opp j) (opp i))
    (hu : ∀ i j,O i j→u (opp j) (opp i)=u i j)
    (hL : ∀ i j,O i j→0<L i j) (hc : ∀ i j,O i j→0≤c i j)
    (hlin : ∀ i j,O i j→∀ v,p j v-p i v=L i j*u i j v)
    (hB : ∀ i j,undirected O i j→edgeCubic O u c i j=B j-B i) :
    strictRidge (undirected O) p (cubicPotential p B opp) := by
  have hforward (x y : X) (i j : V) (he : O i j) :
      p i (y-x)≤p j (y-x) ↔
      cubicPotential p B opp i y-cubicPotential p B opp i x≤
        cubicPotential p B opp j y-cubicPotential p B opp j x := by
    have hxy := hlin i j he (y-x)
    rw [map_sub (u i j)] at hxy
    let C := (c i j+c (opp j) (opp i))/2
    have hC : 0≤C := by dsimp [C]; linarith [hc i j he,hc (opp j) (opp i) (hopp i j he)]
    have hF (v : X) : cubicPotential p B opp j v-cubicPotential p B opp i v =
        L i j*u i j v+C*(u i j v)^3 := by
      unfold cubicPotential
      have hh := antiPotential_edge O u c B opp hopp hu hB he v
      change antiPotential B opp j v-antiPotential B opp i v=C*(u i j v)^3 at hh
      linarith [hlin i j he v,hh]
    have hstrict := strict_cubic (L i j) C (hL i j he) hC
    have h1 : p i (y-x)≤p j (y-x) ↔ u i j x≤u i j y := by
      constructor
      · intro hh
        by_contra! h'
        have hneg := mul_neg_of_pos_of_neg (hL i j he) (sub_neg.mpr h')
        linarith
      · intro hh
        have hnon := mul_nonneg (le_of_lt (hL i j he)) (sub_nonneg.mpr hh)
        linarith
    have h2 : cubicPotential p B opp i y-cubicPotential p B opp i x≤
        cubicPotential p B opp j y-cubicPotential p B opp j x ↔ u i j x≤u i j y := by
      have hx := hF x
      have hy := hF y
      constructor
      · intro hh
        apply hstrict.le_iff_le.mp
        change L i j*u i j x+C*(u i j x)^3≤L i j*u i j y+C*(u i j y)^3
        linarith
      · intro hh
        have hh' := hstrict.monotone hh
        change L i j*u i j x+C*(u i j x)^3≤L i j*u i j y+C*(u i j y)^3 at hh'
        linarith
    exact h1.trans h2.symm
  intro x y i j he
  rcases he with he|he
  · exact hforward x y i j he
  · have h := hforward y x j i he
    simp_rw [show x-y= -(y-x) by abel,map_neg] at h
    exact (by
      constructor <;> intro hh
      · have hf := h.mp (by linarith)
        linarith
      · have hf := h.mpr (by linarith)
        linarith)

def cubicLike (f : X→ℝ) : Prop :=
  (∀ x,f (x+x)=8*f x) ∧
  ∀ x y,f (x+3 • y)-3*f (x+2 • y)+3*f (x+y)-f x=6*f y

theorem cubicLike_zero : cubicLike (0 : X→ℝ) := by
  constructor <;> intros <;> simp

theorem cubicLike_add (f g : X→ℝ) (hf : cubicLike f) (hg : cubicLike g) :
    cubicLike (f+g) := by
  constructor
  · intro x
    change f (x+x)+g (x+x)=8*(f x+g x)
    rw [hf.1,hg.1]
    ring
  · intro x y
    change f (x+3 • y)+g (x+3 • y)-3*(f (x+2 • y)+g (x+2 • y))+
      3*(f (x+y)+g (x+y))-(f x+g x)=6*(f y+g y)
    linarith [hf.2 x y,hg.2 x y]

theorem cubicLike_neg (f : X→ℝ) (hf : cubicLike f) : cubicLike (-f) := by
  constructor
  · intro x
    change -f (x+x)=8*(-f x)
    rw [hf.1]; ring
  · intro x y
    change -f (x+3 • y)-3*(-f (x+2 • y))+3*(-f (x+y))-(-f x)=6*(-f y)
    linarith [hf.2 x y]

theorem cubicLike_scaled (f : X→ℝ) (r : ℝ) (hf : cubicLike f) :
    cubicLike (fun x=>r*f x) := by
  constructor
  · intro x
    change r*f (x+x)=8*(r*f x)
    rw [hf.1]; ring
  · intro x y
    linear_combination r * hf.2 x y

theorem cubicLike_line (u : X→+ℝ) (c : ℝ) : cubicLike (fun x=>c*(u x)^3) := by
  constructor
  · intro x
    change c*(u (x+x))^3=8*(c*(u x)^3)
    rw [map_add]; ring
  · intro x y
    simp only [map_add,map_nsmul,nsmul_eq_mul,Nat.cast_ofNat]
    ring

theorem edgeCubic_like (O : V→V→Prop) (u : V→V→X→+ℝ) (c : V→V→ℝ) (i j : V) :
    cubicLike (edgeCubic O u c i j) := by
  classical
  by_cases he : O i j
  · have h : edgeCubic O u c i j=(fun x=>c i j*(u i j x)^3) := funext (edgeCubic_pos O u c he)
    rw [h]; exact cubicLike_line _ _
  · have h : edgeCubic O u c i j=(fun x=>(-c j i)*(u j i x)^3) := funext (edgeCubic_neg O u c he)
    rw [h]; exact cubicLike_line _ _

theorem walk_cubicLike {E : V→V→Prop} (W : V→V→X→ℝ)
    (h : ∀ i j,E i j→cubicLike (W i j)) {i j : V} (w : Walk E i j) :
    cubicLike (Walk.total W w) := by
  induction w with
  | nil => exact cubicLike_zero
  | cons he p ih => exact cubicLike_add _ _ (h _ _ he) ih

theorem antiPotential_like (B : V→X→ℝ) (opp : V→V)
    (h : ∀ i,cubicLike (B i)) (i : V) : cubicLike (antiPotential B opp i) := by
  have he : antiPotential B opp i=(fun x=>(1/2:ℝ)*(B i+(-B (opp i))) x) := by
    funext x
    unfold antiPotential
    change (B i x-B (opp i) x)/2=1/2*(B i x+(-B (opp i) x))
    ring
  rw [he]
  exact cubicLike_scaled _ _ (cubicLike_add _ _ (h i) (cubicLike_neg _ (h (opp i))))

theorem cubicLike_at_zero (f : X→ℝ) (h : cubicLike f) : f 0=0 := by
  have hh := h.1 0
  rw [zero_add] at hh
  linarith

section Nontranslation
variable [Fintype V] [Nonempty V]

def translationInvariant (D : X→X→ℝ) : Prop :=
  ∀ x y z,D (x+z) (y+z)=D x y

def exposed (p : V→X→+ℝ) : Prop :=
  ∀ i,∃ v,∀ j,j≠i→p j v<p i v

theorem maximizing_cone_cubic_zero {E : V→V→Prop} (p : V→X→+ℝ) (P : V→X→ℝ)
    (hP : ∀ i,cubicLike (P i))
    (hE : Symmetric E) (ha : ascent E p)
    (hr : strictRidge E p (fun i x=>p i x+P i x))
    (ht : translationInvariant (distPotential (fun i x=>p i x+P i x)))
    (i : V) (v : X) (hi : maximizer (fun i=>p i v) i) : P i v=0 := by
  let F : V→X→ℝ := fun i x=>p i x+P i x
  have hm1 : maximizer (fun j=>p j (v-0)) i := by simpa using hi
  have hm2 : maximizer (fun j=>p j ((v+v)-v)) i := by simpa using hi
  have hf1 := (ascent_maximizers p F hE ha hr 0 v i).1 hm1
  have hf2 := (ascent_maximizers p F hE ha hr v (v+v) i).1 hm2
  have ht' := ht 0 v v
  change distPotential F (0+v) (v+v)=distPotential F 0 v at ht'
  rw [zero_add] at ht'
  unfold distPotential at ht'
  rw [(maximizer_iff _ _).1 hf1,(maximizer_iff _ _).1 hf2] at ht'
  change p i (v+v)+P i (v+v)-(p i v+P i v)=p i v+P i v-(p i 0+P i 0) at ht'
  rw [map_add,map_zero,(hP i).1,cubicLike_at_zero _ (hP i)] at ht'
  linarith

theorem exposed_shift_cone (p : V→X→+ℝ) (hp : exposed p) (i : V) (w : X) :
    ∃ x : X,∀ k : ℕ,k≤3→maximizer (fun j=>p j (x+k • w)) i := by
  classical
  obtain ⟨v,hv⟩ := hp i
  let ratio : V→ℝ := fun j=> if j=i then 0 else 3*|p j w-p i w|/(p i v-p j v)
  obtain ⟨M,hM⟩ := exists_nat_gt (maximum ratio)
  refine ⟨M • v,?_⟩
  intro k hk j
  by_cases hj : j=i
  · subst j; exact le_refl _
  · have hratio := (le_maximum ratio j).trans_lt hM
    have hd : 0<p i v-p j v := sub_pos.mpr (hv j hj)
    simp only [ratio,hj,if_false] at hratio
    rw [div_lt_iff₀ hd] at hratio
    change p j (M • v+k • w)≤p i (M • v+k • w)
    simp only [map_add,map_nsmul,nsmul_eq_mul]
    have h1 : (k:ℝ)*(p j w-p i w)≤3*|p j w-p i w| := by
      calc
        _ ≤ (k:ℝ)*|p j w-p i w| := mul_le_mul_of_nonneg_left (le_abs_self _) (Nat.cast_nonneg _)
        _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast hk) (abs_nonneg _)
    linarith

theorem cubic_translation_implies_zero {E : V→V→Prop} (p : V→X→+ℝ) (P : V→X→ℝ)
    (hP : ∀ i,cubicLike (P i)) (hp : exposed p)
    (hE : Symmetric E) (ha : ascent E p)
    (hr : strictRidge E p (fun i x=>p i x+P i x))
    (ht : translationInvariant (distPotential (fun i x=>p i x+P i x))) :
    ∀ i w,P i w=0 := by
  intro i w
  obtain ⟨x,hx⟩ := exposed_shift_cone p hp i w
  have hh (k : ℕ) (hk : k≤3) : P i (x+k • w)=0 :=
    maximizing_cone_cubic_zero p P hP hE ha hr ht i _ (hx k hk)
  have h0 := hh 0 (by decide)
  have h1 := hh 1 (by decide)
  have h2 := hh 2 (by decide)
  have h3 := hh 3 (by decide)
  simp only [zero_nsmul,add_zero,one_nsmul] at h0 h1
  linarith [(hP i).2 x w]

-- Constructive direction of the source cubic LP: closed-walk feasibility,
-- positive cubic coefficient, and actual polyhedral ascent/exposure hypotheses
-- yield a genuine nontranslation-invariant metric with exactly the same
-- triangle equalities as the original linear max metric.
theorem cubic_cycle_metric (O : V→V→Prop) (p : V→X→+ℝ) (u : V→V→X→+ℝ)
    (L c : V→V→ℝ) (opp : V→V) (hopp : Function.Involutive opp)
    (hO : ∀ i j,O i j→¬O j i)
    (hoppe : ∀ i j,O i j→O (opp j) (opp i))
    (hu : ∀ i j,O i j→u (opp j) (opp i)=u i j)
    (hL : ∀ i j,O i j→0<L i j) (hc : ∀ i j,O i j→0≤c i j)
    (hlin : ∀ i j,O i j→∀ v,p j v-p i v=L i j*u i j v)
    (hp : ∀ i x,p (opp i) x= -p i x)
    (hsep : ∀ v : X,v≠0→∃ i,0<p i v)
    (hexp : exposed p) (hascent : ascent (undirected O) p)
    (root : V) (paths : ∀ i,Walk (undirected O) root i)
    (hcycle : ∀ i (q : Walk (undirected O) i i),Walk.total (edgeCubic O u c) q=0)
    (hpos : ∃ i j,O i j ∧ 0<c i j) :
    ∃ F : V→X→ℝ,
      (∀ x y,0≤distPotential F x y) ∧
      (∀ x y,distPotential F x y=0 ↔ x=y) ∧
      (∀ x y,distPotential F x y=distPotential F y x) ∧
      (∀ x y z,distPotential F x z≤distPotential F x y+distPotential F y z) ∧
      (∀ x y z,distPotential F x z=distPotential F x y+distPotential F y z ↔
        distLinear p x z=distLinear p x y+distLinear p y z) ∧
      ¬translationInvariant (distPotential F) := by
  let B : V→X→ℝ := fun i=>Walk.total (edgeCubic O u c) (paths i)
  have hB : ∀ i j,undirected O i j→edgeCubic O u c i j=B j-B i := by
    intro i j he
    have hh := hcycle root (Walk.append (Walk.append (paths i) (Walk.single he))
      (Walk.rev (undirected_symm O) (paths j)))
    rw [Walk.total_append,Walk.total_append,Walk.total_single,
      Walk.total_rev _ _ (edgeCubic_skew O u c hO),←sub_eq_add_neg] at hh
    have heq := eq_of_sub_eq_zero hh
    change edgeCubic O u c i j=Walk.total (edgeCubic O u c) (paths j)-Walk.total (edgeCubic O u c) (paths i)
    calc
      _ = (Walk.total (edgeCubic O u c) (paths i)+edgeCubic O u c i j)-Walk.total (edgeCubic O u c) (paths i) := by abel
      _ = _ := by rw [heq]
  let F:=cubicPotential p B opp
  have hr := cubic_strict_ridge O p u L c B opp hoppe hu hL hc hlin hB
  have hF := cubicPotential_anti p B opp hopp hp
  obtain ⟨h1,h2,h3,h4⟩ := actual_metric p F (undirected_symm O) hascent hr opp hopp hp hF hsep
  refine ⟨F,h1,h2,h3,h4,exact_triangle_equalities p F (undirected_symm O) hascent hr,?_⟩
  intro ht
  have hBlike (i : V) : cubicLike (B i) :=
    walk_cubicLike _ (fun i j _=>edgeCubic_like O u c i j) (paths i)
  let P := antiPotential B opp
  have hP (i : V) : cubicLike (P i) := antiPotential_like B opp hBlike i
  have hz := cubic_translation_implies_zero p P hP hexp (undirected_symm O) hascent hr ht
  obtain ⟨i,j,hij,hcpos⟩ := hpos
  have hne : j≠i := by
    intro he
    subst j
    exact hO i i hij hij
  obtain ⟨v,hv⟩ := hexp i
  have hu' : u i j v≠0 := by
    intro hzero
    have hh := hlin i j hij v
    rw [hzero,mul_zero] at hh
    exact (ne_of_lt (hv j hne)) (sub_eq_zero.mp hh)
  have hcoeff : 0<(c i j+c (opp j) (opp i))/2 := by
    linarith [hc (opp j) (opp i) (hoppe i j hij)]
  have hnon := mul_ne_zero (ne_of_gt hcoeff) (pow_ne_zero 3 hu')
  have hedge := antiPotential_edge O u c B opp hoppe hu hB hij v
  change P j v-P i v=_ at hedge
  rw [hz j v,hz i v,sub_self] at hedge
  exact hnon hedge.symm

end Nontranslation
end Cubic
end AlvarezCubic

#print axioms AlvarezCubic.Walk.total_append
#print axioms AlvarezCubic.Walk.total_single
#print axioms AlvarezCubic.Walk.total_rev
#print axioms AlvarezCubic.Walk.total_potential
#print axioms AlvarezCubic.Walk.exact_iff_based
#print axioms AlvarezCubic.Walk.exact_iff_cycles
#print axioms AlvarezCubic.le_maximum
#print axioms AlvarezCubic.maximum_le
#print axioms AlvarezCubic.maximum_attain
#print axioms AlvarezCubic.maximizer_iff
#print axioms AlvarezCubic.maximum_eq_of_same_maximizer
#print axioms AlvarezCubic.maximum_add_le
#print axioms AlvarezCubic.maximum_add_eq_iff
#print axioms AlvarezCubic.maximum_neg_anti
#print axioms AlvarezCubic.walk_order
#print axioms AlvarezCubic.ascent_maximizers
#print axioms AlvarezCubic.dist_potential_self
#print axioms AlvarezCubic.dist_potential_triangle
#print axioms AlvarezCubic.dist_potential_symm
#print axioms AlvarezCubic.dist_potential_triangle_eq_iff
#print axioms AlvarezCubic.dist_linear_triangle_eq_iff
#print axioms AlvarezCubic.exact_triangle_equalities
#print axioms AlvarezCubic.dist_potential_pos
#print axioms AlvarezCubic.actual_metric
#print axioms AlvarezCubic.undirected_symm
#print axioms AlvarezCubic.edgeCubic_pos
#print axioms AlvarezCubic.edgeCubic_neg
#print axioms AlvarezCubic.edgeCubic_skew
#print axioms AlvarezCubic.antiPotential_anti
#print axioms AlvarezCubic.antiPotential_edge
#print axioms AlvarezCubic.strict_cubic
#print axioms AlvarezCubic.cubicPotential_anti
#print axioms AlvarezCubic.cubic_strict_ridge
#print axioms AlvarezCubic.cubicLike_zero
#print axioms AlvarezCubic.cubicLike_add
#print axioms AlvarezCubic.cubicLike_neg
#print axioms AlvarezCubic.cubicLike_scaled
#print axioms AlvarezCubic.cubicLike_line
#print axioms AlvarezCubic.edgeCubic_like
#print axioms AlvarezCubic.walk_cubicLike
#print axioms AlvarezCubic.antiPotential_like
#print axioms AlvarezCubic.cubicLike_at_zero
#print axioms AlvarezCubic.maximizing_cone_cubic_zero
#print axioms AlvarezCubic.exposed_shift_cone
#print axioms AlvarezCubic.cubic_translation_implies_zero
#print axioms AlvarezCubic.cubic_cycle_metric
