import IsolatedPrime
import Mathlib.NumberTheory.Divisors
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.List.GetD
open Finset
namespace ErdosHall
noncomputable section
def divisorCount (n : ℕ) : ℕ := n.divisorsAntidiagonalList.length
def divisorAt (n i : ℕ):ℕ := (n.divisorsAntidiagonalList.getD i (1,1)).1
def logDivisor (n i : ℕ):ℝ := Real.log (divisorAt n i : ℝ)
theorem divisorCount_eq (n : ℕ) : divisorCount n=n.divisors.card := by
  unfold divisorCount
  have he : n.divisorsAntidiagonal.card=n.divisors.card := by
    rw [←Nat.map_div_right_divisors,card_map]
  rw [←he,←Nat.toFinset_divisorsAntidiagonalList,List.toFinset_card_of_nodup Nat.nodup_divisorsAntidiagonalList]
theorem divisorAt_mem (n i : ℕ) (hi : i < divisorCount n) :
    divisorAt n i∈n.divisors := by
  unfold divisorAt
  have H : n.divisorsAntidiagonalList.getD i (1,1)∈n.divisorsAntidiagonalList := by
    rw [List.getD_eq_getElem _ _ hi]
    exact List.getElem_mem _
  rw [←Nat.image_fst_divisorsAntidiagonal]
  apply mem_image.2
  exact ⟨_,by simpa using H,rfl⟩
theorem divisorAt_strict (n i j : ℕ) (hij : i < j) (hj : j < divisorCount n) :
    divisorAt n i < divisorAt n j := by
  unfold divisorAt
  rw [List.getD_eq_getElem _ _ (hij.trans hj),List.getD_eq_getElem _ _ hj]
  exact List.pairwise_iff_getElem.1 Nat.pairwise_divisorsAntidiagonalList_fst i j (hij.trans hj) hj hij
theorem divisorAt_matches_snd (n i : ℕ) (hi : i < divisorCount n) :
    divisorAt n (divisorCount n-1-i) = (n.divisorsAntidiagonalList.getD i (1,1)).2 := by
  let L := n.divisorsAntidiagonalList
  have hlen : divisorCount n=L.length := rfl
  have he := Nat.reverse_divisorsAntidiagonalList n
  have H := congrArg (fun l : List (ℕ×ℕ)=>l.getD i (1,1)) he
  have hi' : i < L.reverse.length := by simpa [L,divisorCount] using hi
  have hm : i < (L.map Prod.swap).length := by simpa [L,divisorCount] using hi
  change L.reverse.getD i (1,1)=(L.map Prod.swap).getD i (1,1) at H
  rw [List.getD_eq_getElem _ _ hi',List.getD_eq_getElem _ _ hm,List.getElem_reverse,List.getElem_map] at H
  unfold divisorAt
  rw [hlen,List.getD_eq_getElem _ _ (by omega: L.length-1-i < L.length),List.getD_eq_getElem _ _ (by omega : i < L.length)]
  exact congrArg Prod.fst H
theorem divisorAt_reflection (n i : ℕ) (hi : i < divisorCount n) :
    divisorAt n i*divisorAt n (divisorCount n-1-i)=n := by
  rw [divisorAt_matches_snd n i hi]
  have H : n.divisorsAntidiagonalList.getD i (1,1)∈n.divisorsAntidiagonalList := by
    rw [List.getD_eq_getElem _ _ hi]
    exact List.getElem_mem _
  exact (Nat.mem_divisorsAntidiagonalList.1 H).1
theorem logDivisor_reflection (n i : ℕ) (hi : i < divisorCount n) :
    logDivisor n i+logDivisor n (divisorCount n-1-i)=Real.log (n : ℝ) := by
  have hi' : divisorCount n-1-i < divisorCount n := by omega
  have h1 : (divisorAt n i : ℝ)≠0 := by exact_mod_cast (Nat.pos_of_mem_divisors (divisorAt_mem n i hi)).ne'
  have h2 : (divisorAt n (divisorCount n-1-i):ℝ)≠0 := by exact_mod_cast (Nat.pos_of_mem_divisors (divisorAt_mem n _ hi')).ne'
  unfold logDivisor
  rw [←Real.log_mul h1 h2,←Nat.cast_mul,divisorAt_reflection n i hi]
theorem logDivisor_strict (n i j : ℕ) (hij : i < j) (hj : j < divisorCount n) :
    logDivisor n i < logDivisor n j := by
  unfold logDivisor
  exact Real.log_lt_log (by exact_mod_cast Nat.pos_of_mem_divisors (divisorAt_mem n i (hij.trans hj)))
    (by exact_mod_cast divisorAt_strict n i j hij hj)
theorem divisorAt_zero (n : ℕ) (hn : 0 < n) : divisorAt n 0=1 := by
  have H : 1∈n.divisors := Nat.one_mem_divisors.2 hn.ne'
  have hlen : 0 < divisorCount n := by rw [divisorCount_eq]; exact card_pos.2 ⟨1,H⟩
  have h0 : divisorAt n 0∈n.divisors := divisorAt_mem n 0 hlen
  have H' : ∃ p∈n.divisorsAntidiagonalList,p.1=1 := by
    exact ⟨(1,n),Nat.mem_divisorsAntidiagonalList.2 ⟨one_mul _,hn.ne'⟩,rfl⟩
  obtain ⟨p,hp,hp1⟩ := H'
  obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.1 hp
  have hp' : divisorAt n i=1 := by unfold divisorAt; rw [List.getD_eq_getElem _ _ hi,he,hp1]
  by_cases h : i=0
  · simpa [h] using hp'
  · have H := divisorAt_strict n 0 i (by omega) hi
    rw [hp'] at H
    have := Nat.pos_of_mem_divisors h0
    omega
theorem divisorAt_last (n : ℕ) (hn : 0 < n) : divisorAt n (divisorCount n-1)=n := by
  have hlen : 0 < divisorCount n := by rw [divisorCount_eq]; exact card_pos.2 ⟨1,Nat.one_mem_divisors.2 hn.ne'⟩
  have H := divisorAt_reflection n 0 hlen
  simpa [divisorAt_zero n hn] using H
theorem equal_orientation_span (a b : ℕ → ℝ) (k : ℕ)
    (hA:∀ i ≤ k,a i+a (k-i)=a k)
    (hB:∀ i ≤ k,b i+b (k-i)=b k)
    (hab:∀ i,1 ≤ i → i ≤ k → a i < b i)
    (hba:∀ i,1 ≤ i → i < k → b i < a (i+1)) :
    ∀ i,2 ≤ i → i+2 ≤ k → 
      b 1-a 1 < a (i+1)-a (i-1) ∧
        b 1-a 1 < b (i+1)-b (i-1) := by
  intro i hi hk
  have hD : b 1-a 1 < b k-a k := by
    have H1:=hA 1 (by omega)
    have H2:=hB 1 (by omega)
    have H3:=hab (k-1) (by omega) (by omega)
    linarith
  have Ha : b k-a k < a (i+1)-a (i-1) := by
    have h1:=hA i (by omega)
    have h2:=hB i (by omega)
    have h3:=hA (i-1) (by omega)
    have h4:=hba i (by omega) (by omega)
    have h5:=hba (k-i) (by omega) (by omega)
    have he : k-(i-1)=k-i+1 := by omega
    rw [he] at h3
    linarith
  have Hb : b k-a k < b (i+1)-b (i-1) := by
    have h1:=hA i (by omega)
    have h2:=hB i (by omega)
    have h3:=hB (i+1) (by omega)
    have h4:=hba (i-1) (by omega) (by omega)
    have h5:=hba (k-i-1) (by omega) (by omega)
    have he : k-(i+1)=k-i-1 := by omega
    have he' : k-i-1+1=k-i := by omega
    rw [he] at h3
    rw [he'] at h5
    rw [show i-1+1=i by omega] at h4
    linarith
  exact ⟨hD.trans Ha,hD.trans Hb⟩
theorem actual_log_span (n m k : ℕ) (hn : 0 < n) (hm : 0 < m)
    (hnk : divisorCount n=k+1) (hmk : divisorCount m=k+1)
    (hab:∀ i,1 ≤ i → i ≤ k → logDivisor n i < logDivisor m i)
    (hba:∀ i,1 ≤ i → i < k → logDivisor m i < logDivisor n (i+1)) :
    ∀ i,2 ≤ i → i+2 ≤ k → 
      logDivisor m 1-logDivisor n 1 < logDivisor n (i+1)-logDivisor n (i-1) ∧
        logDivisor m 1-logDivisor n 1 < logDivisor m (i+1)-logDivisor m (i-1) := by
  apply equal_orientation_span
  · intro i hi
    have H := logDivisor_reflection n i (by omega)
    have he : divisorCount n-1-i=k-i := by omega
    have he' : divisorAt n k=n := by
      have := divisorAt_last n hn
      rwa [hnk, Nat.add_sub_cancel] at this
    rw [he] at H
    simpa [logDivisor,he'] using H
  · intro i hi
    have H := logDivisor_reflection m i (by omega)
    have he : divisorCount m-1-i=k-i := by omega
    have he' : divisorAt m k=m := by
      have := divisorAt_last m hm
      rwa [hmk, Nat.add_sub_cancel] at this
    rw [he] at H
    simpa [logDivisor,he'] using H
  · exact hab
  · exact hba
theorem divisorAt_surjective (n d : ℕ) (hd : d∈n.divisors) :
    ∃ i, i < divisorCount n ∧ divisorAt n i=d := by
  rw [←Nat.image_fst_divisorsAntidiagonal] at hd
  obtain ⟨p,hp,hpd⟩ := mem_image.1 hd
  have hp' : p∈n.divisorsAntidiagonalList := by simpa using hp
  obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.1 hp'
  refine ⟨i,hi,?_⟩
  unfold divisorAt
  rw [List.getD_eq_getElem _ _ hi,he,hpd]
theorem divisorAt_nontrivial (n i : ℕ) (hn : 0 < n) (hi : 0 < i) (hbound : i < divisorCount n) :
    1 < divisorAt n i := by
  simpa [divisorAt_zero n hn] using divisorAt_strict n 0 i hi hbound
theorem divisorAt_one_minFac (n : ℕ) (hn : 0 < n) (hc : 1 < divisorCount n) :
    divisorAt n 1=n.minFac := by
  have h1 := divisorAt_nontrivial n 1 hn (by omega) hc
  have hnd := Nat.dvd_of_mem_divisors (divisorAt_mem n 1 hc)
  have hmin := Nat.minFac_le_of_dvd (by omega : 2 ≤ divisorAt n 1) hnd
  have hN : 1 < n := (h1.trans_le (Nat.le_of_dvd hn hnd))
  have hp:=Nat.minFac_prime (by omega : n≠1)
  have hmem : n.minFac∈n.divisors := Nat.mem_divisors.2 ⟨Nat.minFac_dvd n,hn.ne'⟩
  obtain ⟨j,hj,he⟩ := divisorAt_surjective n _ hmem
  have hj0 : 0 < j := by
    by_contra! H
    have hjz : j=0 := by omega
    rw [hjz,divisorAt_zero n hn] at he
    exact hp.ne_one he.symm
  have hle : divisorAt n 1 ≤ divisorAt n j := by
    by_cases H : j=1
    · simp [H]
    · exact (divisorAt_strict n 1 j (by omega) hj).le
  rw [he] at hle
  exact le_antisymm hle hmin
theorem no_shared_nontrivial (m n d : ℕ) (h : Interlock m n) (hd : 1 < d)
    (hdm : d∣m) (hdn : d∣n)
    (hex:∃ a : ℕ,1 < a ∧ a≠d ∧ (a∣m ∨ a∣n)) : False := by
  classical
  let P:=fun k : ℕ=>∃ a : ℕ,1 < a∧a≠d∧(a∣m∨a∣n)∧(a-d+(d-a))=k
  have hP : ∃ k,P k := by
    obtain ⟨a,ha,hne,hdiv⟩ := hex
    exact ⟨(a-d+(d-a)),a,ha,hne,hdiv,rfl⟩
  obtain ⟨a,ha,hne,hdiv,hk⟩ := Nat.find_spec hP
  have H : ∃ c : ℕ,1 < c∧c≠d∧(c∣m∨c∣n)∧(c-d+(d-c)) < (a-d+(d-a)) := by
    rcases hdiv with ham|han
    · rcases lt_or_gt_of_ne hne with hlt|hgt
      · obtain ⟨c,hac,hcd,hcn⟩ := h.1 a d ha hlt ham hdm
        exact ⟨c,by omega,by omega,Or.inr hcn,by omega⟩
      · obtain ⟨c,hdc,hca,hcn⟩ := h.1 d a hd hgt hdm ham
        exact ⟨c,by omega,by omega,Or.inr hcn,by omega⟩
    · rcases lt_or_gt_of_ne hne with hlt|hgt
      · obtain ⟨c,hac,hcd,hcm⟩ := h.2 a d ha hlt han hdn
        exact ⟨c,by omega,by omega,Or.inl hcm,by omega⟩
      · obtain ⟨c,hdc,hca,hcm⟩ := h.2 d a hd hgt hdn han
        exact ⟨c,by omega,by omega,Or.inl hcm,by omega⟩
  obtain ⟨c,hc,hne',hdiv',hdist⟩ := H
  exact not_lt_of_ge (Nat.find_min' hP ⟨c,hc,hne',hdiv',rfl⟩) (hdist.trans_eq hk)
theorem divisorAt_le (n i j : ℕ) (hij : i ≤ j) (hj : j < divisorCount n) :
    divisorAt n i ≤ divisorAt n j := by
  rcases lt_or_eq_of_le hij with H|H
  · exact (divisorAt_strict n i j H hj).le
  · simp [H]
theorem equal_interlock_orientation (n m k : ℕ) (hn : 0 < n) (hm : 0 < m)
    (hnk : divisorCount n=k+1) (hmk : divisorCount m=k+1)
    (h : Interlock m n) (hfirst : divisorAt n 1 < divisorAt m 1) :
    ∀ i : ℕ,1 ≤ i → i ≤ k → divisorAt n i < divisorAt m i ∧
      (2 ≤ i → divisorAt m (i-1) < divisorAt n i) := by
  intro i
  induction i with
  | zero => omega
  | succ i ih =>
    intro hi hik
    by_cases h0 : i=0
    · subst i
      exact ⟨hfirst,by omega⟩
    · have hi1 : 1 ≤ i := by omega
      have hik' : i ≤ k := by omega
      obtain ⟨hAB,hprev⟩ := ih hi1 hik'
      have han : divisorAt n i∣n := Nat.dvd_of_mem_divisors (divisorAt_mem n i (by omega))
      have han' : divisorAt n (i+1)∣n := Nat.dvd_of_mem_divisors (divisorAt_mem n (i+1) (by omega))
      have hbm : divisorAt m i∣m := Nat.dvd_of_mem_divisors (divisorAt_mem m i (by omega))
      have hbm' : divisorAt m (i+1)∣m := Nat.dvd_of_mem_divisors (divisorAt_mem m (i+1) (by omega))
      obtain ⟨c,hac,hca,hcm⟩ := h.2 (divisorAt n i) (divisorAt n (i+1))
        (divisorAt_nontrivial n i hn (by omega) (by omega))
        (divisorAt_strict n i (i+1) (by omega) (by omega)) han han'
      obtain ⟨j,hj,hjc⟩ := divisorAt_surjective m c (Nat.mem_divisors.2 ⟨hcm,hm.ne'⟩)
      have hji : i ≤ j := by
        by_contra! H
        by_cases Hz : j=0
        · rw [Hz,divisorAt_zero m hm] at hjc
          have h1 := divisorAt_nontrivial n i hn (by omega) (by omega)
          omega
        · have H' := divisorAt_le m j (i-1) (by omega) (by omega)
          have H'' := hprev (by omega)
          omega
      have hBnext : divisorAt m i < divisorAt n (i+1) := by
        have := divisorAt_le m i j hji hj
        omega
      obtain ⟨d,hbd,hdb,hdn⟩ := h.1 (divisorAt m i) (divisorAt m (i+1))
        (divisorAt_nontrivial m i hm (by omega) (by omega))
        (divisorAt_strict m i (i+1) (by omega) (by omega)) hbm hbm'
      obtain ⟨l,hl,hld⟩ := divisorAt_surjective n d (Nat.mem_divisors.2 ⟨hdn,hn.ne'⟩)
      have hil : i+1 ≤ l := by
        by_contra! H
        have := divisorAt_le n l i (by omega) (by omega)
        omega
      have hAnext : divisorAt n (i+1) < divisorAt m (i+1) := by
        have := divisorAt_le n (i+1) l hil hl
        omega
      exact ⟨hAnext,by intro _; simpa using hBnext⟩
theorem actual_equal_count_obstruction (n m k : ℕ) (hn : 0 < n) (hm : 0 < m)
    (hnk : divisorCount n=k+1) (hmk : divisorCount m=k+1) (hk : 4 ≤ k)
    (h : Interlock m n) :
    ∀ i : ℕ,2 ≤ i → i+2 ≤ k → 
      0 < |Real.log (m.minFac : ℝ)-Real.log (n.minFac : ℝ)| ∧
      |Real.log (m.minFac : ℝ)-Real.log (n.minFac : ℝ)| < logDivisor n (i+1)-logDivisor n (i-1) ∧
      |Real.log (m.minFac : ℝ)-Real.log (n.minFac : ℝ)| < logDivisor m (i+1)-logDivisor m (i-1) := by
  intro i hi hik
  have hne : divisorAt n 1≠divisorAt m 1 := by
    intro H
    have hd1:=divisorAt_nontrivial n 1 hn (by omega) (by omega)
    have hdm := Nat.dvd_of_mem_divisors (divisorAt_mem m 1 (by omega))
    have hdn := Nat.dvd_of_mem_divisors (divisorAt_mem n 1 (by omega))
    have h2:=divisorAt_strict n 1 2 (by omega) (by omega)
    have hd2:=Nat.dvd_of_mem_divisors (divisorAt_mem n 2 (by omega))
    exact no_shared_nontrivial m n (divisorAt n 1) h hd1 (H ▸ hdm) hdn
      ⟨divisorAt n 2,hd1.trans h2,by omega,Or.inr hd2⟩
  have hnf:=divisorAt_one_minFac n hn (by omega)
  have hmf:=divisorAt_one_minFac m hm (by omega)
  have HE1 : logDivisor n 1=Real.log (n.minFac : ℝ) := by simp [logDivisor,hnf]
  have HE2 : logDivisor m 1=Real.log (m.minFac : ℝ) := by simp [logDivisor,hmf]
  rw [←HE1,←HE2]
  rcases lt_or_gt_of_ne hne with H|H
  · have HAlt:=equal_interlock_orientation n m k hn hm hnk hmk h H
    have H1 : ∀ j : ℕ,1 ≤ j → j ≤ k → logDivisor n j < logDivisor m j := by
      intro j hj hjk
      exact Real.log_lt_log (by exact_mod_cast Nat.pos_of_mem_divisors (divisorAt_mem n j (by omega)))
        (by exact_mod_cast (HAlt j hj hjk).1)
    have H2 : ∀ j : ℕ,1 ≤ j → j < k → logDivisor m j < logDivisor n (j+1) := by
      intro j hj hjk
      have Hb := (HAlt (j+1) (by omega) (by omega)).2 (by omega)
      exact Real.log_lt_log (by exact_mod_cast Nat.pos_of_mem_divisors (divisorAt_mem m j (by omega)))
        (by simpa using (show (divisorAt m (j+1-1):ℝ) < divisorAt n (j+1) by exact_mod_cast Hb))
    have hs:=actual_log_span n m k hn hm hnk hmk H1 H2 i hi hik
    rw [abs_of_pos (sub_pos.2 (H1 1 (by omega) (by omega)))]
    exact ⟨sub_pos.2 (H1 1 (by omega) (by omega)),hs⟩
  · have HAlt:=equal_interlock_orientation m n k hm hn hmk hnk ⟨h.2,h.1⟩ H
    have H1 : ∀ j : ℕ,1 ≤ j → j ≤ k → logDivisor m j < logDivisor n j := by
      intro j hj hjk
      exact Real.log_lt_log (by exact_mod_cast Nat.pos_of_mem_divisors (divisorAt_mem m j (by omega)))
        (by exact_mod_cast (HAlt j hj hjk).1)
    have H2 : ∀ j : ℕ,1 ≤ j → j < k → logDivisor n j < logDivisor m (j+1) := by
      intro j hj hjk
      have Hb := (HAlt (j+1) (by omega) (by omega)).2 (by omega)
      exact Real.log_lt_log (by exact_mod_cast Nat.pos_of_mem_divisors (divisorAt_mem n j (by omega)))
        (by simpa using (show (divisorAt n (j+1-1):ℝ) < divisorAt m (j+1) by exact_mod_cast Hb))
    have hs:=actual_log_span m n k hm hn hmk hnk H1 H2 i hi hik
    rw [abs_of_neg (sub_neg.2 (H1 1 (by omega) (by omega)))]
    exact ⟨by linarith [H1 1 (by omega) (by omega)],by linarith [hs.2],by linarith [hs.1]⟩
theorem divisor_count_bound (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (h : Interlock m n) :
    divisorCount n ≤ divisorCount m+1 := by
  classical
  by_cases H : 2 ≤ divisorCount n
  · let L := divisorCount n-2
    have hC : ∀ i : Fin L,∃ c : ℕ,
        divisorAt n (i.val+1) < c ∧ c < divisorAt n (i.val+2) ∧ c∣m := by
      intro i
      have hi := i.isLt
      have hi1 : i.val+1 < divisorCount n := by dsimp[L] at hi; omega
      have hi2 : i.val+2 < divisorCount n := by dsimp[L] at hi; omega
      exact h.2 _ _ (divisorAt_nontrivial n _ hn (by omega) hi1)
        (divisorAt_strict n _ _ (by omega) hi2)
        (Nat.dvd_of_mem_divisors (divisorAt_mem n _ hi1))
        (Nat.dvd_of_mem_divisors (divisorAt_mem n _ hi2))
    choose c hc using hC
    have Hcard : Fintype.card (Fin L) ≤ (m.divisors.erase 1).card := by
      rw [←card_univ]
      apply card_le_card_of_injOn c
      · intro i hi
        have h1 : 1 < c i := by
          have hD := divisorAt_nontrivial n (i.val+1) hn (by omega) (by have := i.isLt; dsimp[L] at this; omega)
          exact hD.trans (hc i).1
        exact mem_erase.2 ⟨by omega,Nat.mem_divisors.2 ⟨(hc i).2.2,hm.ne'⟩⟩
      · intro i hi j hj he
        by_contra! hne
        have h_i:=i.isLt
        have h_j:=j.isLt
        dsimp [L] at h_i h_j
        rcases lt_or_gt_of_ne hne with hlt|hlt
        · have hle := divisorAt_le n (i.val+2) (j.val+1) (by omega) (by omega)
          have hi' : c i < divisorAt n (i.val+2):=(hc i).2.1
          have hj' : divisorAt n (j.val+1) < c j:=(hc j).1
          omega
        · have hle := divisorAt_le n (j.val+2) (i.val+1) (by omega) (by omega)
          have hi' : c j < divisorAt n (j.val+2):=(hc j).2.1
          have hj' : divisorAt n (i.val+1) < c i:=(hc i).1
          omega
    rw [Fintype.card_fin,card_erase_of_mem (Nat.one_mem_divisors.2 hm.ne'),←divisorCount_eq] at Hcard
    have hpos : 0 < divisorCount m := by rw [divisorCount_eq]; exact card_pos.2 ⟨1,Nat.one_mem_divisors.2 hm.ne'⟩
    dsimp[L] at Hcard
    omega
  · omega
theorem odd_divisor_count_square (n : ℕ) (h : Odd (divisorCount n)) : IsSquare n := by
  obtain ⟨k,hk⟩ := h
  have hi : k < divisorCount n := by omega
  have H:=divisorAt_reflection n k hi
  have he : divisorCount n-1-k=k := by omega
  rw [he] at H
  exact ⟨divisorAt n k,H.symm⟩
theorem unequal_partner_square (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (h : Interlock m n)
    (hnonsquare:¬IsSquare n) (hneq : divisorCount m≠divisorCount n) : IsSquare m := by
  have H1 := divisor_count_bound m n hm hn h
  have H2 := divisor_count_bound n m hn hm ⟨h.2,h.1⟩
  have heven : Even (divisorCount n) := by
    rcases Nat.even_or_odd (divisorCount n) with H|H
    · exact H
    · exact (hnonsquare (odd_divisor_count_square n H)).elim
  apply odd_divisor_count_square
  obtain ⟨k,hk⟩:=heven
  rcases lt_or_gt_of_ne hneq with hlt|hgt
  · have h : divisorCount m=2*(k-1)+1 := by omega
    exact ⟨k-1,h⟩
  · exact ⟨k,by omega⟩
theorem log_integer_spacing (B p q : ℕ) (hp : 2 ≤ p) (hq : 2 ≤ q)
    (hpB : p ≤ B) (hne : p ≠ q) :
    Real.log (1+1/(B : ℝ)) ≤ |Real.log (q : ℝ)-Real.log (p : ℝ)| := by
  have hB : 0 < (B : ℝ) := by exact_mod_cast (show 0 < B by omega)
  have hp0 : 0 < (p : ℝ) := by exact_mod_cast (show 0 < p by omega)
  have hq0 : 0 < (q : ℝ) := by exact_mod_cast (show 0 < q by omega)
  have h0 : 0 < (1 : ℝ)+1/B := by positivity
  rcases lt_or_gt_of_ne hne with H|H
  · have hlog : Real.log (p : ℝ) < Real.log (q : ℝ) := Real.log_lt_log hp0 (by exact_mod_cast H)
    rw [abs_of_pos (sub_pos.2 hlog),←Real.log_div hq0.ne' hp0.ne']
    apply Real.log_le_log h0
    apply (le_div_iff₀ hp0).2
    have hpb : (p : ℝ)/(B : ℝ) ≤ 1 := (div_le_one hB).2 (by exact_mod_cast hpB)
    have hqp : (p : ℝ)+1 ≤ q := by exact_mod_cast (show p+1 ≤ q by omega)
    rw [add_mul,one_mul,div_mul_eq_mul_div,one_mul]
    linarith
  · have hlog : Real.log (q : ℝ) < Real.log (p : ℝ) := Real.log_lt_log hq0 (by exact_mod_cast H)
    rw [abs_of_neg (sub_neg.2 hlog),neg_sub,←Real.log_div hp0.ne' hq0.ne']
    apply Real.log_le_log h0
    apply (le_div_iff₀ hq0).2
    have hqb : (q : ℝ)/(B : ℝ) ≤ 1 := (div_le_one hB).2 (by exact_mod_cast (show q ≤ B by omega))
    have hpq : (q : ℝ)+1 ≤ p := by exact_mod_cast (show q+1 ≤ p by omega)
    rw [add_mul,one_mul,div_mul_eq_mul_div,one_mul]
    linarith
theorem isolated_nonsquare (A p B : ℕ) (hA : 1 < A) (hp : p.Prime)
    (hsep : A^3 < p) (hlarge:∀ q : ℕ,q.Prime → q∣B → p^3 < q) :
    ¬IsSquare (A*p*B) := by
  intro H
  obtain ⟨z,hz⟩ := H
  have hpd : p∣A*p*B := (dvd_mul_left p A).trans (dvd_mul_right _ _)
  rw [hz] at hpd
  have hpz : p∣z := (hp.dvd_mul.1 hpd).elim id id
  have h2 : p*p∣A*p*B := by rw [hz]; exact Nat.mul_dvd_mul hpz hpz
  have h2' : p*p∣p*(A*B) := by simpa [mul_comm,mul_left_comm,mul_assoc] using h2
  have hd : p∣A*B := (Nat.mul_dvd_mul_iff_left hp.pos).1 h2'
  rcases hp.dvd_mul.1 hd with hA'|hB'
  · have H := Nat.le_of_dvd (by omega : 0 < A) hA'
    have H' : A ≤ A^3 := by simpa using Nat.pow_le_pow_right (by omega : 0 < A) (show 1 ≤ 3 by decide)
    omega
  · have H := hlarge p hp hB'
    have H' : p ≤ p^3 := by simpa using Nat.pow_le_pow_right hp.pos (show 1 ≤ 3 by decide)
    omega
theorem isolated_and_close_triple_nonseparable (A p B K k i : ℕ)
    (hA : 0 < A) (hc : 3 ≤ A.divisors.card) (hp : p.Prime) (hB : 0 < B) (hsep : A^3 < p)
    (hlarge:∀ q : ℕ,q.Prime → q∣B → p^3 < q)
    (hCount : divisorCount (A*p*B)=k+1) (hk : 4 ≤ k) (hi : 2 ≤ i) (hik : i+2 ≤ k)
    (hMin:(A*p*B).minFac ≤ K)
    (hclose : logDivisor (A*p*B) (i+1)-logDivisor (A*p*B) (i-1) < Real.log (1+1/(K : ℝ))) :
    ∀ m : ℕ,0 < m → ¬Interlock m (A*p*B) := by
  intro m hm h
  let n := A*p*B
  have hn : 0 < n:=Nat.mul_pos (Nat.mul_pos hA hp.pos) hB
  have hA1 : 1 < A := by
    obtain ⟨u,v,hu,_,hud,_⟩ := two_nontrivial_divisors A hA hc
    exact hu.trans_le (Nat.le_of_dvd hA hud)
  have hns := isolated_nonsquare A p B hA1 hp hsep hlarge
  by_cases H : divisorCount m=divisorCount n
  · have hN : divisorCount n=k+1 := hCount
    have hM : divisorCount m=k+1 := H.trans hN
    have hspan := actual_equal_count_obstruction n m k hn hm hN hM hk h i hi hik
    have hn1 : 1 < n := by
      have h := divisorAt_nontrivial n 1 hn (by omega) (by omega)
      exact h.trans_le (Nat.le_of_dvd hn (Nat.dvd_of_mem_divisors (divisorAt_mem n 1 (by omega))))
    have hm1 : 1 < m := by
      have h := divisorAt_nontrivial m 1 hm (by omega) (by omega)
      exact h.trans_le (Nat.le_of_dvd hm (Nat.dvd_of_mem_divisors (divisorAt_mem m 1 (by omega))))
    have hnp := Nat.minFac_prime (by omega : n≠1)
    have hmp := Nat.minFac_prime (by omega : m≠1)
    have hne : n.minFac≠m.minFac := by
      intro he
      rw [he,sub_self,abs_zero] at hspan
      exact lt_irrefl _ hspan.1
    have hgap := log_integer_spacing K n.minFac m.minFac hnp.two_le hmp.two_le hMin hne
    exact (not_lt_of_ge hgap) (hspan.2.1.trans hclose)
  · have hs := unequal_partner_square m n hm hn h hns H
    exact isolated_prime_no_square_partner A p B hA hc hp hB hsep hlarge m hs h
end
end ErdosHall

#print axioms ErdosHall.divisorCount
#print axioms ErdosHall.divisorAt
#print axioms ErdosHall.logDivisor
#print axioms ErdosHall.divisorCount_eq
#print axioms ErdosHall.divisorAt_mem
#print axioms ErdosHall.divisorAt_strict
#print axioms ErdosHall.divisorAt_matches_snd
#print axioms ErdosHall.divisorAt_reflection
#print axioms ErdosHall.logDivisor_reflection
#print axioms ErdosHall.logDivisor_strict
#print axioms ErdosHall.divisorAt_zero
#print axioms ErdosHall.divisorAt_last
#print axioms ErdosHall.equal_orientation_span
#print axioms ErdosHall.actual_log_span
#print axioms ErdosHall.divisorAt_surjective
#print axioms ErdosHall.divisorAt_nontrivial
#print axioms ErdosHall.divisorAt_one_minFac
#print axioms ErdosHall.no_shared_nontrivial
#print axioms ErdosHall.divisorAt_le
#print axioms ErdosHall.equal_interlock_orientation
#print axioms ErdosHall.actual_equal_count_obstruction
#print axioms ErdosHall.divisor_count_bound
#print axioms ErdosHall.odd_divisor_count_square
#print axioms ErdosHall.unequal_partner_square
#print axioms ErdosHall.log_integer_spacing
#print axioms ErdosHall.isolated_nonsquare
#print axioms ErdosHall.isolated_and_close_triple_nonseparable
