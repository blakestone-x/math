import Mathlib.Tactic
import Mathlib.Analysis.MeanInequalities
open Finset
namespace NashGap
noncomputable def gm {s : ℕ} (d : Fin s→ℕ) : ℝ :=
  (∏ i,((d i:ℝ)/s))^((s:ℝ)⁻¹)
theorem gm_nonneg {s : ℕ} (d : Fin s → ℕ) : 0≤gm d := by
  unfold gm
  positivity
theorem gm_pow {s : ℕ} (d : Fin s → ℕ) (hs : s≠0) :
    (gm d)^s=∏ i,((d i:ℝ)/s) := by
  unfold gm
  exact Real.rpow_inv_natCast_pow (by positivity) hs
theorem gm_mean {s : ℕ} (d : Fin s→ℕ) (hs : 0<s) :
    gm d≤(∑ i,(d i:ℝ))/((s:ℝ)^2) := by
  have h := Real.geom_mean_le_arith_mean (univ : Finset (Fin s)) (fun _ => (1:ℝ))
    (fun i => (d i:ℝ)/s) (fun _ _ => by positivity)
    (by simp; exact_mod_cast hs) (fun _ _ => by positivity)
  simp only [Real.rpow_one,one_mul,sum_const,nsmul_eq_mul,card_univ,Fintype.card_fin,mul_one] at h
  rw [← sum_div] at h
  unfold gm
  rw [div_div,← pow_two] at h
  exact h
theorem gm_bound_of_prod {s : ℕ} (d : Fin s → ℕ) (hs : 0<s) (a : ℝ)
    (ha : 0≤a) (h : (∏ i,(d i:ℝ)/s)≤a^s) :
    gm d≤a := by
  have he := gm_pow d hs.ne'
  rw [← he] at h
  exact (pow_le_pow_iff_left₀ (gm_nonneg d) ha hs.ne').1 h
theorem degree_cap {s : ℕ} (d : Fin s → ℕ) (hs : 0<s) (h : ∀ i,d i≤4) :
    gm d≤4/(s:ℝ) := by
  apply gm_bound_of_prod d hs _ (by positivity)
  have hh : (∏ i,(d i:ℝ)/s)≤∏ _ : Fin s, (4:ℝ)/s := by
    apply prod_le_prod (fun _ _ => by positivity)
    intro i _
    exact div_le_div_of_nonneg_right (by exact_mod_cast h i) (by positivity)
  simpa [div_pow] using hh
theorem six_gap (d : Fin 6 → ℕ) (h : ∀ i,d i≤4) (hsmall : ∃ i,d i≤3) :
    gm d≤16/25 := by
  obtain ⟨j,hj⟩ := hsmall
  apply gm_bound_of_prod d (by decide) _ (by norm_num)
  have hh : (∏ i∈univ.erase j, (d i:ℝ)/6)≤∏ _i∈univ.erase j, (4:ℝ)/6 := by
    apply prod_le_prod (fun _ _ => by positivity)
    intro i _
    exact div_le_div_of_nonneg_right (by exact_mod_cast h i) (by norm_num)
  have hc : (univ.erase j : Finset (Fin 6)).card=5 := by simp
  rw [prod_const,hc] at hh
  rw [← prod_erase_mul univ _ (mem_univ j)]
  have hj' : ((d j:ℝ)/6)≤3/6 := by exact div_le_div_of_nonneg_right (by exact_mod_cast hj) (by norm_num)
  have hprod := mul_le_mul hh hj' (by positivity : 0≤(d j:ℝ)/6) (by norm_num : 0≤((4:ℝ)/6)^5)
  norm_num at hprod ⊢
  linarith
theorem coalition_gap {s : ℕ} (d : Fin s→ℕ) (hs : 0<s)
    (hmax : ∀ i,d i≤4) (hsize : ∀ i,d i≤s-1)
    (h3 : s=3 → (∑ i,d i)≤4)
    (h4 : s=4 → (∑ i,d i)≤10)
    (h5 : s=5 → (∑ i,d i)≤16)
    (h6 : s=6 → ∃ i,d i≤3) :
    gm d≤16/25 := by
  by_cases h : 7≤s
  · have hh := degree_cap d hs hmax
    have hh' : (7:ℝ)≤s := by exact_mod_cast h
    have hpos : 0<(s:ℝ) := by positivity
    exact le_trans hh ((div_le_iff₀ hpos).2 (by nlinarith))
  · have hmean := gm_mean d hs
    have hsum : (∑ i,d i)≤s*(s-1) := by
      simpa using sum_le_sum (fun i (_ : i∈univ) => hsize i)
    interval_cases s
    · have hh : (∑ i,d i)=0 := by omega
      rw [← Nat.cast_sum,hh] at hmean
      norm_num at hmean ⊢
      linarith
    · have hsum' : (∑ i,d i)≤2 := by simpa only [Nat.reduceSub,Nat.mul_one] using hsum
      have hh : (∑ i,(d i:ℝ))≤2 := by exact_mod_cast hsum'
      norm_num at hmean hh
      linarith
    · have hh : (∑ i,(d i:ℝ))≤4 := by exact_mod_cast h3 rfl
      norm_num at hmean
      linarith
    · have hh : (∑ i,(d i:ℝ))≤10 := by exact_mod_cast h4 rfl
      norm_num at hmean
      linarith
    · have hh : (∑ i,(d i:ℝ))≤16 := by exact_mod_cast h5 rfl
      norm_num at hmean
      linarith
    · exact six_gap d hmax (h6 rfl)
theorem triangle_exact (d : Fin 3 → ℕ) (h : ∀ i,d i=2) :
    gm d=2/3 := by
  have he : (∏ i, (d i:ℝ)/3)=((2:ℝ)/3)^3 := by simp [h,div_pow]
  unfold gm
  rw [show (∏ i, (d i:ℝ)/(↑(3:ℕ):ℝ))=((2:ℝ)/3)^3 by simpa using he]
  rw [← Real.rpow_natCast_mul (by norm_num : 0≤(2:ℝ)/3)]
  norm_num
def deg {s : ℕ} (adj : Fin s → Fin s → Bool) (i : Fin s) : ℕ :=
  (univ.filter (fun j => adj i j=true)).card
def absent {s : ℕ} (adj : Fin s → Fin s → Bool) : Finset (Fin s × Fin s) :=
  univ.filter (fun p => p.1≠p.2 ∧ adj p.1 p.2=false)
theorem deg_size {s : ℕ} (adj : Fin s → Fin s → Bool) (hloop : ∀ i,adj i i=false)
    (i : Fin s) : deg adj i≤s-1 := by
  unfold deg
  have h : univ.filter (fun j => adj i j=true)⊆univ.erase i := by
    intro j hj
    refine mem_erase.mpr ⟨?_,mem_univ _⟩
    intro he
    subst j
    have hh := (mem_filter.mp hj).2
    simp [hloop] at hh
  simpa using card_le_card h
theorem ordered_count {s : ℕ} (adj : Fin s → Fin s → Bool) (hloop : ∀ i,adj i i=false) :
    (∑ i,deg adj i)+(absent adj).card=s*(s-1) := by
  let E : Finset (Fin s × Fin s) := univ.filter (fun p => adj p.1 p.2=true)
  let O : Finset (Fin s × Fin s) := univ.filter (fun p => p.1≠p.2)
  have hE : E.card=∑ i,deg adj i := by
    unfold E deg
    simp_rw [card_filter]
    rw [← univ_product_univ, sum_product]
  have hO : O.card=s*(s-1) := by
    unfold O
    rw [card_filter,← univ_product_univ,sum_product]
    simp_rw [← card_filter]
    have he : ∀ i : Fin s, univ.filter (fun j => i≠j)=univ.erase i := by
      intro i
      ext j
      simp [ne_comm]
    simp_rw [he]
    simp only [card_erase_of_mem (mem_univ _),card_univ,Fintype.card_fin,sum_const,nsmul_eq_mul]
    rfl
  have hEO : E ∪ absent adj=O := by
    ext p
    rcases p with ⟨i,j⟩
    simp only [E,absent,O,mem_union,mem_filter,mem_univ,true_and]
    by_cases h : i=j
    · subst j
      simp [hloop]
    · simp [h]
  have hdis : Disjoint E (absent adj) := by
    apply disjoint_left.mpr
    intro p hp hq
    have h1 := (mem_filter.mp hp).2
    have h2 := (mem_filter.mp hq).2.2
    simp [h1] at h2
  rw [← hE,← card_union_of_disjoint hdis,hEO,hO]
theorem one_missing {s : ℕ} (adj : Fin s → Fin s → Bool)
    (hloop : ∀ i,adj i i=false) (hsym : ∀ i j,adj i j=adj j i)
    (u v : Fin s) (huv : u≠v) (h : adj u v=false) :
    (∑ i,deg adj i)+2≤s*(s-1) := by
  have hsub : ({(u,v),(v,u)} : Finset (Fin s × Fin s))⊆absent adj := by
    intro p hp
    simp at hp
    rcases hp with rfl|rfl <;> simp [absent,huv,Ne.symm huv,h,← hsym u v]
  have hc := card_le_card hsub
  have he : ({(u,v),(v,u)} : Finset (Fin s × Fin s)).card=2 := by simp [huv]
  rw [he] at hc
  have hh := ordered_count adj hloop
  omega
theorem two_missing {s : ℕ} (adj : Fin s → Fin s → Bool)
    (hloop : ∀ i,adj i i=false) (hsym : ∀ i j,adj i j=adj j i)
    (u v w x : Fin s) (huv : u≠v) (huw : u≠w) (hux : u≠x) (hwx : w≠x)
    (h : adj u v=false) (h' : adj w x=false) :
    (∑ i,deg adj i)+4≤s*(s-1) := by
  have hsub : ({(u,v),(v,u),(w,x),(x,w)} : Finset (Fin s × Fin s))⊆absent adj := by
    intro p hp
    simp at hp
    rcases hp with rfl|rfl|rfl|rfl <;> simp [absent,huv,Ne.symm huv,hwx,Ne.symm hwx,h,h',← hsym u v,← hsym w x]
  have hc := card_le_card hsub
  have he : ({(u,v),(v,u),(w,x),(x,w)} : Finset (Fin s × Fin s)).card=4 := by
    simp [huv,Ne.symm huv,huw,hux,hwx,Ne.symm hwx]
  rw [he] at hc
  have hh := ordered_count adj hloop
  omega
theorem five_K4free (adj : Fin 5 → Fin 5 → Bool)
    (hloop : ∀ i,adj i i=false) (hsym : ∀ i j,adj i j=adj j i)
    (hK : ∀ U : Finset (Fin 5), U.card=4 → ∃ u∈U, ∃ v∈U, u≠v ∧ adj u v=false) :
    ∑ i,deg adj i≤16 := by
  obtain ⟨u,hu,v,hv,huv,h⟩ := hK (univ.erase 0) (by decide)
  obtain ⟨w,hw,x,hx,hwx,h'⟩ := hK (univ.erase u) (by simp)
  have hh := two_missing adj hloop hsym u v w x huv (Ne.symm (mem_erase.mp hw).1) (Ne.symm (mem_erase.mp hx).1) hwx h h'
  norm_num at hh
  omega
theorem graph_coalition_gap {s : ℕ} (adj : Fin s → Fin s → Bool) (hs : 0<s)
    (hloop : ∀ i,adj i i=false) (hsym : ∀ i j,adj i j=adj j i)
    (hmax : ∀ i,deg adj i≤4)
    (hK : ∀ U : Finset (Fin s), U.card=4 → ∃ u∈U, ∃ v∈U, u≠v ∧ adj u v=false)
    (h3 : s=3 → ∃ u v,u≠v ∧ adj u v=false)
    (h6 : s=6 → ∃ i,deg adj i≤3) :
    gm (deg adj)≤16/25 := by
  apply coalition_gap (deg adj) hs hmax (deg_size adj hloop) _ _ _ h6
  · intro he
    obtain ⟨u,v,huv,h⟩ := h3 he
    have hh := one_missing adj hloop hsym u v huv h
    subst s
    norm_num at hh
    omega
  · intro he
    obtain ⟨u,_,v,_,huv,h⟩ := hK univ (by simp [he])
    have hh := one_missing adj hloop hsym u v huv h
    subst s
    norm_num at hh
    omega
  · intro he
    subst s
    exact five_K4free adj hloop hsym hK
end NashGap
#print axioms NashGap.gm_nonneg
#print axioms NashGap.gm_pow
#print axioms NashGap.gm_mean
#print axioms NashGap.gm_bound_of_prod
#print axioms NashGap.degree_cap
#print axioms NashGap.six_gap
#print axioms NashGap.coalition_gap
#print axioms NashGap.triangle_exact
#print axioms NashGap.deg_size
#print axioms NashGap.ordered_count
#print axioms NashGap.one_missing
#print axioms NashGap.two_missing
#print axioms NashGap.five_K4free
#print axioms NashGap.graph_coalition_gap
