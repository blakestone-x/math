import EJMPolygon
import Mathlib.Tactic.FunProp
open scoped BigOperators
namespace EJMContinuousPolygon
open EJMPolygon
noncomputable section
set_option maxHeartbeats 1600000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

/-- An explicit continuously selected first vector of a triangle. Its second
vector is z minus this first vector. The division is only by ‖z‖>0. -/
def splitX (z : ℂ) (t b : ℝ) : ℝ := (‖z‖^2+t^2-b^2)/(2*‖z‖)
def splitW (z : ℂ) (t b : ℝ) : ℂ :=
  (z/(‖z‖:ℂ))*⟨splitX z t b,Real.sqrt (t^2-(splitX z t b)^2)⟩

theorem split_norms (z : ℂ) (t b : ℝ) (hz : z≠0) (ht : 0≤t) (hb : 0≤b)
    (h1 : t≤‖z‖+b) (h2 : b≤‖z‖+t) (h3 : ‖z‖≤t+b) :
    ‖splitW z t b‖=t ∧ ‖z-splitW z t b‖=b := by
  let r := ‖z‖
  have hr : 0<r := norm_pos_iff.mpr hz
  let x := splitX z t b
  have hden : 0<2*r := by positivity
  have hrt : -b≤r-t ∧ r-t≤b := by dsimp [r]; constructor <;> linarith
  have hlow : (r-t)^2≤b^2 := by
    have ha : |r-t|≤b := abs_le.mpr hrt
    nlinarith [abs_nonneg (r-t),sq_abs (r-t),sq_nonneg (b-|r-t|)]
  have hhigh : b^2≤(r+t)^2 := by dsimp [r] at *; nlinarith
  have hxlo : -t≤x := (le_div_iff₀ hden).mpr (by nlinarith)
  have hxhi : x≤t := (div_le_iff₀ hden).mpr (by nlinarith)
  have hxsq : x^2≤t^2 := by
    have ha : |x|≤t := abs_le.mpr ⟨hxlo,hxhi⟩
    nlinarith [abs_nonneg x,sq_abs x,sq_nonneg (t-|x|)]
  let y := Real.sqrt (t^2-x^2)
  have hysq : y^2=t^2-x^2 := Real.sq_sqrt (by linarith)
  have hxe : 2*r*x=r^2+t^2-b^2 := by dsimp [x,splitX,r]; field_simp
  let w : ℂ := ⟨x,y⟩
  let c : ℂ := z/(r:ℂ)
  have hn : (r:ℂ)≠0 := by exact_mod_cast hr.ne'
  have hc : ‖c‖=1 := by rw [show c=z/(r:ℂ) from rfl,norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hr]; exact div_self hr.ne'
  have hw : ‖w‖=t := norm_of_sq w t ht (by change x^2+y^2=t^2; linarith)
  have hw' : ‖(r:ℂ)-w‖=b := by
    apply norm_of_sq _ b hb
    change (r-x)^2+(0-y)^2=b^2
    nlinarith
  have hz' : c*(r:ℂ)=z := div_mul_cancel₀ z hn
  change ‖c*w‖=t ∧ ‖z-c*w‖=b
  constructor
  · rw [norm_mul,hc,hw,one_mul]
  · rw [← hz',← mul_sub,norm_mul,hc,hw',one_mul]

theorem continuous_splitW {α : Type*} [TopologicalSpace α] (z : α→ℂ) (t : α→ℝ) (b : ℝ)
    (hz : Continuous z) (ht : Continuous t) (hn : ∀ a,z a≠0) :
    Continuous (fun a => splitW (z a) (t a) b) := by
  have hr : Continuous (fun a => ‖z a‖) := hz.norm
  have hnr : ∀ a, (2:ℝ)*‖z a‖≠0 := by intro a; exact mul_ne_zero (by norm_num) (norm_ne_zero_iff.mpr (hn a))
  have hx : Continuous (fun a => splitX (z a) (t a) b) := by
    unfold splitX
    exact ((hr.pow 2).add (ht.pow 2) |>.sub continuous_const).div (continuous_const.mul hr) hnr
  have hy : Continuous (fun a => Real.sqrt ((t a)^2-(splitX (z a) (t a) b)^2)) :=
    ((ht.pow 2).sub (hx.pow 2)).sqrt
  have hcast : Continuous (fun a => (‖z a‖:ℂ)) := Complex.continuous_ofReal.comp hr
  have hcn : ∀ a,(‖z a‖:ℂ)≠0 := by intro a; exact_mod_cast norm_ne_zero_iff.mpr (hn a)
  unfold splitW
  have hh : Continuous (fun a => (⟨splitX (z a) (t a) b,Real.sqrt ((t a)^2-(splitX (z a) (t a) b)^2)⟩:ℂ)) := by
    have he : (fun a => (⟨splitX (z a) (t a) b,Real.sqrt ((t a)^2-(splitX (z a) (t a) b)^2)⟩:ℂ)) =
      fun a => ((splitX (z a) (t a) b:ℝ):ℂ)+((Real.sqrt ((t a)^2-(splitX (z a) (t a) b)^2):ℝ):ℂ)*Complex.I := by
      funext a
      apply Complex.ext <;> simp
    rw [he]
    exact (Complex.continuous_ofReal.comp hx).add ((Complex.continuous_ofReal.comp hy).mul continuous_const)
  exact (hz.div hcast hcn).mul hh

theorem continuous_polygon {α : Type*} [TopologicalSpace α] (L : ℕ→ℝ) (n : ℕ) (hn : 1≤n)
    (hL : ∀ k,0<L k) (z : α→ℂ) (hz : Continuous z) (hnz : ∀ a,z a≠0)
    (hl : ∀ a,2*maxLen L n-sumLen L n≤‖z a‖)
    (hu : ∀ a,‖z a‖≤sumLen L n) :
    ∃ q : ℕ→α→ℂ, (∀ k,Continuous (q k)) ∧
      (∀ k<n, ∀ a,‖q k a‖=L k) ∧ ∀ a,∑ k ∈ Finset.range n,q k a=z a := by
  induction n generalizing z with
  | zero => omega
  | succ n ih =>
    by_cases h0 : n=0
    · subst n
      let q : ℕ→α→ℂ := fun k => if k=0 then z else fun _ => 0
      refine ⟨q,?_,?_,?_⟩
      · intro k
        unfold q
        split <;> first | exact hz | exact continuous_const
      · intro k hk a
        have he : k=0 := by omega
        subst k
        have h1 := hl a
        have h2 := hu a
        simp [maxLen,sumLen,max_eq_right (le_of_lt (hL 0))] at h1 h2
        simp [q]
        linarith
      · intro a
        simp [q]
    · have hn' : 1≤n := by omega
      let l := max 0 (2*maxLen L n-sumLen L n)
      let u := sumLen L n
      let b := L n
      let r : α→ℝ := fun a => ‖z a‖
      let δ : α→ℝ := fun a => min u (r a+b)/2
      let t : α→ℝ := fun a => max (max l |r a-b|) (δ a)
      have hLp : ∀ k,0≤L k := fun k => (hL k).le
      have hu0 : 0<u := by
        dsimp [u,sumLen]
        exact Finset.sum_pos (fun k hk => hL k) (Finset.nonempty_range_iff.mpr (by omega))
      have hb : 0<b := hL n
      have hr : ∀ a,0<r a := fun a => norm_pos_iff.mpr (hnz a)
      have hd : ∀ a,0<δ a := fun a => div_pos (lt_min hu0 (by linarith [hr a])) (by norm_num)
      have hdu : ∀ a,δ a≤u := by
        intro a
        have he := min_le_left u (r a+b)
        dsimp [δ]
        linarith
      have hdr : ∀ a,δ a≤r a+b := by
        intro a
        have he := min_le_right u (r a+b)
        dsimp [δ]
        linarith [hr a]
      have hmax := maxLen_le_sum L n hLp
      have hlu : l≤u := by dsimp [l,u]; rw [max_le_iff]; exact ⟨hu0.le,by linarith⟩
      have ht0 : ∀ a,0<t a := fun a => lt_of_lt_of_le (hd a) (le_max_right _ _)
      have hbounds : ∀ a, 2*maxLen L n-sumLen L n≤t a ∧ t a≤u ∧
          t a≤r a+b ∧ b≤r a+t a ∧ r a≤t a+b := by
        intro a
        have hll : l≤r a+b := by
          dsimp [l,r,b]
          rw [max_le_iff]
          constructor
          · positivity
          · have hle := le_max_left (maxLen L n) (L n)
            have hh := hl a
            simp [maxLen,sumLen,Finset.sum_range_succ] at hh
            unfold sumLen at hmax
            dsimp [sumLen]
            linarith
        have hbr : b-r a≤u := by
          have hle := le_max_right (maxLen L n) (L n)
          have hh := hl a
          simp [maxLen,sumLen,Finset.sum_range_succ] at hh
          dsimp [b,r,u,sumLen]
          linarith
        have hrb : r a-b≤u := by
          have hh := hu a
          simp [sumLen,Finset.sum_range_succ] at hh
          dsimp [r,b,u,sumLen]
          linarith
        have habs : |r a-b|≤u := abs_le.mpr ⟨by linarith,hrb⟩
        have habs' : |r a-b|≤r a+b := abs_le.mpr ⟨by linarith [hr a],by linarith⟩
        have htlo : |r a-b|≤t a := le_trans (le_max_right _ _) (le_max_left _ _)
        refine ⟨le_trans (le_max_right _ _) (le_trans (le_max_left _ _) (le_max_left _ _)),
          max_le (max_le hlu habs) (hdu a),max_le (max_le hll habs') (hdr a),?_,?_⟩
        · have hh := neg_le_abs (r a-b); linarith
        · have hh := le_abs_self (r a-b); linarith
      have hrcont : Continuous r := hz.norm
      have hdcont : Continuous δ := (continuous_const.min (hrcont.add continuous_const)).div_const _
      have htcont : Continuous t := (continuous_const.max ((hrcont.sub continuous_const).abs)).max hdcont
      let w : α→ℂ := fun a => splitW (z a) (t a) b
      have hwcont : Continuous w := continuous_splitW z t b hz htcont hnz
      have hw : ∀ a, ‖w a‖=t a ∧ ‖z a-w a‖=b := fun a =>
        split_norms (z a) (t a) b (hnz a) (ht0 a).le hb.le (hbounds a).2.2.1 (hbounds a).2.2.2.1 (hbounds a).2.2.2.2
      have hwn : ∀ a,w a≠0 := by
        intro a he
        have hh := (hw a).1
        rw [he,norm_zero] at hh
        linarith [ht0 a]
      obtain ⟨p,hpc,hpn,hps⟩ := ih hn' w hwcont hwn
        (fun a => by rw [(hw a).1]; exact (hbounds a).1)
        (fun a => by rw [(hw a).1]; exact (hbounds a).2.1)
      let q : ℕ→α→ℂ := fun k => if k=n then fun a => z a-w a else p k
      refine ⟨q,?_,?_,?_⟩
      · intro k
        unfold q
        split <;> first | exact hz.sub hwcont | exact hpc k
      · intro k hk a
        by_cases he : k=n
        · subst k; simpa [q,b] using (hw a).2
        · simp [q,he,hpn k (by omega) a]
      · intro a
        rw [Finset.sum_range_succ]
        have he : ∑ k ∈ Finset.range n,q k a=∑ k ∈ Finset.range n,p k a := by
          apply Finset.sum_congr rfl
          intro k hk
          simp [q,Nat.ne_of_lt (Finset.mem_range.mp hk)]
        rw [he,hps a]
        simp [q]

end
end EJMContinuousPolygon

#print axioms EJMContinuousPolygon.split_norms
#print axioms EJMContinuousPolygon.continuous_splitW
#print axioms EJMContinuousPolygon.continuous_polygon
