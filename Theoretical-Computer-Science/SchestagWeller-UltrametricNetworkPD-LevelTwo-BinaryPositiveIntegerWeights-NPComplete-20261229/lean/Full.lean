import Mathlib.Tactic
open Finset
namespace NetworkPDFormal

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

def alpha (δ : R) := δ^2
def u (δ b : R) := 1-b/(1-alpha δ)^2
def beta (δ b : R) := 1-(1-alpha δ)*(1-u δ b)
def q (δ b : R) := 1-(1-alpha δ)*(1-beta δ b)
def d (δ b : R) := alpha δ+beta δ b
def C (δ b : R) := -2*beta δ b+2*u δ b+δ

theorem probabilities (δ b : R) (hδ : 0<δ) (hδ' : δ≤1/8)
    (hb : 4*δ≤b) (hb' : 4*δ≤1-b) :
    0<u δ b ∧ u δ b<1 ∧ δ+u δ b<1 ∧ 2*δ≤1 := by
  have ha : 0<1-alpha δ := by unfold alpha; nlinarith
  have hh : 0<(1-alpha δ)^2 := sq_pos_of_pos ha
  have hle : (1-alpha δ)^2≤1 := by
    have : 1-alpha δ≤1 := by unfold alpha; nlinarith [sq_nonneg δ]
    nlinarith
  have hgt : b<(1-alpha δ)^2 := by unfold alpha; nlinarith [sq_nonneg (δ^2), mul_nonneg hδ.le (show 0≤1-δ by linarith)]
  have hb0 : 0<b := by linarith
  unfold u
  have hratio : 0<b/(1-alpha δ)^2 := div_pos hb0 hh
  have hratio' : b/(1-alpha δ)^2<1 := (div_lt_iff₀ hh).2 (by simpa using hgt)
  have hratio'' : b≤b/(1-alpha δ)^2 := (le_div_iff₀ hh).2 (by nlinarith)
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

theorem stem_survival (δ b : R) (hδ : 0<δ) (hδ' : δ≤1/8) :
    q δ b=1-b := by
  have ha : 1-alpha δ≠0 := by unfold alpha; intro h; nlinarith
  unfold q beta u
  field_simp
  ring

theorem local_bounds (δ b : R) (hδ : 0<δ) (hδ' : δ≤1/8)
    (hb : 4*δ≤b) (hb' : 4*δ≤1-b) :
    0<beta δ b ∧ beta δ b<1 ∧ 0<d δ b ∧ d δ b<1 ∧ 0<C δ b := by
  obtain ⟨hu,hu1,_,_⟩ := probabilities δ b hδ hδ' hb hb'
  have ha : 0<alpha δ := by unfold alpha; positivity
  have ha1 : alpha δ<1 := by unfold alpha; nlinarith
  have hβ : beta δ b=u δ b+alpha δ*(1-u δ b) := by unfold beta; ring
  have hβ0 : 0<beta δ b := by rw [hβ]; exact add_pos_of_pos_of_nonneg hu (mul_nonneg ha.le (sub_pos.mpr hu1).le)
  have hβ1 : beta δ b<1 := by unfold beta; nlinarith [mul_pos (sub_pos.mpr ha1) (sub_pos.mpr hu1)]
  have hq := stem_survival δ b hδ hδ'
  have he : d δ b-alpha δ*beta δ b=1-b := by unfold d; unfold q at hq; nlinarith
  have hprod : alpha δ*beta δ b≤alpha δ := by nlinarith
  have hapos : alpha δ< b := by unfold alpha; nlinarith
  have hc : C δ b=δ-2*alpha δ*(1-u δ b) := by unfold C; rw [hβ]; ring
  have hc' : 2*alpha δ*(1-u δ b)≤2*alpha δ := by nlinarith
  have hc'' : 2*alpha δ<δ := by unfold alpha; nlinarith
  exact ⟨hβ0,hβ1,by unfold d; positivity,by linarith,by linarith⟩

def internalScore (δ b H z : R) :=
  (H-z-2)*beta δ b+(H-z-1)*alpha δ+alpha δ+2*u δ b+δ+z

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem internal_identity (δ b H z : R) :
    internalScore δ b H z=H*d δ b+z*(1-d δ b)+C δ b := by
  unfold internalScore d C
  ring

def P (δ b l : R) := (l+C δ b+q δ b)/(1-d δ b)
def z (δ b l H : R) := H-P δ b l

theorem calibrated (δ b l H : R) (hδ : 0<δ) (hδ' : δ≤1/8)
    (hb : 4*δ≤b) (hb' : 4*δ≤1-b) (hl : 3≤l)
    (hH : P δ b l+1≤H) :
    1≤z δ b l H ∧ 1≤H-z δ b l H-2 ∧
    internalScore δ b H (z δ b l H)+q δ b=H-l := by
  obtain ⟨_,_,hd,hd1,hc⟩ := local_bounds δ b hδ hδ' hb hb'
  have hq : 0<q δ b := by rw [stem_survival δ b hδ hδ']; linarith
  have hden : 0<1-d δ b := by linarith
  have he : P δ b l*(1-d δ b)=l+C δ b+q δ b := by unfold P; exact div_mul_cancel₀ _ hden.ne'
  have hP : l≤P δ b l := by
    unfold P
    apply (le_div_iff₀ hden).2
    nlinarith
  refine ⟨by unfold z; linarith,by unfold z; linarith,?_⟩
  rw [internal_identity]
  unfold z
  linear_combination -he

variable {ι : Type*} [DecidableEq ι]

def score (S : Finset ι) (a b : ι→R) (H A Q : R) (y : Bool) :=
  (if y then H+1+Q else 0)+(∑ i ∈ S, (H-A+a i))+Q*(1-∏ i ∈ S,b i)

omit [LinearOrder R] [IsStrictOrderedRing R] [DecidableEq ι] in
theorem exact_penalty (S : Finset ι) (a b : ι→R) (H A Q : R) :
    score S a b H A Q true =
      H+1+Q+(S.card:R)*(H-A)+Q+((∑ i ∈ S,a i)-Q*(∏ i ∈ S,b i)) := by
  unfold score
  simp only [if_true,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul]
  ring

theorem forced_leaf (S : Finset ι) (a b : ι→R) (H A Q : R)
    (i : ι) (hi : i∈S) (ha : a i<A) (hQ : 0≤Q)
    (hb : ∀ j∈S, 0≤b j ∧ b j≤1) :
    score S a b H A Q false < score (S.erase i) a b H A Q true := by
  have hin : i ∉ S.erase i := Finset.notMem_erase _ _
  have hS : insert i (S.erase i)=S := Finset.insert_erase hi
  have hp0 : 0≤∏ j ∈ S.erase i,b j := Finset.prod_nonneg fun j hj => (hb j (Finset.mem_of_mem_erase hj)).1
  have hp1 : ∏ j ∈ S.erase i,b j≤1 := Finset.prod_le_one (fun j hj => (hb j (Finset.mem_of_mem_erase hj)).1) (fun j hj => (hb j (Finset.mem_of_mem_erase hj)).2)
  have hs : (∑ j ∈ S,(H-A+a j))=H-A+a i+∑ j ∈ S.erase i,(H-A+a j) := by nth_rw 1 [←hS]; rw [Finset.sum_insert hin]
  have hp : (∏ j ∈ S,b j)=b i*∏ j ∈ S.erase i,b j := by nth_rw 1 [←hS]; rw [Finset.prod_insert hin]
  have hnon : 0≤Q*(b i*(∏ j ∈ S.erase i,b j)) := mul_nonneg hQ (mul_nonneg (hb i hi).1 hp0)
  have hle : Q*(∏ j ∈ S.erase i,b j)≤Q := by nlinarith
  unfold score
  simp only [Bool.false_eq_true,if_false,if_true]
  rw [hs,hp]
  nlinarith

omit [DecidableEq ι] in
theorem uniform_perturbation (T : Finset ι) (w w' p : ι→R) (m ε : R)
    (hε : 0≤ε) (hm : 0≤m) (hcard : (T.card:R)≤2*m)
    (hw : ∀ i∈T, |w' i-w i|≤m*ε)
    (hp : ∀ i∈T, 0≤p i ∧ p i≤1) :
    |(∑ i ∈ T,w' i*p i)-(∑ i ∈ T,w i*p i)|≤2*m^2*ε := by
  rw [←Finset.sum_sub_distrib]
  calc
    |∑ i ∈ T, (w' i*p i-w i*p i)| ≤ ∑ i∈T, |w' i*p i-w i*p i| := Finset.abs_sum_le_sum_abs ..
    _ ≤ ∑ _i∈T,m*ε := by
      apply Finset.sum_le_sum
      intro i hi
      rw [←sub_mul,abs_mul,abs_of_nonneg (hp i hi).1]
      exact (mul_le_mul_of_nonneg_right (hw i hi) (hp i hi).1).trans (by simpa using mul_le_mul_of_nonneg_left (hp i hi).2 (mul_nonneg hm hε))
    _ = (T.card:R)*(m*ε) := by simp
    _ ≤ _ := by nlinarith [mul_le_mul_of_nonneg_right hcard (mul_nonneg hm hε)]

theorem threshold_transfer (L B old new : R) (hL : 0<L)
    (herr : |new-old|≤1/(8*L)) (hgap : old≥B ∨ old≤B-1/L) :
    old≥B ↔ new≥B-1/(2*L) := by
  have h8 : 0<1/(8*L) := by positivity
  have h2 : 1/(2*L)=4*(1/(8*L)) := by field_simp; ring
  have h1 : 1/L=8*(1/(8*L)) := by field_simp
  rw [abs_le] at herr
  rw [h2]
  rcases hgap with h|h
  · constructor <;> intro hh <;> linarith
  · rw [h1] at h
    constructor <;> intro hh <;> linarith

/- The six literal edge survivals, recursively evaluated from the single leaf. -/
def sixSurvivals (δ b : R) (selected : Bool) : R × R × R × R × R × R :=
  let leaf : R := if selected then 1 else 0
  let rs := δ*leaf
  let vs := u δ b*leaf
  let vr := δ*rs
  let tr := δ*rs
  let tv := 1-(1-vr)*(1-vs)
  (tv,tr,vr,vs,rs,leaf)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem selected_survivals (δ b : R) :
    sixSurvivals δ b true=(beta δ b,alpha δ,alpha δ,u δ b,δ,1) := by
  unfold sixSurvivals beta alpha
  simp
  constructor <;> (ring_nf <;> simp)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem unselected_survivals (δ b : R) :
    sixSurvivals δ b false=(0,0,0,0,0,0) := by simp [sixSurvivals]

inductive Outtree (ι : Type*) where
  | leaf : ι → Outtree ι
  | branch : Outtree ι → Outtree ι → Outtree ι

def Outtree.labels : Outtree ι → List ι
  | .leaf i => [i]
  | .branch l r => l.labels++r.labels

def Outtree.survival (b : ι→R) (S : Finset ι) : Outtree ι → R
  | .leaf i => if i∈S then 1-b i else 0
  | .branch l r => 1-(1-l.survival b S)*(1-r.survival b S)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem outtree_failure (b : ι→R) (S : Finset ι) (t : Outtree ι) :
    1-t.survival b S=(t.labels.map (fun i => if i∈S then b i else 1)).prod := by
  induction t with
  | leaf i => by_cases h : i∈S <;> simp [Outtree.survival,Outtree.labels,h]
  | branch l r hl hr =>
    simp only [Outtree.survival, Outtree.labels, List.map_append, List.prod_append]
    rw [←hl,←hr]
    ring

end NetworkPDFormal
#print axioms NetworkPDFormal.probabilities
#print axioms NetworkPDFormal.stem_survival
#print axioms NetworkPDFormal.local_bounds
#print axioms NetworkPDFormal.internal_identity
#print axioms NetworkPDFormal.calibrated
#print axioms NetworkPDFormal.exact_penalty
#print axioms NetworkPDFormal.forced_leaf
#print axioms NetworkPDFormal.uniform_perturbation
#print axioms NetworkPDFormal.threshold_transfer
#print axioms NetworkPDFormal.selected_survivals
#print axioms NetworkPDFormal.unselected_survivals
#print axioms NetworkPDFormal.outtree_failure
