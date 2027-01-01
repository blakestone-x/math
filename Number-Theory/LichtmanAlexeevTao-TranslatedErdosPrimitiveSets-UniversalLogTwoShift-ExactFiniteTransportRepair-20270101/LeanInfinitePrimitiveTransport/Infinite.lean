import FiniteCut
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Data.Nat.Prime.Basic
namespace PrimitiveTransport
open scoped BigOperators

def primitive (A:Set ℕ):Prop:= (∀n∈A,2≤n) ∧ ∀a∈A,∀b∈A,a∣b→a=b

noncomputable def primeWeight (w:ℕ→ℝ)(n:ℕ):ℝ:=if n.Prime then w n else 0

def chain (w:ℕ→ℝ) (P:ℕ→ℕ→ℝ):Prop:=
  (∀n,0≤w n) ∧ (∀n m,0≤P n m) ∧
  (∀n m,P n m≠0→2≤m ∧ m<n ∧ m∣n) ∧
  (∀n,2≤n→¬n.Prime→∑m∈Finset.Icc 2 n,P n m=1) ∧
  (∀m,2≤m→Summable (fun n=>w n*P n m) ∧ (∑' n,w n*P n m)≤w m)

theorem truncated_bound (w:ℕ→ℝ)(P:ℕ→ℕ→ℝ) (H:chain w P)
    (N:ℕ) (B:Finset ℕ) (hB:B⊆Finset.Icc 2 N) (hP:∀a∈B,∀b∈B,a∣b→a=b):
    ∑a∈B,w a≤∑p∈(Finset.Icc 2 N).filter Nat.Prime,w p:=by
  classical
  rcases H with ⟨hw,hP0,hSupp,hRow,hCap⟩
  apply finite_cut_bound (·∣·) Nat.Prime (Finset.Icc 2 N) (fun _=>dvd_refl _) (fun _ _ _=>dvd_trans) (fun _ _=>Nat.dvd_antisymm) B hB hP w P hw hP0
  · intro n hn m hm
    obtain ⟨h2,hlt,hdvd⟩:=hSupp n m hm
    exact ⟨Finset.mem_Icc.mpr ⟨h2,hlt.le.trans (Finset.mem_Icc.mp hn).2⟩,hdvd,ne_of_lt hlt⟩
  · intro n hn hnp
    have hn':=Finset.mem_Icc.mp hn
    rw [←hRow n hn'.1 hnp]
    symm
    apply Finset.sum_subset (fun m hm=>Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp hm).1,(Finset.mem_Icc.mp hm).2.trans hn'.2⟩)
    intro m hm hmn
    by_contra hh
    have hlt:=(hSupp n m hh).2.1
    exact hmn (Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp hm).1,hlt.le⟩)
  · intro m hm
    exact (Summable.sum_le_tsum _ (fun n _=>mul_nonneg (hw n) (hP0 n m)) (hCap m (Finset.mem_Icc.mp hm).1).1).trans (hCap m (Finset.mem_Icc.mp hm).1).2

theorem truncated_gap (w:ℕ→ℝ)(P:ℕ→ℕ→ℝ) (H:chain w P)
    (N:ℕ) (B:Finset ℕ) (hB:B⊆Finset.Icc 2 N) (hP:∀a∈B,∀b∈B,a∣b→a=b)
    (p:ℕ) (hp:p.Prime) (hpN:p≤N) (hpB:p∉B) (δ:ℝ) (hδ:0≤δ) (hδw:δ≤w p)
    (hδCap:(∑'n,w n*P n p)≤w p-δ):
    (∑a∈B,w a)+δ≤∑q∈(Finset.Icc 2 N).filter Nat.Prime,w q:=by
  classical
  rcases H with ⟨hw,hP0,hSupp,hRow,hCap⟩
  apply finite_strict_gap (·∣·) Nat.Prime (Finset.Icc 2 N) (fun _=>dvd_refl _) (fun _ _ _=>dvd_trans) (fun _ _=>Nat.dvd_antisymm) B hB hP w P hw hP0
  · intro n hn m hm
    obtain ⟨h2,hlt,hdvd⟩:=hSupp n m hm
    exact ⟨Finset.mem_Icc.mpr ⟨h2,hlt.le.trans (Finset.mem_Icc.mp hn).2⟩,hdvd,ne_of_lt hlt⟩
  · intro n hn hnp
    have hn':=Finset.mem_Icc.mp hn
    rw [←hRow n hn'.1 hnp]
    symm
    apply Finset.sum_subset (fun m hm=>Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp hm).1,(Finset.mem_Icc.mp hm).2.trans hn'.2⟩)
    intro m hm hmn
    by_contra hh
    have hlt:=(hSupp n m hh).2.1
    exact hmn (Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp hm).1,hlt.le⟩)
  · intro m hm
    exact (Summable.sum_le_tsum _ (fun n _=>mul_nonneg (hw n) (hP0 n m)) (hCap m (Finset.mem_Icc.mp hm).1).1).trans (hCap m (Finset.mem_Icc.mp hm).1).2
  · exact Finset.mem_Icc.mpr ⟨hp.two_le,hpN⟩
  · exact hp
  · exact hpB
  · exact hδ
  · exact hδw
  · exact (Summable.sum_le_tsum _ (fun n _=>mul_nonneg (hw n) (hP0 n p)) (hCap p hp.two_le).1).trans hδCap

theorem prime_partial_le (w:ℕ→ℝ) (hw:∀n,0≤w n) (hS:Summable (primeWeight w)) (N:ℕ):
    ∑p∈(Finset.Icc 2 N).filter Nat.Prime,w p≤∑'p,primeWeight w p:=by
  classical
  calc
    _ = ∑p∈(Finset.Icc 2 N).filter Nat.Prime,primeWeight w p:=by
      apply Finset.sum_congr rfl
      intro p hp
      simp [primeWeight,(Finset.mem_filter.mp hp).2]
    _ ≤ _:=Summable.sum_le_tsum _ (fun p _=>by simp [primeWeight]; split_ifs <;> simp_all) hS

theorem primitive_infinite_bound (w:ℕ→ℝ) (P:ℕ→ℕ→ℝ) (H:chain w P)
    (A:Set ℕ) (hA:primitive A) (hS:Summable (primeWeight w)):
    Summable (A.indicator w) ∧ (∑'n,A.indicator w n)≤∑'p,primeWeight w p:=by
  classical
  have hnon:0≤A.indicator w:=fun n=>by by_cases h:n∈A <;> simp [Set.indicator_of_mem,Set.indicator_of_notMem,h,H.1]
  have hfinite(K:Finset ℕ):∑a∈K,A.indicator w a≤∑'p,primeWeight w p:=by
    let B:=K.filter fun a=>a∈A
    let N:=K.sup id
    have hB:B⊆Finset.Icc 2 N:=by
      intro a ha
      have hh:=Finset.mem_filter.mp ha
      exact Finset.mem_Icc.mpr ⟨hA.1 a hh.2,Finset.le_sup (f:=id) hh.1⟩
    have hP:∀a∈B,∀b∈B,a∣b→a=b:=fun a ha b hb=>hA.2 a (Finset.mem_filter.mp ha).2 b (Finset.mem_filter.mp hb).2
    have HE:∑a∈K,A.indicator w a=∑a∈B,w a:=by simp [B,Finset.sum_filter,Set.indicator]
    rw [HE]
    exact (truncated_bound w P H N B hB hP).trans (prime_partial_le w H.1 hS N)
  exact ⟨summable_of_sum_le hnon hfinite,Real.tsum_le_of_sum_le hnon hfinite⟩

theorem primitive_infinite_gap (w:ℕ→ℝ) (P:ℕ→ℕ→ℝ) (H:chain w P)
    (A:Set ℕ) (hA:primitive A) (hS:Summable (primeWeight w))
    (p:ℕ) (hp:p.Prime) (hpA:p∉A) (hstrict:(∑'n,w n*P n p)<w p):
    (∑'n,A.indicator w n)<∑'q,primeWeight w q:=by
  classical
  let δ:=w p-(∑'n,w n*P n p)
  have hd:0<δ:=sub_pos.mpr hstrict
  have hδw:δ≤w p:=sub_le_self _ (tsum_nonneg fun n=>mul_nonneg (H.1 n) (H.2.1 n p))
  have hδCap:(∑'n,w n*P n p)≤w p-δ:=by dsimp [δ]; linarith
  have hnon:0≤A.indicator w:=fun n=>by by_cases h:n∈A <;> simp [Set.indicator_of_mem,Set.indicator_of_notMem,h,H.1]
  have hfinite(K:Finset ℕ):∑a∈K,A.indicator w a≤(∑'q,primeWeight w q)-δ:=by
    let B:=K.filter fun a=>a∈A
    let N:=max (K.sup id) p
    have hB:B⊆Finset.Icc 2 N:=by
      intro a ha
      have hh:=Finset.mem_filter.mp ha
      exact Finset.mem_Icc.mpr ⟨hA.1 a hh.2,(Finset.le_sup (f:=id) hh.1).trans (le_max_left _ _)⟩
    have hP:∀a∈B,∀b∈B,a∣b→a=b:=fun a ha b hb=>hA.2 a (Finset.mem_filter.mp ha).2 b (Finset.mem_filter.mp hb).2
    have HE:∑a∈K,A.indicator w a=∑a∈B,w a:=by simp [B,Finset.sum_filter,Set.indicator]
    rw [HE]
    have hpB:p∉B:=fun h=>hpA (Finset.mem_filter.mp h).2
    have H1:=truncated_gap w P H N B hB hP p hp (le_max_right _ _) hpB δ hd.le hδw hδCap
    have H2:=prime_partial_le w H.1 hS N
    linarith
  have HH:=Real.tsum_le_of_sum_le hnon hfinite
  linarith

theorem primitive_infinite_equality (w:ℕ→ℝ) (P:ℕ→ℕ→ℝ) (H:chain w P)
    (A:Set ℕ) (hA:primitive A) (hS:Summable (primeWeight w))
    (hstrict:∀p,p.Prime→(∑'n,w n*P n p)<w p):
    (∑'n,A.indicator w n)=(∑'p,primeWeight w p) ↔ A={p|p.Prime}:=by
  classical
  constructor
  · intro he
    have hAll:∀p,p.Prime→p∈A:=by
      intro p hp
      by_contra hn
      exact (ne_of_lt (primitive_infinite_gap w P H A hA hS p hp hn (hstrict p hp))) he
    ext n
    constructor
    · intro hn
      obtain ⟨p,hp,hpn⟩:=Nat.exists_prime_and_dvd (show n≠1 by have hh:=hA.1 n hn; omega)
      have hh:=hA.2 p (hAll p hp) n hn hpn
      exact hh ▸ hp
    · exact hAll n
  · intro h
    subst A
    apply tsum_congr
    intro n
    simp [primeWeight,Set.indicator]

end PrimitiveTransport
#print axioms PrimitiveTransport.truncated_bound
#print axioms PrimitiveTransport.truncated_gap
#print axioms PrimitiveTransport.prime_partial_le
#print axioms PrimitiveTransport.primitive_infinite_bound
#print axioms PrimitiveTransport.primitive_infinite_gap
#print axioms PrimitiveTransport.primitive_infinite_equality
