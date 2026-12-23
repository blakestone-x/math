import WingSet

/-! The two auxiliary groups have independent coordinates. The generator
chosen singly fixes one projection and parity. Two generators from the other
set can then supply the entire residual element. -/
namespace Twin
open Finset
set_option maxHeartbeats 1200000

def Fits {G : Type} [AddCommGroup G] (ψ : G →+ ZMod 2) (e : ZMod 2)
    (I : Type) [AddCommGroup I] (C : ℕ) : Prop :=
  ∃ T : Finset (G × I), T.card ≤ C ∧ (∀ y ∈ T, -y ∈ T) ∧ (∀ y ∈ T, -y ≠ y) ∧
    (∀ z : G × I, ψ z.1 = 0 → ∃ x ∈ T, ∃ y ∈ T, x+y=z) ∧
    ∀ j : I, ∃ a, (a,j) ∈ T ∧ ψ a=e

def Three (G : Type) [AddCommGroup G] (C : ℕ) : Prop :=
  ∃ T : Finset G, T.card ≤ C ∧ (∀ y ∈ T, -y ∈ T) ∧ (∀ y ∈ T, -y ≠ y) ∧
    ∀ z : G, ∃ x ∈ T, ∃ y ∈ T, ∃ u ∈ T, x + (y + u) = z

theorem join {G I J : Type} [AddCommGroup G] [AddCommGroup I] [AddCommGroup J]
    {ψ : G →+ ZMod 2} {C D : ℕ} (a : Fits ψ 0 I C) (b : Fits ψ 1 J D) :
    Three (G × I × J) (C+D) := by
  classical
  obtain ⟨A,ca,sa,fa,ea,pa⟩ := a
  obtain ⟨B,cb,sb,fb,eb,pb⟩ := b
  let i : G × I → G × I × J := fun x => (x.1,x.2,0)
  let j : G × J → G × I × J := fun x => (x.1,0,x.2)
  let T := A.image i ∪ B.image j
  have ia {x} (hx : x ∈ A) : i x ∈ T := mem_union.mpr (.inl (mem_image_of_mem _ hx))
  have ib {x} (hx : x ∈ B) : j x ∈ T := mem_union.mpr (.inr (mem_image_of_mem _ hx))
  refine ⟨T,(card_union_le _ _).trans (Nat.add_le_add (card_image_le.trans ca)
    (card_image_le.trans cb)),?_,?_,?_⟩
  · intro x hx
    rcases mem_union.mp hx with h|h
    · obtain ⟨y,hy,rfl⟩ := mem_image.mp h
      simpa [i] using ia (sa _ hy)
    obtain ⟨y,hy,rfl⟩ := mem_image.mp h
    simpa [j] using ib (sb _ hy)
  · intro x hx h
    rcases mem_union.mp hx with g|g
    · obtain ⟨y,hy,rfl⟩ := mem_image.mp g
      exact fa y hy (congrArg (fun x => (x.1,x.2.1)) h)
    obtain ⟨y,hy,rfl⟩ := mem_image.mp g
    exact fb y hy (congrArg (fun x => (x.1,x.2.2)) h)
  · rintro ⟨u,v,w⟩
    rcases (show ∀ z : ZMod 2, z=0 ∨ z=1 by decide) (ψ u) with h|h
    · obtain ⟨x,hx,hp⟩ := pa v
      obtain ⟨y,hy,z,hz,he⟩ := eb (u-x,w) (by dsimp;rw [map_sub,h,hp,sub_self])
      refine ⟨_,ia hx,_,ib hy,_,ib hz,?_⟩
      have eq : j y+j z = j (u-x,w) := by rw [← he];simp [j]
      rw [eq];simp [i,j]
    obtain ⟨x,hx,hp⟩ := pb w
    obtain ⟨y,hy,z,hz,he⟩ := ea (u-x,v) (by dsimp;rw [map_sub,h,hp,sub_self])
    refine ⟨_,ib hx,_,ia hy,_,ia hz,?_⟩
    have eq : i y+i z = i (u-x,v) := by rw [← he];simp [i]
    rw [eq];simp [i,j]

abbrev Core (w R H : ℕ) := ZMod w × ZMod R × ZMod H
abbrev Index (q r p : ℕ) := ZMod q × ZMod r × ZMod p
def readParity {w : ℕ} (R H : ℕ) (φ : ZMod w →+ ZMod 2) : Core w R H →+ ZMod 2 :=
  φ.comp (AddMonoidHom.fst _ _)

namespace Wing

private def rearrange {U p H : ℕ} (w q R r : ℕ)
    (j : ZMod U ≃+ ZMod p × ZMod H) :
    Space w q R r U ≃+ Core w R H × Index q r p where
  toFun x := ((x.1,x.2.2.1,(j x.2.2.2.2).2),x.2.1,x.2.2.2.1,(j x.2.2.2.2).1)
  invFun y := (y.1.1,y.2.1,y.1.2.1,y.2.2.1,j.symm (y.2.2.2,y.1.2.2))
  left_inv x := by simp
  right_inv y := by simp
  map_add' x y := by simp

private theorem decomp {U p H : ℕ} (hp : p ∣ U) (h : U=p*H) (c : p.Coprime H) :
    ∃ j : ZMod U ≃+ ZMod p × ZMod H, ∀ x, (j x).1 = ZMod.castHom hp (ZMod p) x := by
  subst U
  refine ⟨(ZMod.chineseRemainder c).toAddEquiv,fun x => ?_⟩
  obtain ⟨a,rfl⟩ := ZMod.intCast_surjective x
  change (ZMod.chineseRemainder c _).1 = _
  rw [map_intCast,map_intCast]
  rfl

variable {w q R r d p H L M b C : ℕ}

theorem fit [NeZero w] [Fact p.Prime] {φ : ZMod w →+ ZMod 2} (g : Good w φ d)
    (hw : 8 < w) (e : ZMod 2)
    (hq : 0 < q) (hL : 0 < L) (hL' : w.factorial ∣ L) (hc : L.Coprime (q+L))
    (hr : 2 < r) (hM : 0 < M) (hM' : d.factorial ∣ M) (hd : M.Coprime (r+M))
    (hr' : r+M=p*H) (cp : p.Coprime H) (hdp : d < p) (hpr : p ≤ r)
    (hb : 0 < b) (hk : (3*d+1)*(q*(q+L)) ≤ b^2) (hu : b+b < r+M)
    (eq : q+L=R) (budget : cost w d p q L r M b ≤ C) :
    Fits (readParity R H φ) e (Index q r p) C := by
  classical
  subst R
  have hp : p ∣ r+M := ⟨H,hr'⟩
  obtain ⟨Y,hy,s,f,ev,pr⟩ := model g hw e hq hL hL' hc hr hM hM' hd hp hdp hpr hb hk hu
  obtain ⟨j,first⟩ := decomp hp hr' cp
  let i := rearrange w q (q+L) r j
  refine ⟨Y.image i,card_image_le.trans (hy.trans budget),?_,?_,?_,?_⟩
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact mem_image.mpr ⟨-y,s _ hy,map_neg i y⟩
  · intro x hx eq
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact f y hy (i.injective ((map_neg i _).trans eq))
  · intro z hz
    obtain ⟨x,hx,y,hy,he⟩ := ev (i.symm z) hz
    exact ⟨_,mem_image_of_mem _ hx,_,mem_image_of_mem _ hy,by rw [← map_add,he,i.apply_symm_apply]⟩
  · rintro ⟨a,v,t⟩
    obtain ⟨l,h,k,hk,hφ,he⟩ := pr a v t
    refine ⟨(l,h,(j k).2),mem_image.mpr ⟨_,hk,?_⟩,hφ⟩
    change ((l,h,(j k).2),a,v,(j k).1) = _
    rw [first,he]

end Wing
#print axioms join
end Twin
