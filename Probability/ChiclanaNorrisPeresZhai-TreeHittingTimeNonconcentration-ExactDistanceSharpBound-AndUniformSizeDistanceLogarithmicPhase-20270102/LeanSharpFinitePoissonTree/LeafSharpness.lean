import LeafEnergy
noncomputable section
open scoped BigOperators
namespace TreeHit
open Finset
open SimpleGraph

theorem level_adj_step (G : SimpleGraph (LeafSpineVertex n b)) (hG:G=leafSpineGraph n b)
    (u v : LeafSpineVertex n b) (h:G.Adj u v) :
    level u≤level v+1 ∧ level v≤level u+1 := by
  subst G
  cases u with
  | inl i=>
    cases v with
    | inl j=>change i.val+1=j.val ∨ j.val+1=i.val at h; simp only [level]; omega
    | inr j=>change i.val=j.1.val+1 at h; simp [level,h]
  | inr i=>
    cases v with
    | inl j=>change j.val=i.1.val+1 at h; simp [level,h]
    | inr j=>exact False.elim h

theorem level_walk_bound {n : Nat} {b : Fin n→Nat} {u v : LeafSpineVertex n b}
    (p : (leafSpineGraph n b).Walk u v) : level v≤level u+p.length := by
  induction p with
  | nil=>simp
  | cons h p ih=>
    have hh :=(level_adj_step (leafSpineGraph n b) rfl _ _ h).2
    simp only [Walk.length_cons]
    omega

theorem leafSpine_distance (n : Nat) (b : Fin n→Nat) :
    (leafSpineGraph n b).dist (spineVertex n le_rfl) (spineVertex 0 (by omega))=n := by
  let G:=leafSpineGraph n b
  let x : LeafSpineVertex n b:=spineVertex n le_rfl
  let y : LeafSpineVertex n b:=spineVertex 0 (by omega)
  have hconn := leafSpine_connected n b
  obtain ⟨p,hp⟩:=hconn.exists_walk_length_eq_dist y x
  have hlow:=level_walk_bound p
  change n≤0+p.length at hlow
  rw [hp,zero_add] at hlow
  have hu (j : Nat) (hj:j≤n) : G.dist y (spineVertex j hj)≤j := by
    induction j with
    | zero=>simp [y]
    | succ j ih=>
      have ha:G.Adj (spineVertex j (by omega)) (spineVertex (j+1) hj) := by
        change j+1=j+1 ∨ j+1+1=j
        exact Or.inl rfl
      have hd:=dist_eq_one_iff_adj.mpr ha
      have ht:=hconn.dist_triangle (u:=y) (v:=spineVertex j (by omega)) (w:=spineVertex (j+1) hj)
      change G.dist y (spineVertex (j+1) hj)≤G.dist y (spineVertex j (by omega))+G.dist (spineVertex j (by omega)) (spineVertex (j+1) hj) at ht
      rw [hd] at ht
      exact ht.trans (Nat.add_le_add_right (ih (by omega)) 1)
  have he : G.dist y x=n := Nat.le_antisymm (hu n le_rfl) hlow
  change G.dist x y=n
  rw [SimpleGraph.dist_comm,he]

theorem sharpH_all_poisson (n k : Nat) (hk:0<k)
    (v : LeafSpineVertex n (leafProfile n k)) (hv:v≠spineVertex 0 (by omega)) :
    lap (leafWeight n (leafProfile n k)) (sharpH n k) v=deg (leafWeight n (leafProfile n k)) v := by
  cases v with
  | inl i=>
    have hi : i.val≠0 := by
      intro hh
      apply hv
      congr 1
      exact Fin.ext hh
    let j : Fin n:=⟨i.val-1,by omega⟩
    have he : (Sum.inl i : LeafSpineVertex n (leafProfile n k))=spineVertex (j.val+1) (by omega) := by
      congr 1
      apply Fin.ext
      dsimp [j]
      omega
    rw [he]
    exact sharpH_spine_poisson n k hk j
  | inr i=>
    exact sharpH_leaf_poisson n k i.1 i.2

theorem sharpG_all_poisson (n k : Nat)
    (v : LeafSpineVertex n (leafProfile n k)) (hv:v≠spineVertex 0 (by omega)) :
    lap (leafWeight n (leafProfile n k)) (sharpG n k) v=if v=spineVertex n le_rfl then 1 else 0 := by
  classical
  cases v with
  | inl i=>
    have hi : i.val≠0 := by
      intro hh
      apply hv
      congr 1
      exact Fin.ext hh
    let j : Fin n:=⟨i.val-1,by omega⟩
    have he : (Sum.inl i : LeafSpineVertex n (leafProfile n k))=spineVertex (j.val+1) (by omega) := by
      congr 1
      apply Fin.ext
      dsimp [j]
      omega
    rw [he,sharpG_spine_poisson]
    have hh : spineVertex (b:=leafProfile n k) (j.val+1) (by omega)=spineVertex n le_rfl ↔ j.val+1=n := by
      simp [spineVertex,Fin.ext_iff]
    by_cases hj:j.val+1=n
    · rw [if_pos hj,if_pos (hh.mpr hj)]
    · rw [if_neg hj,if_neg (fun he=>hj (hh.mp he))]
  | inr i=>
    rw [show (Sum.inr i : LeafSpineVertex n (leafProfile n k))=privateVertex i.1 i.2 by rfl,sharpG_leaf_poisson]
    simp [privateVertex,spineVertex]

theorem sharp_actual_profile (n : Nat) (hn:0<n) (ε : ℝ) (he:0<ε) :
    ∃ k : Nat, ∃ q : LeafSpineVertex n (leafProfile n k)→ℝ,
    let G:=leafSpineGraph n (leafProfile n k)
    let x : LeafSpineVertex n (leafProfile n k):=spineVertex n le_rfl
    let y : LeafSpineVertex n (leafProfile n k):=spineVertex 0 (by omega)
    G.IsTree ∧ G.dist x y=n ∧
    q y=0 ∧
    (∀ a≠y,lap (leafWeight n (leafProfile n k)) q a=
      2*deg (leafWeight n (leafProfile n k)) a*sharpH n k a-deg (leafWeight n (leafProfile n k)) a) ∧
    sharpH n k y=0 ∧ sharpG n k y=0 ∧ (∀ a,0≤sharpG n k a) ∧
    (∀ a≠y,lap (leafWeight n (leafProfile n k)) (sharpH n k) a=deg (leafWeight n (leafProfile n k)) a) ∧
    (∀ a≠y,lap (leafWeight n (leafProfile n k)) (sharpG n k) a=if a=x then 1 else 0) ∧
    0<q x-(sharpH n k x)^2+sharpH n k x ∧
    oddSum n-ε≤(sharpH n k x)^2/(q x-(sharpH n k x)^2+sharpH n k x) := by
  classical
  obtain ⟨k,hk,_,_,_,hr⟩:=sharp_profiles_approach n hn ε he
  let G:=leafSpineGraph n (leafProfile n k)
  let x : LeafSpineVertex n (leafProfile n k):=spineVertex n le_rfl
  let y : LeafSpineVertex n (leafProfile n k):=spineVertex 0 (by omega)
  let h:=sharpH n k
  let g:=sharpG n k
  let w:=leafWeight n (leafProfile n k)
  have hxy:x≠y := by
    intro hh
    have hh' := congrArg level hh
    change n=0 at hh'
    omega
  obtain ⟨q,hq,hqp⟩:=dirichlet_solution_exists G (leafSpine_connected n (leafProfile n k)) y
    (fun a=>2*deg w a*h a-deg w a)
  have hh : h y=0:=sharpH_boundary n k
  have hg : g y=0:=sharpG_boundary n k
  have hhp : ∀ a≠y,lap w h a=deg w a:=sharpH_all_poisson n k hk
  have hgp : ∀ a≠y,lap w g a=if a=x then 1 else 0:=sharpG_all_poisson n k
  have henergy := moment_energy w (graphWeight_symm G) g h q x y hxy hh hq hg hhp hqp hgp
  change q (spineVertex n le_rfl)-(sharpH n k (spineVertex n le_rfl))^2+sharpH n k (spineVertex n le_rfl)=energy (leafWeight n (leafProfile n k)) (sharpG n k) (sharpH n k) at henergy
  rw [sharpH_mean,sharp_energy_actual] at henergy
  refine ⟨k,q,leafSpine_isTree n _,leafSpine_distance n _,hq,hqp,hh,hg,sharpG_nonneg n k,hhp,hgp,?_,?_⟩
  · rw [sharpH_mean,henergy]
    exact sharpEnergy_positive n k hn hk
  · rw [sharpH_mean,henergy]
    exact hr

end TreeHit

#print axioms TreeHit.level_adj_step
#print axioms TreeHit.level_walk_bound
#print axioms TreeHit.leafSpine_distance
#print axioms TreeHit.sharpH_all_poisson
#print axioms TreeHit.sharpG_all_poisson
#print axioms TreeHit.sharp_actual_profile
