import RiisDirectCFFilterFormal
namespace RiisDirectCFSweep
/-- Closed exact integer intervals, carrying arbitrary payload. -/
structure Row (α : Type) where
  lower : Int
  upper : Int
  payload : α

def overlaps (a b : Row α) : Prop := a.lower≤b.upper ∧ b.lower≤a.upper

def ordered (rows : List (Row α)) : Prop := rows.Pairwise (fun a b=>a.lower≤b.lower)

/-- Enumerate only successors whose lower endpoint does not exceed a.upper.
    If rows are lower-endpoint sorted these contain every overlapping pair. -/
def candidates (a : Row α) (rows : List (Row α)) : List (Row α) :=
  rows.takeWhile (fun b=>decide (b.lower≤a.upper))

def sweptPairs : List (Row α) → List (Row α × Row α)
  | []=>[]
  | a::rows=>(candidates a rows).map (fun b=>(a,b))++sweptPairs rows

theorem mem_candidates_of_le (a b : Row α) (rows : List (Row α))
    (hs : ordered rows) (hb : b∈rows) (h : b.lower≤a.upper) :
    b∈candidates a rows := by
  induction rows with
  | nil=>simp at hb
  | cons c rows ih=>
    have hc:c.lower≤a.upper:=by
      rcases List.mem_cons.mp hb with rfl|hb
      · exact h
      · exact Int.le_trans ((List.pairwise_cons.mp hs).1 b hb) h
    simp only [candidates,List.takeWhile_cons,decide_eq_true hc,if_true,List.mem_cons]
    rcases List.mem_cons.mp hb with rfl|hb
    · exact Or.inl rfl
    · exact Or.inr (ih (List.pairwise_cons.mp hs).2 hb)

theorem sweep_complete (rows : List (Row α)) (hs : ordered rows) (a b : Row α)
    (ha:a∈rows) (hb:b∈rows) (hne:a≠b) (h : overlaps a b) :
    (a,b)∈sweptPairs rows ∨ (b,a)∈sweptPairs rows := by
  induction rows with
  | nil=>simp at ha
  | cons c rows ih=>
    rw [sweptPairs]
    rcases List.mem_cons.mp ha with rfl|hTa
    · rcases List.mem_cons.mp hb with rfl|hb
      · exact False.elim (hne rfl)
      · exact Or.inl (List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨b,mem_candidates_of_le a b rows (List.pairwise_cons.mp hs).2 hb h.2,rfl⟩)))
    · rcases List.mem_cons.mp hb with rfl|hb
      · exact Or.inr (List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨a,mem_candidates_of_le b a rows (List.pairwise_cons.mp hs).2 hTa h.1,rfl⟩)))
      · rcases ih (List.pairwise_cons.mp hs).2 hTa hb with E|E
        · exact Or.inl (List.mem_append.mpr (Or.inr E))
        · exact Or.inr (List.mem_append.mpr (Or.inr E))

theorem sweep_check_sound (rows : List (Row α)) (hs : ordered rows) (good : Row α→Row α→Bool)
    (sym : ∀ a b,good a b=true → good b a=true)
    (check : (sweptPairs rows).all (fun ab=>good ab.1 ab.2)=true)
    (a b : Row α) (ha:a∈rows) (hb:b∈rows) (hne:a≠b) (h:overlaps a b) :
    good a b=true := by
  rcases sweep_complete rows hs a b ha hb hne h with H|H
  · exact List.all_eq_true.mp check _ H
  · exact sym _ _ (List.all_eq_true.mp check _ H)
end RiisDirectCFSweep
#print axioms RiisDirectCFSweep.sweep_complete
#print axioms RiisDirectCFSweep.sweep_check_sound
namespace RiisDirectCFSweep
open RiisDirectCFFilter

def center (D Q a:Int):Int:=(Q*a)%D

theorem near_centers (D Q B a b h:Int) (hD:0<D) (hB:B<D)
    (H:-B<Q*(a-b)-h*D ∧ Q*(a-b)-h*D<B):
    ∃ j:Int,(-1≤j ∧ j≤1) ∧ -B<center D Q a-(center D Q b+j*D) ∧ center D Q a-(center D Q b+j*D)<B:=by
  let ca:=center D Q a
  let cb:=center D Q b
  let qa:=Q*a/D
  let qb:=Q*b/D
  let j:=h-qa+qb
  have EA:=Int.emod_add_ediv (Q*a) D
  have EB:=Int.emod_add_ediv (Q*b) D
  rw [Int.mul_comm D] at EA EB
  change ca+qa*D=Q*a at EA
  change cb+qb*D=Q*b at EB
  have Hca:0≤ca ∧ ca<D:=⟨Int.emod_nonneg _ (b:=D) (by omega),Int.emod_lt_of_pos _ hD⟩
  have Hcb:0≤cb ∧ cb<D:=⟨Int.emod_nonneg _ (b:=D) (by omega),Int.emod_lt_of_pos _ hD⟩
  have Eq:Q*(a-b)-h*D=ca-(cb+j*D):=by
    unfold j
    rw [Int.mul_sub,Int.add_mul,Int.sub_mul]
    omega
  rw [Eq] at H
  refine ⟨j,⟨?_,?_⟩,H.1,H.2⟩
  · by_cases K:-1≤j
    · exact K
    · have F:=Int.mul_le_mul_of_nonneg_right (show j≤-2 by omega) (show 0≤D by omega)
      omega
  · by_cases K:j≤1
    · exact K
    · have F:=Int.mul_le_mul_of_nonneg_right (show 2≤j by omega) (show 0≤D by omega)
      omega

/-- Every transformed cross pair whose circular spacing is within the
    CF margin produces overlapping tagged rows. The right side is copied
    at offsets -D, 0, D; this covers wrap-around without extra assumptions. -/
def cfRow (D Q H:Int) (side:Bool) (a j:Int):Row (Bool×Int):=
  let c:=center D Q a+j*D
  ⟨c,c+H,(side,a)⟩
def rawRows (D Q H:Int) (A B:List Int):List (Row (Bool×Int)):=
  (A.map fun a=>cfRow D Q H false a 0)++(B.flatMap fun b=>[cfRow D Q H true b (-1),cfRow D Q H true b 0,cfRow D Q H true b 1])
def mergeFuel {α : Type} (le : α→α→Bool) : Nat → List α → List α → List α
  | 0,xs,ys=>xs++ys
  | f+1,[],ys=>ys
  | f+1,xs,[]=>xs
  | f+1,x::xs,y::ys=>if le x y then x::mergeFuel le f xs (y::ys)
      else y::mergeFuel le f (x::xs) ys

theorem mergeFuel_eq {α : Type} (le : α→α→Bool) (f : Nat) (xs ys : List α)
    (hf:xs.length+ys.length≤f) : mergeFuel le f xs ys=List.merge xs ys le := by
  induction f generalizing xs ys with
  | zero=>
    have hx:xs=[]:=List.length_eq_zero_iff.mp (by omega)
    have hy:ys=[]:=List.length_eq_zero_iff.mp (by omega)
    subst xs;subst ys;simp [mergeFuel,List.merge]
  | succ f ih=>
    cases xs with
    | nil=>simp [mergeFuel]
    | cons x xs=>
      cases ys with
      | nil=>simp [mergeFuel]
      | cons y ys=>
        simp only [mergeFuel,List.merge]
        split <;> congr 1 <;> apply ih <;> simp_all <;> omega

def rowLE (a b:Row (Bool×Int)):Bool:=decide (a.lower≤b.lower)
def sortFuel : Nat → List (Row (Bool×Int))→List (Row (Bool×Int))
  | 0,R=>R.mergeSort rowLE
  | f+1,[]=>[]
  | f+1,[a]=>[a]
  | f+1,a::b::R=>
    let S:=a::b::R
    let m:=S.length/2
    let L:=sortFuel f (S.take m)
    let U:=sortFuel f (S.drop m)
    mergeFuel rowLE (L.length+U.length) L U

theorem sortFuel_perm (f:Nat) (R:List (Row (Bool×Int))) : (sortFuel f R).Perm R := by
  induction f generalizing R with
  | zero=>exact List.mergeSort_perm _ _
  | succ f ih=>
    cases R with
    | nil=>simp [sortFuel]
    | cons a R=>
      cases R with
      | nil=>simp [sortFuel]
      | cons b R=>
        simp only [sortFuel]
        rw [mergeFuel_eq _ _ _ _ (Nat.le_refl _)]
        exact (List.merge_perm_append _).trans (((ih _).append (ih _)).trans (List.Perm.of_eq (List.take_append_drop _ _)))

theorem rowLE_trans : ∀ a b c:Row (Bool×Int),rowLE a b=true→rowLE b c=true→rowLE a c=true:=by
  intro a b c E F
  exact decide_eq_true (Int.le_trans (of_decide_eq_true E) (of_decide_eq_true F))
theorem rowLE_total : ∀ a b:Row (Bool×Int),rowLE a b || rowLE b a:=by
  intro a b
  unfold rowLE
  by_cases E:a.lower≤b.lower
  · simp [E]
  · simp [E,show b.lower≤a.lower by omega]

theorem sortFuel_bool_ordered (f:Nat) (R:List (Row (Bool×Int))):(sortFuel f R).Pairwise (fun a b=>rowLE a b=true):=by
  induction f generalizing R with
  | zero=>exact List.sorted_mergeSort rowLE_trans rowLE_total _
  | succ f ih=>
    cases R with
    | nil=>simp [sortFuel]
    | cons a R=>
      cases R with
      | nil=>simp [sortFuel]
      | cons b R=>
        simp only [sortFuel]
        rw [mergeFuel_eq _ _ _ _ (Nat.le_refl _)]
        exact List.sorted_merge rowLE_trans rowLE_total _ _ (ih _) (ih _)

def sortedRows (D Q H:Int) (A B:List Int):List (Row (Bool×Int)):=
  sortFuel 18 (rawRows D Q H A B)

theorem sortedRows_ordered (D Q H:Int) (A B:List Int):ordered (sortedRows D Q H A B):=by
  unfold ordered sortedRows
  exact (sortFuel_bool_ordered _ _).imp (fun E=>of_decide_eq_true E)

def crossGood (D Q P U AF M g:Int) (a b:Row (Bool×Int)):Bool:=
  if a.payload.1=b.payload.1 then true
  else if a.payload.1 then checkedPair D Q P U AF M g b.payload.2 a.payload.2
  else checkedPair D Q P U AF M g a.payload.2 b.payload.2

theorem crossGood_symm (D Q P U AF M g:Int) (a b:Row (Bool×Int)) (H:crossGood D Q P U AF M g a b=true):
    crossGood D Q P U AF M g b a=true:=by
  cases A:a.payload.1 <;> cases B:b.payload.1 <;> simp [crossGood,A,B] at H ⊢ <;> assumption

/-- Main exact finite filter theorem. Checking one sorted interval sweep
    and the at most four modular candidates of each surviving pair proves
    the global circular distance bound for every signed shift. -/
theorem filtered_circle_sound (D Q P U T AF M g:Int) (A B:List Int)
    (hD:0<D) (hM:0≤M) (hQ:2*M<Q) (hQ1:1<Q)
    (hB:bound D Q P AF M g<D) (HI:P*U=1+T*Q)
    (Check:(sweptPairs (sortedRows D Q (bound D Q P AF M g) A B)).all
      (fun ab=>crossGood D Q P U AF M g ab.1 ab.2)=true)
    (a b m:Int) (ha:a∈A) (hb:b∈B) (hm:-M≤m ∧ m≤M) (hne:m≠0 ∨ a≠b):
    g≤min ((m*AF+a-b)%D) (D-(m*AF+a-b)%D):=by
  by_cases K:g≤min ((m*AF+a-b)%D) (D-(m*AF+a-b)%D)
  · exact K
  exfalso
  let x:=m*AF+a-b
  let r:=x%D
  let k:=x/D
  let H:=bound D Q P AF M g
  have hr:0≤r ∧ r<D:=⟨Int.emod_nonneg _ (b:=D) (by omega),Int.emod_lt_of_pos _ hD⟩
  have Eq:=Int.emod_add_ediv x D
  rw [Int.mul_comm D] at Eq
  change r+k*D=x at Eq
  have K':r<g ∨ D-r<g:=by change ¬g≤min r (D-r) at K;omega
  have HK:∃ j:Int,-g<x-j*D ∧ x-j*D<g:=by
    rcases K' with E|E
    · exact ⟨k,by omega,by omega⟩
    · refine ⟨k+1,?_,?_⟩ <;> rw [Int.add_mul,Int.one_mul] <;> omega
  obtain ⟨l,hl⟩:=HK
  have F:=near_filter D Q P AF M g a b m l (by omega) hM hm hl
  have Hnear:-H<Q*(a-b)-(l*Q-m*P)*D ∧ Q*(a-b)-(l*Q-m*P)*D<H:=F
  obtain ⟨j,hj,N1,N2⟩:=near_centers D Q H a b (l*Q-m*P) hD hB Hnear
  let ra:=cfRow D Q H false a 0
  let rb:=cfRow D Q H true b j
  have HRA:ra∈sortedRows D Q H A B:=by
    unfold sortedRows rawRows
    apply (sortFuel_perm _ _).mem_iff.mpr
    exact List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨a,ha,rfl⟩))
  have HRB:rb∈sortedRows D Q H A B:=by
    unfold sortedRows rawRows
    apply (sortFuel_perm _ _).mem_iff.mpr
    apply List.mem_append.mpr
    exact Or.inr (List.mem_flatMap.mpr ⟨b,hb,by
      have J:j=-1 ∨ j=0 ∨ j=1:=by omega
      rcases J with J|J|J <;> simp [rb,J]⟩)
  have Hne:ra≠rb:=by intro E;have F:=congrArg (fun r:Row (Bool×Int)=>r.payload.1) E;contradiction
  have HO:overlaps ra rb:=by
    unfold overlaps ra rb cfRow
    simp only [Int.zero_mul,Int.add_zero]
    exact ⟨by omega,by omega⟩
  have HG:=sweep_check_sound (sortedRows D Q H A B) (sortedRows_ordered D Q H A B)
     (crossGood D Q P U AF M g) (crossGood_symm D Q P U AF M g) Check ra rb HRA HRB Hne HO
  have HC:checkedPair D Q P U AF M g a b=true:=by simpa [crossGood,ra,rb,cfRow] using HG
  exact K (checkedPair_sound D Q P U T AF M g a b m hD hM hQ hQ1 hB HI hm hne HC)

#print axioms near_centers
#print axioms sortedRows_ordered
#print axioms filtered_circle_sound
end RiisDirectCFSweep
