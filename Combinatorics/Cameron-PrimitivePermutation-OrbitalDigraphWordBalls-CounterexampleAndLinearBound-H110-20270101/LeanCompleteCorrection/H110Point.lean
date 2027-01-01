import H110Core
namespace CameronH110
open Finset
variable {α:Type*}
def wordPerm : List (Equiv.Perm α)→Equiv.Perm α
  | []=>1
  | g::w=>wordPerm w*g
theorem wordPerm_act (w:List (Equiv.Perm α)) (x:α):
    wordPerm w x=act w x := by
  induction w generalizing x with
  | nil=>rfl
  | cons g w ih=>exact ih (g x)
theorem wordPerm_append (u v:List (Equiv.Perm α)):
    wordPerm (u++v)=wordPerm v*wordPerm u := by
  apply Equiv.ext
  intro x
  rw [wordPerm_act,act_append]
  change _=wordPerm v (wordPerm u x)
  rw [wordPerm_act,wordPerm_act]
variable [Fintype α]
theorem closure_positive {S:Set (Equiv.Perm α)} {g:Equiv.Perm α}
    (hg:g∈Subgroup.closure S):
    ∃ w:List (Equiv.Perm α),Valid S w∧wordPerm w=g := by
  have hm:g∈Submonoid.closure S:=by rw [←Subgroup.closure_toSubmonoid_of_finite];exact hg
  clear hg
  induction hm using Submonoid.closure_induction with
  | mem g hg=>exact ⟨[g],by simpa [Valid],by simp [wordPerm]⟩
  | one=>exact ⟨[],by simp [Valid],rfl⟩
  | mul x y _ _ ihx ihy=>
    obtain ⟨u,hu,rfl⟩:=ihx
    obtain ⟨v,hv,rfl⟩:=ihy
    exact ⟨v++u,fun t ht=>(List.mem_append.mp ht).elim (hv t) (hu t),wordPerm_append _ _⟩
def TransitiveGenerators (S:Set (Equiv.Perm α)):Prop :=
  ∀ u v:α,∃ g∈Subgroup.closure S,g u=v
def PrimitiveGenerators (S:Set (Equiv.Perm α)):Prop :=
  TransitiveGenerators S ∧ ∀ R:Setoid α,
    (∀ g∈Subgroup.closure S,∀ u v,R.r u v→R.r (g u) (g v))→
    (∀ u v,R.r u v→u=v)∨(∀ u v,R.r u v)
theorem positive_transitive {S:Set (Equiv.Perm α)} (h:TransitiveGenerators S) (u v:α) :
    ∃ w:List (Equiv.Perm α),Valid S w∧act w u=v := by
  obtain ⟨g,hg,ha⟩:=h u v
  obtain ⟨w,hw,rfl⟩:=closure_positive hg
  exact ⟨w,hw,by simpa [wordPerm_act] using ha⟩
noncomputable def pointBall (S:Set (Equiv.Perm α)) (u:α) (l:ℕ):Finset α :=
  open Classical in univ.filter fun v=>∃ w:List (Equiv.Perm α),Valid S w∧w.length≤l∧act w u=v
theorem pointBall_mem {S:Set (Equiv.Perm α)} {u v:α} {l:ℕ}:
    v∈pointBall S u l ↔ ∃ w:List (Equiv.Perm α),Valid S w∧w.length≤l∧act w u=v := by
  classical
  simp [pointBall]
theorem pointBall_self (S:Set (Equiv.Perm α)) (u:α) (l:ℕ):u∈pointBall S u l :=
  pointBall_mem.mpr ⟨[],by simp [Valid],by simp,rfl⟩
theorem pointBall_subset (S:Set (Equiv.Perm α)) (u:α) {l m:ℕ} (h:l≤m):
    pointBall S u l⊆pointBall S u m := by
  intro v hv
  obtain ⟨w,hw,hl,he⟩:=pointBall_mem.mp hv
  exact pointBall_mem.mpr ⟨w,hw,hl.trans h,he⟩
theorem pointBall_image {S:Set (Equiv.Perm α)} {g:Equiv.Perm α} (hg:g∈S) {u v:α} {l:ℕ}
    (hv:v∈pointBall S u l):g v∈pointBall S u (l+1) := by
  obtain ⟨w,hw,hl,he⟩:=pointBall_mem.mp hv
  refine pointBall_mem.mpr ⟨w++[g],?_,by simpa using Nat.succ_le_succ hl,?_⟩
  · intro t ht
    rcases List.mem_append.mp ht with ht|ht
    · exact hw t ht
    · have H:t=g:=by simpa using ht
      simpa [H] using hg
  · rw [act_append,he];rfl
theorem pointBall_strict {S:Set (Equiv.Perm α)} (h:TransitiveGenerators S) (u:α) (l:ℕ)
    (hn:pointBall S u l≠univ) : (pointBall S u l).card < (pointBall S u (l+1)).card := by
  classical
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  refine ⟨pointBall_subset S u (Nat.le_succ _),?_⟩
  intro H
  apply hn
  ext v
  simp only [mem_univ,iff_true]
  obtain ⟨w,hw,rfl⟩:=positive_transitive h u v
  induction w using List.reverseRecOn with
  | nil=>exact pointBall_self _ _ _
  | append_singleton w g ih =>
    rw [act_append]
    have hm:act w u∈pointBall S u l:=ih (fun t ht=>hw t (by simp [ht]))
    have hg:g∈S:=hw g (by simp)
    rw [H]
    exact pointBall_image hg hm
theorem pointBall_card_lower {S:Set (Equiv.Perm α)} (h:TransitiveGenerators S) (u:α) (l:ℕ):
    min (Fintype.card α) (l+1)≤(pointBall S u l).card := by
  classical
  induction l with
  | zero =>
    have H:=Finset.card_pos.mpr ⟨u,pointBall_self S u 0⟩
    omega
  | succ l ih =>
    by_cases hn:pointBall S u l=univ
    · have h2:pointBall S u (l+1)=univ:=by
        apply Finset.eq_univ_of_forall
        intro v
        apply pointBall_subset S u (Nat.le_succ l)
        rw [hn];simp
      rw [h2,Finset.card_univ]
      exact min_le_left _ _
    · have H:=pointBall_strict h u l hn
      have hb:(pointBall S u (l+1)).card≤Fintype.card α:=Finset.card_le_univ _
      omega
theorem short_positive_transitive {S:Set (Equiv.Perm α)} (h:TransitiveGenerators S) (u v:α):
    ∃ w:List (Equiv.Perm α),Valid S w∧w.length≤Fintype.card α-1∧act w u=v := by
  classical
  have hn:0<Fintype.card α:=Fintype.card_pos_iff.mpr ⟨u⟩
  have H:=pointBall_card_lower h u (Fintype.card α-1)
  have hcard:Fintype.card α≤(pointBall S u (Fintype.card α-1)).card:=by omega
  have he:pointBall S u (Fintype.card α-1)=univ:=
    Finset.eq_of_subset_of_card_le (subset_univ _) (by simpa using hcard)
  apply pointBall_mem.mp
  rw [he];simp
theorem degree_positive {S:Set (Equiv.Perm α)} (h:TransitiveGenerators S) (x y:α) (z:α):
    (∃ v,Edge S x y (Fintype.card α-1) z v)∧(∃ u,Edge S x y (Fintype.card α-1) u z) := by
  obtain ⟨w,hw,hl,he⟩:=short_positive_transitive h x z
  obtain ⟨t,ht,hl',he'⟩:=short_positive_transitive h y z
  exact ⟨⟨act w y,w,hw,hl,he,rfl⟩,⟨act t x,t,ht,hl',rfl,he'⟩⟩
end CameronH110

#print axioms CameronH110.wordPerm
#print axioms CameronH110.wordPerm_act
#print axioms CameronH110.wordPerm_append
#print axioms CameronH110.closure_positive
#print axioms CameronH110.TransitiveGenerators
#print axioms CameronH110.PrimitiveGenerators
#print axioms CameronH110.positive_transitive
#print axioms CameronH110.pointBall
#print axioms CameronH110.pointBall_mem
#print axioms CameronH110.pointBall_self
#print axioms CameronH110.pointBall_subset
#print axioms CameronH110.pointBall_image
#print axioms CameronH110.pointBall_strict
#print axioms CameronH110.pointBall_card_lower
#print axioms CameronH110.short_positive_transitive
#print axioms CameronH110.degree_positive
