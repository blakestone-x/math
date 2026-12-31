import Fox.Telescope
namespace Fox
open scoped Pointwise BigOperators

def padded (D : ℕ) (l : List ℕ) : List ℕ := l ++ List.replicate (D-l.sum) 1

theorem padded_sum (D : ℕ) (l : List ℕ) (hD : l.sum≤D) : (padded D l).sum=D := by
  simp [padded,List.sum_replicate]; omega

theorem padded_length (D : ℕ) (l : List ℕ) : (padded D l).length=l.length+(D-l.sum) := by simp [padded]

theorem padded_bound (H D : ℕ) (l : List ℕ) (hl : ∀ d∈l,d≤H+1) :
    ∀ d∈padded D l,d≤H+1 := by
  intro d hd
  simp only [padded,List.mem_append,List.mem_replicate] at hd
  rcases hd with hd | ⟨_,rfl⟩
  · exact hl d hd
  · omega

theorem padded_deficit (h D : ℕ) (l : List ℕ) (hh : 0<h) :
    ((padded D l).map (fun d=>d-h)).sum=(l.map (fun d=>d-h)).sum := by
  have he : 1-h=0 := by omega
  simp [padded,List.map_append,List.sum_append,List.map_replicate,he]

theorem min_deficit (h : ℕ) (l : List ℕ) :
    (l.map (min h)).sum+(l.map (fun d=>d-h)).sum=l.sum := by
  induction l with
  | nil => simp
  | cons d l ih => simp only [List.map_cons,List.sum_cons]; omega

theorem padded_dilate_card (h D : ℕ) (l : List ℕ) (hh : 0<h) (hD : l.sum≤D) :
    (dilate h (walk (padded D l))).card+(l.map (fun d=>d-h)).sum=h+D := by
  rw [dilate_walk_card _ hh]
  have ha := min_deficit h (padded D l)
  rw [padded_deficit h D l hh,padded_sum D l hD] at ha
  omega

theorem mass_member (m : ℕ → ℤ) (H h : ℕ) (hm : ∀ h>H,m h=0) (hh : 0<h) :
    (m h).natAbs≤mass m H := by
  by_cases hH : h≤H
  · have hmem : h-1∈Finset.range H := Finset.mem_range.mpr (by omega)
    have h1 := Finset.single_le_sum (f := fun i : ℕ => (m (i+1)).natAbs) (fun i _ => Nat.zero_le _) hmem
    have he : h-1+1=h := by omega
    change (m (h-1+1)).natAbs≤mass m H at h1
    rw [he] at h1
    exact h1
  · simp [hm h (by omega)]

def dia (m : ℕ → ℤ) (H : ℕ) :=
  max 1 (max (gapList (alpha m) H).sum (gapList (beta m) H).sum)

theorem dia_pos (m : ℕ → ℤ) (H : ℕ) : 0<dia m H := by unfold dia; omega

theorem dia_le (m : ℕ → ℤ) (H : ℕ) (hm : ∀ h>H,m h=0) :
    dia m H≤4*(H+1)*mass m H+1 := by
  have ht := alpha_beta_total m H hm
  have ha := gapList_sum_le (alpha m) H
  have hb := gapList_sum_le (beta m) H
  have h1 := Nat.mul_le_mul_left (H+1) (show (gapList (alpha m) H).length≤4*mass m H by omega)
  have h2 := Nat.mul_le_mul_left (H+1) (show (gapList (beta m) H).length≤4*mass m H by omega)
  have he : (H+1)*(4*mass m H)=4*(H+1)*mass m H := by ring
  rw [he] at h1 h2
  unfold dia; omega

theorem dia_pad_bound (m : ℕ → ℤ) (H : ℕ) (hH : 0<H) (hm : ∀ h>H,m h=0) :
    dia m H-(gapList (alpha m) H).sum≤3*mass m H+1 ∧
    dia m H-(gapList (beta m) H).sum≤3*mass m H+1 := by
  have hdiff := gapList_diameter_diff m H hH hm
  have h1 := mass_member m H 1 hm (by omega)
  have h2 := mass_member m H 2 hm (by omega)
  have h1a : -(mass m H : ℤ)≤m 1 ∧ m 1≤mass m H := by
    omega
  have h2a : -(mass m H : ℤ)≤m 2 ∧ m 2≤mass m H := by omega
  unfold dia; omega

theorem middle_card_bound (m : ℕ → ℤ) (H : ℕ) (hH : 0<H) (hm : ∀ h>H,m h=0) :
    (walk (padded (dia m H) (gapList (alpha m) H))).card≤7*mass m H+2 ∧
    (walk (padded (dia m H) (gapList (beta m) H))).card≤7*mass m H+2 := by
  have h1 := walk_card_le (padded (dia m H) (gapList (alpha m) H))
  have h2 := walk_card_le (padded (dia m H) (gapList (beta m) H))
  rw [padded_length] at h1 h2
  have ht := alpha_beta_total m H hm
  obtain ⟨ha,hb⟩ := dia_pad_bound m H hH hm
  omega

def qChoice (D : ℕ) := min D (D.sqrt+1)
theorem qChoice_pos (D : ℕ) (hD : 0<D) : 0<qChoice D := by unfold qChoice; omega
theorem qChoice_le (D : ℕ) : qChoice D≤D := min_le_left _ _
theorem qChoice_sqrt (D : ℕ) : qChoice D≤D.sqrt+1 := min_le_right _ _
theorem qChoice_square (D : ℕ) (hD : 0<D) : D≤qChoice D*qChoice D := by
  unfold qChoice
  by_cases h : D≤D.sqrt+1
  · rw [min_eq_left h]
    simpa using Nat.mul_le_mul_left D (show 1≤D by omega)
  · rw [min_eq_right (le_of_not_ge h)]
    exact (Nat.lt_succ_sqrt D).le
theorem qChoice_div (D : ℕ) (hD : 0<D) : D/qChoice D≤qChoice D := by
  have hq := qChoice_pos D hD
  have h1 := qChoice_square D hD
  have h2 : D<(qChoice D+1)*qChoice D := by rw [Nat.add_mul,one_mul]; omega
  have := (Nat.div_lt_iff_lt_mul hq).mpr h2
  omega

theorem source_arbitrary_differences (m : ℕ → ℤ) (H : ℕ) (hH : 0<H)
    (hm : ∀ h>H,m h=0) :
    ∃ A B : Finset ℕ, 0∈A ∧ 0∈B ∧
      (∀ h,1≤h → h≤H → ((h • A).card : ℤ)-(h • B).card=m h) ∧
      (∀ h>H,h • A=h • B) ∧
      (∀ x∈A,x≤24*(H+1)*mass m H+H+7) ∧
      (∀ x∈B,x≤24*(H+1)*mass m H+H+7) ∧
      A.card≤16+7*mass m H+6*(4*(H+1)*mass m H+1).sqrt ∧
      B.card≤16+7*mass m H+6*(4*(H+1)*mass m H+1).sqrt := by
  let D := dia m H
  let q := qChoice D
  let la := gapList (alpha m) H
  let lb := gapList (beta m) H
  let S := walk (padded D la)
  let T := walk (padded D lb)
  let L := 3*D+H+1
  have hd : 0<D := dia_pos _ _
  have hq : 0<q := qChoice_pos _ hd
  have hqd : q≤D := qChoice_le _
  have hla : la.sum≤D := by unfold D dia la; omega
  have hlb : lb.sum≤D := by unfold D dia lb; omega
  have hsa : ∀ x∈S,x≤D := by intro x hx; have he := walk_bound (padded D la) x hx; rwa [padded_sum _ _ hla] at he
  have hsb : ∀ x∈T,x≤D := by intro x hx; have he := walk_bound (padded D lb) x hx; rwa [padded_sum _ _ hlb] at he
  have h0a : 0∈S := zero_walk _
  have h0b : 0∈T := zero_walk _
  have hDa : D∈S := by have he := walk_top (padded D la); rwa [padded_sum _ _ hla] at he
  have hDb : D∈T := by have he := walk_top (padded D lb); rwa [padded_sum _ _ hlb] at he
  refine ⟨race L (outer D q S),race L (outer D q T),race_zero _ _,race_zero _ _,?_,?_,?_,?_,?_,?_⟩
  · intro h hh hH'
    rw [race_card_diff h H D q S T (by omega) hH' hq hqd hsa hsb h0a h0b hDa hDb]
    have ha := padded_dilate_card h D la (by omega) hla
    have hb := padded_dilate_card h D lb (by omega) hlb
    change (dilate h S).card+(la.map (fun d=>d-h)).sum=h+D at ha
    change (dilate h T).card+(lb.map (fun d=>d-h)).sum=h+D at hb
    have hdiff := gapList_deficit_diff m H h
    change ((lb.map (fun d=>d-h)).sum : ℤ)-(la.map (fun d=>d-h)).sum=weighted m H h at hdiff
    rw [weighted_telescope m H h (by omega) (by omega),hm (H+1) (by omega),hm (H+2) (by omega)] at hdiff
    simp only [mul_zero,sub_zero,add_zero] at hdiff
    omega
  · intro h hh
    apply race_eventual h L D q S T (by omega) hq hqd hsa hsb
    have h1 : ∀ d∈padded D la,d≤h := by
      intro d he
      have := padded_bound H D la (fun d hd => gapList_bound _ _ _ hd) d he
      omega
    have h2 : ∀ d∈padded D lb,d≤h := by
      intro d he
      have := padded_bound H D lb (fun d hd => gapList_bound _ _ _ hd) d he
      omega
    change dilate h (walk (padded D la))=dilate h (walk (padded D lb))
    rw [dilate_walk_full _ (by omega) _ h1,dilate_walk_full _ (by omega) _ h2,padded_sum _ _ hla,padded_sum _ _ hlb]
  · intro x hx
    have h1 := race_bound L D q S hqd hsa (by dsimp [L]; omega) x hx
    have h2 := dia_le m H hm
    change D≤4*(H+1)*mass m H+1 at h2
    dsimp [L] at h1
    have he : 24*(H+1)*mass m H=6*(4*(H+1)*mass m H) := by ring
    rw [he]
    omega
  · intro x hx
    have h1 := race_bound L D q T hqd hsb (by dsimp [L]; omega) x hx
    have h2 := dia_le m H hm
    change D≤4*(H+1)*mass m H+1 at h2
    dsimp [L] at h1
    have he : 24*(H+1)*mass m H=6*(4*(H+1)*mass m H) := by ring
    rw [he]
    omega
  · have h1 := race_card L D q S
    have h2 := sparse_card D q
    have h3 := qChoice_div D hd
    obtain ⟨ha,hb⟩ := middle_card_bound m H hH hm
    change S.card≤7*mass m H+2 at ha
    have h4 := qChoice_sqrt D
    have h5 := Nat.sqrt_le_sqrt (dia_le m H hm)
    change D/q≤q at h3
    change q≤D.sqrt+1 at h4
    change D.sqrt≤_ at h5
    omega
  · have h1 := race_card L D q T
    have h2 := sparse_card D q
    have h3 := qChoice_div D hd
    obtain ⟨ha,hb⟩ := middle_card_bound m H hH hm
    change T.card≤7*mass m H+2 at hb
    have h4 := qChoice_sqrt D
    have h5 := Nat.sqrt_le_sqrt (dia_le m H hm)
    change D/q≤q at h3
    change q≤D.sqrt+1 at h4
    change D.sqrt≤_ at h5
    omega


theorem source_sign_patterns (m : ℕ → ℤ) (H : ℕ) (hH : 0<H)
    (hm : ∀ h>H,m h=0) (hsgn : ∀ h,1≤h → h≤H → (m h).natAbs≤1) :
    ∃ A B : Finset ℕ, 0∈A ∧ 0∈B ∧
      (∀ h,1≤h → h≤H → ((h • A).card : ℤ)-(h • B).card=m h) ∧
      (∀ h>H,h • A=h • B) ∧
      (∀ x∈A,x≤24*(H+1)*H+H+7) ∧
      (∀ x∈B,x≤24*(H+1)*H+H+7) ∧ A.card≤19*H+22 ∧ B.card≤19*H+22 := by
  have hM : mass m H≤H := by
    unfold mass
    calc
      _ ≤ ∑ _i∈Finset.range H, (1:ℕ) := Finset.sum_le_sum (fun i hi => hsgn (i+1) (by omega) (by have := Finset.mem_range.mp hi; omega))
      _ = H := by simp
  obtain ⟨A,B,h0A,h0B,hd,he,hA,hB,hcA,hcB⟩ := source_arbitrary_differences m H hH hm
  have hdM := Nat.mul_le_mul_left (24*(H+1)) hM
  have hsM := Nat.mul_le_mul_left (4*(H+1)) hM
  have hsq : (4*(H+1)*mass m H+1).sqrt≤2*H+1 := by
    have hb : 4*(H+1)*mass m H+1≤(2*H+1)*(2*H+1) := by
      have hh : (2*H+1)*(2*H+1)=4*(H+1)*H+1 := by ring
      rw [hh]; omega
    rw [←Nat.sqrt_eq (2*H+1)]
    exact Nat.sqrt_le_sqrt hb
  exact ⟨A,B,h0A,h0B,hd,he,fun x hx => (hA x hx).trans (by omega),
    fun x hx => (hB x hx).trans (by omega),by omega,by omega⟩


#print axioms Fox.padded_sum
#print axioms Fox.padded_length
#print axioms Fox.padded_bound
#print axioms Fox.padded_deficit
#print axioms Fox.min_deficit
#print axioms Fox.padded_dilate_card
#print axioms Fox.mass_member
#print axioms Fox.dia_pos
#print axioms Fox.dia_le
#print axioms Fox.dia_pad_bound
#print axioms Fox.middle_card_bound
#print axioms Fox.qChoice_pos
#print axioms Fox.qChoice_le
#print axioms Fox.qChoice_sqrt
#print axioms Fox.qChoice_square
#print axioms Fox.qChoice_div
#print axioms Fox.source_arbitrary_differences
#print axioms Fox.source_sign_patterns

end Fox
