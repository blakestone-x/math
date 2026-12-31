import Kotzig.Table
namespace Kotzig

def sf (n k : ℕ) := freeA n 0 (n-2*k) k
def S (n k : ℕ) := circ n (n-2*k) (sf n k)
def T (n : ℕ) := circ n 1 (forward n 1)

@[simp] theorem mem_sf (n k z:ℕ) : z∈sf n k ↔
    (0<z ∧ z<n-2*k) ∨ (z<n ∧ n-2*k≤z ∧ (n-z)%2=1) := by simp [sf]

theorem s_continue (n k:ℕ) (hk:1≤k) (hx:3≤n-2*k) :
    circ n (minus n (n-2*k)) ((sf n k).erase (minus n (n-2*k))) = S n (k+1) := by
  rw [minus_two n _ (by omega) (by omega)]
  unfold S
  rw [show n-2*k-2=n-2*(k+1) by omega]
  congr 1
  ext z; simp; omega

theorem s_reverse (n k:ℕ) (hk:1≤k) (hx:2≤n-2*k) :
    circ n (plus n (n-2*k)) ((sf n k).erase (plus n (n-2*k))) =
      flip (A n 0 (n-2*k-1) (k-1)) := by
  rw [plus_lt n _ (by omega)]
  unfold circ A
  rw [value_minus]
  · rw [minus_two n _ (by omega) (by omega),show n-2*k+1-2=0+(n-2*k-1) by omega]
    congr 2
    ext z; simp; omega
  · by_cases hk1:k=1
    · subst k; rw [show n-2*1+1=n-1 by omega,plus_last n (by omega)]; simp; omega
    · rw [plus_lt n _ (by omega)]; simp; omega
  · rw [minus_two n _ (by omega) (by omega)]; simp; omega

theorem s_step (n k:ℕ) (hk:1≤k) (hx:3≤n-2*k) :
    S n k = mex (some (flip (tabA (n-2*k-1) (k-1)))) (some (S n (k+1))) := by
  have hr := s_reverse n k hk (by omega)
  have hc := s_continue n k hk hx
  have ht := (interval_table n 0 (n-2*k-1) (k-1) ⟨by omega,by omega,Or.inl rfl⟩).1
  unfold S circ at *
  rw [value_both,hr,hc,ht]
  · rw [plus_lt n _ (by omega)]; simp; omega
  · rw [minus_two n _ (by omega) (by omega)]; simp; omega

theorem s_le (n k:ℕ) : S n k ≤ 2 := value_le _ _ _ _

theorem t_plus (n:ℕ) (hn:5≤n) :
    circ n (plus n 1) ((forward n 1).erase (plus n 1)) = (n-3)%2 := by
  rw [plus_lt n 1 (by omega),forward_erase,forward_value n 2 (by omega) (by omega)]
  omega

theorem t_minus (n:ℕ) (hn:5≤n) :
    circ n (minus n 1) ((forward n 1).erase (minus n 1)) =
      flip (B n 1 (n-4) 0) := by
  rw [minus_one n (by omega)]
  unfold circ B
  rw [value_minus]
  · rw [minus_two n _ (by omega) (by omega),show n-1-2=1+(n-4) by omega]
    congr 2
    ext z; simp; omega
  · rw [plus_last n (by omega)]; simp
  · rw [minus_two n _ (by omega) (by omega)]; simp; omega

theorem t_formula (n:ℕ) (hn:5≤n) :
    T n=mex (some ((n-3)%2)) (some (flip (tabB (n-4) 0))) := by
  have hp:=t_plus n hn
  have hm:=t_minus n hn
  have hb:=(interval_table n 1 (n-4) 0 ⟨by omega,by omega,Or.inr rfl⟩).2
  unfold T circ at *
  rw [value_both,hp,hm,hb]
  · rw [plus_lt n 1 (by omega)]; simp; omega
  · rw [minus_one n (by omega)]; simp; omega

theorem starting_formula (n:ℕ) (hn:5≤n) :
    initial n = mex (some (T n)) (some (S n 1)) := by
  unfold initial circ T S
  rw [value_both]
  · rw [plus_lt n 0 (by omega),minus_zero n (by omega)]
    have h1 : ((Finset.range n).erase 0).erase 1=forward n 1 := by ext z; simp; omega
    have h2 : ((Finset.range n).erase 0).erase (n-2)=sf n 1 := by ext z; simp; omega
    rw [h1,h2]
    rfl
  · rw [plus_lt n 0 (by omega)]; simp; omega
  · rw [minus_zero n (by omega)]; simp; omega

end Kotzig

#print axioms Kotzig.mem_sf
#print axioms Kotzig.s_continue
#print axioms Kotzig.s_reverse
#print axioms Kotzig.s_step
#print axioms Kotzig.s_le
#print axioms Kotzig.t_plus
#print axioms Kotzig.t_minus
#print axioms Kotzig.t_formula
#print axioms Kotzig.starting_formula
