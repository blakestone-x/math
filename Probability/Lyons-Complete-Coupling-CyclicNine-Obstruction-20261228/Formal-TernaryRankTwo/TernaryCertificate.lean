import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Data.List.GetD
import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

set_option maxHeartbeats 1000000

namespace TernaryCoupling
noncomputable section
open Finset

abbrev Point := ZMod 3×ZMod 3

def point (n : ℕ) : Point := ((n%3:ℕ),(n/3:ℕ))

def index (v : Point) : ℕ := v.1.val+3*v.2.val

def dotP (x y : Point) : ZMod 3 := x.1*y.1+x.2*y.2

def dot (a b : ℕ) : ZMod 3 := dotP (point a) (point b)

def pairOK (i j x y : ℕ) : Bool :=
  decide (dotP (point i-point j) (point x-point y)≠0)

def extend (p : List ℕ) : List (List ℕ) :=
  ((List.range 9).filter (fun x => !p.contains x &&
    (List.range p.length).all (fun j=>pairOK p.length j x (p.getD j 0)))).map
      (fun x=>p++[x])

def gen : ℕ→List (List ℕ)
  | 0 => [[0]]
  | n+1 => (gen n).flatMap extend

def prefList (f : ℕ→ℕ) (n : ℕ) : List ℕ := (List.range n).map f

theorem prefix_succ (f : ℕ→ℕ) (n : ℕ) : prefList f (n+1)=prefList f n++[f n] := by
  simp [prefList,List.range_succ]

theorem prefix_length (f : ℕ→ℕ) (n : ℕ) : (prefList f n).length=n := by simp [prefList]

theorem prefix_getD (f : ℕ→ℕ) (n j : ℕ) (hj : j<n) : (prefList f n).getD j 0=f j := by
  simp [prefList,List.getD_eq_getElem?_getD,hj]

theorem gen_complete (f : ℕ→ℕ) (hf0 : f 0=0) (n : ℕ)
    (hb : ∀ i≤n,f i<9) (hinj : ∀ i j, i<j → j≤n → f i≠f j)
    (hp : ∀ i j, i<j → j≤n → pairOK j i (f j) (f i)=true) :
    prefList f (n+1)∈gen n := by
  induction n with
  | zero => simp [prefList,gen,hf0,List.range_succ]
  | succ n ih =>
    have hh := ih (fun i hi=>hb i (by omega)) (fun i j hij hj=>hinj i j hij (by omega))
      (fun i j hij hj=>hp i j hij (by omega))
    rw [gen]
    apply List.mem_flatMap.mpr
    refine ⟨prefList f (n+1),hh,?_⟩
    unfold extend
    apply List.mem_map.mpr
    refine ⟨f (n+1),?_,?_⟩
    · rw [List.mem_filter]
      refine ⟨List.mem_range.mpr (hb _ le_rfl),?_⟩
      rw [Bool.and_eq_true]
      constructor
      · have hn : (prefList f (n+1)).contains (f (n+1))≠true := by
          intro h
          have hm := List.contains_iff_mem.mp h
          rw [prefList,List.mem_map] at hm
          obtain ⟨j,hj,he⟩ := hm
          have hj' := List.mem_range.mp hj
          exact hinj j (n+1) hj' le_rfl he
        cases hh : (prefList f (n+1)).contains (f (n+1))
        · rfl
        · exact False.elim (hn hh)
      · apply List.all_eq_true.mpr
        intro j hj
        rw [prefix_length]
        rw [prefix_length] at hj
        have hj' := List.mem_range.mp hj
        rw [prefix_getD f (n+1) j hj']
        exact hp j (n+1) hj' le_rfl
    · exact (prefix_succ f (n+1)).symm

def exponent (J X : List ℕ) (σ : Equiv.Perm (Fin 4)) : ZMod 3 :=
  ∑ i : Fin 4,dot (X.getD (σ i).val 0) (J.getD i.val 0)

def coeff (J X : List ℕ) (k : ZMod 3) : ℤ :=
  ∑ σ : Equiv.Perm (Fin 4), if exponent J X σ=k then (↑(Equiv.Perm.sign σ):ℤ) else 0

def zeroMinor (J X : List ℕ) : Bool :=
  decide (coeff J X 0=coeff J X 1 ∧ coeff J X 1=coeff J X 2)

def imageList (p J : List ℕ) : List ℕ := J.map (fun i=>p.getD i 0)

abbrev Row := List ℕ×List (List ℕ)

def certificate : List Row := [
([0,1,2,3,4,5,6,7,8],[[0,1,3,5],[0,1,3,7],[0,1,4,5],[0,1,4,6]]),
([0,1,2,3,8,7,6,5,4],[[1,2,4,8],[1,2,5,7],[3,4,6,8],[3,5,6,7]]),
([0,1,2,7,6,5,4,3,8],[[0,1,3,7],[0,1,4,6],[3,5,7,8],[4,5,6,8]]),
([0,1,2,7,8,6,5,3,4],[[0,1,3,7],[0,1,4,5],[0,1,6,8],[0,2,3,4]]),
([0,1,2,8,4,6,5,7,3],[[0,2,3,8],[0,2,5,6],[3,4,7,8],[4,5,6,7]]),
([0,1,2,8,6,7,4,5,3],[[0,1,3,5],[0,1,4,6],[0,1,7,8],[0,2,3,8]]),
([0,1,5,3,4,2,7,6,8],[[0,2,4,5],[0,4,6,7],[1,2,3,5],[1,3,6,7]]),
([0,1,5,4,8,6,7,3,2],[[0,1,4,5],[0,2,3,5],[1,4,6,8],[2,3,6,8]]),
([0,1,5,8,3,7,4,6,2],[[0,1,3,5],[0,3,7,8],[1,2,4,5],[2,4,7,8]]),
([0,1,8,4,3,5,6,7,2],[[0,2,7,8],[0,3,4,7],[1,2,6,8],[1,3,4,6]]),
([0,1,8,4,6,2,7,5,3],[[0,1,7,8],[0,2,6,8],[1,3,5,7],[2,3,5,6]]),
([0,1,8,7,3,2,5,6,4],[[0,1,6,8],[0,4,5,6],[1,2,7,8],[2,4,5,7]]),
([0,2,1,4,3,5,8,7,6],[[0,1,3,5],[0,1,4,6],[0,1,7,8],[0,2,3,8]]),
([0,2,1,4,8,3,7,5,6],[[0,2,3,8],[0,2,5,6],[3,4,7,8],[4,5,6,7]]),
([0,2,1,5,3,7,8,6,4],[[0,1,3,7],[0,1,4,6],[3,5,7,8],[4,5,6,8]]),
([0,2,1,5,4,3,7,6,8],[[0,1,3,7],[0,1,4,5],[0,1,6,8],[0,2,3,4]]),
([0,2,1,6,4,5,3,7,8],[[1,2,4,8],[1,2,5,7],[3,4,6,8],[3,5,6,7]]),
([0,2,1,6,8,7,3,5,4],[[0,1,3,5],[0,1,3,7],[0,1,4,5],[0,1,4,6]]),
([0,2,4,5,6,1,7,3,8],[[0,1,6,8],[0,4,5,6],[1,2,7,8],[2,4,5,7]]),
([0,2,4,8,3,1,5,7,6],[[0,1,7,8],[0,2,6,8],[1,3,5,7],[2,3,5,6]]),
([0,2,4,8,6,7,3,5,1],[[0,2,7,8],[0,3,4,7],[1,2,6,8],[1,3,4,6]]),
([0,2,7,4,6,5,8,3,1],[[0,1,3,5],[0,3,7,8],[1,2,4,5],[2,4,7,8]]),
([0,2,7,6,8,1,5,3,4],[[0,2,4,5],[0,4,6,7],[1,2,3,5],[1,3,6,7]]),
([0,2,7,8,4,3,5,6,1],[[0,1,4,5],[0,2,3,5],[1,4,6,8],[2,3,6,8]]),
([0,4,2,3,1,5,8,7,6],[[0,1,4,5],[0,5,6,8],[1,2,3,4],[2,3,6,8]]),
([0,4,2,5,6,7,8,1,3],[[0,1,3,4],[0,2,4,5],[1,3,6,7],[2,5,6,7]]),
([0,4,2,7,8,3,5,1,6],[[0,2,3,4],[0,3,7,8],[1,2,4,5],[1,5,7,8]]),
([0,4,5,3,2,7,8,6,1],[[0,2,6,8],[0,3,5,8],[1,2,6,7],[1,3,5,7]]),
([0,4,5,3,8,1,7,2,6],[[0,1,6,7],[0,3,4,7],[1,2,6,8],[2,3,4,8]]),
([0,4,5,6,8,7,3,1,2],[[0,1,6,8],[0,2,6,7],[1,4,5,8],[2,4,5,7]]),
([0,4,8,5,1,3,7,6,2],[[1,2,3,6],[1,2,4,8],[3,5,6,7],[4,5,7,8]]),
([0,4,8,5,6,1,7,2,3],[[0,1,3,4],[0,1,5,8],[0,1,6,7],[0,2,3,5]]),
([0,4,8,6,1,5,3,7,2],[[0,1,3,7],[0,1,4,5],[0,1,6,8],[0,2,3,4]]),
([0,4,8,6,2,1,5,7,3],[[0,1,3,7],[0,1,5,8],[3,4,6,7],[4,5,6,8]]),
([0,4,8,7,2,3,5,6,1],[[0,1,3,4],[0,1,3,7],[0,1,4,5],[0,1,5,8]]),
([0,4,8,7,6,5,3,2,1],[[0,2,4,7],[0,2,5,6],[3,4,7,8],[3,5,6,8]]),
([0,5,1,4,2,6,8,7,3],[[0,2,6,7],[0,4,5,6],[1,2,7,8],[1,4,5,8]]),
([0,5,1,7,2,3,4,6,8],[[0,1,6,7],[0,2,7,8],[1,3,4,6],[2,3,4,8]]),
([0,5,1,7,8,6,3,2,4],[[0,1,7,8],[0,3,5,8],[1,2,6,7],[2,3,5,6]]),
([0,5,4,3,2,1,6,7,8],[[0,1,3,5],[0,2,3,4],[1,5,7,8],[2,4,7,8]]),
([0,5,4,7,6,2,3,1,8],[[0,2,3,5],[0,5,6,8],[1,2,3,4],[1,4,6,8]]),
([0,5,4,8,1,6,3,7,2],[[0,1,3,4],[0,4,6,7],[1,2,3,5],[2,5,6,7]]),
([0,5,7,3,1,2,8,6,4],[[0,2,3,8],[0,2,4,7],[3,5,6,8],[4,5,6,7]]),
([0,5,7,3,8,1,6,2,4],[[0,1,3,5],[0,1,4,6],[0,1,7,8],[0,2,3,8]]),
([0,5,7,4,6,2,8,1,3],[[0,1,3,4],[0,1,3,5],[0,1,4,6],[0,1,5,8]]),
([0,5,7,4,8,3,6,1,2],[[0,1,4,6],[0,1,5,8],[3,4,6,7],[3,5,7,8]]),
([0,5,7,8,1,3,4,6,2],[[0,1,3,4],[0,1,5,8],[0,1,6,7],[0,2,3,5]]),
([0,5,7,8,6,1,4,2,3],[[1,2,3,6],[1,2,5,7],[3,4,6,8],[4,5,7,8]]),
([0,7,2,5,1,6,8,3,4],[[0,1,6,7],[0,2,7,8],[1,3,4,6],[2,3,4,8]]),
([0,7,2,5,4,3,6,1,8],[[0,1,7,8],[0,3,5,8],[1,2,6,7],[2,3,5,6]]),
([0,7,2,8,1,3,4,5,6],[[0,2,6,7],[0,4,5,6],[1,2,7,8],[1,4,5,8]]),
([0,7,5,4,2,6,8,3,1],[[0,1,3,4],[0,1,5,8],[0,1,6,7],[0,2,3,5]]),
([0,7,5,4,3,2,8,1,6],[[1,2,3,6],[1,2,5,7],[3,4,6,8],[4,5,7,8]]),
([0,7,5,6,2,1,4,3,8],[[0,2,3,8],[0,2,4,7],[3,5,6,8],[4,5,6,7]]),
([0,7,5,6,4,2,3,1,8],[[0,1,3,5],[0,1,4,6],[0,1,7,8],[0,2,3,8]]),
([0,7,5,8,3,1,4,2,6],[[0,1,3,4],[0,1,3,5],[0,1,4,6],[0,1,5,8]]),
([0,7,5,8,4,6,3,2,1],[[0,1,4,6],[0,1,5,8],[3,4,6,7],[3,5,7,8]]),
([0,7,8,4,2,3,6,5,1],[[0,1,3,4],[0,4,6,7],[1,2,3,5],[2,5,6,7]]),
([0,7,8,5,3,1,6,2,4],[[0,2,3,5],[0,5,6,8],[1,2,3,4],[1,4,6,8]]),
([0,7,8,6,1,2,3,5,4],[[0,1,3,5],[0,2,3,4],[1,5,7,8],[2,4,7,8]]),
([0,8,1,5,4,6,7,2,3],[[0,2,3,4],[0,3,7,8],[1,2,4,5],[1,5,7,8]]),
([0,8,1,6,2,7,4,5,3],[[0,1,4,5],[0,5,6,8],[1,2,3,4],[2,3,6,8]]),
([0,8,1,7,3,5,4,2,6],[[0,1,3,4],[0,2,4,5],[1,3,6,7],[2,5,6,7]]),
([0,8,4,3,1,2,7,5,6],[[0,1,3,7],[0,1,5,8],[3,4,6,7],[4,5,6,8]]),
([0,8,4,3,2,7,6,5,1],[[0,1,3,7],[0,1,4,5],[0,1,6,8],[0,2,3,4]]),
([0,8,4,5,1,6,7,3,2],[[0,1,3,4],[0,1,3,7],[0,1,4,5],[0,1,5,8]]),
([0,8,4,5,3,7,6,1,2],[[0,2,4,7],[0,2,5,6],[3,4,7,8],[3,5,6,8]]),
([0,8,4,7,2,6,5,3,1],[[1,2,3,6],[1,2,4,8],[3,5,6,7],[4,5,7,8]]),
([0,8,4,7,3,2,5,1,6],[[0,1,3,4],[0,1,5,8],[0,1,6,7],[0,2,3,5]]),
([0,8,7,3,4,5,6,2,1],[[0,1,6,8],[0,2,6,7],[1,4,5,8],[2,4,5,7]]),
([0,8,7,6,1,5,4,3,2],[[0,2,6,8],[0,3,5,8],[1,2,6,7],[1,3,5,7]]),
([0,8,7,6,4,2,5,1,3],[[0,1,6,7],[0,3,4,7],[1,2,6,8],[2,3,4,8]])
]

def validRow (r : Row) : Bool :=
  decide (r.2.length=4 ∧ (r.2.map List.toFinset).Nodup) &&
  r.2.all (fun J=>decide (J.length=4 ∧ J.Nodup ∧ ∀ j∈J,j<9) && zeroMinor J (imageList r.1 J))

theorem certificate_cover : gen 8=certificate.map Prod.fst := by decide +kernel

theorem certificate_valid : certificate.all validRow=true := by decide +kernel

theorem four_zero_cert (f : ℕ→ℕ) (hf0 : f 0=0)
    (hb : ∀ i≤8,f i<9) (hinj : ∀ i j, i<j → j≤8 → f i≠f j)
    (hp : ∀ i j, i<j → j≤8 → pairOK j i (f j) (f i)=true) :
    ∃ W : List (List ℕ), W.length=4 ∧ (W.map List.toFinset).Nodup ∧
      ∀ J∈W,J.length=4 ∧ J.Nodup ∧ (∀ j∈J,j<9) ∧ zeroMinor J (J.map f)=true := by
  have hh := gen_complete f hf0 8 hb hinj hp
  rw [certificate_cover,List.mem_map] at hh
  obtain ⟨r,hr,hf⟩ := hh
  have hv := List.all_eq_true.mp certificate_valid r hr
  unfold validRow at hv
  rw [Bool.and_eq_true] at hv
  obtain ⟨hlen,hn⟩ := of_decide_eq_true hv.1
  refine ⟨r.2,hlen,hn,?_⟩
  intro J hJ
  have hj := List.all_eq_true.mp hv.2 J hJ
  rw [Bool.and_eq_true] at hj
  obtain ⟨hL,hN,hB⟩ := of_decide_eq_true hj.1
  have he : imageList r.1 J=J.map f := by
    rw [hf,imageList]
    apply List.map_congr_left
    intro j hj
    exact prefix_getD f 9 j (hB j hj)
  rw [he] at hj
  exact ⟨hL,hN,hB,hj.2⟩



end
end TernaryCoupling

#print axioms TernaryCoupling.prefix_succ
#print axioms TernaryCoupling.prefix_length
#print axioms TernaryCoupling.prefix_getD
#print axioms TernaryCoupling.gen_complete
#print axioms TernaryCoupling.certificate_cover
#print axioms TernaryCoupling.certificate_valid
#print axioms TernaryCoupling.four_zero_cert
