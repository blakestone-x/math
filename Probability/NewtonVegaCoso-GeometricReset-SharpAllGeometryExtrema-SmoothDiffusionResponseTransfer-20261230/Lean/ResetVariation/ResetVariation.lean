import Mathlib.Tactic
namespace ResetVariation
set_option maxHeartbeats 0
def down (H : Nat→Int) (n : Nat) : Nat :=
  ∑ i∈Finset.range n,(H i-H (i+1)).toNat
def up (H : Nat→Int) (n : Nat) : Nat := down (fun i=>-H i) n
theorem down_mono (H : Nat→Int) {a b : Nat} (h : a≤b) : down H a≤down H b := by
  unfold down
  exact Finset.sum_le_sum_of_subset (Finset.range_mono h)
theorem down_succ (H : Nat→Int) (n : Nat) :
    down H (n+1)=down H n+(H n-H (n+1)).toNat := Finset.sum_range_succ _ _
theorem down_segment (H : Nat→Int) {a b : Nat} (h : a≤b) :
    H a-H b≤(down H b:Int)-(down H a:Int) := by
  induction b,h using Nat.le_induction with
  | base=>simp
  | succ b hab ih =>
    rw [down_succ,Nat.cast_add,Int.ofNat_toNat]
    have hmax := le_max_left (H b-H (b+1)) 0
    omega
theorem up_segment (H : Nat→Int) {a b : Nat} (h : a≤b) :
    H b-H a≤(up H b:Int)-(up H a:Int) := by
  unfold up
  have h' := down_segment (fun i=>-H i) h
  dsimp only at h'
  omega
theorem up_mono (H : Nat→Int) {a b : Nat} (h : a≤b) : up H a≤up H b := down_mono _ h
def AlternatingFrom (H : Nat→Int) (w : Nat→Nat) (l : Nat) (positive : Bool) : Prop :=
  (∀ i<l,w i<w (i+1)) ∧
    ∀ i≤l,if (i%2=0)=(positive=true) then 0<H (w i) else H (w i)<0
theorem alt_mono {H : Nat→Int} {w : Nat→Nat} {l : Nat} {p : Bool}
    (h : AlternatingFrom H w l p) {i j : Nat} (hij : i≤j) (hj : j≤l) : w i≤w j := by
  induction j,hij using Nat.le_induction with
  | base=>exact le_rfl
  | succ j hij ih =>
    exact (ih (by omega)).trans (h.1 j (by omega)).le
theorem alternating_neg_budget {H : Nat→Int} {w : Nat→Nat} {l : Nat}
    (h : AlternatingFrom H w l false) :
    ∀ i≤l,if i%2=0 then i≤down H (w i) else i≤down H (w i)+1 := by
  intro i hi
  induction i with
  | zero=>simp
  | succ i ih =>
    have hip : i≤l := by omega
    have hprev := ih hip
    have hm := down_mono H (h.1 i (by omega)).le
    have hs := down_segment H (h.1 i (by omega)).le
    have hsign := h.2 i hip
    have hsign' := h.2 (i+1) hi
    by_cases he:i%2=0
    · have hne : (i+1)%2≠0 := by omega
      simp [he,hne] at hprev hsign hsign' ⊢
      omega
    · have he' : (i+1)%2=0 := by omega
      simp [he,he'] at hprev hsign hsign' ⊢
      omega
theorem off_midpoint_sharp_bound {H : Nat→Int} {w : Nat→Nat} {l n : Nat}
    (h : AlternatingFrom H w l false) (hend : H n=0) (hw : w l≤n) :
    l≤down H n := by
  have hb := alternating_neg_budget h l le_rfl
  have hm := down_mono H hw
  have hs := down_segment H hw
  have hsign := h.2 l le_rfl
  by_cases he:l%2=0
  · simp [he] at hb
    omega
  · simp [he] at hb hsign
    omega
theorem alternating_pos_budget {H : Nat→Int} {w : Nat→Nat} {l : Nat}
    (h : AlternatingFrom H w l true) (hzero : H 0=0) :
    ∀ i≤l,(if i%2=0 then i+1≤up H (w i)∧i≤down H (w i)
          else i≤up H (w i)∧i+1≤down H (w i)) := by
  intro i hi
  induction i with
  | zero=>
    have hs := up_segment H (a:=0) (b:=w 0) (Nat.zero_le _)
    have hsign := h.2 0 (Nat.zero_le _)
    have hh : up H 0=0 := by simp [up,down]
    rw [hzero,hh] at hs
    simp at hsign ⊢
    omega
  | succ i ih =>
    have hip : i≤l := by omega
    have hprev := ih hip
    have hd := down_mono H (h.1 i (by omega)).le
    have hu := up_mono H (h.1 i (by omega)).le
    have hds := down_segment H (h.1 i (by omega)).le
    have hus := up_segment H (h.1 i (by omega)).le
    have hsign := h.2 i hip
    have hsign' := h.2 (i+1) hi
    by_cases he:i%2=0
    · have hne : (i+1)%2≠0 := by omega
      simp [he,hne] at hprev hsign hsign' ⊢
      omega
    · have he' : (i+1)%2=0 := by omega
      simp [he,he'] at hprev hsign hsign' ⊢
      omega
theorem midpoint_positive_bound {H : Nat→Int} {w : Nat→Nat} {l n : Nat}
    (h : AlternatingFrom H w l true) (hzero : H 0=0) (hend : H n=0) (hw : w l≤n) :
    l+1≤down H n∧l+1≤up H n := by
  have hB := alternating_pos_budget h hzero l le_rfl
  have hd := down_mono H hw
  have hu := up_mono H hw
  have hds := down_segment H hw
  have hus := up_segment H hw
  have hsign := h.2 l le_rfl
  by_cases he:l%2=0
  · simp [he] at hB hsign
    omega
  · simp [he] at hB hsign
    omega
theorem negate_alternating {H : Nat→Int} {w : Nat→Nat} {l : Nat} {p : Bool}
    (h : AlternatingFrom H w l p) : AlternatingFrom (fun i=>-H i) w l (!p) := by
  refine ⟨h.1,?_⟩
  intro i hi
  have hs := h.2 i hi
  cases p <;> by_cases he:i%2=0 <;> simp_all
theorem down_neg (H : Nat→Int) (n : Nat) : down (fun i=>-H i) n=up H n := rfl
theorem up_neg (H : Nat→Int) (n : Nat) : up (fun i=>-H i) n=down H n := by simp [up]
theorem midpoint_sharp_bound {H : Nat→Int} {w : Nat→Nat} {l n : Nat} {p : Bool}
    (h : AlternatingFrom H w l p) (hzero : H 0=0) (hend : H n=0) (hw : w l≤n) :
    l+1≤min (down H n) (up H n) := by
  cases p
  · have h' := midpoint_positive_bound (negate_alternating h) (by simp [hzero]) (by simp [hend]) hw
    rw [down_neg,up_neg] at h'
    exact le_min h'.2 h'.1
  · have h' := midpoint_positive_bound h hzero hend hw
    exact le_min h'.1 h'.2
theorem monotone_counts_down (A B : Nat→Nat) (n : Nat) (hA : Monotone (fun i=>-(A i:Int))) (hB : Monotone (fun i=>-(B i:Int))) :
    down (fun i=>(A i:Int)-(B i:Int)) n≤A 0-A n := by
  induction n with
  | zero=>simp [down]
  | succ n ih =>
    rw [down_succ]
    have ha : A (n+1)≤A n := by
      have h:=hA (show n≤n+1 by omega)
      dsimp only at h
      exact_mod_cast (show (A (n+1):Int)≤A n by omega)
    have hb : B (n+1)≤B n := by
      have h:=hB (show n≤n+1 by omega)
      dsimp only at h
      exact_mod_cast (show (B (n+1):Int)≤B n by omega)
    have h0 : A (n+1)≤A 0 := by
      have h:=hA (Nat.zero_le (n+1))
      dsimp only at h
      exact_mod_cast (show (A (n+1):Int)≤A 0 by omega)
    have hn : A n≤A 0 := by
      have h:=hA (Nat.zero_le n)
      dsimp only at h
      exact_mod_cast (show (A n:Int)≤A 0 by omega)
    have hh : ((A n:Int)-B n-((A (n+1):Int)-B (n+1))).toNat≤A n-A (n+1) := by
      omega
    omega
theorem monotone_counts_up (A B : Nat→Nat) (n : Nat) (hA : Monotone (fun i=>-(A i:Int))) (hB : Monotone (fun i=>-(B i:Int))) :
    up (fun i=>(A i:Int)-(B i:Int)) n≤B 0-B n := by
  unfold up
  have he : (fun i=>-((A i:Int)-(B i:Int)))=(fun i=>(B i:Int)-(A i:Int)) := by funext i; ring
  rw [he]
  exact monotone_counts_down B A n hB hA
noncomputable def tailCount (A : Finset ℝ) (x : ℝ) : Nat :=
  (A.filter (fun a=>x≤a)).card
theorem tailCount_antitone (A : Finset ℝ) : Antitone (tailCount A) := by
  intro x y hxy
  exact Finset.card_le_card (fun a ha=>Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp ha).1,hxy.trans (Finset.mem_filter.mp ha).2⟩)
theorem tailCount_zero (A : Finset ℝ) (hA : ∀ a∈A,0<a) : tailCount A 0=A.card := by
  unfold tailCount
  rw [Finset.filter_eq_self.mpr (fun a ha=>(hA a ha).le)]
theorem tailCount_one (A : Finset ℝ) (hA : ∀ a∈A,a<1) : tailCount A 1=0 := by
  unfold tailCount
  rw [Finset.filter_eq_empty_iff.mpr (fun a ha=>not_le_of_gt (hA a ha))]
  rfl
noncomputable def spectralTail (A B : Finset ℝ) (x : ℝ) : Int := (tailCount A x:Int)-(tailCount B x:Int)
theorem tail_monotone_neg (A : Finset ℝ) (x : Nat→ℝ) (hx : Monotone x) :
    Monotone (fun i=>-(tailCount A (x i):Int)) := by
  intro i j hij
  have h := tailCount_antitone A (hx hij)
  exact_mod_cast (show -((tailCount A (x i):Int))≤-(tailCount A (x j):Int) by omega)
theorem midpoint_spectral_bound (A B : Finset ℝ) (hA : ∀a∈A,0<a∧a<1) (hB : ∀b∈B,0<b∧b<1)
    (he : A.card=B.card) (x : Nat→ℝ) (hx : Monotone x) {n l : Nat}
    (h0 : x 0=0) (hn : x n=1) (w : Nat→Nat) (hw : w l≤n) {p : Bool}
    (halt : AlternatingFrom (fun i=>spectralTail A B (x i)) w l p) :
    l+1≤A.card := by
  let H (i : Nat) := spectralTail A B (x i)
  have h0' : H 0=0 := by simp [H,spectralTail,h0,tailCount_zero A (fun a ha=>(hA a ha).1),tailCount_zero B (fun b hb=>(hB b hb).1),he]
  have hn' : H n=0 := by simp [H,spectralTail,hn,tailCount_one A (fun a ha=>(hA a ha).2),tailCount_one B (fun b hb=>(hB b hb).2)]
  have h := midpoint_sharp_bound halt h0' hn' hw
  have hd := monotone_counts_down (fun i=>tailCount A (x i)) (fun i=>tailCount B (x i)) n (tail_monotone_neg A x hx) (tail_monotone_neg B x hx)
  change down H n≤tailCount A (x 0)-tailCount A (x n) at hd
  rw [h0,hn,tailCount_zero A (fun a ha=>(hA a ha).1),tailCount_one A (fun a ha=>(hA a ha).2),Nat.sub_zero] at hd
  exact (h.trans (min_le_left _ _)).trans hd
noncomputable def extendedPos (A : Finset ℝ) (x : Nat→ℝ) : Nat→Nat
| 0=>A.card
| n+1=>tailCount A (x (n+1))
noncomputable def extendedNeg (A B : Finset ℝ) (x : Nat→ℝ) : Nat→Nat
| 0=>max (A.card+1) B.card
| n+1=>tailCount B (x (n+1))
noncomputable def extendedTail (A B : Finset ℝ) (x : Nat→ℝ) (i : Nat) : Int :=
  (extendedPos A x i:Int)-(extendedNeg A B x i:Int)
theorem extendedPos_antitone (A : Finset ℝ) (x : Nat→ℝ) (hx : Monotone x) : Antitone (extendedPos A x) := by
  intro i j hij
  cases i <;> cases j
  · exact le_rfl
  · exact Finset.card_le_card (Finset.filter_subset _ _)
  · omega
  · exact tailCount_antitone A (hx hij)
theorem extendedNeg_antitone (A B : Finset ℝ) (x : Nat→ℝ) (hx : Monotone x) : Antitone (extendedNeg A B x) := by
  intro i j hij
  cases i <;> cases j
  · exact le_rfl
  · exact (Finset.card_le_card (Finset.filter_subset _ _)).trans (le_max_right _ _)
  · omega
  · exact tailCount_antitone B (hx hij)
theorem extendedTail_start_negative (A B : Finset ℝ) (x : Nat→ℝ) : extendedTail A B x 0<0 := by
  change (A.card:Int)-(max (A.card+1) B.card:Nat)<0
  have h := le_max_left (A.card+1) B.card
  omega
theorem off_midpoint_spectral_bound (A B : Finset ℝ) (hA : ∀a∈A,0<a∧a<1) (hB : ∀b∈B,0<b∧b<1)
    (x : Nat→ℝ) (hx : Monotone x) {n l : Nat} (hn0 : 0<n) (hn : x n=1)
    (w : Nat→Nat) (hw : w l≤n)
    (halt : AlternatingFrom (extendedTail A B x) w l false) : l≤A.card := by
  have ha := extendedPos_antitone A x hx
  have hb := extendedNeg_antitone A B x hx
  have ha' : Monotone (fun i=>-(extendedPos A x i:Int)) := by
    intro i j hij
    change -(extendedPos A x i:Int)≤-(extendedPos A x j:Int)
    have h:=ha hij
    omega
  have hb' : Monotone (fun i=>-(extendedNeg A B x i:Int)) := by
    intro i j hij
    change -(extendedNeg A B x i:Int)≤-(extendedNeg A B x j:Int)
    have h:=hb hij
    omega
  have hd := monotone_counts_down (extendedPos A x) (extendedNeg A B x) n ha' hb'
  have hnA : extendedPos A x n=0 := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn0)
    simp [extendedPos,hn,tailCount_one A (fun a ha=>(hA a ha).2)]
  have hnB : extendedNeg A B x n=0 := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn0)
    simp [extendedNeg,hn,tailCount_one B (fun a ha=>(hB a ha).2)]
  have hlast : extendedTail A B x n=0 := by simp [extendedTail,hnA,hnB]
  change down (extendedTail A B x) n≤A.card-extendedPos A x n at hd
  rw [hnA,Nat.sub_zero] at hd
  exact (off_midpoint_sharp_bound halt hlast hw).trans hd
def signGroup (j : Nat) : Int := if j%2=0 then 1 else -1
def groupMultiplicity (m j : Nat) : Nat := if j+1=m then 1 else 2
theorem signGroup_succ (j : Nat) : signGroup (j+1)= -signGroup j := by
  unfold signGroup
  by_cases h:j%2=0
  · have h' : (j+1)%2≠0 := by omega
    simp [h,h']
  · have h' : (j+1)%2=0 := by omega
    simp [h,h']
theorem sum_Ico_bottom (f : Nat→Int) {j m : Nat} (hj : j<m) :
    (∑ k∈Finset.Ico j m,f k)=f j+∑ k∈Finset.Ico (j+1) m,f k := by
  rw [Finset.sum_Ico_eq_sub f hj.le,Finset.sum_Ico_eq_sub f (by omega),Finset.sum_range_succ]
  ring
theorem group_signed_tail {m j : Nat} (hj : j<m) :
    ∑ k∈Finset.Ico j m,(groupMultiplicity m k:Int)*signGroup k=signGroup j := by
  have H (d : Nat) : ∀ j m : Nat,j<m→m-j=d→
      ∑ k∈Finset.Ico j m,(groupMultiplicity m k:Int)*signGroup k=signGroup j := by
    induction d using Nat.strong_induction_on with
    | h d ih =>
      intro j m hj hd
      rw [sum_Ico_bottom _ hj]
      by_cases he:j+1=m
      · rw [he]
        simp [groupMultiplicity,he]
      · have hlt : j+1<m := by omega
        have hd' : m-(j+1)<d := by omega
        rw [ih _ hd' _ _ hlt rfl]
        simp [groupMultiplicity,he,signGroup_succ]
        ring
  exact H _ _ _ hj rfl
theorem group_total_count {m : Nat} (hm : 0<m) :
    ∑ k∈Finset.range m,groupMultiplicity m k=2*m-1 := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hm)
  rw [Finset.sum_range_succ]
  have h : ∑ k∈Finset.range d,groupMultiplicity (d+1) k=∑ k∈Finset.range d,2 := by
    apply Finset.sum_congr rfl
    intro k hk
    have hl := Finset.mem_range.mp hk
    simp [groupMultiplicity,ne_of_lt hl]
  rw [h]
  simp [groupMultiplicity]
  omega
def positiveCount (m : Nat) : Nat :=
  ∑ k∈Finset.range m,if k%2=0 then groupMultiplicity m k else 0
def negativeCount (m : Nat) : Nat :=
  ∑ k∈Finset.range m,if k%2=0 then 0 else groupMultiplicity m k
theorem group_counts {m : Nat} (hm : 0<m) : positiveCount m=m ∧ negativeCount m=m-1 := by
  have he : positiveCount m+negativeCount m=2*m-1 := by
    unfold positiveCount negativeCount
    rw [←Finset.sum_add_distrib,←group_total_count hm]
    apply Finset.sum_congr rfl
    intro k hk
    split <;> simp_all
  have hs : (positiveCount m:Int)-(negativeCount m:Int)=1 := by
    unfold positiveCount negativeCount
    push_cast
    rw [←Finset.sum_sub_distrib]
    have hh := group_signed_tail (j:=0) hm
    rw [show Finset.Ico 0 m=Finset.range m by ext k; simp] at hh
    rw [←show signGroup 0=1 by simp [signGroup],←hh]
    apply Finset.sum_congr rfl
    intro k hk
    unfold signGroup
    split <;> simp_all
  omega
open Filter Topology
abbrev rightZero : Filter ℝ := 𝓝[Set.Ioi 0] (0:ℝ)
theorem pow_right_zero {n : Nat} (hn : 0<n) :
    Tendsto (fun ε:ℝ=>ε^n) rightZero (𝓝 0) := by
  have h : Tendsto (fun ε:ℝ=>ε) rightZero (𝓝 0) := nhdsWithin_le_nhds
  simpa [zero_pow (Nat.ne_of_gt hn)] using h.pow n
noncomputable def pole (e : Nat) (b ε : ℝ) : ℝ := 1-b*ε^e
noncomputable def scaledPole (d e : Nat) (b ε : ℝ) : ℝ :=
  ε^d*pole e b ε/(1-pole e b ε*(1-ε^d))
theorem pole_right_one {e : Nat} (he : 0<e) (b : ℝ) :
    Tendsto (pole e b) rightZero (𝓝 1) := by
  unfold pole
  simpa using (tendsto_const_nhds (x:=(1:ℝ)) (f:=rightZero)).sub ((pow_right_zero he).const_mul b)
theorem scaledPole_close {d e : Nat} (hd : 0<d) (hde : d<e) (b : ℝ) :
    Tendsto (scaledPole d e b) rightZero (𝓝 1) := by
  have hpow := pow_right_zero (show 0<e-d by omega)
  have hd' := pow_right_zero hd
  have h1 : Tendsto (fun ε:ℝ=>1-ε^d) rightZero (𝓝 1) := by
    simpa using (tendsto_const_nhds (x:=(1:ℝ)) (f:=rightZero)).sub hd'
  have hden : Tendsto (fun ε:ℝ=>1+b*ε^(e-d)*(1-ε^d)) rightZero (𝓝 1) := by
    simpa using (tendsto_const_nhds (x:=(1:ℝ)) (f:=rightZero)).add ((hpow.const_mul b).mul h1)
  have hlim : Tendsto (fun ε:ℝ=>pole e b ε/(1+b*ε^(e-d)*(1-ε^d))) rightZero (𝓝 1) := by
    simpa using (pole_right_one (by omega : 0<e) b).div hden one_ne_zero
  apply hlim.congr'
  filter_upwards [self_mem_nhdsWithin (a:=(0:ℝ)) (s:=Set.Ioi 0)] with ε hε
  have hne : ε^d≠0 := pow_ne_zero _ (ne_of_gt hε)
  have hp : ε^e=ε^d*ε^(e-d) := by rw [←pow_add,Nat.add_sub_of_le hde.le]
  have he : 1-pole e b ε*(1-ε^d)=ε^d*(1+b*ε^(e-d)*(1-ε^d)) := by
    unfold pole
    rw [hp]
    ring
  rw [scaledPole,he,mul_div_mul_left _ _ hne]
theorem scaledPole_far {d e : Nat} (he : 0<e) (hed : e<d) {b : ℝ} (hb : b≠0) :
    Tendsto (scaledPole d e b) rightZero (𝓝 0) := by
  have hpow := pow_right_zero (show 0<d-e by omega)
  have hγ := pole_right_one he b
  have hnum : Tendsto (fun ε:ℝ=>ε^(d-e)*pole e b ε) rightZero (𝓝 0) := by simpa using hpow.mul hγ
  have hden : Tendsto (fun ε:ℝ=>b+pole e b ε*ε^(d-e)) rightZero (𝓝 b) := by
    simpa using (tendsto_const_nhds (x:=b) (f:=rightZero)).add (hγ.mul hpow)
  have hlim : Tendsto (fun ε:ℝ=>ε^(d-e)*pole e b ε/(b+pole e b ε*ε^(d-e))) rightZero (𝓝 0) := by
    simpa using hnum.div hden hb
  apply hlim.congr'
  filter_upwards [self_mem_nhdsWithin (a:=(0:ℝ)) (s:=Set.Ioi 0)] with ε hε
  have hne : ε^e≠0 := pow_ne_zero _ (ne_of_gt hε)
  have hp : ε^d=ε^e*ε^(d-e) := by rw [←pow_add,Nat.add_sub_of_le hed.le]
  have he' : 1-pole e b ε*(1-ε^d)=ε^e*(b+pole e b ε*ε^(d-e)) := by
    unfold pole
    rw [hp]
    ring
  rw [scaledPole,he',hp,mul_assoc,mul_div_mul_left _ _ hne]
noncomputable def groupScaled (m j : Nat) (ε : ℝ) : ℝ :=
  ∑ g∈Finset.range m,∑ b∈Finset.range (groupMultiplicity m g),
    (signGroup g:ℝ)*scaledPole (2*j+1) (2*g+2) ((b:ℝ)+1) ε
theorem groupScaled_limit {m j : Nat} (hj : j<m) :
    Tendsto (groupScaled m j) rightZero (𝓝 (signGroup j:ℝ)) := by
  classical
  let limit (g : Nat) : ℝ := if j≤g then signGroup g else 0
  have ht (g b : Nat) : Tendsto (fun ε:ℝ=>(signGroup g:ℝ)*scaledPole (2*j+1) (2*g+2) ((b:ℝ)+1) ε)
      rightZero (𝓝 (limit g)) := by
    by_cases h:j≤g
    · have hde : 2*j+1<2*g+2 := by omega
      simpa [limit,h] using (scaledPole_close (by omega : 0<2*j+1) hde ((b:ℝ)+1)).const_mul (signGroup g:ℝ)
    · have hed : 2*g+2<2*j+1 := by omega
      have hb : (b:ℝ)+1≠0 := by positivity
      simpa [limit,h] using (scaledPole_far (by omega : 0<2*g+2) hed hb).const_mul (signGroup g:ℝ)
  have hsum := tendsto_finset_sum (Finset.range m) (fun g hg=>
    tendsto_finset_sum (Finset.range (groupMultiplicity m g)) (fun b hb=>ht g b))
  have he : (∑ g∈Finset.range m,∑ b∈Finset.range (groupMultiplicity m g),limit g)=(signGroup j:ℝ) := by
    simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul]
    have hsum' : (∑ g∈Finset.range m,(groupMultiplicity m g:ℝ)*limit g)=
        ∑ g∈Finset.Ico j m,(groupMultiplicity m g:ℝ)*(signGroup g:ℝ) := by
      rw [show Finset.Ico j m=(Finset.range m).filter (fun g=>j≤g) by ext g; simp [and_comm],Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro g hg
      by_cases h:j≤g <;> simp [limit,h]
    rw [hsum']
    exact_mod_cast group_signed_tail hj
  rw [←he]
  exact hsum
noncomputable def fixedPoleScaled (d : Nat) (γ ε : ℝ) : ℝ :=
  ε^d*γ/(1-γ*(1-ε^d))
theorem fixedPoleScaled_limit {d : Nat} (hd : 0<d) {γ : ℝ} (hγ : γ<1) :
    Tendsto (fixedPoleScaled d γ) rightZero (𝓝 0) := by
  have hp := pow_right_zero hd
  have hnum : Tendsto (fun ε:ℝ=>ε^d*γ) rightZero (𝓝 0) := by simpa using hp.mul_const γ
  have h1 : Tendsto (fun ε:ℝ=>1-ε^d) rightZero (𝓝 1) := by simpa using (tendsto_const_nhds (x:=(1:ℝ)) (f:=rightZero)).sub hp
  have hden : Tendsto (fun ε:ℝ=>1-γ*(1-ε^d)) rightZero (𝓝 (1-γ)) := by
    simpa using (tendsto_const_nhds (x:=(1:ℝ)) (f:=rightZero)).sub (h1.const_mul γ)
  simpa [fixedPoleScaled] using hnum.div hden (show 1-γ≠0 by linarith)
noncomputable def driftScaled (d : Nat) (a ε : ℝ) : ℝ := ε^d*a/(2*(1-ε^d))
theorem driftScaled_limit {d : Nat} (hd : 0<d) (a : ℝ) :
    Tendsto (driftScaled d a) rightZero (𝓝 0) := by
  have hp := pow_right_zero hd
  have hnum : Tendsto (fun ε:ℝ=>ε^d*a) rightZero (𝓝 0) := by simpa using hp.mul_const a
  have h1 : Tendsto (fun ε:ℝ=>1-ε^d) rightZero (𝓝 1) := by simpa using (tendsto_const_nhds (x:=(1:ℝ)) (f:=rightZero)).sub hp
  have hden : Tendsto (fun ε:ℝ=>2*(1-ε^d)) rightZero (𝓝 2) := by simpa using h1.const_mul 2
  simpa [driftScaled] using hnum.div hden (show (2:ℝ)≠0 by norm_num)
noncomputable def fullScaled (m j : Nat) (a : ℝ) (low : Finset ℝ) (ε : ℝ) : ℝ :=
  groupScaled m j ε+driftScaled (2*j+1) a ε-∑ γ∈low,fixedPoleScaled (2*j+1) γ ε
theorem fullScaled_limit {m j : Nat} (hj : j<m) (a : ℝ) (low : Finset ℝ) (hlow : ∀ γ∈low,γ<1) :
    Tendsto (fullScaled m j a low) rightZero (𝓝 (signGroup j:ℝ)) := by
  have hs := tendsto_finset_sum low (fun γ hγ=>fixedPoleScaled_limit (by omega : 0<2*j+1) (hlow γ hγ))
  simpa [fullScaled] using ((groupScaled_limit hj).add (driftScaled_limit (by omega : 0<2*j+1) a)).sub hs
theorem fullScaled_eventual_sign {m j : Nat} (hj : j<m) (a : ℝ) (low : Finset ℝ) (hlow : ∀ γ∈low,γ<1) :
    ∀ᶠ ε in rightZero,if j%2=0 then 0<fullScaled m j a low ε else fullScaled m j a low ε<0 := by
  have h := fullScaled_limit hj a low hlow
  by_cases he:j%2=0
  · rw [show (signGroup j:ℝ)=1 by simp [signGroup,he]] at h
    filter_upwards [h.eventually (Ioi_mem_nhds (by norm_num : (0:ℝ)<1))] with ε hε
    simpa [he] using hε
  · rw [show (signGroup j:ℝ)= -1 by simp [signGroup,he]] at h
    filter_upwards [h.eventually (Iio_mem_nhds (by norm_num : (-1:ℝ)<0))] with ε hε
    simpa [he] using hε
theorem grouped_pole_bounds {ε b : ℝ} {g : Nat} (hε : 0<ε) (hsmall : ε<1/2) (hb1 : 1≤b) (hb2 : b≤2) :
    1/2<pole (2*g+2) b ε ∧ pole (2*g+2) b ε<1 := by
  have hp := pow_pos hε (2*g+2)
  have hpow : ε^(2*g+2)≤ε^2 := pow_le_pow_of_le_one hε.le (by linarith) (by omega)
  have hsq : ε^2<1/4 := by nlinarith [mul_pos (sub_pos.mpr hsmall) (show 0<1/2+ε by linarith)]
  have hb : 0<b := by linarith
  have h1 := mul_pos hb hp
  have h2 := mul_le_mul_of_nonneg_right hb2 hp.le
  unfold pole
  constructor <;> linarith
theorem grouped_pole_strict_order {ε b c : ℝ} {g h : Nat}
    (hε : 0<ε) (hsmall : ε<1/2) (hgh : g<h)
    (hb : 1≤b) (hc : c≤2) :
    pole (2*g+2) b ε<pole (2*h+2) c ε := by
  have hp := pow_pos hε (2*g+2)
  have hp' := pow_pos hε (2*h+2)
  have hpow : ε^(2*h+2)≤ε^(2*g+2+2) := pow_le_pow_of_le_one hε.le (by linarith) (by omega)
  rw [show ε^(2*g+2+2)=ε^(2*g+2)*ε^2 from pow_add _ _ _] at hpow
  have hsq : ε^2<1/4 := by nlinarith [mul_pos (sub_pos.mpr hsmall) (show 0<1/2+ε by linarith)]
  have h1 := mul_le_mul_of_nonneg_right hc hp'.le
  have h2 := mul_le_mul_of_nonneg_right hb hp.le
  have h3 := mul_lt_mul_of_pos_left (show 2*ε^2<1 by linarith) hp
  unfold pole
  nlinarith
theorem grouped_pole_same_injective {ε b c : ℝ} {g : Nat} (hε : 0<ε)
    (h : pole (2*g+2) b ε=pole (2*g+2) c ε) : b=c := by
  unfold pole at h
  have hp := pow_pos hε (2*g+2)
  exact mul_right_cancel₀ (ne_of_gt hp) (by linarith)
noncomputable def sample (j : Nat) (ε : ℝ) : ℝ := 1-ε^(2*j+1)
theorem sample_bounds {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2) (j : Nat) :
    1/2<sample j ε ∧ sample j ε<1 := by
  have hp := pow_pos hε (2*j+1)
  have hle : ε^(2*j+1)≤ε^1 := pow_le_pow_of_le_one hε.le (by linarith) (by omega)
  unfold sample
  rw [pow_one] at hle
  constructor <;> linarith
theorem sample_increasing {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2) {j k : Nat} (hjk : j<k) :
    sample j ε<sample k ε := by
  have hp := pow_pos hε (2*j+1)
  have he : ε^(2*k+1)=ε^(2*j+1)*ε^(2*k+1-(2*j+1)) := by rw [←pow_add,Nat.add_sub_of_le (by omega)]
  have hh : ε^(2*k+1-(2*j+1))<1 := pow_lt_one₀ hε.le (by linarith) (by omega)
  have hr := mul_lt_mul_of_pos_left hh hp
  unfold sample
  rw [he]
  linarith
noncomputable def response (m : Nat) (a : ℝ) (low : Finset ℝ) (ε t : ℝ) : ℝ :=
  a/(2*t)+(∑ g∈Finset.range m,∑ b∈Finset.range (groupMultiplicity m g),
    (signGroup g:ℝ)*pole (2*g+2) ((b:ℝ)+1) ε/(1-pole (2*g+2) ((b:ℝ)+1) ε*t))-
      ∑ γ∈low,γ/(1-γ*t)
theorem fullScaled_exact (m j : Nat) (a : ℝ) (low : Finset ℝ) (ε : ℝ) :
    fullScaled m j a low ε=ε^(2*j+1)*response m a low ε (sample j ε) := by
  unfold fullScaled groupScaled driftScaled fixedPoleScaled response sample scaledPole
  have hg : ∑ g∈Finset.range m,∑ b∈Finset.range (groupMultiplicity m g),
      (signGroup g:ℝ)*(ε^(2*j+1)*pole (2*g+2) ((b:ℝ)+1) ε/(1-pole (2*g+2) ((b:ℝ)+1) ε*(1-ε^(2*j+1)))) =
      ∑ g∈Finset.range m,ε^(2*j+1)*(∑ b∈Finset.range (groupMultiplicity m g),
      (signGroup g:ℝ)*pole (2*g+2) ((b:ℝ)+1) ε/(1-pole (2*g+2) ((b:ℝ)+1) ε*(1-ε^(2*j+1)))) := by
    apply Finset.sum_congr rfl
    intro g hg
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro b hb
    ring
  rw [hg,←Finset.mul_sum]
  have hl : ∑ γ∈low,ε^(2*j+1)*γ/(1-γ*(1-ε^(2*j+1))) =
      ∑ γ∈low,ε^(2*j+1)*(γ/(1-γ*(1-ε^(2*j+1)))) := by
    apply Finset.sum_congr rfl
    intro γ hγ
    ring
  rw [hl,←Finset.mul_sum]
  ring
theorem simultaneous_test_signs {m : Nat} (a : ℝ) (low : Finset ℝ) (hlow : ∀ γ∈low,γ<1) :
    ∃ ε : ℝ,0<ε ∧ ε<1/2 ∧ ∀ j<m,
      if j%2=0 then 0<response m a low ε (sample j ε) else response m a low ε (sample j ε)<0 := by
  have hsign : ∀ᶠ ε in rightZero,∀ j∈Finset.range m,
      if j%2=0 then 0<fullScaled m j a low ε else fullScaled m j a low ε<0 :=
    (Filter.eventually_all_finset (Finset.range m)).mpr (fun j hj=>fullScaled_eventual_sign (Finset.mem_range.mp hj) a low hlow)
  have hsmall : ∀ᶠ ε in rightZero,ε<1/2 :=
    Filter.Eventually.filter_mono nhdsWithin_le_nhds (Iio_mem_nhds (by norm_num : (0:ℝ)<1/2))
  have hpos : ∀ᶠ ε in rightZero,0<ε := self_mem_nhdsWithin
  letI : rightZero.NeBot := nhdsWithin_Ioi_neBot le_rfl
  obtain ⟨ε,hε,hsmall,hsign⟩ := (hpos.and (hsmall.and hsign)).exists
  refine ⟨ε,hε,hsmall,?_⟩
  intro j hj
  have hs := hsign j (Finset.mem_range.mpr hj)
  rw [fullScaled_exact] at hs
  have hp := pow_pos hε (2*j+1)
  by_cases h:j%2=0
  · simp [h] at hs ⊢
    exact pos_of_mul_pos_right hs hp.le
  · simp [h] at hs ⊢
    exact neg_of_mul_neg_right hs hp.le
theorem pole_term_bound {γ t : ℝ} (hγ0 : 0≤γ) (hγ1 : γ<1) (ht0 : 0≤t) (ht1 : t≤1/2) :
    0≤γ/(1-γ*t) ∧ γ/(1-γ*t)≤2 := by
  have h1 : γ*t≤1/2 := by nlinarith [mul_le_mul_of_nonneg_right hγ1.le ht0]
  have hpos : 0<1-γ*t := by linarith
  exact ⟨div_nonneg hγ0 hpos.le,(div_le_iff₀ hpos).mpr (by linarith)⟩
theorem small_test_negative {m : Nat} {a ε t : ℝ} (hm : 0<m) (_ha : a<0)
    (hε : 0<ε) (hsmall : ε<1/2) (ht : 0<t) (ht1 : t≤1/2)
    (ht2 : t≤-a/(8*(m:ℝ))) (low : Finset ℝ) (hlow : ∀ γ∈low,0≤γ∧γ<1) :
    response m a low ε t<0 := by
  classical
  have hgroup : (∑ g∈Finset.range m,∑ b∈Finset.range (groupMultiplicity m g),
      (signGroup g:ℝ)*pole (2*g+2) ((b:ℝ)+1) ε/(1-pole (2*g+2) ((b:ℝ)+1) ε*t))≤
      2*(2*(m:ℝ)-1) := by
    calc
      _≤∑ g∈Finset.range m,∑ b∈Finset.range (groupMultiplicity m g),(2:ℝ) := by
        apply Finset.sum_le_sum
        intro g hg
        apply Finset.sum_le_sum
        intro b hb
        have hbm : b<groupMultiplicity m g := Finset.mem_range.mp hb
        have hbm2 : groupMultiplicity m g≤2 := by unfold groupMultiplicity; split <;> omega
        have hb1 : (1:ℝ)≤(b:ℝ)+1 := by linarith [Nat.cast_nonneg (α:=ℝ) b]
        have hb2 : (b:ℝ)+1≤2 := by exact_mod_cast (show b+1≤2 by omega)
        obtain ⟨hp0,hp1⟩ := grouped_pole_bounds hε hsmall hb1 hb2 (g:=g)
        have h := pole_term_bound (by linarith : 0≤pole (2*g+2) ((b:ℝ)+1) ε) hp1 ht.le ht1
        unfold signGroup
        split
        · simpa using h.2
        · simp only [Int.cast_neg,Int.cast_one,neg_mul,one_mul,neg_div]
          linarith [h.1]
      _=2*(2*(m:ℝ)-1) := by
        simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul]
        rw [←Finset.sum_mul]
        have he := group_total_count hm
        have he' : (∑ g∈Finset.range m,(groupMultiplicity m g:ℝ))=(2*(m:ℝ)-1) := by
          rw [←Nat.cast_sum,he,Nat.cast_sub (by omega : 1≤2*m),Nat.cast_mul]
          norm_num
        rw [he']
        ring
  have hlow' : 0≤∑ γ∈low,γ/(1-γ*t) := Finset.sum_nonneg (fun γ hγ=>(pole_term_bound (hlow γ hγ).1 (hlow γ hγ).2 ht.le ht1).1)
  have hm' : 0<(m:ℝ) := by exact_mod_cast hm
  have ht' := (le_div_iff₀ (show (0:ℝ)<8*m by positivity)).mp ht2
  have hdrift : a/(2*t)≤-4*(m:ℝ) := (div_le_iff₀ (by positivity : 0<2*t)).mpr (by nlinarith)
  unfold response
  linarith
theorem off_midpoint_test_pattern {m : Nat} (hm : 0<m) (a : ℝ) (ha : a<0) (low : Finset ℝ)
    (hlow : ∀ γ∈low,0≤γ∧γ<1) :
    ∃ ε t0 : ℝ,0<ε∧ε<1/2∧0<t0∧t0<1/2∧response m a low ε t0<0∧
      (∀ j<m, t0<sample j ε ∧ sample j ε<1 ∧
        (if j%2=0 then 0<response m a low ε (sample j ε) else response m a low ε (sample j ε)<0)) ∧
      (∀ j k,j<k→sample j ε<sample k ε) := by
  obtain ⟨ε,hε,hsmall,hsign⟩ := simultaneous_test_signs (m:=m) a low (fun γ hγ=>(hlow γ hγ).2)
  let t0 := min (1/4:ℝ) (-a/(8*m))
  have hm' : 0<(m:ℝ) := by exact_mod_cast hm
  have ht : 0<t0 := lt_min (by norm_num) (div_pos (neg_pos.mpr ha) (by positivity))
  have ht1 : t0≤1/4 := min_le_left _ _
  have ht2 : t0≤-a/(8*m) := min_le_right _ _
  refine ⟨ε,t0,hε,hsmall,ht,by linarith,small_test_negative hm ha hε hsmall ht (by linarith) ht2 low hlow,?_,?_⟩
  · intro j hj
    obtain ⟨h1,h2⟩ := sample_bounds hε hsmall j
    exact ⟨by linarith,h2,hsign j hj⟩
  · intro j k hjk
    exact sample_increasing hε hsmall hjk
def groupIndices (m : Nat) : Finset (Nat×Nat) :=
  (Finset.range m).biUnion (fun g=>(Finset.range (groupMultiplicity m g)).image (fun b=>(g,b)))
theorem mem_groupIndices {m g b : Nat} : (g,b)∈groupIndices m↔g<m∧b<groupMultiplicity m g := by
  classical
  simp [groupIndices]
noncomputable def poleMap (ε : ℝ) (gb : Nat×Nat) : ℝ := pole (2*gb.1+2) ((gb.2:ℝ)+1) ε
theorem poleMap_injective {m : Nat} {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2) :
    Set.InjOn (poleMap ε) ↑(groupIndices m) := by
  intro u hu v hv he
  rcases u with ⟨g,b⟩
  rcases v with ⟨h,c⟩
  have hb := (mem_groupIndices.mp hu).2
  have hc := (mem_groupIndices.mp hv).2
  have hb2 : b<2 := by
    have h := show groupMultiplicity m g≤2 by unfold groupMultiplicity; split <;> omega
    omega
  have hc2 : c<2 := by
    have h := show groupMultiplicity m h≤2 by unfold groupMultiplicity; split <;> omega
    omega
  have hb1' : (1:ℝ)≤(b:ℝ)+1 := by linarith [Nat.cast_nonneg (α:=ℝ) b]
  have hc1' : (1:ℝ)≤(c:ℝ)+1 := by linarith [Nat.cast_nonneg (α:=ℝ) c]
  have hb2' : (b:ℝ)+1≤2 := by exact_mod_cast (show b+1≤2 by omega)
  have hc2' : (c:ℝ)+1≤2 := by exact_mod_cast (show c+1≤2 by omega)
  rcases lt_trichotomy g h with hlt|rfl|hlt
  · exact False.elim ((ne_of_lt (grouped_pole_strict_order hε hsmall hlt hb1' hc2')) he)
  · have hh := grouped_pole_same_injective hε he
    have hbc : b=c := by exact_mod_cast (show (b:ℝ)=c by linarith)
    subst c
    rfl
  · exact False.elim ((ne_of_lt (grouped_pole_strict_order hε hsmall hlt hc1' hb2')) he.symm)
theorem poleMap_bounds {m : Nat} {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2)
    {u : Nat×Nat} (hu : u∈groupIndices m) : 1/2<poleMap ε u∧poleMap ε u<1 := by
  rcases u with ⟨g,b⟩
  have hb := (mem_groupIndices.mp hu).2
  have hb2 : b<2 := by
    have h := show groupMultiplicity m g≤2 by unfold groupMultiplicity; split <;> omega
    omega
  exact grouped_pole_bounds hε hsmall (by linarith [Nat.cast_nonneg (α:=ℝ) b]) (by exact_mod_cast (show b+1≤2 by omega))
def posIndices (m : Nat) : Finset (Nat×Nat) := (groupIndices m).filter (fun gb=>gb.1%2=0)
def negIndices (m : Nat) : Finset (Nat×Nat) := (groupIndices m).filter (fun gb=>gb.1%2≠0)
theorem indices_card_count (m : Nat) :
    (posIndices m).card=positiveCount m ∧ (negIndices m).card=negativeCount m := by
  classical
  have aux (q : Nat→Prop) [DecidablePred q] :
      ((groupIndices m).filter (fun gb=>q gb.1)).card=
      ∑ g∈Finset.range m,if q g then groupMultiplicity m g else 0 := by
    let S := (groupIndices m).filter (fun gb=>q gb.1)
    have hmap : Set.MapsTo Prod.fst (↑S : Set (Nat×Nat)) (↑(Finset.range m) : Set Nat) := by
      intro u hu
      rcases u with ⟨g,b⟩
      exact Finset.mem_range.mpr (mem_groupIndices.mp (Finset.mem_filter.mp hu).1).1
    change S.card=_
    rw [Finset.card_eq_sum_card_fiberwise hmap]
    apply Finset.sum_congr rfl
    intro g hg
    by_cases h:q g
    · rw [if_pos h]
      have he : S.filter (fun u=>u.1=g)=(Finset.range (groupMultiplicity m g)).image (fun b=>(g,b)) := by
        ext u
        rcases u with ⟨a,b⟩
        simp only [S,Finset.mem_filter,mem_groupIndices,Finset.mem_image,Finset.mem_range,Prod.mk.injEq]
        constructor
        · rintro ⟨⟨⟨ha,hb⟩,hq⟩,rfl⟩
          exact ⟨b,hb,rfl,rfl⟩
        · rintro ⟨x,hx,rfl,rfl⟩
          exact ⟨⟨⟨Finset.mem_range.mp hg,hx⟩,h⟩,rfl⟩
      rw [he,Finset.card_image_of_injective _ (fun a b he=>congrArg Prod.snd he)]
      simp
    · rw [if_neg h]
      apply Finset.card_eq_zero.mpr
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro u hu
      have h1 := (Finset.mem_filter.mp hu).2
      have h2 := (Finset.mem_filter.mp (Finset.mem_filter.mp hu).1).2
      exact h (h1 ▸ h2)
  refine ⟨aux (fun j=>j%2=0),?_⟩
  unfold negIndices negativeCount
  rw [aux (fun j=>j%2≠0)]
  apply Finset.sum_congr rfl
  intro j hj
  by_cases h:j%2=0 <;> simp [h]
noncomputable def positivePoles (m : Nat) (ε : ℝ) : Finset ℝ := (posIndices m).image (poleMap ε)
noncomputable def negativePoles (m : Nat) (low : Finset ℝ) (ε : ℝ) : Finset ℝ :=
  (negIndices m).image (poleMap ε)∪low
theorem spectra_card_bounds {m : Nat} (hm : 0<m) {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2)
    (low : Finset ℝ) (hlow : ∀ γ∈low,0<γ∧γ<1/2) :
    (positivePoles m ε).card=m ∧ (negativePoles m low ε).card=m-1+low.card ∧
    (∀ γ∈positivePoles m ε,0<γ∧γ<1) ∧ (∀ γ∈negativePoles m low ε,0<γ∧γ<1) := by
  classical
  have hpos : Set.InjOn (poleMap ε) ↑(posIndices m) :=
    (poleMap_injective hε hsmall).mono (Finset.filter_subset _ _)
  have hneg : Set.InjOn (poleMap ε) ↑(negIndices m) :=
    (poleMap_injective hε hsmall).mono (Finset.filter_subset _ _)
  have hD : Disjoint ((negIndices m).image (poleMap ε)) low := by
    apply Finset.disjoint_left.mpr
    intro γ hγ hL
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hγ
    have hh := poleMap_bounds hε hsmall (Finset.mem_filter.mp hu).1
    exact (not_lt_of_ge hh.1.le) (hlow _ hL).2
  have hcards := indices_card_count m
  have hcnt := group_counts hm
  refine ⟨?_,?_,?_,?_⟩
  · rw [positivePoles,Finset.card_image_of_injOn hpos,hcards.1,hcnt.1]
  · rw [negativePoles,Finset.card_union_of_disjoint hD,Finset.card_image_of_injOn hneg,hcards.2,hcnt.2]
  · intro γ hγ
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hγ
    have h := poleMap_bounds hε hsmall (Finset.mem_filter.mp hu).1
    exact ⟨by linarith [h.1],h.2⟩
  · intro γ hγ
    rcases Finset.mem_union.mp hγ with h|h
    · obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp h
      have hh := poleMap_bounds hε hsmall (Finset.mem_filter.mp hu).1
      exact ⟨by linarith [hh.1],hh.2⟩
    · exact ⟨(hlow _ h).1,by linarith [(hlow _ h).2]⟩
theorem group_sum (m : Nat) (f : Nat×Nat→ℝ) :
    (∑ u∈groupIndices m,f u)=∑ g∈Finset.range m,∑ b∈Finset.range (groupMultiplicity m g),f (g,b) := by
  classical
  let F (g : Nat) := (Finset.range (groupMultiplicity m g)).image (fun b=>(g,b))
  have hd : (↑(Finset.range m) : Set Nat).PairwiseDisjoint F := by
    intro g hg h hh hne
    apply Finset.disjoint_left.mpr
    intro u hu hv
    obtain ⟨b,hb,he⟩ := Finset.mem_image.mp hu
    obtain ⟨c,hc,hf⟩ := Finset.mem_image.mp hv
    exact hne (congrArg Prod.fst (he.trans hf.symm))
  change (∑ u∈(Finset.range m).biUnion F,f u)=_
  rw [Finset.sum_biUnion hd]
  apply Finset.sum_congr rfl
  intro g hg
  unfold F
  rw [Finset.sum_image (fun u hu v hv h=>congrArg Prod.snd h)]
theorem spectra_response_exact {m : Nat} {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2)
    (a t : ℝ) (low : Finset ℝ) (hlow : ∀ γ∈low,γ<1/2) :
    response m a low ε t=a/(2*t)+
      (∑ γ∈positivePoles m ε,γ/(1-γ*t))-
      ∑ γ∈negativePoles m low ε,γ/(1-γ*t) := by
  classical
  let f (u : Nat×Nat) := poleMap ε u/(1-poleMap ε u*t)
  have hpos : Set.InjOn (poleMap ε) ↑(posIndices m) :=
    (poleMap_injective hε hsmall).mono (Finset.filter_subset _ _)
  have hneg : Set.InjOn (poleMap ε) ↑(negIndices m) :=
    (poleMap_injective hε hsmall).mono (Finset.filter_subset _ _)
  have hD : Disjoint ((negIndices m).image (poleMap ε)) low := by
    apply Finset.disjoint_left.mpr
    intro γ hγ hL
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hγ
    have hh := poleMap_bounds hε hsmall (Finset.mem_filter.mp hu).1
    exact (not_lt_of_ge hh.1.le) (hlow _ hL)
  unfold response positivePoles negativePoles
  rw [Finset.sum_image hpos,Finset.sum_union hD,Finset.sum_image hneg]
  have he : ∑ g∈Finset.range m,∑ b∈Finset.range (groupMultiplicity m g),
      (signGroup g:ℝ)*pole (2*g+2) ((b:ℝ)+1) ε/(1-pole (2*g+2) ((b:ℝ)+1) ε*t)=
      ∑ u∈groupIndices m,(signGroup u.1:ℝ)*f u := by
    rw [group_sum]
    apply Finset.sum_congr rfl
    intro g hg
    apply Finset.sum_congr rfl
    intro b hb
    simp [f,poleMap,mul_div_assoc]
  have hs : ∑ u∈groupIndices m,(signGroup u.1:ℝ)*f u =
      (∑ u∈posIndices m,f u)-(∑ u∈negIndices m,f u) := by
    unfold posIndices negIndices
    rw [Finset.sum_filter,Finset.sum_filter,←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro u hu
    by_cases h:u.1%2=0 <;> simp [signGroup,h]
  rw [he,hs]
  change a/(2*t)+((∑ u∈posIndices m,f u)-(∑ u∈negIndices m,f u))-(∑ γ∈low,γ/(1-γ*t))=
    a/(2*t)+(∑ u∈posIndices m,f u)-((∑ u∈negIndices m,f u)+(∑ γ∈low,γ/(1-γ*t)))
  ring
theorem explicit_off_midpoint_spectral_witness {m M : Nat} (hm:0<m) (hM : m-1≤M)
    (a : ℝ) (ha : a<0) (low : Finset ℝ) (hlow : ∀γ∈low,0<γ∧γ<1/2)
    (hsize : low.card=M-(m-1)) :
    ∃ A B : Finset ℝ,∃ ε t0 : ℝ,A.card=m∧B.card=M∧
      (∀γ∈A,0<γ∧γ<1)∧(∀γ∈B,0<γ∧γ<1)∧0<ε∧ε<1/2∧0<t0∧t0<1/2∧
      (a/(2*t0)+(∑ γ∈A,γ/(1-γ*t0))-(∑ γ∈B,γ/(1-γ*t0)))<0∧
      (∀ j<m,t0<sample j ε∧sample j ε<1∧
        (if j%2=0 then 0<(a/(2*sample j ε)+(∑ γ∈A,γ/(1-γ*sample j ε))-(∑ γ∈B,γ/(1-γ*sample j ε)))
         else (a/(2*sample j ε)+(∑ γ∈A,γ/(1-γ*sample j ε))-(∑ γ∈B,γ/(1-γ*sample j ε)))<0)) ∧
      (∀ j k,j<k→sample j ε<sample k ε) := by
  obtain ⟨ε,t0,hε,hsmall,ht0,ht1,hneg,hsign,hinc⟩ :=
    off_midpoint_test_pattern hm a ha low (fun γ hγ=>⟨(hlow γ hγ).1.le,by linarith [(hlow γ hγ).2]⟩)
  obtain ⟨hcA,hcB,hA,hB⟩ := spectra_card_bounds hm hε hsmall low hlow
  have he (t : ℝ) := spectra_response_exact (m:=m) hε hsmall a t low (fun γ hγ=>(hlow γ hγ).2)
  refine ⟨positivePoles m ε,negativePoles m low ε,ε,t0,hcA,by omega,hA,hB,hε,hsmall,ht0,ht1,?_,?_,hinc⟩
  · rwa [he t0] at hneg
  · intro j hj
    obtain ⟨h1,h2,h3⟩ := hsign j hj
    rw [he (sample j ε)] at h3
    exact ⟨h1,h2,h3⟩
theorem low_poles_exist (N : Nat) : ∃ low : Finset ℝ,low.card=N ∧ ∀ γ∈low,0<γ∧γ<1/2 := by
  classical
  let f (i : Nat) : ℝ := ((i:ℝ)+1)/(2*((N:ℝ)+1))
  have hden : 0<(2:ℝ)*((N:ℝ)+1) := by positivity
  have hi : Function.Injective f := by
    intro i j h
    dsimp [f] at h
    have hh := congrArg (fun z:ℝ=>z*(2*((N:ℝ)+1))) h
    field_simp [ne_of_gt hden] at hh
    exact_mod_cast (show (i:ℝ)=j by linarith)
  refine ⟨(Finset.range N).image f,by rw [Finset.card_image_of_injective _ hi,Finset.card_range],?_⟩
  intro γ hγ
  obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hγ
  have hlt : (i:ℝ)<N := by exact_mod_cast Finset.mem_range.mp hi
  refine ⟨div_pos (by positivity) hden,?_⟩
  unfold f
  apply (div_lt_iff₀ hden).mpr
  linarith
noncomputable def spectralF (A B : Finset ℝ) (a t : ℝ) : ℝ :=
  a/(2*t)+(∑ γ∈A,γ/(1-γ*t))-(∑ γ∈B,γ/(1-γ*t))
theorem off_midpoint_all_spectra {m M : Nat} (hm : 0<m) (hM : m-1≤M) (a : ℝ) (ha : a<0) :
    ∃ A B : Finset ℝ,∃ t0 : ℝ,∃ t : Fin m→ℝ,A.card=m∧B.card=M∧
      (∀γ∈A,0<γ∧γ<1)∧(∀γ∈B,0<γ∧γ<1)∧0<t0∧spectralF A B a t0<0∧
      StrictMono t∧∀ j,t0<t j∧t j<1∧
        (if j.val%2=0 then 0<spectralF A B a (t j) else spectralF A B a (t j)<0) := by
  obtain ⟨low,hsize,hlow⟩ := low_poles_exist (M-(m-1))
  obtain ⟨A,B,ε,t0,hA,hB,hA0,hB0,hε,hsmall,ht0,ht1,hneg,hsign,hinc⟩ :=
    explicit_off_midpoint_spectral_witness hm hM a ha low hlow hsize
  refine ⟨A,B,t0,fun j=>sample j.val ε,hA,hB,hA0,hB0,ht0,hneg,?_,?_⟩
  · intro i j hij
    exact hinc i.val j.val hij
  · intro j
    exact hsign j.val j.isLt
theorem finite_sum_continuousOn {ι : Type*} (S : Finset ι) (f : ι→ℝ→ℝ) (U : Set ℝ)
    (h : ∀ i∈S,ContinuousOn (f i) U) : ContinuousOn (fun x=>∑ i∈S,f i x) U := by
  classical
  induction S using Finset.induction_on with
  | empty=>simpa using (continuousOn_const (c:=(0:ℝ)) (s:=U))
  | @insert a S ha ih =>
    simp only [Finset.sum_insert ha]
    exact (h a (Finset.mem_insert_self _ _)).add (ih (fun i hi=>h i (Finset.mem_insert_of_mem hi)))
theorem spectralF_continuous (A B : Finset ℝ) (a : ℝ) (hA : ∀γ∈A,0<γ∧γ<1) (hB : ∀γ∈B,0<γ∧γ<1) :
    ContinuousOn (spectralF A B a) (Set.Ioo 0 1) := by
  have hd : ContinuousOn (fun t:ℝ=>a/(2*t)) (Set.Ioo 0 1) := by
    apply continuousOn_const.div (by fun_prop)
    intro x hx
    exact mul_ne_zero (by norm_num) (ne_of_gt hx.1)
  have hp (γ : ℝ) (hγ : 0<γ∧γ<1) : ContinuousOn (fun t:ℝ=>γ/(1-γ*t)) (Set.Ioo 0 1) := by
    apply continuousOn_const.div (by fun_prop)
    intro x hx
    have hh : γ*x<1 := (mul_lt_mul_of_pos_right hγ.2 hx.1).trans_le (by simpa using hx.2.le)
    linarith
  exact (hd.add (finite_sum_continuousOn A _ _ (fun γ hγ=>hp γ (hA γ hγ)))).sub
    (finite_sum_continuousOn B _ _ (fun γ hγ=>hp γ (hB γ hγ)))
theorem continuous_sign_zero {f : ℝ→ℝ} {a b : ℝ}
    (ha : 0<a) (hb : b<1) (hab : a<b) (hf : ContinuousOn f (Set.Ioo 0 1))
    (hs : (f a<0∧0<f b)∨(0<f a∧f b<0)) : ∃ x,a<x∧x<b∧f x=0 := by
  have hcon : ContinuousOn f (Set.Icc a b) := hf.mono (fun x hx=>⟨ha.trans_le hx.1,hx.2.trans_lt hb⟩)
  obtain ⟨x,hx,hfx⟩ : (0:ℝ)∈f '' Set.Icc a b := by
    rcases hs with h|h
    · exact intermediate_value_Icc hab.le hcon ⟨h.1.le,h.2.le⟩
    · exact intermediate_value_Icc' hab.le hcon ⟨h.2.le,h.1.le⟩
  have hna : x≠a := by intro he; rw [he] at hfx; rcases hs with h|h <;> linarith
  have hnb : x≠b := by intro he; rw [he] at hfx; rcases hs with h|h <;> linarith
  exact ⟨x,lt_of_le_of_ne hx.1 hna.symm,lt_of_le_of_ne hx.2 hnb,hfx⟩
theorem alternating_test_roots {m : Nat} (f : ℝ→ℝ) (t0 : ℝ) (t : Fin m→ℝ)
    (hf : ContinuousOn f (Set.Ioo 0 1)) (ht0 : 0<t0) (hneg : f t0<0) (ht : StrictMono t)
    (hs : ∀ j,t0<t j∧t j<1∧(if j.val%2=0 then 0<f (t j) else f (t j)<0)) :
    ∃ r : Fin m→ℝ,StrictMono r∧∀ j,0<r j∧r j<1∧f (r j)=0 := by
  classical
  let left (j : Fin m) := if h:j.val=0 then t0 else t ⟨j.val-1,by have hh:=j.isLt; omega⟩
  have hleft (j : Fin m) : 0<left j∧left j<t j := by
    unfold left
    split
    · exact ⟨ht0,(hs j).1⟩
    · rename_i h
      have hlt : (⟨j.val-1,by have hh:=j.isLt; omega⟩ : Fin m)<j := by change j.val-1<j.val; omega
      exact ⟨ht0.trans (hs _).1,ht hlt⟩
  have hsign (j : Fin m) : (f (left j)<0∧0<f (t j))∨(0<f (left j)∧f (t j)<0) := by
    have hsj := (hs j).2.2
    unfold left
    split
    · rename_i h
      rw [h] at hsj
      exact Or.inl ⟨hneg,by simpa using hsj⟩
    · rename_i h
      let i : Fin m := ⟨j.val-1,by have hh:=j.isLt; omega⟩
      have hsi := (hs i).2.2
      have hi : i.val=j.val-1 := rfl
      by_cases hp:j.val%2=0
      · have hq : i.val%2≠0 := by omega
        exact Or.inl ⟨by simpa [hq] using hsi,by simpa [hp] using hsj⟩
      · have hq : i.val%2=0 := by omega
        exact Or.inr ⟨by simpa [hq] using hsi,by simpa [hp] using hsj⟩
  have hex (j : Fin m) : ∃ x,left j<x∧x<t j∧f x=0 :=
    continuous_sign_zero (hleft j).1 (hs j).2.1 (hleft j).2 hf (hsign j)
  choose r hl hr hz using hex
  refine ⟨r,?_,fun j=>⟨(hleft j).1.trans (hl j),(hr j).trans (hs j).2.1,hz j⟩⟩
  intro i j hij
  have hj : j.val≠0 := by have h : i.val<j.val:=hij; omega
  have hmid : t i≤left j := by
    unfold left
    rw [dif_neg hj]
    apply ht.monotone
    change i.val≤j.val-1
    have h : i.val<j.val:=hij
    omega
  exact (hr i).trans_le (hmid.trans (hl j).le)
theorem off_midpoint_stationary_roots {m M : Nat} (hm : 0<m) (hM : m-1≤M) (a : ℝ) (ha : a<0) :
    ∃ A B : Finset ℝ,∃ r : Fin m→ℝ,A.card=m∧B.card=M∧
      (∀γ∈A,0<γ∧γ<1)∧(∀γ∈B,0<γ∧γ<1)∧StrictMono r∧∀ j,0<r j∧r j<1∧spectralF A B a (r j)=0 := by
  obtain ⟨A,B,t0,t,hA,hB,hA0,hB0,ht0,hneg,ht,hs⟩ := off_midpoint_all_spectra hm hM a ha
  obtain ⟨r,hr,hroot⟩ := alternating_test_roots (spectralF A B a) t0 t
    (spectralF_continuous A B a hA0 hB0) ht0 hneg ht hs
  exact ⟨A,B,r,hA,hB,hA0,hB0,hr,hroot⟩
theorem scaledPole_same {d : Nat} (hd : 0<d) {b : ℝ} (hb : 0<b) :
    Tendsto (scaledPole d d b) rightZero (𝓝 (1/(1+b))) := by
  have hd' := pow_right_zero hd
  have h1 : Tendsto (fun ε:ℝ=>1-ε^d) rightZero (𝓝 1) := by
    simpa using (tendsto_const_nhds (x:=(1:ℝ)) (f:=rightZero)).sub hd'
  have hden : Tendsto (fun ε:ℝ=>1+b*(1-ε^d)) rightZero (𝓝 (1+b)) := by
    simpa using (tendsto_const_nhds (x:=(1:ℝ)) (f:=rightZero)).add (h1.const_mul b)
  have hlim : Tendsto (fun ε:ℝ=>pole d b ε/(1+b*(1-ε^d))) rightZero (𝓝 (1/(1+b))) :=
    (pole_right_one hd b).div hden (by linarith)
  apply hlim.congr'
  filter_upwards [self_mem_nhdsWithin (a:=(0:ℝ)) (s:=Set.Ioi 0)] with ε hε
  have hne : ε^d≠0 := pow_ne_zero _ (ne_of_gt hε)
  have he : 1-pole d b ε*(1-ε^d)=ε^d*(1+b*(1-ε^d)) := by unfold pole; ring
  rw [scaledPole,he,mul_div_mul_left _ _ hne]
noncomputable def midScaled (m j : Nat) (ε : ℝ) : ℝ :=
  ∑ g∈Finset.range m,(signGroup g:ℝ)*
    (scaledPole (2*j+2) (2*g+2) 1 ε-scaledPole (2*j+2) (2*g+2) 2 ε)
theorem midScaled_limit {m j : Nat} (hj : j<m) :
    Tendsto (midScaled m j) rightZero (𝓝 ((signGroup j:ℝ)/6)) := by
  classical
  let limit (g : Nat) : ℝ := if g=j then (signGroup j:ℝ)/6 else 0
  have ht (g : Nat) : Tendsto (fun ε:ℝ=>(signGroup g:ℝ)*
    (scaledPole (2*j+2) (2*g+2) 1 ε-scaledPole (2*j+2) (2*g+2) 2 ε)) rightZero (𝓝 (limit g)) := by
    rcases lt_trichotomy g j with h|rfl|h
    · have hh : 2*g+2<2*j+2 := by omega
      have h1 := scaledPole_far (by omega : 0<2*g+2) hh (show (1:ℝ)≠0 by norm_num)
      have h2 := scaledPole_far (by omega : 0<2*g+2) hh (show (2:ℝ)≠0 by norm_num)
      simpa [limit,ne_of_lt h] using (h1.sub h2).const_mul (signGroup g:ℝ)
    · have h1 := scaledPole_same (by omega : 0<2*g+2) (show (0:ℝ)<1 by norm_num)
      have h2 := scaledPole_same (by omega : 0<2*g+2) (show (0:ℝ)<2 by norm_num)
      have h := (h1.sub h2).const_mul (signGroup g:ℝ)
      convert h using 1
      simp [limit]
      ring
    · have hh : 2*j+2<2*g+2 := by omega
      have h1 := scaledPole_close (by omega : 0<2*j+2) hh 1
      have h2 := scaledPole_close (by omega : 0<2*j+2) hh 2
      simpa [limit,ne_of_gt h] using (h1.sub h2).const_mul (signGroup g:ℝ)
  have he : ∑ g∈Finset.range m,limit g=(signGroup j:ℝ)/6 := by
    simp [limit,hj,Finset.sum_ite_eq']
  rw [←he]
  exact tendsto_finset_sum _ (fun g _=>ht g)
noncomputable def midSample (j : Nat) (ε : ℝ) : ℝ := 1-ε^(2*j+2)
noncomputable def midResponse (m : Nat) (ε t : ℝ) : ℝ :=
  ∑ g∈Finset.range m,(signGroup g:ℝ)*
    (pole (2*g+2) 1 ε/(1-pole (2*g+2) 1 ε*t)-pole (2*g+2) 2 ε/(1-pole (2*g+2) 2 ε*t))
theorem midScaled_exact (m j : Nat) (ε : ℝ) :
    midScaled m j ε=ε^(2*j+2)*midResponse m ε (midSample j ε) := by
  unfold midScaled midResponse midSample scaledPole
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro g hg
  ring
theorem mid_simultaneous_signs (m : Nat) :
    ∃ ε:ℝ,0<ε∧ε<1/2∧∀ j<m,if j%2=0 then 0<midResponse m ε (midSample j ε) else midResponse m ε (midSample j ε)<0 := by
  have hs : ∀ᶠ ε in rightZero,∀ j∈Finset.range m,if j%2=0 then 0<midScaled m j ε else midScaled m j ε<0 := by
    apply (Filter.eventually_all_finset (Finset.range m)).mpr
    intro j hj
    have h := midScaled_limit (Finset.mem_range.mp hj)
    by_cases he:j%2=0
    · rw [show (signGroup j:ℝ)/6=1/6 by simp [signGroup,he]] at h
      filter_upwards [h.eventually (Ioi_mem_nhds (by norm_num : (0:ℝ)<1/6))] with ε hε
      simpa [he] using hε
    · rw [show (signGroup j:ℝ)/6= -1/6 by simp [signGroup,he]] at h
      filter_upwards [h.eventually (Iio_mem_nhds (by norm_num : (-1/6:ℝ)<0))] with ε hε
      simpa [he] using hε
  have hsmall : ∀ᶠ ε in rightZero,ε<1/2 :=
    Filter.Eventually.filter_mono nhdsWithin_le_nhds (Iio_mem_nhds (by norm_num : (0:ℝ)<1/2))
  have hpos : ∀ᶠ ε in rightZero,0<ε := self_mem_nhdsWithin
  letI : rightZero.NeBot := nhdsWithin_Ioi_neBot le_rfl
  obtain ⟨ε,hε,hsmall,hsign⟩ := (hpos.and (hsmall.and hs)).exists
  refine ⟨ε,hε,hsmall,?_⟩
  intro j hj
  have h := hsign j (Finset.mem_range.mpr hj)
  rw [midScaled_exact] at h
  have hp := pow_pos hε (2*j+2)
  by_cases he:j%2=0
  · simp [he] at h ⊢
    exact pos_of_mul_pos_right h hp.le
  · simp [he] at h ⊢
    exact neg_of_mul_neg_right h hp.le
noncomputable def midPosMap (ε : ℝ) (g : Nat) : ℝ := pole (2*g+2) (if g%2=0 then 1 else 2) ε
noncomputable def midNegMap (ε : ℝ) (g : Nat) : ℝ := pole (2*g+2) (if g%2=0 then 2 else 1) ε
theorem midMap_inj {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2) (b : Nat→ℝ)
    (hb : ∀g,1≤b g∧b g≤2) :
    Function.Injective (fun g=>pole (2*g+2) (b g) ε) := by
  intro g h he
  rcases lt_trichotomy g h with hlt|rfl|hlt
  · exact False.elim ((ne_of_lt (grouped_pole_strict_order hε hsmall hlt (hb g).1 (hb h).2)) he)
  · rfl
  · exact False.elim ((ne_of_lt (grouped_pole_strict_order hε hsmall hlt (hb h).1 (hb g).2)) he.symm)
theorem midPos_inj {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2) : Function.Injective (midPosMap ε) :=
  midMap_inj hε hsmall _ (fun g=>by split <;> norm_num)
theorem midNeg_inj {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2) : Function.Injective (midNegMap ε) :=
  midMap_inj hε hsmall _ (fun g=>by split <;> norm_num)
noncomputable def midPositive (m : Nat) (ε : ℝ) : Finset ℝ := (Finset.range m).image (midPosMap ε)
noncomputable def midNegative (m : Nat) (ε : ℝ) : Finset ℝ := (Finset.range m).image (midNegMap ε)
theorem mid_spectra {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2) (m : Nat) :
    (midPositive m ε).card=m∧(midNegative m ε).card=m∧
      (∀γ∈midPositive m ε,0<γ∧γ<1)∧(∀γ∈midNegative m ε,0<γ∧γ<1) := by
  classical
  refine ⟨?_,?_,?_,?_⟩
  · rw [midPositive,Finset.card_image_of_injective _ (midPos_inj hε hsmall),Finset.card_range]
  · rw [midNegative,Finset.card_image_of_injective _ (midNeg_inj hε hsmall),Finset.card_range]
  · intro γ hγ
    obtain ⟨g,hg,rfl⟩ := Finset.mem_image.mp hγ
    have h := grouped_pole_bounds (g:=g) (b:=if g%2=0 then 1 else 2) hε hsmall (by split <;> norm_num) (by split <;> norm_num)
    exact ⟨by unfold midPosMap; linarith [h.1],h.2⟩
  · intro γ hγ
    obtain ⟨g,hg,rfl⟩ := Finset.mem_image.mp hγ
    have h := grouped_pole_bounds (g:=g) (b:=if g%2=0 then 2 else 1) hε hsmall (by split <;> norm_num) (by split <;> norm_num)
    exact ⟨by unfold midNegMap; linarith [h.1],h.2⟩
theorem mid_response_exact {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2) (m : Nat) (t : ℝ) :
    midResponse m ε t=spectralF (midPositive m ε) (midNegative m ε) 0 t := by
  classical
  unfold midResponse spectralF midPositive midNegative
  rw [Finset.sum_image (midPos_inj hε hsmall).injOn,Finset.sum_image (midNeg_inj hε hsmall).injOn,zero_div,zero_add,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro g hg
  by_cases h:g%2=0 <;> simp [signGroup,midPosMap,midNegMap,h]
theorem midSample_bounds {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2) (j : Nat) :
    1/2<midSample j ε∧midSample j ε<1 := by
  have hp := pow_pos hε (2*j+2)
  have hle : ε^(2*j+2)≤ε^1 := pow_le_pow_of_le_one hε.le (by linarith) (by omega)
  unfold midSample
  rw [pow_one] at hle
  constructor <;> linarith
theorem midSample_increasing {ε : ℝ} (hε : 0<ε) (hsmall : ε<1/2) {j k : Nat} (hjk : j<k) :
    midSample j ε<midSample k ε := by
  have hp := pow_pos hε (2*j+2)
  have he : ε^(2*k+2)=ε^(2*j+2)*ε^(2*k+2-(2*j+2)) := by rw [←pow_add,Nat.add_sub_of_le (by omega)]
  have hh : ε^(2*k+2-(2*j+2))<1 := pow_lt_one₀ hε.le (by linarith) (by omega)
  have hr := mul_lt_mul_of_pos_left hh hp
  unfold midSample
  rw [he]
  linarith
theorem midpoint_all_spectra (m : Nat) :
    ∃ A B : Finset ℝ,∃ t : Fin m→ℝ,A.card=m∧B.card=m∧(∀γ∈A,0<γ∧γ<1)∧(∀γ∈B,0<γ∧γ<1)∧
      StrictMono t∧∀ j,0<t j∧t j<1∧(if j.val%2=0 then 0<spectralF A B 0 (t j) else spectralF A B 0 (t j)<0) := by
  obtain ⟨ε,hε,hsmall,hs⟩ := mid_simultaneous_signs m
  obtain ⟨ha,hb,ha0,hb0⟩ := mid_spectra hε hsmall m
  refine ⟨midPositive m ε,midNegative m ε,fun j=>midSample j.val ε,ha,hb,ha0,hb0,?_,?_⟩
  · intro i j hij
    exact midSample_increasing hε hsmall hij
  · intro j
    obtain ⟨h1,h2⟩ := midSample_bounds hε hsmall j.val
    have h := hs j.val j.isLt
    rw [mid_response_exact hε hsmall] at h
    exact ⟨by linarith,h2,h⟩
theorem adjacent_test_roots {m : Nat} (f : ℝ→ℝ) (t : Fin m→ℝ)
    (hf : ContinuousOn f (Set.Ioo 0 1)) (ht : StrictMono t)
    (hs : ∀ j,0<t j∧t j<1∧(if j.val%2=0 then 0<f (t j) else f (t j)<0)) :
    ∃ r : Fin (m-1)→ℝ,StrictMono r∧∀ j,0<r j∧r j<1∧f (r j)=0 := by
  classical
  let l (j : Fin (m-1)) : Fin m := ⟨j.val,by have h:=j.isLt; omega⟩
  let u (j : Fin (m-1)) : Fin m := ⟨j.val+1,by have h:=j.isLt; omega⟩
  have hex (j : Fin (m-1)) : ∃ x,t (l j)<x∧x<t (u j)∧f x=0 := by
    apply continuous_sign_zero (hs (l j)).1 (hs (u j)).2.1 (ht (by change j.val<j.val+1; omega)) hf
    have h1 := (hs (l j)).2.2
    have h2 := (hs (u j)).2.2
    change (if j.val%2=0 then 0<f (t (l j)) else f (t (l j))<0) at h1
    change (if (j.val+1)%2=0 then 0<f (t (u j)) else f (t (u j))<0) at h2
    by_cases he:j.val%2=0
    · have hh : (j.val+1)%2≠0 := by omega
      exact Or.inr ⟨by simpa [he] using h1,by simpa [hh] using h2⟩
    · have hh : (j.val+1)%2=0 := by omega
      exact Or.inl ⟨by simpa [he] using h1,by simpa [hh] using h2⟩
  choose r hl hr hz using hex
  refine ⟨r,?_,fun j=>⟨(hs (l j)).1.trans (hl j),(hr j).trans (hs (u j)).2.1,hz j⟩⟩
  intro i j hij
  have he : t (u i)≤t (l j) := by
    apply ht.monotone
    change i.val+1≤j.val
    exact hij
  exact (hr i).trans_le (he.trans (hl j).le)
theorem midpoint_stationary_roots (m : Nat) :
    ∃ A B : Finset ℝ,∃ r : Fin (m-1)→ℝ,A.card=m∧B.card=m∧
      (∀γ∈A,0<γ∧γ<1)∧(∀γ∈B,0<γ∧γ<1)∧StrictMono r∧∀ j,0<r j∧r j<1∧spectralF A B 0 (r j)=0 := by
  obtain ⟨A,B,t,hA,hB,hA0,hB0,ht,hs⟩ := midpoint_all_spectra m
  obtain ⟨r,hr,hroot⟩ := adjacent_test_roots (spectralF A B 0) t (spectralF_continuous A B 0 hA0 hB0) ht hs
  exact ⟨A,B,r,hA,hB,hA0,hB0,hr,hroot⟩
end ResetVariation

#print axioms ResetVariation.down_mono
#print axioms ResetVariation.down_succ
#print axioms ResetVariation.down_segment
#print axioms ResetVariation.up_segment
#print axioms ResetVariation.up_mono
#print axioms ResetVariation.alt_mono
#print axioms ResetVariation.alternating_neg_budget
#print axioms ResetVariation.off_midpoint_sharp_bound
#print axioms ResetVariation.alternating_pos_budget
#print axioms ResetVariation.midpoint_positive_bound
#print axioms ResetVariation.negate_alternating
#print axioms ResetVariation.down_neg
#print axioms ResetVariation.up_neg
#print axioms ResetVariation.midpoint_sharp_bound
#print axioms ResetVariation.monotone_counts_down
#print axioms ResetVariation.monotone_counts_up
#print axioms ResetVariation.tailCount_antitone
#print axioms ResetVariation.tailCount_zero
#print axioms ResetVariation.tailCount_one
#print axioms ResetVariation.tail_monotone_neg
#print axioms ResetVariation.midpoint_spectral_bound
#print axioms ResetVariation.extendedPos_antitone
#print axioms ResetVariation.extendedNeg_antitone
#print axioms ResetVariation.extendedTail_start_negative
#print axioms ResetVariation.off_midpoint_spectral_bound
#print axioms ResetVariation.signGroup_succ
#print axioms ResetVariation.sum_Ico_bottom
#print axioms ResetVariation.group_signed_tail
#print axioms ResetVariation.group_total_count
#print axioms ResetVariation.group_counts
#print axioms ResetVariation.pow_right_zero
#print axioms ResetVariation.pole_right_one
#print axioms ResetVariation.scaledPole_close
#print axioms ResetVariation.scaledPole_far
#print axioms ResetVariation.groupScaled_limit
#print axioms ResetVariation.fixedPoleScaled_limit
#print axioms ResetVariation.driftScaled_limit
#print axioms ResetVariation.fullScaled_limit
#print axioms ResetVariation.fullScaled_eventual_sign
#print axioms ResetVariation.grouped_pole_bounds
#print axioms ResetVariation.grouped_pole_strict_order
#print axioms ResetVariation.grouped_pole_same_injective
#print axioms ResetVariation.sample_bounds
#print axioms ResetVariation.sample_increasing
#print axioms ResetVariation.fullScaled_exact
#print axioms ResetVariation.simultaneous_test_signs
#print axioms ResetVariation.pole_term_bound
#print axioms ResetVariation.small_test_negative
#print axioms ResetVariation.off_midpoint_test_pattern
#print axioms ResetVariation.mem_groupIndices
#print axioms ResetVariation.poleMap_injective
#print axioms ResetVariation.poleMap_bounds
#print axioms ResetVariation.indices_card_count
#print axioms ResetVariation.spectra_card_bounds
#print axioms ResetVariation.group_sum
#print axioms ResetVariation.spectra_response_exact
#print axioms ResetVariation.explicit_off_midpoint_spectral_witness
#print axioms ResetVariation.low_poles_exist
#print axioms ResetVariation.off_midpoint_all_spectra
#print axioms ResetVariation.finite_sum_continuousOn
#print axioms ResetVariation.spectralF_continuous
#print axioms ResetVariation.continuous_sign_zero
#print axioms ResetVariation.alternating_test_roots
#print axioms ResetVariation.off_midpoint_stationary_roots
#print axioms ResetVariation.scaledPole_same
#print axioms ResetVariation.midScaled_limit
#print axioms ResetVariation.midScaled_exact
#print axioms ResetVariation.mid_simultaneous_signs
#print axioms ResetVariation.midMap_inj
#print axioms ResetVariation.midPos_inj
#print axioms ResetVariation.midNeg_inj
#print axioms ResetVariation.mid_spectra
#print axioms ResetVariation.mid_response_exact
#print axioms ResetVariation.midSample_bounds
#print axioms ResetVariation.midSample_increasing
#print axioms ResetVariation.midpoint_all_spectra
#print axioms ResetVariation.adjacent_test_roots
#print axioms ResetVariation.midpoint_stationary_roots
