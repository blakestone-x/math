import H19Delay
namespace DonkinCameron
open Finset
theorem targetProduct_congr {q r:ℕ→ℕ} {i:ℕ} (h:∀ j < i,q j=r j) :
    targetProduct q i=targetProduct r i := by
  unfold targetProduct
  rw [Finset.prod_congr rfl (fun j hj=>h j (mem_range.mp hj))]
def appendTarget (q:ℕ→ℕ) (L p:ℕ) : ℕ→ℕ := fun i=>if i < L then q i else p
theorem appendTarget_product (q:ℕ→ℕ) {L p i:ℕ} (hi:i ≤ L) :
    targetProduct (appendTarget q L p) i=targetProduct q i := by
  apply targetProduct_congr
  intro j hj
  simp [appendTarget,lt_of_lt_of_le hj hi]
theorem inv_two_nonzero {p:ℕ} (hp:p.Prime) (hp2:2 < p) :
    ((2:ZMod p)⁻¹)≠0 := by
  letI : Fact p.Prime:=⟨hp⟩
  apply inv_ne_zero
  intro H
  have hdiv := (ZMod.natCast_eq_zero_iff 2 p).mp (by exact_mod_cast H)
  exact (not_le_of_gt hp2) (Nat.le_of_dvd (by decide) hdiv)
theorem choose_last_target {p B:ℕ} (hp:p.Prime) (hp2:2 < p) (_hpB:p ≤ B) (N:ℕ) :
    ∃ r>N,r.Prime ∧ ∀ ℓ,ℓ.Prime→ℓ≤B→
      (r:ZMod ℓ)= (if ℓ=p then (2:ZMod ℓ)⁻¹ else 1) := by
  classical
  let residues (ℓ:{ℓ // ℓ∈smallPrimes B}) : ZMod ℓ.val :=
    if ℓ.val=p then (2:ZMod ℓ.val)⁻¹ else 1
  have hn : ∀ ℓ:{ℓ // ℓ∈smallPrimes B},residues ℓ≠0 := by
    intro ℓ
    haveI : Fact (Nat.Prime ℓ.val):=⟨(mem_smallPrimes.mp ℓ.property).1⟩
    by_cases h:ℓ.val=p
    · simp only [residues,h,if_pos]
      exact inv_two_nonzero (h.symm ▸ hp) (h.symm ▸ hp2)
    · simp [residues,h]
  obtain ⟨a,ha,ha'⟩:=crt_tuple_exists B residues
  have hcop:=crt_coprime (T:=B) (a:=a) (fun ℓ hℓ=>by rw [ha' ⟨ℓ,hℓ⟩];exact hn ⟨ℓ,hℓ⟩)
  obtain ⟨r,hr,hprime,hmod⟩:=Nat.forall_exists_prime_gt_and_modEq N (primorial_pos B).ne' hcop
  refine ⟨r,hr,hprime,?_⟩
  intro ℓ hℓ hB
  have hm:=mem_smallPrimes.mpr ⟨hℓ,hB⟩
  have hmod' := hmod.of_dvd ((prime_dvd_primorial_iff hℓ).mpr hm)
  exact ((ZMod.natCast_eq_natCast_iff r a ℓ).mpr hmod').trans (ha' ⟨ℓ,hm⟩)
theorem choose_large_targets_for_occurrence {p B L:ℕ} (hp:p.Prime) (hp2:2 < p) (hpB:p ≤ B)
    (hL:0 < L) :
    ∃ q:ℕ→ℕ,
      (∀ i < L,(q i).Prime ∧ B < q i) ∧
      (∀ i j,i < j→j < L→q i < q j) ∧
      (∀ ℓ,ℓ.Prime→ℓ≤B→∀ i < L,(targetProduct q i:ZMod ℓ)=2) ∧
      (targetProduct q L:ZMod p)=1 ∧
      (∀ ℓ,ℓ.Prime→ℓ≤B→ℓ≠p→(targetProduct q L:ZMod ℓ)=2) := by
  obtain ⟨q,hq,hinc⟩:=choose_targets_one_mod B (L-1)
  let N:=B+∑ i∈range (L-1),q i
  obtain ⟨r,hr,hprime,hres⟩:=choose_last_target hp hp2 hpB N
  let q' := appendTarget q (L-1) r
  have hqr:∀ i < L-1,q' i=q i:=fun i hi=>by simp [q',appendTarget,hi]
  have hlast:q' (L-1)=r:=by simp [q',appendTarget]
  have hN:B ≤ N:=by dsimp [N];omega
  have hgt:∀ i < L, (q' i).Prime ∧ B < q' i := by
    intro i hi
    by_cases h:i < L-1
    · rw [hqr i h]
      exact ⟨(hq i h).1,(hq i h).2.1⟩
    · have he:i=L-1:=by omega
      rw [he,hlast]
      exact ⟨hprime,lt_of_le_of_lt hN hr⟩
  have hinc':∀ i j,i < j→j < L→q' i < q' j := by
    intro i j hij hj
    have hi:i < L-1:=by omega
    rw [hqr i hi]
    by_cases h:j < L-1
    · rw [hqr j h]
      exact hinc i j hij h
    · have he:j=L-1:=by omega
      rw [he,hlast]
      have H:=Finset.single_le_sum (f:=q) (fun k hk=>Nat.zero_le _) (mem_range.mpr hi)
      exact lt_of_le_of_lt (by dsimp [N];omega) hr
  have hprev:∀ ℓ,ℓ.Prime→ℓ≤B→∀ i < L,(targetProduct q' i:ZMod ℓ)=2 := by
    intro ℓ hℓ hℓB i hi
    apply targetProduct_cast_two
    intro j hj
    have hj':j < L-1:=by omega
    rw [hqr j hj']
    exact target_mod_one_small hℓ hℓB (hq j hj').2.2
  have heL:L=(L-1)+1:=by omega
  have hprod:targetProduct q' L=targetProduct q' (L-1)*q' (L-1):=by
    conv_lhs=> rw [heL]
    rw [targetProduct_succ]
  refine ⟨q',hgt,hinc',hprev,?_ ,?_⟩
  · letI:Fact p.Prime:=⟨hp⟩
    rw [hprod,Nat.cast_mul,hprev p hp hpB (L-1) (by omega),hlast,hres p hp hpB,if_pos rfl]
    apply mul_inv_cancel₀
    intro H
    have hd: p∣2:=(ZMod.natCast_eq_zero_iff 2 p).mp (by exact_mod_cast H)
    exact (not_le_of_gt hp2) (Nat.le_of_dvd (by decide) hd)
  · intro ℓ hℓ hℓB hne
    rw [hprod,Nat.cast_mul,hprev ℓ hℓ hℓB (L-1) (by omega),hlast,hres ℓ hℓ hℓB,if_neg hne,mul_one]
theorem extended_prefix_admissible {q:ℕ→ℕ} {p B L:ℕ} (_hp:p.Prime) (_hp2:2 < p) (hpB:p ≤ B)
    (hB:2 ≤ B) (hBL:L+1 ≤ B) (hprime:∀ i < L,(q i).Prime) (hgt:∀ i < L,B < q i)
    (hinc:∀ i j,i < j→j < L→q i < q j)
    (hprev:∀ ℓ,ℓ.Prime→ℓ≤B→∀ i < L,(targetProduct q i:ZMod ℓ)=2)
    (hpLast:(targetProduct q L:ZMod p)=1)
    (hLast:∀ ℓ,ℓ.Prime→ℓ≤B→ℓ≠p→(targetProduct q L:ZMod ℓ)=2) :
    ∀ ℓ,ℓ.Prime→∃ r:ZMod ℓ,LocalAllowed (appendTarget q L p) (L+1) ℓ r := by
  intro ℓ hℓ
  letI : Fact ℓ.Prime:=⟨hℓ⟩
  by_cases hℓB:ℓ≤B
  · refine ⟨-1,neg_ne_zero.mpr one_ne_zero,?_⟩
    intro i hi
    by_cases hiL:i < L
    · rw [appendTarget_product q (le_of_lt hiL)]
      simp only [appendTarget,if_pos hiL]
      constructor
      · intro he; exact ((not_le_of_gt (hgt i hiL)) (he ▸ hℓB)).elim
      · intro hlt
        rw [hprev ℓ hℓ hℓB i hiL]
        have hh:(-1:ZMod ℓ)*2+1=-1:=by ring
        rw [hh]
        exact neg_ne_zero.mpr one_ne_zero
    · have he:i=L:=by omega
      subst i
      rw [appendTarget_product q le_rfl]
      simp only [appendTarget,lt_self_iff_false,if_false]
      constructor
      · intro he
        subst ℓ
        rw [hpLast]
        ring
      · intro hlt
        rw [hLast ℓ hℓ hℓB (ne_of_lt hlt)]
        have hh:(-1:ZMod ℓ)*2+1=-1:=by ring
        rw [hh]
        exact neg_ne_zero.mpr one_ne_zero
  · obtain ⟨r,hr⟩:=increasing_prefix_admissible hB hBL hprime hgt hinc hprev ℓ hℓ
    refine ⟨r,hr.1,?_⟩
    intro i hi
    by_cases hiL:i < L
    · rw [appendTarget_product q hiL.le]
      simpa [appendTarget,hiL] using hr.2 i hiL
    · have he:i=L:=by omega
      subst i
      simp only [appendTarget,lt_self_iff_false,if_false]
      constructor <;> intro he <;> omega
theorem first_occurrence_selected {p:ℕ} (hp:p.Prime) (hp2:2 < p) (L N:ℕ) :
    ∃ P>max p N,P.Prime ∧ selected P L=p ∧ ∀ i < L,p < selected P i := by
  by_cases hL:L=0
  · subst L
    let q:ℕ→ℕ:=fun _=>p
    have H:∀ ℓ,ℓ.Prime→ℓ≤p→∃ r:ZMod ℓ,LocalAllowed q 1 ℓ r := by
      intro ℓ hℓ hlp
      by_cases he:ℓ=p
      · subst ℓ
        exact target_has_allowed (q:=q) (L:=1) (fun i hi=>hp) (fun i hi=>hp2)
          (fun i j hij hj=>by omega) (j:=0) (by decide)
      · letI:Fact ℓ.Prime:=⟨hℓ⟩
        have hlt:ℓ<p:=lt_of_le_of_ne hlp he
        refine ⟨-1,neg_ne_zero.mpr one_ne_zero,?_⟩
        intro i hi
        have he0:i=0:=by omega
        subst i
        change (p=ℓ→_)∧(ℓ<p→_)
        constructor
        · intro H; exact (he H.symm).elim
        · intro _
          rw [targetProduct_zero,Nat.cast_ofNat]
          have hh:(-1:ZMod ℓ)*2+1=-1:=by ring
          rw [hh];exact neg_ne_zero.mpr one_ne_zero
    obtain ⟨P,hPgt,hP,hq⟩:=crt_prime_start (q:=q) (L:=1) (T:=p) (fun i hi=>⟨hp,le_rfl⟩) H N
    exact ⟨P,hPgt,hP,hq 0 (by decide),fun i hi=>by omega⟩
  · let B:=max p (L+1)
    have hB2:2 ≤ B:=le_trans hp2.le (le_max_left _ _)
    have hBL:L+1 ≤ B:=le_max_right _ _
    have hpB:p ≤ B:=le_max_left _ _
    obtain ⟨q,hq,hinc,hprev,hpLast,hLast⟩:=choose_large_targets_for_occurrence (L:=L) hp hp2 hpB (by omega)
    let T:=B+∑ i∈range L,q i
    have hBT:B ≤ T:=by dsimp [T];omega
    have hqT:∀ i < L,q i ≤ T:=by
      intro i hi
      have H:=Finset.single_le_sum (f:=q) (fun k hk=>Nat.zero_le _) (mem_range.mpr hi)
      dsimp [T];omega
    have hExt:∀ i < L+1,(appendTarget q L p i).Prime∧appendTarget q L p i ≤ T:=by
      intro i hi
      by_cases h:i < L
      · simpa [appendTarget,h] using (show (q i).Prime∧q i ≤ T from ⟨(hq i h).1,hqT i h⟩)
      · simpa [appendTarget,h] using (show p.Prime∧p ≤ T from ⟨hp,hpB.trans hBT⟩)
    have H:=extended_prefix_admissible hp hp2 hpB hB2 hBL (fun i hi=>(hq i hi).1) (fun i hi=>(hq i hi).2) hinc hprev hpLast hLast
    obtain ⟨P,hPgt,hP,hprefix⟩:=crt_prime_start hExt (fun ℓ hℓ _=>H ℓ hℓ) N
    refine ⟨P,lt_of_le_of_lt (max_le_max_right N (hpB.trans hBT)) hPgt,hP,?_ ,?_⟩
    · simpa [appendTarget] using hprefix L (by omega)
    · intro i hi
      rw [hprefix i (by omega)]
      simpa [appendTarget,hi] using lt_of_le_of_lt hpB (hq i hi).2
theorem first_occurrence_original {p:ℕ} (hp:p.Prime) (hp2:2 < p) (L N:ℕ) :
    ∃ P>max p N,P.Prime ∧ originalTerm P (L+2)=p ∧
       (∀ i < L+2,originalTerm P i≠p) := by
  obtain ⟨P,hPgt,hP,hs,hprev⟩:=first_occurrence_selected hp hp2 L N
  have hPp:p < P:=lt_of_le_of_lt (le_max_left _ _) hPgt
  have hodd:=hP.odd_of_ne_two (ne_of_gt (lt_trans hp2 hPp))
  refine ⟨P,hPgt,hP,by rw [originalTerm_shift hodd hP.pos]; exact hs,?_⟩
  intro i hi
  by_cases h0:i=0
  · subst i; exact ne_of_gt hPp
  · by_cases h1:i=1
    · subst i; rw [original_second hodd hP.pos];exact ne_of_lt hp2
    · have he:i=(i-2)+2:=by omega
      rw [he,originalTerm_shift hodd hP.pos]
      exact ne_of_gt (hprev (i-2) (by omega))
theorem first_occurrence_infinite {p:ℕ} (hp:p.Prime) (hp2:2 < p) (L:ℕ) :
    {P:ℕ | P.Prime ∧ originalTerm P (L+2)=p ∧ (∀ i < L+2,originalTerm P i≠p)}.Infinite := by
  rw [Set.infinite_iff_exists_gt]
  intro N
  obtain ⟨P,hPgt,hP,hs,hprev⟩:=first_occurrence_original hp hp2 L N
  exact ⟨P,⟨hP,hs,hprev⟩,lt_of_le_of_lt (le_max_right _ _) hPgt⟩

theorem exact_first_occurrence_stronger {p:ℕ} (hp:p.Prime) (hp2:2<p) (L N:ℕ) :
    ∃ P>max p N,P.Prime ∧ originalTerm P 1=2 ∧ originalTerm P (L+2)=p ∧
       (∀ i<L+2,i≠1→p<originalTerm P i) := by
  obtain ⟨P,hPgt,hP,hs,hprev⟩:=first_occurrence_selected hp hp2 L N
  have hPp:p<P:=lt_of_le_of_lt (le_max_left _ _) hPgt
  have hodd:=hP.odd_of_ne_two (ne_of_gt (lt_trans hp2 hPp))
  refine ⟨P,hPgt,hP,original_second hodd hP.pos,by rw [originalTerm_shift hodd hP.pos];exact hs,?_⟩
  intro i hi hi1
  by_cases h0:i=0
  · subst i; exact hPp
  · have he:i=(i-2)+2:=by omega
    rw [he,originalTerm_shift hodd hP.pos]
    exact hprev (i-2) (by omega)
theorem first_three_any_position (k:ℕ) :
    ∃ P:ℕ,P.Prime ∧ originalTerm P k=3 ∧ ∀ i<k,originalTerm P i≠3 := by
  rcases k with _|k
  · exact ⟨3,by decide,rfl,fun i hi=>by omega⟩
  · rcases k with _|k
    · refine ⟨2,by decide,by change Nat.minFac 3=3; exact (show Nat.Prime 3 from by decide).minFac_eq,?_⟩
      intro i hi
      have he:i=0:=by omega
      subst i
      decide
    · obtain ⟨P,_,hP,hs,hprev⟩:=first_occurrence_original (p:=3) (by decide) (by decide) k 0
      exact ⟨P,hP,hs,hprev⟩
end DonkinCameron


#print axioms DonkinCameron.targetProduct_congr
#print axioms DonkinCameron.appendTarget
#print axioms DonkinCameron.appendTarget_product
#print axioms DonkinCameron.inv_two_nonzero
#print axioms DonkinCameron.choose_last_target
#print axioms DonkinCameron.choose_large_targets_for_occurrence
#print axioms DonkinCameron.extended_prefix_admissible
#print axioms DonkinCameron.first_occurrence_selected
#print axioms DonkinCameron.first_occurrence_original
#print axioms DonkinCameron.first_occurrence_infinite
#print axioms DonkinCameron.exact_first_occurrence_stronger
#print axioms DonkinCameron.first_three_any_position
