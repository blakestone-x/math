import TieOrdinaryUnit

/-! Efficient exact finite certificates, proved equal to the existing Pascal
row and doubling quotient rather than changing their definitions. -/
namespace WiesnerTie
open WiesnerSmallRows WiesnerBlock
set_option maxHeartbeats 1000000
set_option maxRecDepth 6000

def rowGen (n : Nat) : Nat→Nat→Nat→List Nat
  | 0,_,_=>[]
  | f+1,j,b=>b::rowGen n f (j+1) ((n-j)*b/(j+1))

def fastRow (n : Nat) : List Nat := rowGen n (n+1) 0 1

private theorem rowGen_length (n f j b : Nat) : (rowGen n f j b).length=f := by
  induction f generalizing j b with
  | zero => rfl
  | succ f ih => rw [rowGen,List.length_cons,ih]

private theorem choose_next (n j : Nat) :
    (n-j)*choose n j/(j+1)=choose n (j+1) := by
  rw [← choose_adjacent]
  exact Nat.mul_div_cancel_left _ (by omega)

private theorem rowGen_get (n f j i : Nat) (hi : i<f) :
    (rowGen n f j (choose n j)).getD i 0=choose n (j+i) := by
  induction f generalizing j i with
  | zero => omega
  | succ f ih =>
    cases i with
    | zero => rw [rowGen,List.getD_cons_zero,Nat.add_zero]
    | succ i =>
      rw [rowGen,List.getD_cons_succ,choose_next,ih _ _ (by omega)]
      congr 1
      omega

theorem fastRow_correct (n : Nat) : fastRow n=pascal n := by
  unfold fastRow
  apply List.ext_getElem
  · rw [rowGen_length,pascal_length]
  · intro j hj1 hj2
    have hi : j<n+1 := by rw [rowGen_length] at hj1; exact hj1
    have hh := rowGen_get n (n+1) 0 j hi
    rw [choose_zero,Nat.zero_add,choose_eq_pascal,
      List.getD_eq_getElem?_getD,List.getD_eq_getElem?_getD,
      List.getD_getElem?,List.getD_getElem?,dif_pos hj1,dif_pos hj2] at hh
    exact hh

def fastFull (q : Nat) : List Nat := fastRow (2^q-1)

theorem fastFull_correct (q : Nat) : fastFull q=full q := fastRow_correct _

theorem full_all_square_of_fast (q : Nat)
    (h : (fastFull q).all (fun a=>decide (a^2=1+8*coord a))=true) :
    ∀ a∈full q, a^2=1+8*coord a := by
  intro a ha
  rw [fastFull_correct] at h
  exact of_decide_eq_true (List.all_eq_true.mp h a ha)

theorem binomial_square_of_fast (q j : Nat) (hj : j<2^q)
    (h : (fastFull q).all (fun a=>decide (a^2=1+8*coord a))=true) :
    choose (2^q-1) j^2=1+8*coord (choose (2^q-1) j) := by
  have hmem : choose (2^q-1) j∈full q := by
    rw [choose_eq_pascal]
    have he : j<(pascal (2^q-1)).length := by
      rw [pascal_length]
      have hp := Nat.two_pow_pos q
      omega
    rw [List.getD_eq_getElem?_getD,List.getD_getElem?,dif_pos he]
    exact List.getElem_mem _
  exact full_all_square_of_fast q h _ hmem

theorem doub_dvd8 (k t : Nat) : 8∣doub k t := by
  induction k with
  | zero => exact ⟨t,rfl⟩
  | succ k ih =>
    cases k with
    | zero =>
      refine ⟨t+4*t^2,?_⟩
      rw [doub]
      grind only
    | succ k =>
      change 8∣doub (k+1) t+2^k*(doub (k+1) t*doub (k+1) t)
      exact Nat.dvd_add ih (Nat.dvd_trans (Nat.dvd_mul_right_of_dvd ih _)
        (Nat.dvd_mul_left _ _))

theorem doub_mod_step (p k t : Nat) (hk : 1≤k) (hp : p≤k+5) :
    doub (k+1) t % 2^p=doub k t % 2^p := by
  obtain ⟨j,rfl⟩ : ∃ j, k=j+1 := ⟨k-1,by omega⟩
  rw [doub]
  have ht : 2^p∣2^j*(doub (j+1) t*doub (j+1) t) := by
    obtain ⟨c,hc⟩ := doub_dvd8 (j+1) t
    rw [hc]
    apply Nat.dvd_trans (Nat.pow_dvd_pow 2 (show p≤j+6 by omega))
    refine ⟨c*c,?_⟩
    rw [Nat.pow_add]
    change 2^j*(8*c*(8*c))=2^j*64*(c*c)
    grind only
  rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd ht,Nat.add_zero,Nat.mod_mod]

theorem doub_mod_stable (p k l t : Nat) (hk : 1≤k) (hkl : k≤l) (hp : p≤k+5) :
    doub l t%2^p=doub k t%2^p := by
  induction l using Nat.strongRecOn with
  | ind l ih =>
    by_cases he : l=k
    · rw [he]
    · have hh := doub_mod_step p (l-1) t (by omega) (by omega)
      rw [show l-1+1=l by omega] at hh
      exact hh.trans (ih (l-1) (by omega) (by omega))

/-- A bounded evaluation of the same exact quotient. Its integers never
grow beyond the modulus between successive doublings. -/
def reducedDoub (p : Nat) : Nat→Nat→Nat
  | 0,t => (8*t)%2^p
  | 1,t => (8*t+32*t^2)%2^p
  | k+2,t =>
    let w := reducedDoub p (k+1) t
    (w+(2^k%2^p)*(w*w))%2^p

theorem reducedDoub_correct (p k t : Nat) :
    reducedDoub p k t=doub k t%2^p := by
  induction k with
  | zero => rfl
  | succ k ih =>
    cases k with
    | zero => rfl
    | succ k =>
      rw [reducedDoub,doub,ih]
      let x := doub (k+1) t
      let M := 2^p
      let A := (2^k%M)*((x%M)*(x%M))
      let B := 2^k*(x*x)
      have hm (a b : Nat) : (a*(b%M))%M=(a*b)%M := by
        rw [Nat.mul_mod a b,Nat.mul_mod a (b%M),Nat.mod_mod]
      have he : A%M=B%M := by
        dsimp only [A,B]
        conv => rhs; rw [Nat.mul_mod, Nat.mul_mod x x M]
        exact (hm _ _).symm
      change (x%M+A)%M=(x+B)%M
      calc
        _ = (x%M+A%M)%M := by rw [Nat.add_mod (x%M) A M,Nat.mod_mod]
        _ = (x%M+B%M)%M := by rw [he]
        _ = _ := (Nat.add_mod _ _ _).symm

/-- Cap the series at a precision-dependent index before evaluating it. -/
def cappedDoub (p k t : Nat) : Nat := reducedDoub p (min k (max 1 (p-5))) (t%2^p)

private theorem reducedDoub_mod_input (p k t : Nat) :
    reducedDoub p k (t%2^p)=reducedDoub p k t := by
  have hm (a b : Nat) :
      (a*(b%2^p))%2^p=(a*b)%2^p := by rw [Nat.mul_mod a b,Nat.mul_mod a (b%2^p),Nat.mod_mod]
  induction k with
  | zero => exact hm 8 t
  | succ k ih =>
    cases k with
    | zero =>
      unfold reducedDoub
      rw [Nat.add_mod (8*(t%2^p)),Nat.add_mod (8*t),hm]
      have hh : (32*(t%2^p)^2)%2^p=(32*t^2)%2^p := by
        rw [Nat.mul_mod 32 ((t%2^p)^2),Nat.mul_mod 32 (t^2),← Nat.pow_mod]
      rw [hh]
    | succ k => rw [reducedDoub,reducedDoub,ih]

theorem cappedDoub_correct (p k t : Nat) : cappedDoub p k t=doub k t%2^p := by
  rw [cappedDoub,reducedDoub_mod_input,reducedDoub_correct]
  by_cases hk : k≤max 1 (p-5)
  · rw [Nat.min_eq_left hk]
  · rw [Nat.min_eq_right (by omega)]
    exact (doub_mod_stable p (max 1 (p-5)) k t (by omega) (by omega) (by omega)).symm

#print axioms fastRow_correct
#print axioms cappedDoub_correct

end WiesnerTie
