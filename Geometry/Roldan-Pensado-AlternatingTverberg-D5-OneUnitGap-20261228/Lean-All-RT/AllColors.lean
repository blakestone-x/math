import Extend

namespace TverbergD5
open Finset
open scoped BigOperators

def largeN (r t : ℕ) := (t+8)*r-4

def embedPos (r : ℕ) (i : ℕ) := r*(i/6)+(r-6+i%6)

theorem embed_bound {r t i : ℕ} (hr : 6 ≤ r) (hi : i < 44+6*t) :
    embedPos r i < largeN r t := by
  unfold embedPos largeN
  have hdiv : i/6 ≤ t+7 := by omega
  have hmod : i%6 < 6 := by omega
  by_cases he : i/6 = t+7
  · have hh : i%6 < 2 := by omega
    rw [he]
    have hmul : (t+8)*r = r*(t+7)+r := by ring
    rw [hmul]
    omega
  · have hlt : i/6+1 ≤ t+7 := by omega
    have hmul := Nat.mul_le_mul_left r hlt
    have hmul' : (t+8)*r = r*(t+7)+r := by ring
    rw [hmul']
    rw [Nat.mul_add] at hmul
    omega

def lastSix (r t : ℕ) (hr : 6 ≤ r) (i : Fin (44+6*t)) : Fin (largeN r t) :=
  ⟨embedPos r i.val,embed_bound hr i.isLt⟩

theorem lastSix_mono (r t : ℕ) (hr : 6 ≤ r) : StrictMono (lastSix r t hr) := by
  intro i j hij
  change embedPos r i.val < embedPos r j.val
  have hval : i.val<j.val := hij
  unfold embedPos
  have hd : i.val/6 ≤ j.val/6 := by omega
  by_cases he : i.val/6 = j.val/6
  · have hm : i.val%6 < j.val%6 := by omega
    rw [he]
    omega
  · have hb : i.val/6+1 ≤ j.val/6 := by omega
    have hh := Nat.mul_le_mul_left r hb
    rw [Nat.mul_add] at hh
    have hm : i.val%6 < 6 := by omega
    omega

theorem lastSix_color (r t : ℕ) (hr : 6 ≤ r) (i : Fin (44+6*t)) :
    (lastSix r t hr i).val % r = r-6+i.val%6 := by
  change (r*(i.val/6)+(r-6+i.val%6)) % r = _
  rw [Nat.mul_add_mod_self_left,Nat.mod_eq_of_lt (by have := Nat.mod_lt i.val (by decide : 0<6); omega)]

theorem lastSix_surj (r t : ℕ) (hr : 6 ≤ r) (v : Fin (largeN r t))
    (hv : r-6 ≤ v.val%r) : ∃ i, lastSix r t hr i = v := by
  have hpos : 0 < r := by omega
  have hm := Nat.mod_lt v.val hpos
  have hd := Nat.mod_add_div v.val r
  have hN := v.isLt
  unfold largeN at hN
  have hblock : v.val/r ≤ t+7 := by
    by_contra hn
    have hle : t+8 ≤ v.val/r := by omega
    have hh := Nat.mul_le_mul_left r hle
    rw [Nat.mul_comm r (t+8)] at hh
    omega
  have hlast : v.val/r = t+7 → v.val%r < r-4 := by
    intro he
    rw [he] at hd
    have heq : (t+8)*r = r*(t+7)+r := by ring
    omega
  have hi : 6*(v.val/r)+(v.val%r-(r-6)) < 44+6*t := by
    by_cases he : v.val/r = t+7
    · have hh := hlast he
      omega
    · omega
  let i : Fin (44+6*t) := ⟨6*(v.val/r)+(v.val%r-(r-6)),hi⟩
  refine ⟨i,?_⟩
  apply Fin.ext
  change embedPos r (6*(v.val/r)+(v.val%r-(r-6))) = v.val
  unfold embedPos
  have he : v.val%r-(r-6) < 6 := by omega
  rw [Nat.mul_comm 6 (v.val/r),Nat.mul_add_mod_self_right,Nat.mod_eq_of_lt he]
  have hdiv : ((v.val/r)*6+(v.val%r-(r-6)))/6 = v.val/r := by omega
  rw [hdiv]
  omega

def altR {r n : ℕ} (hr : 0<r) (i : Fin n) : Fin r :=
  ⟨i.val%r,Nat.mod_lt _ hr⟩

def highColor (r : ℕ) (hr : 6 ≤ r) (j : Fin 6) : Fin r :=
  ⟨r-6+j.val,by have := j.isLt; omega⟩

theorem lastSix_color_exact (r t : ℕ) (hr : 6 ≤ r) (i : Fin (44+6*t)) :
    altR (r:=r) (by omega) (lastSix r t hr i) = highColor r hr (altColor i) := by
  apply Fin.ext
  exact lastSix_color r t hr i

theorem highColor_inj (r : ℕ) (hr : 6 ≤ r) : Function.Injective (highColor r hr) := by
  intro i j h
  apply Fin.ext
  have hh := congrArg Fin.val h
  simp [highColor] at hh
  exact hh

theorem generic_orientation {n : ℕ} (p : Fin n → ℝ) (hp : StrictMono p)
    (f : Fin 6 → Fin n) (hf : StrictMono f) : 0 < Matrix.det (Matrix.vandermonde (p ∘ f)) := by
  rw [Matrix.det_vandermonde]
  apply prod_pos
  intro j hj
  apply prod_pos
  intro i hi
  have hij : j < i := by simpa using hi
  exact sub_pos.mpr (hp (hf hij))

theorem all_r_t (r t : ℕ) (hr : 6 ≤ r) :
    ∃ p : Fin (largeN r t) → ℝ, ∃ D : Finset (Fin (largeN r t)),
      D.card=t ∧ StrictMono p ∧
      (∀ f : Fin 6 → Fin (largeN r t), StrictMono f → 0 < Matrix.det (Matrix.vandermonde (p ∘ f))) ∧
      ¬ ∃ x : Fin 5 → ℝ, ∀ j : Fin r, x ∈ convexHull ℝ {v | ∃ i : Fin (largeN r t),
        i ∉ D ∧ altR (by omega : 0<r) i=j ∧ v=gamma (p i)} := by
  classical
  obtain ⟨p,D,hD,hp,hno⟩ := all_tolerance_six t
  let e := lastSix r t hr
  have he := lastSix_mono r t hr
  obtain ⟨p',hp',hpe⟩ := ordered_embedding_extension e he p hp
  let D' := D.image e
  have hcard : D'.card=t := by rw [card_image_of_injective _ he.injective,hD]
  refine ⟨p',D',hcard,hp',generic_orientation p' hp',?_⟩
  rintro ⟨x,hx⟩
  apply hno
  refine ⟨x,?_⟩
  intro j
  apply convexHull_mono _ (hx (highColor r hr j))
  rintro v ⟨i,hi,hij,rfl⟩
  have hhigh : r-6 ≤ i.val%r := by
    have hh := congrArg Fin.val hij
    simp [altR,highColor] at hh
    omega
  obtain ⟨k,hk⟩ := lastSix_surj r t hr i hhigh
  change e k=i at hk
  refine ⟨k,?_,?_,?_⟩
  · intro hkD
    exact hi (mem_image.mpr ⟨k,hkD,hk⟩)
  · apply highColor_inj r hr
    have hcol := lastSix_color_exact r t hr k
    change altR (by omega : 0<r) (e k) = _ at hcol
    rw [hk] at hcol
    exact hcol.symm.trans hij
  · rw [←hk,hpe]

#print axioms largeN
#print axioms embedPos
#print axioms embed_bound
#print axioms lastSix
#print axioms lastSix_mono
#print axioms lastSix_color
#print axioms lastSix_surj
#print axioms altR
#print axioms highColor
#print axioms lastSix_color_exact
#print axioms highColor_inj
#print axioms generic_orientation
#print axioms all_r_t

end TverbergD5
