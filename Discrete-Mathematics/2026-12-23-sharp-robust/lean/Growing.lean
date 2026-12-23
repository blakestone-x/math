import Model
namespace Sharp
open Robust Finset
set_option maxHeartbeats 1000000

theorem parameters (r s : ℕ) (rs : 2*r<s) :
    ∃ n k R : ℕ, 0 < k ∧ 2*k+296 ≤ n ∧ 4 ∣ n ∧ 2*k ≤ R^2 ∧
      r*(n+4*R)^2 < s*k*n := by
  let a := 1000*(r+1)
  let n := 4*(a+100)^2
  let k := 2*a^2+400*a+19852
  let R := 2*(a+100)
  refine ⟨n,k,R,by unfold k a;positivity,le_of_eq (by unfold k n;ring),
    dvd_mul_right _ _,by unfold k R;nlinarith,?_⟩
  apply lt_of_lt_of_le _ (Nat.mul_le_mul_right n (Nat.mul_le_mul_right k rs))
  unfold k n R a
  linarith only [Nat.zero_le r,Nat.zero_le (r^2),Nat.zero_le (r^3),Nat.zero_le (r^4)]

private theorem ratio {a b r s k m l W d D : ℕ} (hm : 0<m) (hb : 0<b) (hl : 0<l)
    (gap : a*s*k*l ≤ b*r*m) (hd : D < l*d) (w : r*d^2 < s*k*W) :
    a*D^2 < b*(m*(l*W)) := by
  apply Nat.lt_of_mul_lt_mul_left (a:=s*k)
  calc
    s*k*(a*D^2) ≤ s*k*(a*(l*d)^2) := by gcongr
    _ = (a*s*k*l)*(l*d^2) := by ring
    _ ≤ b*r*m*(l*d^2) := Nat.mul_le_mul_right _ gap
    _ = b*m*l*(r*d^2) := by ring
    _ < b*m*l*(s*k*W) := Nat.mul_lt_mul_of_pos_left w (by positivity)
    _ = _ := by ring

theorem use_model {W k D m l d : ℕ} [NeZero W] [NeZero l]
    {S : Finset (ZMod W)} (M : Model k W S) (hm : m ≤ l*k)
    (cost : S.card+3 < d) (big : d+1 < W) (eq : d=D/l+1) :
    ∃ T : Finset (ZMod (l*W)), 0 ∉ T ∧ (∀ a ∈ T, -a ∈ T) ∧ T.card = D ∧
      (∃ z, z ∉ insert 0 T) ∧ ∀ z, Paths T m z := by
  have pos := NeZero.pos l
  have count : (pre l S).card+1 < D := by
    rw [pre_card]
    have g := (Nat.mul_le_mul_left l (show S.card+2 ≤ D/l by omega)).trans (Nat.mul_div_le D l)
    rw [mul_add,mul_two] at g
    omega
  have hd : D+1 < l*W := by
    have a := Nat.lt_mul_div_succ D pos
    have b := Nat.mul_lt_mul_of_pos_left big pos
    rw [mul_add,mul_one] at b
    rw [← eq] at a
    omega
  obtain ⟨ev,sym,free,s⟩ := M
  have hn : l*W%2=0 := Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right (Nat.dvd_of_mod_eq_zero ev) _)
  have a : ∀ x ∈ pre l S, -x ∈ pre l S := by
    intro x hx
    rw [mem_pre,map_neg]
    exact sym _ (mem_pre.mp hx)
  have b : ∀ x ∈ pre l S, -x ≠ x := by
    intro x hx e
    exact free _ (mem_pre.mp hx) ((map_neg (red l W) x).symm.trans (congrArg (red l W) e))
  obtain ⟨T,sub,h0,sy,ht⟩ := pad D hd hn _ a b count
  refine ⟨T,h0,sy,ht,?_,fun z => (amplify S s hm z).mono sub⟩
  by_contra! h
  have h' := card_le_card (show univ ⊆ insert (0:ZMod (l*W)) T from fun x _ => h x)
  rw [card_univ,ZMod.card,card_insert_of_notMem h0,ht] at h'
  omega

def Certificate (N D m : ℕ) (T : Finset (ZMod N)) : Prop :=
  0 ∉ T ∧ (∀ a ∈ T, -a ∈ T) ∧ T.card = D ∧ (∃ z, z ∉ insert 0 T) ∧ ∀ z, Paths T m z

theorem growing (a b : ℕ) (h : 2*a < b) :
    ∃ K : ℕ, 0 < K ∧ ∀ m ≥ K, ∀ D ≥ m*K,
      ∃ (N : ℕ) (_ : NeZero N) (T : Finset (ZMod N)),
        a*D^2 < b*(m*N) ∧ Certificate N D m T := by
  let r := 3*a+1
  let s := 3*b
  have rs : 2*r<s := by unfold r s;omega
  obtain ⟨n,k,R,hk,sz,ev,hs,g⟩ := parameters r s rs
  obtain ⟨d₀,f⟩ := model_scale sz ev hs r s g
  let K := a*s*k+2*d₀+2
  refine ⟨K,by unfold K;omega,fun m hm D hD => ?_⟩
  have pm : 0<m := by unfold K at hm;omega
  let l := m/k+1
  have pl : 0<l := Nat.succ_pos _
  have : NeZero l := ⟨pl.ne'⟩
  have up : l ≤ 2*m := by unfold l;have := Nat.div_le_self m k;omega
  have low : m < l*k := by unfold l;rw [mul_comm];exact Nat.lt_mul_div_succ m hk
  have sm : l*k ≤ m+k := by
    unfold l
    rw [add_mul,one_mul]
    exact Nat.add_le_add_right (Nat.div_mul_le_self m k) _
  have gap : a*s*k*l ≤ b*r*m := by
    calc
      _ = a*s*(l*k) := by ring
      _ ≤ a*s*(m+k) := Nat.mul_le_mul_left _ sm
      _ ≤ (a*s+1)*m := by rw [mul_add,add_mul,one_mul];unfold K at hm;omega
      _ ≤ b*r*m := Nat.mul_le_mul_right _ (by unfold r s;nlinarith)
  let d := D/l+1
  have hd : d₀ ≤ d := by
    have aux : d₀*l ≤ D := calc
      _ ≤ d₀*(2*m) := Nat.mul_le_mul_left _ up
      _ = m*(2*d₀) := by ring
      _ ≤ m*K := Nat.mul_le_mul_left _ (by unfold K;omega)
      _ ≤ D := hD
    exact (Nat.le_div_iff_mul_le pl |>.mpr aux).trans (Nat.le_succ _)
  obtain ⟨W,hW,S,M,cost,big,w⟩ := f d hd
  obtain ⟨T,ct⟩ := use_model M low.le cost big (show d=D/l+1 from rfl)
  exact ⟨l*W,inferInstance,T,ratio pm (by omega) pl gap (Nat.lt_mul_div_succ D pl) w,ct⟩

#print axioms growing
end Sharp
