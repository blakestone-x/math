import Mathlib
import RiisUniformBlocksFormal
open Finset Classical
namespace RiisUniformChunked
open RiisFiniteProfile RiisUniformBlocks RiisUniformFiniteCheck

theorem adjacent_append (N M o : Nat) (A B : List (List Shape)) (a b : List Shape)
    (ha : A.getLast?=some a) (hb : B.head?=some b)
    (hA : adjacentBlocks N M o A=true) (hB : adjacentBlocks N M o B=true)
    (hC : crossCheck N M o a b=true) :
    adjacentBlocks N M o (A++B)=true := by
  induction A with
  | nil => simp at ha
  | cons X tail ih =>
    cases tail with
    | nil =>
      have E : X=a := by simpa using ha
      subst X
      cases B with
      | nil => simp at hb
      | cons Y rest =>
        have J : Y=b := by simpa using hb
        subst Y
        simpa [adjacentBlocks,hC] using hB
    | cons Y rest =>
      have H' : (Y::rest).getLast?=some a := by simpa using ha
      simp only [adjacentBlocks,Bool.and_eq_true] at hA
      change (crossCheck N M o X Y && adjacentBlocks N M o ((Y::rest)++B))=true
      rw [Bool.and_eq_true]
      exact ⟨hA.1,ih H' hA.2⟩

theorem chunk_all_append (M o : Nat) (A B : List (List Shape))
    (HA : A.all (blockCheck M o)=true) (HB : B.all (blockCheck M o)=true) :
    (A++B).all (blockCheck M o)=true := by rw [List.all_append,HA,HB];rfl

theorem combine_verified (N M o : Nat) (rows : List (List Shape))
    (HL : rows.flatten.length=(simpleCandidates M o).length)
    (HA : rows.all (blockCheck M o)=true)
    (HB : adjacentBlocks N M o rows=true) :
    verifyBlocks N M o rows=true := by simp [verifyBlocks,HL,HA,HB]

end RiisUniformChunked
#print axioms RiisUniformChunked.adjacent_append
#print axioms RiisUniformChunked.combine_verified

