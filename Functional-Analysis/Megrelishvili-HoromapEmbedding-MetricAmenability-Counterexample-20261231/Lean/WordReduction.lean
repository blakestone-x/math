import MetricCore
noncomputable section
set_option linter.unnecessarySimpa false
namespace MegreCounterexample
open FreeGroup

def flip (a:Letter) : Letter := (a.1,!a.2)
lemma flip_flip (a:Letter) : flip (flip a)=a := by cases a; simp [flip]
lemma weight_flip (a:Letter) : letterWeight (flip a)=letterWeight a := rfl
lemma invRev_singleton (a:Letter) : invRev [a]=[flip a] := rfl
lemma invRev_cons' (a:Letter) (w:List Letter) : invRev (a::w)=invRev w++[flip a] := by rw [invRev_cons,invRev_singleton]
lemma firstWeight_invRev (w:List Letter) : firstWeight (invRev w)=lastWeight w := by
  unfold firstWeight lastWeight invRev
  rw [List.head?_reverse,List.getLast?_map,endpoint_flip]
lemma lastWeight_invRev (w:List Letter) : lastWeight (invRev w)=firstWeight w := by
  unfold firstWeight lastWeight invRev
  rw [List.getLast?_reverse,List.head?_map,endpoint_flip]
lemma reduced_invRev {w:List Letter} (h:IsReduced w) : IsReduced (invRev w) := by
  apply IsReduced.of_reduce_eq
  rw [reduce_invRev,h.reduce_eq]
lemma reduced_tail {a:Letter} {w:List Letter} (h:IsReduced (a::w)) : IsReduced w := by
  cases w with
  | nil => exact IsReduced.nil
  | cons b t => exact isReduced_cons_cons.mp h |>.2
lemma adjacent_iff (a b:Letter) : (a.1=b.1→a.2=b.2) ↔ b≠flip a := by
  rcases a with ⟨a,s⟩; rcases b with ⟨b,t⟩
  cases a <;> cases b <;> cases s <;> cases t <;> decide
lemma reduced_pair {a b:Letter} (h:b≠flip a) : IsReduced [a,b] := by
  rw [isReduced_cons_cons]
  exact ⟨(adjacent_iff a b).mpr h,IsReduced.singleton⟩
lemma reduced_head_condition {a b:Letter} {w:List Letter} (h:IsReduced (a::b::w)) : b≠flip a :=
  (adjacent_iff a b).mp (isReduced_cons_cons.mp h).1
lemma reduced_append_pair {a b c:Letter} {w:List Letter} (hw:IsReduced (c::w))
    (hmatch:a≠c) (hab:b≠flip a) : IsReduced (invRev (c::w)++[a,b]) := by
  rw [invRev_cons']
  have h1:IsReduced (invRev w++[flip c]) := by rw [←invRev_cons']; exact reduced_invRev hw
  have hne:a≠flip (flip c) := by simpa [flip_flip] using hmatch
  have h2:IsReduced ([flip c]++[a,b]) := by
    change IsReduced [flip c,a,b]
    rw [isReduced_cons_cons]
    exact ⟨(adjacent_iff _ _).mpr hne,reduced_pair hab⟩
  exact IsReduced.append_overlap h1 h2 (by simp)
lemma reduced_append_one {b c:Letter} {w:List Letter} (hw:IsReduced (c::w))
    (hmatch:b≠c) : IsReduced (invRev (c::w)++[b]) := by
  rw [invRev_cons']
  have h1:IsReduced (invRev w++[flip c]) := by rw [←invRev_cons']; exact reduced_invRev hw
  have hne:b≠flip (flip c) := by simpa [flip_flip] using hmatch
  exact IsReduced.append_overlap h1 (reduced_pair hne) (by simp)
lemma cancel_first (a b:Letter) (w:List Letter) :
    reduce (invRev (a::w)++[a,b])=reduce (invRev w++[b]) := by
  rw [invRev_cons',List.append_assoc]
  apply reduce.Step.eq
  rcases a with ⟨x,s⟩
  simpa [flip,List.append_assoc] using (Red.Step.not (L₁:=invRev w) (L₂:=[b]) (x:=x) (b:= !s))
#print axioms cancel_first
lemma cancel_second (b:Letter) (w:List Letter) :
    reduce (invRev (b::w)++[b])=reduce (invRev w) := by
  rw [invRev_cons',List.append_assoc]
  apply reduce.Step.eq
  rcases b with ⟨x,s⟩
  simpa [flip] using (Red.Step.not (L₁:=invRev w) (L₂:=[]) (x:=x) (b:= !s))
#print axioms cancel_second
lemma reduce_nomatch {a b c:Letter} {w:List Letter} (hw:IsReduced (c::w))
    (hmatch:a≠c) (hab:b≠flip a) : reduce (invRev (c::w)++[a,b])=invRev (c::w)++[a,b] :=
  (reduced_append_pair hw hmatch hab).reduce_eq
lemma reduce_match_one {a b:Letter} : reduce (invRev [a]++[a,b])=[b] := by
  rw [cancel_first]; simp [invRev_empty]
lemma reduce_match_first {a b c:Letter} {w:List Letter} (hw:IsReduced (a::c::w))
    (hmatch:b≠c) : reduce (invRev (a::c::w)++[a,b])=invRev (c::w)++[b] := by
  rw [cancel_first]; exact (reduced_append_one (reduced_tail hw) hmatch).reduce_eq
lemma reduce_match_both {a b:Letter} {w:List Letter} (hw:IsReduced (a::b::w)) :
    reduce (invRev (a::b::w)++[a,b])=invRev w := by
  rw [cancel_first,cancel_second]; exact (reduced_invRev (reduced_tail (reduced_tail hw))).reduce_eq
#print axioms reduce_nomatch
#print axioms reduce_match_one
#print axioms reduce_match_first
#print axioms reduce_match_both

lemma word_group_distance (w:List Letter) (a b:Letter) :
    groupDist (mk w) (mk [a,b])=wordCost (reduce (invRev w++[a,b])) := by
  rw [groupDist,inv_mk,mul_mk,toWord_mk]
#print axioms word_group_distance

lemma firstWeight_append_nonempty {w v:List Letter} (h:w≠[]) : firstWeight (w++v)=firstWeight w := by
  cases w with
  | nil => contradiction
  | cons a t => rfl
lemma lastWeight_append_single (w:List Letter) (a:Letter) : lastWeight (w++[a])=letterWeight a := by
  rw [lastWeight,List.getLast?_append]; rfl
lemma lastWeight_append_pair (w:List Letter) (a b:Letter) : lastWeight (w++[a,b])=letterWeight b := by
  rw [lastWeight,List.getLast?_append]; rfl
lemma invRev_nonempty {w:List Letter} (h:w≠[]) : invRev w≠[] := by
  intro hz; apply h; exact invRev_injective (hz.trans invRev_empty.symm)
lemma cost_append_pair {w:List Letter} (hw:w≠[]) (a b:Letter) :
    wordCost (invRev w++[a,b])=1+(lastWeight w+letterWeight b)/2 := by
  have hne:invRev w++[a,b]≠[] := by simp
  simp only [wordCost,if_neg hne]
  rw [firstWeight_append_nonempty (invRev_nonempty hw),firstWeight_invRev,lastWeight_append_pair]
lemma cost_append_single {w:List Letter} (hw:w≠[]) (b:Letter) :
    wordCost (invRev w++[b])=1+(lastWeight w+letterWeight b)/2 := by
  have hne:invRev w++[b]≠[] := by simp
  simp only [wordCost,if_neg hne]
  rw [firstWeight_append_nonempty (invRev_nonempty hw),firstWeight_invRev,lastWeight_append_single]
lemma lastWeight_cons_nonempty (a b:Letter) (w:List Letter) : lastWeight (a::b::w)=lastWeight (b::w) := by
  simp [lastWeight,List.getLast?_cons]
lemma cost_single (a:Letter) : wordCost [a]=1+letterWeight a := by simp [wordCost,firstWeight,lastWeight,endpointWeight] 
lemma cost_pair (a b:Letter) : wordCost [a,b]=1+(letterWeight a+letterWeight b)/2 := by simp [wordCost,firstWeight,lastWeight,endpointWeight]
#print axioms cost_append_pair
#print axioms cost_append_single
end MegreCounterexample
