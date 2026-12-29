import Recovery
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
namespace Jain
open Matrix
open scoped BigOperators
variable {n:ℕ} {A:Type*} [Fintype A] [DecidableEq A]
abbrev P (n:ℕ):=Fin (n+1)
abbrev Vertex (n:ℕ) (A:Type*):=Option (Full (P n) A)

def pathAdj (i j:P n):Prop:=i.val+1=j.val ∨ j.val+1=i.val
instance (i j:P n):Decidable (pathAdj i j):=by unfold pathAdj; infer_instance

def extra (x y:Fin 3 × P n):Prop:=
  x.2=0 ∧ y.2=0 ∧ ((x.1=0 ∧ y.1=1) ∨ (x.1=1 ∧ y.1=0))
instance (x y:Fin 3 × P n):Decidable (extra x y):=by unfold extra; infer_instance

def adj3 (h:P n→Bool) (b:P n→A→Bool) : Vertex n A→Vertex n A→Prop
| none,none=>False
| none,some (.inl x)=>h x.2=true
| some (.inl x),none=>h x.2=true
| none,some (.inr _)=>True
| some (.inr _),none=>True
| some (.inl x),some (.inl y)=>(x.1=y.1 ∧ pathAdj x.2 y.2) ∨ extra x y
| some (.inl x),some (.inr a)=>b x.2 a=true
| some (.inr a),some (.inl x)=>b x.2 a=true
| some (.inr _),some (.inr _)=>False

instance (h:P n→Bool) (b:P n→A→Bool) (x y:Vertex n A):Decidable (adj3 h b x y):=by
  rcases x with _|x <;> rcases y with _|y
  · exact isFalse id
  · cases y <;> simp only [adj3] <;> infer_instance
  · cases x <;> simp only [adj3] <;> infer_instance
  · cases x <;> cases y <;> simp only [adj3] <;> infer_instance

def threeGraph (h:P n→Bool) (b:P n→A→Bool):SimpleGraph (Vertex n A) where
  Adj:=adj3 h b
  symm:=by
    intro x y he
    rcases x with _|x <;> rcases y with _|y
    · exact he
    · cases y <;> exact he
    · cases x <;> exact he
    · cases x <;> cases y
      · simp only [adj3,pathAdj,extra] at he ⊢; tauto
      · exact he
      · exact he
      · exact he
  loopless:=⟨by
    intro x he
    rcases x with _|x
    · exact he
    · cases x with
      | inl x => simp [adj3,pathAdj,extra] at he
                 rcases he.2 with ⟨h0,h1⟩|⟨h1,h0⟩ <;> rw [h0] at h1 <;> contradiction
      | inr _ => exact he⟩

instance (h:P n→Bool) (b:P n→A→Bool) : DecidableRel (threeGraph h b).Adj :=
  fun x y=>inferInstanceAs (Decidable (adj3 h b x y))

def pathWeight (h:P n→Bool) (b:P n→A→Bool) (i:P n):ℤ :=
  (if h i then 1 else 0)+(∑ j:P n,if pathAdj i j then 1 else 0)+(∑ a:A,if b i a then 1 else 0)

def attachBlock (b:P n→A→Bool):Matrix (P n) A ℤ := fun i a=>if b i a then -1 else 0

def anchorBlock (b:P n→A→Bool):Matrix A A ℤ :=
  diagonal (fun a=>1+3*(∑ i:P n,if b i a then 1 else 0))

omit [DecidableEq A] in theorem path_degree (h:P n→Bool) (b:P n→A→Bool) (k:Fin 3) (i:P n) :
    ((threeGraph h b).degree (some (.inl (k,i))):ℤ)=pathWeight h b i+(if i=0 ∧ k≠2 then 1 else 0) := by
  rw [SimpleGraph.degree_eq_sum_if_adj,Fintype.sum_option,Fintype.sum_sum_type,Fintype.sum_prod_type]
  simp only [threeGraph,adj3,pathWeight]
  have hb : (∑ a:A,if b i a then (1:ℤ) else 0)=(↑(Finset.univ.filter (fun a:A=>b i a=true)).card:ℤ) := Finset.sum_boole _ _
  have hz : (Finset.univ.filter (fun x:P n=>x=0)).card=1 := by
    have he : Finset.univ.filter (fun x:P n=>x=0) = {0} := by ext x; simp
    rw [he,Finset.card_singleton]
  fin_cases k <;> simp [Fin.sum_univ_three,extra] <;> erw [hb] <;> by_cases hi:i=0
  all_goals (try simp [hi,hz]); ring

omit [DecidableEq A] in theorem anchor_degree (h:P n→Bool) (b:P n→A→Bool) (a:A) :
    ((threeGraph h b).degree (some (.inr a)):ℤ)=1+3*(∑ i:P n,if b i a then 1 else 0) := by
  rw [SimpleGraph.degree_eq_sum_if_adj,Fintype.sum_option,Fintype.sum_sum_type,Fintype.sum_prod_type]
  have hb : (∑ i:P n,if b i a then (1:ℤ) else 0)=(↑(Finset.univ.filter (fun i:P n=>b i a=true)).card:ℤ) := Finset.sum_boole _ _
  simp [threeGraph,adj3,Fin.sum_univ_three]
  erw [hb]
  ring

def reduced (h:P n→Bool) (b:P n→A→Bool) : Matrix (Full (P n) A) (Full (P n) A) ℤ :=
  ((threeGraph h b).lapMatrix ℤ).submatrix some some

theorem actual_cofactor (h:P n→Bool) (b:P n→A→Bool) :
    reduced h b=intCofactor (tri (pathWeight h b)) (headE n) (attachBlock b) (attachBlock b)ᵀ (anchorBlock b) := by
  ext x y
  rcases x with ⟨k,i⟩|a <;> rcases y with ⟨l,j⟩|a'
  · simp only [reduced,submatrix_apply,SimpleGraph.lapMatrix,SimpleGraph.degMatrix,sub_apply,SimpleGraph.adjMatrix_apply,
      intCofactor,fromBlocks_apply₁₁,add_apply,kronecker_apply]
    by_cases he:(k,i)=(l,j)
    · cases he
      simp only [diagonal_apply_eq, path_degree,SimpleGraph.irrefl,if_false,sub_zero]
      simp [tri,headE]
      fin_cases k <;> simp
    · by_cases hij:i=j
      · subst j
        have hkl:k≠l:=by intro h; subst l; exact he rfl
        simp [he,threeGraph,adj3,pathAdj,extra,tri,headE,hkl]
        fin_cases k <;> fin_cases l <;> simp_all <;> split_ifs <;> simp_all
      · simp [he,threeGraph,adj3,pathAdj,extra,tri,headE,one_apply,hij]
        fin_cases k <;> fin_cases l <;> simp <;> split_ifs <;> simp_all
  · simp [reduced,SimpleGraph.lapMatrix,SimpleGraph.degMatrix,SimpleGraph.adjMatrix_apply,threeGraph,adj3,intCofactor,attachBlock]
    split <;> simp
  · simp [reduced,SimpleGraph.lapMatrix,SimpleGraph.degMatrix,SimpleGraph.adjMatrix_apply,threeGraph,adj3,intCofactor,attachBlock]
    split <;> simp
  · simp only [reduced,submatrix_apply,SimpleGraph.lapMatrix,SimpleGraph.degMatrix,sub_apply,SimpleGraph.adjMatrix_apply,intCofactor,fromBlocks_apply₂₂,anchorBlock]
    by_cases ha:a=a'
    · subst a'; simp only [diagonal_apply_eq,SimpleGraph.irrefl,if_false,sub_zero,anchor_degree]
    · simp [ha,threeGraph,adj3]

theorem actual_cofactor_divisibility (h:P n→Bool) (b:P n→A→Bool) :
    ((K (n+1) (pathWeight h b)+2*K n (tail (pathWeight h b)))*K (n+1) (pathWeight h b)) ∣
      (reduced h b).det := by
  rw [actual_cofactor]
  exact continuant_divisor n (pathWeight h b) _ _ _

end Jain

#print axioms Jain.P
#print axioms Jain.Vertex
#print axioms Jain.pathAdj
#print axioms Jain.extra
#print axioms Jain.adj3
#print axioms Jain.threeGraph
#print axioms Jain.pathWeight
#print axioms Jain.attachBlock
#print axioms Jain.anchorBlock
#print axioms Jain.path_degree
#print axioms Jain.anchor_degree
#print axioms Jain.reduced
#print axioms Jain.actual_cofactor
#print axioms Jain.actual_cofactor_divisibility
