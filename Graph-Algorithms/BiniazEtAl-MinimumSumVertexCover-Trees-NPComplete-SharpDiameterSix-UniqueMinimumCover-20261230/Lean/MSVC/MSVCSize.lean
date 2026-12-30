import MSVCForest

namespace MSVCSize
open MSVC MSVCGraph MSVCForest MSVCX3C Finset
open scoped BigOperators
variable {s:ℕ} {J:Type*} [Fintype J] (F:J→Finset (Fin s)) (q:ℕ)

def U : ℤ := (Fintype.card J : ℤ)*(4*(s:ℤ)+1)

theorem gadget0_bound (T:Finset (Fin s)) (j:ℕ):
    0≤gadgetHist0 T j ∧ gadgetHist0 T j≤4*(s:ℤ)+1:=by
  unfold gadgetHist0 childHist
  have h:((univ.filter fun x:Fin s×Bool×Bool=>j≤gadgetThreshold T x).card:ℤ)≤4*(s:ℤ):=by
    have hc:=card_le_univ (univ.filter fun x:Fin s×Bool×Bool=>j≤gadgetThreshold T x)
    simp [Fintype.card_prod] at hc
    exact_mod_cast (show (univ.filter fun x:Fin s×Bool×Bool=>j≤gadgetThreshold T x).card≤4*s from by omega)
  split_ifs <;> omega

theorem initial_bound (j:ℕ):0≤ initial F j ∧ initial F j≤U (s:=s) (J:=J):=by
  unfold initial U
  by_cases h:j=0
  · simp [h]
  · rw [if_neg h]
    constructor
    · exact sum_nonneg fun i _=>(gadget0_bound (F i) j).1
    · have hh: (∑ i:J,gadgetHist0 (F i) j)≤∑ i:J,(4*(s:ℤ)+1):=
        sum_le_sum fun i _=>(gadget0_bound (F i) j).2
      simpa [sum_const,nsmul_eq_mul] using hh

theorem pair_abs_bound (e:Fin s):|dot s (initial F) (vVector s e)|≤U (s:=s) (J:=J):=by
  rw [dot_v,abs_le]
  have h1:=initial_bound F (baseThreshold s e false)
  have h2:=initial_bound F (baseThreshold s e true)
  constructor <;> linarith

theorem L_bound : 0≤chosenL F ∧ chosenL F≤(s:ℤ)*U (s:=s) (J:=J):=by
  unfold chosenL
  constructor
  · positivity
  · have hh:(∑ e:Fin s,|dot s (initial F) (vVector s e)|)≤∑ e:Fin s,U (s:=s) (J:=J):=
      sum_le_sum fun e _=>pair_abs_bound F e
    simpa [sum_const,nsmul_eq_mul] using hh

def eqBound : ℤ := ((s:ℤ)+1)*U (s:=s) (J:=J)
def profileBound : ℤ := U (s:=s) (J:=J)+(s:ℤ)*eqBound (s:=s) (J:=J)
def correctionBound : ℤ := 4*(s:ℤ)*q+(4*(s:ℤ)+3)*profileBound (s:=s) (J:=J)+3*(s:ℤ)*U (s:=s) (J:=J)

theorem equalCount_bound (e:Fin s):
    (equalCount F (chosenL F) e:ℤ)≤eqBound (s:=s) (J:=J):=by
  unfold equalCount
  rw [Int.toNat_of_nonneg (sub_nonneg.mpr (chosenL_le F e))]
  have h1:=L_bound F
  have h2:=pair_abs_bound F e
  rw [abs_le] at h2
  unfold eqBound
  linarith

theorem equal_profile_bound (j:ℕ):
    0≤equalized s (initial F) (chosenL F) j ∧
    equalized s (initial F) (chosenL F) j≤profileBound (s:=s) (J:=J):=by
  unfold equalized
  have h0:=initial_bound F j
  have hh:∀ e:Fin s,0≤(chosenL F-dot s (initial F) (vVector s e))*starPrefix (baseThreshold s e false) j ∧
    (chosenL F-dot s (initial F) (vVector s e))*starPrefix (baseThreshold s e false) j≤eqBound (s:=s) (J:=J):=by
    intro e
    have he:=sub_nonneg.mpr (chosenL_le F e)
    have h:=equalCount_bound F e
    unfold equalCount at h
    rw [Int.toNat_of_nonneg he] at h
    unfold starPrefix
    split_ifs
    · simpa using And.intro he h
    · simp
      unfold eqBound U
      positivity
  constructor
  · exact add_nonneg h0.1 (sum_nonneg fun e _=>(hh e).1)
  · have hsum:(∑ e:Fin s,(chosenL F-dot s (initial F) (vVector s e))*starPrefix (baseThreshold s e false) j)≤
      ∑ e:Fin s,eqBound (s:=s) (J:=J):=sum_le_sum fun e _=>(hh e).2
    simp [sum_const] at hsum
    unfold profileBound
    linarith

theorem d_abs (j:ℕ):|dVector s j|≤1:=by
  unfold dVector
  split_ifs <;> norm_num

theorem dot_bound :
    |dot s (equalized s (initial F) (chosenL F)) (dVector s)|≤(4*(s:ℤ)+3)*profileBound (s:=s) (J:=J):=by
  unfold dot coordSum
  apply le_trans (Finset.abs_sum_le_sum_abs _ _)
  have hh:(∑ j∈range (4*s+3),|(equalized s (initial F) (chosenL F) j)*dVector s j|)≤
      ∑ j∈range (4*s+3),profileBound (s:=s) (J:=J):=by
    apply sum_le_sum
    intro j hj
    rw [abs_mul,abs_of_nonneg (equal_profile_bound F j).1]
    have hd:=d_abs (s:=s) j
    have hA:=equal_profile_bound F j
    nlinarith [mul_nonneg hA.1 (show 0≤1-|dVector s j| by linarith)]
  simpa [sum_const,nsmul_eq_mul] using hh

theorem correction_abs_bound :
    |correction s q (initial F) (chosenL F)|≤correctionBound (s:=s) (J:=J) q:=by
  have h1:=dot_bound F
  rw [abs_le] at h1
  have h2:=L_bound F
  rw [abs_le]
  unfold correction correctionBound
  constructor <;> nlinarith [show 0≤(s:ℤ)*q by positivity]

theorem plus_minus_bound:
    (plusCount F q (chosenL F):ℤ)+(minusCount F q (chosenL F):ℤ)≤correctionBound (s:=s) (J:=J) q:=by
  unfold plusCount minusCount
  rw [Int.toNat_of_nonneg (le_max_right _ _),Int.toNat_of_nonneg (le_max_right _ _)]
  have hh:=correction_abs_bound F q
  by_cases h:0≤correction s q (initial F) (chosenL F)
  · rw [max_eq_left h,max_eq_right (by omega),add_zero]
    rwa [abs_of_nonneg h] at hh
  · have hn:correction s q (initial F) (chosenL F)≤0:=by omega
    rw [max_eq_right hn,max_eq_left (by omega),zero_add]
    rwa [abs_of_nonpos hn] at hh

def componentBound : ℤ := (Fintype.card J:ℤ)+(s:ℤ)*eqBound (s:=s) (J:=J)+correctionBound (s:=s) (J:=J) q

theorem index_card_bound:
    (Fintype.card (Index F q (chosenL F)):ℤ)≤componentBound (s:=s) (J:=J) q:=by
  have hcard:Fintype.card (Index F q (chosenL F))=
      Fintype.card J+(∑ e:Fin s,equalCount F (chosenL F) e)+plusCount F q (chosenL F)+minusCount F q (chosenL F):=by
    simp [Index,Fintype.card_sigma,add_assoc]
  rw [hcard]
  push_cast
  have hs:(∑ e:Fin s,(equalCount F (chosenL F) e:ℤ))≤∑ e:Fin s,eqBound (s:=s) (J:=J):=
    sum_le_sum fun e _=>equalCount_bound F e
  simp [sum_const] at hs
  have hh:=plus_minus_bound F q
  unfold componentBound
  linarith

theorem local_count_bounds (hs:3≤s) (i:Index F q (chosenL F)):
    Tcount F q (chosenL F) i≤4*s ∧ Acount F q (chosenL F) i≤4*s+2 ∧
      ∀ j:Fin (Tcount F q (chosenL F) i),Bcount F q (chosenL F) i j≤3*s+2:=by
  rcases i with i|i
  · refine ⟨le_rfl,by simp [Acount],?_⟩
    intro j
    have h:= (sortedBase_bounds (F i) j).2
    exact le_trans (Nat.le_succ _) h
  · refine ⟨Nat.zero_le _,?_,?_⟩
    · rcases i with x|x
      · have he:=x.1.isLt
        simp [Acount,baseThreshold]
        omega
      · rcases x with x|x
        · simp [Acount]; omega
        · simp [Acount]
    · intro j
      exact Fin.elim0 j

def componentEdgeBound (s:ℕ):ℕ := (4*s+3)^2

theorem local_edges_bound (hs:3≤s) (i:Index F q (chosenL F)):
    Fintype.card (Edges (Acount F q (chosenL F) i) (Bcount F q (chosenL F) i))≤componentEdgeBound s:=by
  rw [edge_count]
  obtain ⟨ht,ha,hb⟩:=local_count_bounds F q hs i
  have hsum:(∑ j:Fin (Tcount F q (chosenL F) i),Bcount F q (chosenL F) i j)≤
      Tcount F q (chosenL F) i*(3*s+2):=by
    have hh:=sum_le_sum (s:=univ) (f:=Bcount F q (chosenL F) i) (g:=fun _=>3*s+2) (fun j _=>hb j)
    simpa [sum_const,nsmul_eq_mul] using hh
  unfold componentEdgeBound
  nlinarith [Nat.mul_le_mul_right (3*s+2) ht]

theorem forest_edges_bound (hs:3≤s):
    (Fintype.card (RE F q (chosenL F)):ℤ)≤(componentEdgeBound s:ℤ)*componentBound (s:=s) (J:=J) q:=by
  have hh:Fintype.card (RE F q (chosenL F))≤
      Fintype.card (Index F q (chosenL F))*componentEdgeBound s:=by
    rw [Fintype.card_sigma]
    have hsum:=sum_le_sum (s:=(univ:Finset (Index F q (chosenL F)))) (f:=fun i=>Fintype.card (Edges (Acount F q (chosenL F) i) (Bcount F q (chosenL F) i))) (g:=fun _=>componentEdgeBound s) (fun i _=>local_edges_bound F q hs i)
    simpa [sum_const,nsmul_eq_mul] using hsum
  have h:((Fintype.card (RE F q (chosenL F)):ℕ):ℤ)≤(Fintype.card (Index F q (chosenL F)):ℤ)*(componentEdgeBound s:ℤ):=by exact_mod_cast hh
  have he:=index_card_bound F q
  have hp:0≤(componentEdgeBound s:ℤ):=by positivity
  nlinarith [mul_le_mul_of_nonneg_right he hp]

theorem vertex_component_card (a:ℕ) {t:ℕ} (b:Fin t→ℕ):
    Fintype.card (Vertices a b)=Fintype.card (Edges a b)+1:=by
  simp [Vertices,Edges,GVertex,Leaves,Fintype.card_sigma,add_assoc,add_comm,add_left_comm]

theorem forest_vertices_card :
    Fintype.card (RV F q (chosenL F))=Fintype.card (RE F q (chosenL F))+Fintype.card (Index F q (chosenL F)):=by
  rw [Fintype.card_sigma,Fintype.card_sigma]
  simp_rw [vertex_component_card,sum_add_distrib,sum_const,nsmul_one,card_univ]
  rfl

theorem tree_vertices_card :
    Fintype.card (TV F q (chosenL F))=
      2*Fintype.card (RE F q (chosenL F))+Fintype.card (Index F q (chosenL F))+3:=by
  change Fintype.card (Option (Fin (hubDegree F q (chosenL F))) ⊕ RV F q (chosenL F)) = _
  rw [Fintype.card_sum,Fintype.card_option,Fintype.card_fin,forest_vertices_card]
  unfold hubDegree
  omega

theorem tree_edges_card :
    Fintype.card (TE F q (chosenL F))=
      2*Fintype.card (RE F q (chosenL F))+Fintype.card (Index F q (chosenL F))+2:=by
  change Fintype.card (RE F q (chosenL F) ⊕ (Index F q (chosenL F) ⊕ Fin (hubDegree F q (chosenL F)))) = _
  rw [Fintype.card_sum,Fintype.card_sum,Fintype.card_fin]
  unfold hubDegree
  omega

/-- Explicit polynomial bound (in the number of triples and universe size) on
    the literal constructed tree vertex count. -/
theorem polynomial_vertex_bound (hs:3≤s):
    (Fintype.card (TV F q (chosenL F)):ℤ)≤
      (2*(componentEdgeBound s:ℤ)+1)*componentBound (s:=s) (J:=J) q+3:=by
  rw [tree_vertices_card]
  push_cast
  have h1:=forest_edges_bound F q hs
  have h2:=index_card_bound F q
  linarith

theorem polynomial_edge_bound (hs:3≤s):
    (Fintype.card (TE F q (chosenL F)):ℤ)≤
      (2*(componentEdgeBound s:ℤ)+1)*componentBound (s:=s) (J:=J) q+2:=by
  rw [tree_edges_card]
  push_cast
  have h1:=forest_edges_bound F q hs
  have h2:=index_card_bound F q
  linarith

end MSVCSize

#print axioms MSVCSize.gadget0_bound
#print axioms MSVCSize.initial_bound
#print axioms MSVCSize.pair_abs_bound
#print axioms MSVCSize.L_bound
#print axioms MSVCSize.equalCount_bound
#print axioms MSVCSize.equal_profile_bound
#print axioms MSVCSize.d_abs
#print axioms MSVCSize.dot_bound
#print axioms MSVCSize.correction_abs_bound
#print axioms MSVCSize.plus_minus_bound
#print axioms MSVCSize.index_card_bound
#print axioms MSVCSize.local_count_bounds
#print axioms MSVCSize.local_edges_bound
#print axioms MSVCSize.forest_edges_bound
#print axioms MSVCSize.vertex_component_card
#print axioms MSVCSize.forest_vertices_card
#print axioms MSVCSize.tree_vertices_card
#print axioms MSVCSize.tree_edges_card
#print axioms MSVCSize.polynomial_vertex_bound
#print axioms MSVCSize.polynomial_edge_bound
