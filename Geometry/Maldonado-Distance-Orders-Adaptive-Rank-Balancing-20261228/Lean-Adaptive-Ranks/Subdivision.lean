import Perturb
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod

namespace RankBalance

abbrev SubdivVertex (B : Type*) (k K : ℕ) := B ⊕ (Fin k × Fin (K-1))

def pathVertex {B : Type*} {k K : ℕ} (start finish : Fin k→B)
    (i : Fin k) (n : Fin (K+1)) : SubdivVertex B k K :=
  if h0 : n.val=0 then .inl (start i)
  else if hK : n.val=K then .inl (finish i)
  else .inr (i,⟨n.val-1,by have h := n.isLt; omega⟩)

def preliminary {B : Type*} {k K : ℕ} (pos : Fin k→ℕ→ℚ) : SubdivVertex B k K→ℚ
  | .inl _ => 0
  | .inr (i,j) => pos i (j.val+1)

theorem preliminary_path_vertex {B : Type*} {k K : ℕ} (start finish : Fin k→B)
    (pos : Fin k→ℕ→ℚ) (hclose : ∀ i,pos i 0=0 ∧ pos i K=0)
    (i : Fin k) (n : Fin (K+1)) :
    preliminary (B:=B) (K:=K) pos (pathVertex start finish i n)=pos i n.val := by
  unfold pathVertex
  split
  · rename_i h0
    simp [preliminary,h0,(hclose i).1]
  · split
    · rename_i hK
      simp [preliminary,hK,(hclose i).2]
    · rename_i h0 hK
      have hh : n.val-1+1=n.val := by omega
      simp [preliminary,hh]

-- Actual finite subdivided-graph line realization. Branch vertices are arbitrary
-- finite labels; internal vertices are pairwise disjoint by their (path,index)
-- tags. Each edge rank assignment is injective within a path. Strict global
-- comparisons are preserved; global rank distinctness may be imposed by caller.
theorem adaptive_subdivision_line {B : Type*} [Fintype B] [DecidableEq B]
    (k q : ℕ) (start finish : Fin k→B)
    (r : Fin k→Fin (256*k*q)→ℕ)
    (hk : 0<k) (hq : 4*k≤2^q)
    (hinj : ∀ i,Function.Injective (r i))
    (hb : ∀ i a,1≤r i a ∧ r i a≤k*(256*k*q)) :
    ∃ g : SubdivVertex B k (256*k*q)→ℚ, Function.Injective g ∧
    ∀ i j (a b : Fin (256*k*q)),r i a<r j b→
      (1:ℚ)/4 < |g (pathVertex start finish j b.succ)-g (pathVertex start finish j b.castSucc)| -
        |g (pathVertex start finish i a.succ)-g (pathVertex start finish i a.castSucc)| := by
  obtain ⟨ℓ,pos,hclose,hedge,hgap⟩ := simultaneous_line_paths k q r hk hq hinj hb
  let x : SubdivVertex B k (256*k*q)→ℚ := preliminary pos
  have hexact (i : Fin k) (a : Fin (256*k*q)) :
      |x (pathVertex start finish i a.succ)-x (pathVertex start finish i a.castSucc)|=ℓ i a := by
    change |preliminary pos (pathVertex start finish i a.succ)-
      preliminary pos (pathVertex start finish i a.castSucc)|=ℓ i a
    rw [preliminary_path_vertex start finish pos hclose,preliminary_path_vertex start finish pos hclose]
    exact (hedge i a).2
  obtain ⟨g,hg,_,hpert⟩ := finite_perturb_preserves_orders x
  refine ⟨g,hg,?_⟩
  intro i j a b hab
  apply hpert (pathVertex start finish i a.succ) (pathVertex start finish i a.castSucc)
    (pathVertex start finish j b.succ) (pathVertex start finish j b.castSucc)
  rw [hexact i a,hexact j b]
  exact hgap i j a b hab

-- Disjoint equal cycles are the special case start=finish at distinct
-- branch vertices indexed by i. Internal positions are actual cycle vertices.
theorem adaptive_cycles_line (k q : ℕ) (r : Fin k→Fin (256*k*q)→ℕ)
    (hk : 0<k) (hq : 4*k≤2^q) (hinj : ∀ i,Function.Injective (r i))
    (hb : ∀ i a,1≤r i a ∧ r i a≤k*(256*k*q)) :
    ∃ g : SubdivVertex (Fin k) k (256*k*q)→ℚ, Function.Injective g ∧
    ∀ i j (a b : Fin (256*k*q)),r i a<r j b→
      (1:ℚ)/4 < |g (pathVertex id id j b.succ)-g (pathVertex id id j b.castSucc)| -
        |g (pathVertex id id i a.succ)-g (pathVertex id id i a.castSucc)| :=
  adaptive_subdivision_line k q id id r hk hq hinj hb

end RankBalance

#print axioms RankBalance.SubdivVertex
#print axioms RankBalance.pathVertex
#print axioms RankBalance.preliminary
#print axioms RankBalance.preliminary_path_vertex
#print axioms RankBalance.adaptive_subdivision_line
#print axioms RankBalance.adaptive_cycles_line
