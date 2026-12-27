import Mathlib.Data.Real.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Topology.Constructions.SumProd
import Mathlib.Tactic

noncomputable section
open Set
set_option linter.unusedVariables false
namespace HubRibbons

abbrev Pt := ℝ × ℝ

def hub : Pt := (-3,-2)

def rect (xl xr yl yr : ℝ) : Set Pt :=
  {z | xl≤z.1 ∧ z.1≤xr ∧ yl≤z.2 ∧ z.2≤yr}

def wedge (x e : ℝ) : Set Pt :=
  {z | ∃ r : ℝ, 0≤r ∧ r≤1 ∧ z.2 = -2+r ∧
    -3+r*(x-e+3)≤z.1 ∧ z.1≤-3+r*(x+e+3)}

structure Route where
  x : ℝ
  y : ℝ
  p : ℝ
  j : ℝ

def trunk (a : Route) (e : ℝ) : Set Pt :=
  rect (a.x-e) (a.x+e) (-1) (a.y+e)

def lane (a : Route) (e : ℝ) : Set Pt :=
  rect (a.x-e) (a.p+1/2+e) (a.y-e) (a.y+e)

def terminal (a : Route) (d e : ℝ) : Set Pt :=
  rect (a.p+1/2-e) (a.p+1/2+e) (a.y-e) (a.j+d+e)

def core (a : Route) (d : ℝ) : Set Pt :=
  rect (a.p+d) (a.p+1-d) (a.j+d) (a.j+1-d)

def ribbon (a : Route) (d e : ℝ) : Set Pt :=
  wedge a.x e ∪ trunk a e ∪ lane a e ∪ terminal a d e ∪ core a d

structure Local (a : Route) (d e : ℝ) : Prop where
  p_nonneg : 0≤a.p
  j_nonneg : 0≤a.j
  x_lower : -2<a.x
  x_upper : a.x< -1
  y_lower : a.j+d/4<a.y
  y_upper : a.y<a.j+d/2

structure OrderedPair (a b : Route) (d e : ℝ) : Prop where
  ax : b.x+2*e<a.x
  yorder : a.y+2*e<b.y
  rows : (a.j=b.j ∧ b.p+1≤a.p) ∨ a.j+1≤b.j

theorem hub_wedge (x e : ℝ) : hub ∈ wedge x e := by
  exact ⟨0,by simp [hub]⟩

theorem wedge_pair (a b : Route) (e : ℝ)
    (h : b.x+2*e<a.x) (z : Pt) (ha : z∈wedge a.x e) (hb : z∈wedge b.x e) : z=hub := by
  obtain ⟨r,hr0,hr1,hry,hrl,hrr⟩ := ha
  obtain ⟨s,hs0,hs1,hsy,hsl,hsr⟩ := hb
  have hrs : r=s := by linarith
  subst s
  have hr : r=0 := by
    by_contra! hn
    have hpos : 0<r := lt_of_le_of_ne hr0 (Ne.symm hn)
    have hm : 0<r*(a.x-b.x-2*e) := mul_pos hpos (by linarith)
    nlinarith
  subst r
  ext <;> simp [hub] at * <;> linarith

theorem rectangle_pairs (a b : Route) (d e : ℝ)
    (hd0 : 0<d) (hd : d≤1/8) (he0 : 0<e) (he : e<d/16)
    (ha : Local a d e) (hb : Local b d e) (ho : OrderedPair a b d e)
    (z : Pt)
    (hza : z∈trunk a e ∪ lane a e ∪ terminal a d e ∪ core a d)
    (hzb : z∈trunk b e ∪ lane b e ∪ terminal b d e ∪ core b d) : False := by
  obtain ⟨hap,haj,hax0,hax1,hay0,hay1⟩ := ha
  obtain ⟨hbp,hbj,hbx0,hbx1,hby0,hby1⟩ := hb
  obtain ⟨hox,hoy,hor⟩ := ho
  simp only [mem_union, trunk,lane,terminal,core,rect,mem_setOf_eq] at hza hzb
  rcases hor with ⟨hrow,hcol⟩ | hrow <;>
    rcases hza with ((hza|hza)|hza)|hza <;>
    rcases hzb with ((hzb|hzb)|hzb)|hzb <;>
    obtain ⟨ha1,ha2,ha3,ha4⟩ := hza <;>
    obtain ⟨hb1,hb2,hb3,hb4⟩ := hzb <;> linarith

theorem wedge_rectangles_pair (a b : Route) (d e : ℝ)
    (hd0 : 0<d) (hd : d≤1/8) (he0 : 0<e) (he : e<d/16)
    (ha : Local a d e) (hb : Local b d e) (hx : a.x+2*e<b.x ∨ b.x+2*e<a.x)
    (z : Pt) (hza : z∈wedge a.x e)
    (hzb : z∈trunk b e ∪ lane b e ∪ terminal b d e ∪ core b d) : False := by
  obtain ⟨r,hr0,hr1,hry,hrl,hrr⟩ := hza
  obtain ⟨hbp,hbj,hbx0,hbx1,hby0,hby1⟩ := hb
  simp only [mem_union,trunk,lane,terminal,core,rect,mem_setOf_eq] at hzb
  rcases hzb with ((hzb|hzb)|hzb)|hzb <;> obtain ⟨hb1,hb2,hb3,hb4⟩ := hzb
  · have hr : r=1 := by linarith
    subst r
    rcases hx with hx|hx <;> linarith
  all_goals linarith

theorem ribbon_pair_exact (a b : Route) (d e : ℝ)
    (hd0 : 0<d) (hd : d≤1/8) (he0 : 0<e) (he : e<d/16)
    (ha : Local a d e) (hb : Local b d e) (ho : OrderedPair a b d e) :
    ribbon a d e ∩ ribbon b d e = {hub} := by
  ext z
  constructor
  · rintro ⟨hza,hzb⟩
    have hza' : z∈wedge a.x e ∨ z∈trunk a e ∪ lane a e ∪ terminal a d e ∪ core a d := by
      simpa only [ribbon,mem_union,or_assoc] using hza
    have hzb' : z∈wedge b.x e ∨ z∈trunk b e ∪ lane b e ∪ terminal b d e ∪ core b d := by
      simpa only [ribbon,mem_union,or_assoc] using hzb
    simp only [mem_singleton_iff]
    rcases hza' with hza|hza <;> rcases hzb' with hzb|hzb
    · exact wedge_pair a b e ho.ax z hza hzb
    · exact False.elim (wedge_rectangles_pair a b d e hd0 hd he0 he ha hb (Or.inr ho.ax) z hza hzb)
    · exact False.elim (wedge_rectangles_pair b a d e hd0 hd he0 he hb ha (Or.inl ho.ax) z hzb hza)
    · exact False.elim (rectangle_pairs a b d e hd0 hd he0 he ha hb ho z hza hzb)
  · intro hz
    rw [mem_singleton_iff] at hz
    subst z
    simp only [ribbon,mem_inter_iff,mem_union]
    exact ⟨Or.inl (Or.inl (Or.inl (Or.inl (hub_wedge a.x e)))),
      Or.inl (Or.inl (Or.inl (Or.inl (hub_wedge b.x e))))⟩

def eps (N : ℕ) (d : ℝ) := d/(100*(N+1:ℕ))

def route (N : ℕ) (d : ℝ) (i rank p j : ℕ) : Route :=
  ⟨-1 - (i+1:ℕ)/(N+1:ℕ), j+d/4+d*rank/(4*(N+1:ℕ)),p,j⟩

theorem route_local (N : ℕ) (d : ℝ) (i rank p j : ℕ)
    (hi : i<N) (hr0 : 0<rank) (hr : rank≤N) (hd0 : 0<d) :
    Local (route N d i rank p j) d (eps N d) := by
  have hN : 0<(N+1:ℕ) := by omega
  have hNr : 0<((N+1:ℕ):ℝ) := by exact_mod_cast hN
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  all_goals simp [route]
  · have hh : (((i+1:ℕ):ℝ)/((N+1:ℕ):ℝ)) < 1 := by
      apply (div_lt_iff₀ hNr).2
      simpa using (show (((i+1:ℕ):ℝ)) < ((N+1:ℕ):ℝ) by exact_mod_cast (by omega : i+1<N+1))
    push_cast at hh
    linarith
  · positivity
  · have hrp : 0<(rank:ℝ) := by exact_mod_cast hr0
    positivity
  · have hrr : (rank:ℝ)<((N+1:ℕ):ℝ) := by exact_mod_cast (by omega : rank < N+1)
    have hh : d*rank/(4*((N+1:ℕ):ℝ)) < d/4 := by
      apply (div_lt_iff₀ (by positivity : 0<4*((N+1:ℕ):ℝ))).2
      nlinarith [mul_pos hd0 (sub_pos.mpr hrr)]
    push_cast at hh
    linarith

theorem eps_bounds (N : ℕ) (d : ℝ) (hd0 : 0<d) :
    0<eps N d ∧ eps N d<d/16 := by
  unfold eps
  constructor
  · positivity
  · apply (div_lt_iff₀ (by positivity : 0<100*((N+1:ℕ):ℝ))).2
    have hN : 0≤(N:ℝ) := by positivity
    push_cast
    nlinarith [mul_nonneg hd0.le hN]

theorem route_order (N : ℕ) (d : ℝ) (i k ri rk pi pk ji jk : ℕ)
    (hi : i<k) (hk : k<N) (hri0 : 0<ri) (hrk0 : 0<rk)
    (hri : ri≤N) (hrk : rk≤N) (hd0 : 0<d) (hd : d≤1/8)
    (horder : (ji=jk ∧ ri<rk ∧ pk<pi) ∨ ji<jk) :
    OrderedPair (route N d i ri pi ji) (route N d k rk pk jk) d (eps N d) := by
  have hN : 0<((N+1:ℕ):ℝ) := by positivity
  have hdx : (i:ℝ)+1 ≤ k := by exact_mod_cast (by omega : i+1≤k)
  have he := eps_bounds N d hd0
  have ha := route_local N d i ri pi ji (by omega) hri0 hri hd0
  have hb := route_local N d k rk pk jk hk hrk0 hrk hd0
  refine ⟨?_,?_,?_⟩
  · simp only [route,eps]
    field_simp
    push_cast
    linarith
  · rcases horder with ⟨hji,hrik,hp⟩|hjk
    · have hrr : (ri:ℝ)+1≤rk := by exact_mod_cast (by omega : ri+1≤rk)
      simp only [route,eps,hji]
      field_simp
      push_cast
      nlinarith [mul_nonneg hd0.le (show 0≤(rk:ℝ)-ri-1 by linarith)]
    · have hj : (ji:ℝ)+1≤jk := by exact_mod_cast (by omega : ji+1≤jk)
      have h1 := ha.y_upper
      have h2 := hb.y_lower
      simp only [route] at h1 h2 ⊢
      linarith [he.2]
  · rcases horder with ⟨hji,hri',hpk⟩|hjk
    · left
      simp only [route,hji,true_and]
      exact_mod_cast (by omega : pk+1≤pi)
    · right
      simp only [route]
      exact_mod_cast (by omega : ji+1≤jk)

theorem actual_ribbons_exact (N : ℕ) (d : ℝ) (i k ri rk pi pk ji jk : ℕ)
    (hi : i<k) (hk : k<N) (hri0 : 0<ri) (hrk0 : 0<rk)
    (hri : ri≤N) (hrk : rk≤N) (hd0 : 0<d) (hd : d≤1/8)
    (horder : (ji=jk ∧ ri<rk ∧ pk<pi) ∨ ji<jk) :
    ribbon (route N d i ri pi ji) d (eps N d) ∩
    ribbon (route N d k rk pk jk) d (eps N d) = {hub} := by
  have he := eps_bounds N d hd0
  exact ribbon_pair_exact _ _ d _ hd0 hd he.1 he.2
    (route_local N d i ri pi ji (by omega) hri0 hri hd0)
    (route_local N d k rk pk jk hk hrk0 hrk hd0)
    (route_order N d i k ri rk pi pk ji jk hi hk hri0 hrk0 hri hrk hd0 hd horder)

theorem strict_core_interior (a : Route) (d e : ℝ) (z : Pt)
    (hxl : a.p+d<z.1) (hxr : z.1<a.p+1-d)
    (hyl : a.j+d<z.2) (hyr : z.2<a.j+1-d) :
    z∈interior (ribbon a d e) := by
  have hsub : Ioo (a.p+d) (a.p+1-d) ×ˢ Ioo (a.j+d) (a.j+1-d) ⊆ ribbon a d e := by
    rintro w ⟨⟨h1,h2⟩,h3,h4⟩
    exact Or.inr ⟨h1.le,h2.le,h3.le,h4.le⟩
  exact interior_maximal hsub (isOpen_Ioo.prod isOpen_Ioo) ⟨⟨hxl,hxr⟩,hyl,hyr⟩

theorem ribbon_above_hub (a : Route) (d e : ℝ)
    (hd0 : 0<d) (he : e<d/16) (ha : Local a d e) :
    ribbon a d e ⊆ univ ×ˢ Ici (-2) := by
  intro z hz
  constructor
  · trivial
  · change -2≤z.2
    obtain ⟨hap,haj,hax0,hax1,hay0,hay1⟩ := ha
    simp only [ribbon,mem_union] at hz
    rcases hz with ((((hz|hz)|hz)|hz)|hz)
    · obtain ⟨r,hr0,hr1,hry,hr3,hr4⟩ := hz
      linarith
    all_goals
      simp only [trunk,lane,terminal,core,rect,mem_setOf_eq] at hz
      obtain ⟨h1,h2,h3,h4⟩ := hz
      linarith

theorem hub_in_frontier (a : Route) (d e : ℝ)
    (hd0 : 0<d) (he : e<d/16) (ha : Local a d e) :
    hub ∈ frontier (ribbon a d e) := by
  have hmem : hub∈ribbon a d e :=
    Or.inl (Or.inl (Or.inl (Or.inl (hub_wedge a.x e))))
  have hnot : hub∉interior (ribbon a d e) := by
    intro h
    have hh := interior_mono (ribbon_above_hub a d e hd0 he ha) h
    rw [interior_prod_eq,interior_univ,interior_Ici] at hh
    exact (lt_irrefl (-2:ℝ)) hh.2
  exact ⟨subset_closure hmem,hnot⟩

#print axioms hub_wedge
#print axioms wedge_pair
#print axioms rectangle_pairs
#print axioms wedge_rectangles_pair
#print axioms ribbon_pair_exact
#print axioms route_local
#print axioms eps_bounds
#print axioms route_order
#print axioms actual_ribbons_exact
#print axioms strict_core_interior
#print axioms ribbon_above_hub
#print axioms hub_in_frontier

end HubRibbons


