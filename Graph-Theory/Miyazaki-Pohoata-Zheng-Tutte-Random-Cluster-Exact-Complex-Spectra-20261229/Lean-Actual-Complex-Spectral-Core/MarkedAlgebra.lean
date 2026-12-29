import Spectral
namespace Tutte
open Finset Matrix Complex
open scoped BigOperators
variable {k:ℕ}

noncomputable def nonfullWeight (x:ℂ) (F:Finset (Fin k)):ℂ :=
  if F=Finset.univ then 0 else (x-1)^(k-F.card-1)

def fullWeight (F:Finset (Fin k)):ℂ:=if F=Finset.univ then 1 else 0

theorem sum_nonfull (x:ℂ) :
    (∑ F∈(Finset.univ:Finset (Fin k)).powerset,nonfullWeight x F)=geom x k := by
  have h:=missingPoly_geom x (Finset.univ:Finset (Fin k))
  simpa [missingPoly,nonfullWeight] using h

theorem sum_full :
    (∑ F∈(Finset.univ:Finset (Fin k)).powerset,fullWeight F)=1 := by
  simp [fullWeight]

-- Each term records actual path-terminal connectivity: nonfull path states
-- are disconnected at their terminals, all-edge states connected.
noncomputable def twoPathRankTerm (x y u v:ℂ) (F H:Finset (Fin k)):ℂ :=
  u*(nonfullWeight x F*nonfullWeight x H)+
    v*(nonfullWeight x F*fullWeight H+fullWeight F*nonfullWeight x H+(y-1)*fullWeight F*fullWeight H)

theorem twoPathRankSum (x y u v:ℂ):
    (∑ F∈(Finset.univ:Finset (Fin k)).powerset,∑ H∈(Finset.univ:Finset (Fin k)).powerset,
      twoPathRankTerm x y u v F H) =
    geom x k^2*u+(2*geom x k+y-1)*v := by
  unfold twoPathRankTerm
  simp_rw [mul_add,Finset.sum_add_distrib,←mul_assoc,←Finset.mul_sum,sum_nonfull,sum_full]
  simp only [mul_one,mul_assoc,←Finset.mul_sum,←Finset.sum_mul,sum_nonfull,sum_full]
  ring

theorem special_delete_contract (y u v:ℂ) :
    (u*localRankSum 4 0 y true,
      ∑ F∈(Finset.univ:Finset (Fin 2)).powerset,∑ H∈(Finset.univ:Finset (Fin 2)).powerset,
        twoPathRankTerm 0 y u v F H)=(y*u,u+(1+y)*v) := by
  rw [localRankSum_true (by decide),twoPathRankSum]
  simp [geom]
  ring_nf
  simp

def readout (s y:ℂ) (uv:ℂ × ℂ):ℂ × ℂ :=
  (s*uv.1+uv.2,s*uv.1+(s+y)*uv.2)

theorem readout_injective (s y:ℂ) (hs:s≠0) (ht:s+y-1≠0) :
    Function.Injective (readout s y) := by
  intro a b h
  have h1:=congrArg Prod.fst h
  have h2:=congrArg Prod.snd h
  simp only [readout] at h1 h2
  have he:(s+y-1)*(a.2-b.2)=0:=by linear_combination h2-h1
  have hv:a.2=b.2:=sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left ht)
  rw [hv] at h1
  have hm:s*a.1=s*b.1:=add_right_cancel h1
  exact Prod.ext (mul_left_cancel₀ hs hm) hv

theorem readout_stretch_pair (k:ℕ) (hk:0<k) (x y u v:ℂ) :
    readout (geom x k) y (u,v)=(geom x k*u+v,geom x k*u+v+localRankSum k x y true*v) := by
  rw [localRankSum_true hk]
  simp [readout]
  ring

theorem actual_readout_exists_from (x y:ℂ) (k:ℕ) (hk:0<k)
    (hs:geom x k≠0) (ht:geom x k+y-1≠0):
    Function.Injective (fun uv : ℂ × ℂ =>(geom x k*uv.1+uv.2,
      geom x k*uv.1+uv.2+localRankSum k x y true*uv.2)) := by
  intro a b h
  apply readout_injective _ _ hs ht
  simpa [readout_stretch_pair k hk x y] using h

-- Combinatorial ping-pong lemma: distinct binary words yield distinct states
-- if the two injective maps preserve the starting domain and their images there
-- are disjoint. This is the exact decoding argument after analytic contraction.
variable {A:Type*}

def evalWord (f g:A→A) (a:A) : List Bool→A
| []=>a
| b::w=>if b then f (evalWord f g a w) else g (evalWord f g a w)

theorem word_preserve (f g:A→A) (D:A→Prop) (hf:∀ a,D a→D (f a)) (hg:∀ a,D a→D (g a))
    (a:A) (ha:D a) (w:List Bool) : D (evalWord f g a w) := by
  induction w with
  | nil=>exact ha
  | cons b w ih=>cases b <;> simp [evalWord,hf,hg,ih]

theorem pingpong_injective (f g:A→A) (D:A→Prop)
    (hf:Function.Injective f) (hg:Function.Injective g)
    (hfD:∀ a,D a→D (f a)) (hgD:∀ a,D a→D (g a))
    (hd:∀ a b,D a→D b→f a≠g b)
    (a:A) (ha:D a) (u v:List Bool) (hlen:u.length=v.length)
    (he:evalWord f g a u=evalWord f g a v) : u=v := by
  induction u generalizing v with
  | nil=>simp at hlen; exact (List.length_eq_zero_iff.mp hlen.symm).symm
  | cons x u ih =>
    cases v with
    | nil=>simp at hlen
    | cons y v=>
      have hlen':u.length=v.length:=by simpa using hlen
      have hu:=word_preserve f g D hfD hgD a ha u
      have hv:=word_preserve f g D hfD hgD a ha v
      cases x <;> cases y <;> simp [evalWord] at he ⊢
      · exact ih v hlen' (hg he)
      · exact False.elim (hd _ _ hv hu he.symm)
      · exact False.elim (hd _ _ hu hv he)
      · exact ih v hlen' (hf he)

end Tutte

#print axioms Tutte.nonfullWeight
#print axioms Tutte.fullWeight
#print axioms Tutte.sum_nonfull
#print axioms Tutte.sum_full
#print axioms Tutte.twoPathRankTerm
#print axioms Tutte.twoPathRankSum
#print axioms Tutte.special_delete_contract
#print axioms Tutte.readout
#print axioms Tutte.readout_injective
#print axioms Tutte.readout_stretch_pair
#print axioms Tutte.actual_readout_exists_from
#print axioms Tutte.evalWord
#print axioms Tutte.word_preserve
#print axioms Tutte.pingpong_injective
