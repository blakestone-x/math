import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic
namespace FourPoint

theorem list_interval_sum (u v d n:ℕ) (huv:u≤v) (hn0:d*u≤n) (hn1:n≤d*v):
    ∃ l:List ℕ,l.length=d ∧ l.sum=n ∧ ∀ x∈l,u≤x ∧ x≤v:=by
  induction d generalizing n with
  | zero =>
    refine ⟨[],rfl,by simp at hn1; simp [hn1],by simp⟩
  | succ d ih =>
    let x:=max u (n-d*v)
    have hx0:u≤x:=le_max_left _ _
    have hx1:x≤v:=by
      apply max_le huv
      rw [Nat.succ_mul] at hn1
      omega
    have h0:d*u≤n-x:=by
      rw [Nat.succ_mul] at hn0
      have hdu:d*u≤d*v:=Nat.mul_le_mul_left d huv
      dsimp [x]
      omega
    have h1:n-x≤d*v:=by
      have hx:n-d*v≤x:=le_max_right _ _
      omega
    obtain ⟨l,hl,hs,hall⟩:=ih (n-x) h0 h1
    have hxn:x≤n:=by
      dsimp [x]
      rw [Nat.succ_mul] at hn0
      omega
    refine ⟨x::l,by simp [hl],by simp [hs]; omega,?_⟩
    intro y hy
    rcases List.mem_cons.mp hy with he|he
    · subst y; exact ⟨hx0,hx1⟩
    · exact hall y he

theorem interval_mod_cover (L U e r:ℕ) (he:0<e) (hw:L+e-1≤U):
    ∃ n:ℕ,L≤n ∧ n≤U ∧ n≡r [MOD e]:=by
  let a:=L%e
  let b:=r%e
  let t:= (b+e-a)%e
  have ha:a<e:=Nat.mod_lt _ he
  have hb:b<e:=Nat.mod_lt _ he
  have ht:t<e:=Nat.mod_lt _ he
  refine ⟨L+t,by omega,by omega,?_⟩
  unfold Nat.ModEq
  rw [Nat.add_mod]
  change (a+t%e)%e=b
  have hte:t%e=t:=Nat.mod_eq_of_lt ht
  rw [hte]
  have ht':t=(b+e-a)%e:=rfl
  rw [ht']
  calc
    (a+(b+e-a)%e)%e=(a+(b+e-a))%e:=by
      symm
      rw [Nat.add_mod a (b+e-a) e,Nat.mod_eq_of_lt ha]
    _=(b+e)%e:=by congr 1; omega
    _=b:=by rw [Nat.add_mod_right,Nat.mod_eq_of_lt hb]

-- A closed cyclic row construction has d rotation increments, each in the
-- safe displacement interval. Their sum can realize any prescribed seam twist.
theorem arbitrary_seam_rotations (u e d τ:ℕ) (he:0<e) (hu:2*u≤e)
    (hw:d*u+e-1≤d*(e-u)):
    ∃ l:List ℕ,l.length=d ∧ (∀ x∈l,u≤x ∧ x≤e-u) ∧ l.sum≡τ [MOD e]:=by
  obtain ⟨n,hn0,hn1,hnmod⟩:=interval_mod_cover (d*u) (d*(e-u)) e τ he hw
  obtain ⟨l,hl,hs,ha⟩:=list_interval_sum u (e-u) d n (by omega) hn0 hn1
  exact ⟨l,hl,ha,by rw [hs]; exact hnmod⟩

theorem odd_row_width (u e d:ℕ) (he:19≤e) (hd:5≤d) (hu:3*u≤e+4):
    2*u≤e ∧ d*u+e-1≤d*(e-u):=by
  have h0:2*u≤e:=by omega
  have h1: e-1≤5*(e-2*u):=by omega
  have h2:5*(e-2*u)≤d*(e-2*u):=Nat.mul_le_mul_right _ hd
  have h3: d*(e-u)=d*u+d*(e-2*u):=by
    rw [←Nat.mul_add]
    congr 1
    omega
  exact ⟨h0,by omega⟩

theorem odd_row_seam (u e d τ:ℕ) (he:19≤e) (hd:5≤d) (hu:3*u≤e+4):
    ∃ l:List ℕ,l.length=d ∧ (∀ x∈l,u≤x ∧ x≤e-u) ∧ l.sum≡τ [MOD e]:=by
  have h:=odd_row_width u e d he hd hu
  exact arbitrary_seam_rotations u e d τ (by omega) h.1 h.2

end FourPoint

#print axioms FourPoint.list_interval_sum
#print axioms FourPoint.interval_mod_cover
#print axioms FourPoint.arbitrary_seam_rotations
#print axioms FourPoint.odd_row_width
#print axioms FourPoint.odd_row_seam
