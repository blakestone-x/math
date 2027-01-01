import DegreeBound
namespace GraphicCarry
open Classical MvPolynomial
variable {ι R:Type*} [Finite ι] [CommSemiring R]
def nextCarry (p:ℕ) (c e:ι→ℕ) : ι→ℕ := fun i=>(c i+e i)/p
def carryMatches (p:ℕ) (c e z:ι→ℕ) : Prop := ∀ i,(c i+e i)%p=z i
def pathsFrom (p q:ℕ) (c:ι→ℕ) (es zs:List (ι→ℕ)) : Prop :=
  ∀ i,accepts p q (c i) (atCoord i es) (atCoord i zs)
omit [Finite ι] in theorem nextCarry_bound {p q:ℕ} (hp:2≤p) {c e:ι→ℕ}
    (hc:∀ i,c i≤q) (he:∀ i,e i≤q*(p-1)) :
    ∀ i,nextCarry p c e i≤q := by
  intro i
  apply Nat.div_le_of_le_mul
  calc
    c i+e i≤q+q*(p-1):=Nat.add_le_add (hc i) (he i)
    _=q*((p-1)+1):=by ring
    _=p*q:=by rw [Nat.sub_add_cancel (by omega :1≤p),Nat.mul_comm]
omit [Finite ι] in theorem pathsFrom_step {p q:ℕ} (hp:2≤p) {c e z:ι→ℕ} {es zs:List (ι→ℕ)}
    (hc:∀ i,c i≤q) (he:∀ i,e i≤q*(p-1)) (hz:∀ i,z i<p) :
    pathsFrom p q c (e::es) (z::zs) ↔
      carryMatches p c e z ∧ pathsFrom p q (nextCarry p c e) es zs := by
  constructor
  · intro h
    constructor
    · intro i
      obtain ⟨c',_,heq,_⟩:=h i
      rw [heq,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (hz i)]
    · intro i
      obtain ⟨c',_,heq,ht⟩:=h i
      have hdiv:nextCarry p c e i=c':=by
        unfold nextCarry
        rw [heq,Nat.add_mul_div_left _ _ (by omega :0<p),Nat.div_eq_of_lt (hz i),Nat.zero_add]
      rwa [hdiv]
  · rintro ⟨hm,ht⟩ i
    refine ⟨nextCarry p c e i,nextCarry_bound hp hc he i,?_,ht i⟩
    change c i+e i=z i+p*nextCarry p c e i
    rw [←hm i]
    exact (Nat.mod_add_div _ _).symm
noncomputable def weightedDP (p q:ℕ) : (ι→ℕ)→List (List ((ι→ℕ)×R))→List (ι→ℕ)→R
  | c,[],[] => if c=0 then 1 else 0
  | c,A::As,z::zs =>
      (A.map fun a=>if carryMatches p c a.1 z then a.2*weightedDP p q (nextCarry p c a.1) As zs else 0).sum
  | _,_,_ => 0
omit [Finite ι] in theorem weightedDP_exact {p q:ℕ} (hp:2≤p) (c:ι→ℕ) (hc:∀ i,c i≤q)
    (As:List (List ((ι→ℕ)×R))) (zs:List (ι→ℕ))
    (hlen:As.length=zs.length) (hA:∀ A∈As,∀ a∈A,∀ i,a.1 i≤q*(p-1))
    (hz:∀ z∈zs,∀ i,z i<p) :
    weightedDP p q c As zs =
      ((expansions As).map fun b=>if pathsFrom p q c b.1 zs then b.2 else 0).sum := by
  induction As generalizing c zs with
  | nil=>
    cases zs with
    | nil=>
      have h:pathsFrom p q c [] [] ↔ c=0 := by
        unfold pathsFrom atCoord
        simp only [List.map_nil,accepts]
        exact ⟨fun H=>funext H,fun H i=>congrFun H i⟩
      simp [weightedDP,expansions,h]
    | cons z zs=>simp at hlen
  | cons A As ih=>
    cases zs with
    | nil=>simp at hlen
    | cons z zs=>
      rw [weightedDP,expansions,sum_map_flatMap]
      congr 1
      apply List.map_congr_left
      intro a ha
      have he:=hA A (by simp) a ha
      simp only [List.map_map,Function.comp_def,pathsFrom_step hp hc he (hz z (by simp))]
      by_cases h:carryMatches p c a.1 z
      · simp only [h,true_and,if_true]
        rw [ih _ (nextCarry_bound hp hc he) _ (by simpa using hlen)
          (fun B hB=>hA B (by simp [hB])) (fun z' hz'=>hz z' (by simp [hz']))]
        rw [←sum_map_left_mul]
        congr 1
        apply List.map_congr_left
        intro b _
        split_ifs <;> simp
      · simp [h]
theorem graph_coefficient_DP (p q:ℕ) [Fact p.Prime] {E:Type*} [Fintype E] (ends:E→ι×ι) (A:List (E→ℕ)) (zs:List (ι→ℕ))
    (hlen:A.length=zs.length) (hz:∀ z∈zs,∀ i,z i<p)
    (hdeg:∀ i,(incident ends i).card≤q) (hdigit:∀ a∈A,∀ e,a e<p) :
    coeff (Finsupp.equivFunOnFinite.symm (vectorValue p zs)) (edgeProduct (p:=p) ends (vectorValue p A)) =
      weightedDP (R:=ZMod p) p q 0 (A.map fun a=>choices (edgeProduct (p:=p) ends a)) zs := by
  rw [graph_coefficient_carry_bounded ends q A zs hlen hz hdeg hdigit]
  rw [weightedDP_exact (Fact.out : Nat.Prime p).two_le _ (by simp) _ _ (by simpa using hlen) ?_ hz]
  · rfl
  · intro B hB b hb i
    obtain ⟨a,ha,rfl⟩:=List.mem_map.mp hB
    obtain ⟨e,he,rfl⟩:=List.mem_map.mp hb
    exact edge_digit_support_bound ends a q hdeg (hdigit a ha) (by simpa using he) i
end GraphicCarry

#print axioms GraphicCarry.nextCarry
#print axioms GraphicCarry.carryMatches
#print axioms GraphicCarry.pathsFrom
#print axioms GraphicCarry.nextCarry_bound
#print axioms GraphicCarry.pathsFrom_step
#print axioms GraphicCarry.weightedDP
#print axioms GraphicCarry.weightedDP_exact
#print axioms GraphicCarry.graph_coefficient_DP
