import Splice
namespace Compact.Inside
open Machine Jump Engine List

variable {b w : Nat}
abbrev RawReply (w : Nat) := Stop × BitVec w × BitVec w × BitVec w × BitVec w
def encode (w b : Nat) (x : Reply) : RawReply w := (x.1,saveTag w b x.2)
def decodeReply (b : Nat) (x : RawReply w) : Reply := (x.1,loadTag b x.2)

structure WordList (w b : Nat) where
  data : List (BitVec w × RawReply w)
  valid : ∀ p : Packet b, ∀ y, (keyW w p,y) ∈ data → computeKey p=decodeReply b y

theorem encode_eq (h : 58*b+209 ≤ w) (p : Packet b) :
    decodeReply b (encode w b (missEval p).1)=computeKey p := by
  rw [(miss_eval p).1,decodeReply,encode]
  exact Prod.ext rfl (read_tag h p)

def access (h : 58*b+209 ≤ w) (p : Packet b) (s : WordList w b) : Reply × WordList w b :=
  let k := keyW w p
  match s.data.lookup k with
  | some v => (decodeReply b v,s)
  | none =>
    let v := encode w b (missEval p).1
    have a : ∀ q : Packet b, ∀ y, (keyW w q,y) ∈ ((k,v)::s.data) →
        computeKey q=decodeReply b y := by
      intro q y e
      rcases mem_cons.mp e with z|z
      · obtain ⟨u,rfl⟩ := Prod.mk.inj z
        unfold k at u
        rw [index_ok,index_ok,packed_address h] at u
        rw [u];exact (encode_eq h _).symm
      · exact s.valid q y z
    (decodeReply b v,⟨(k,v)::s.data,a⟩)

def wordBank (w b : Nat) (h : 58*b+209 ≤ w) : Store b :=
  ⟨WordList w b,⟨[],by simp⟩,access h,by
    intro p s;unfold access;dsimp only;split
    · next y e =>
      obtain ⟨_,_,z,_⟩ := List.lookup_eq_some_iff.mp e
      exact (s.valid p y (by rw [z];simp)).symm
    · exact encode_eq h _⟩

theorem word_run (x : Input) (ok : ConnectedRoot x) (h : 58*b+209 ≤ w) :
    let r := Ropes.replay x (wordBank w b h)
    r.1 = legacy (rounded x) ∧ yes x (answerP r.1) ∧
      (∀ i, yes x i → answerP r.1 ≤ i) ∧ b*r.2.asks ≤ bitsR x*(10*vertices x) := by
  dsimp only;rw [Ropes.replay_eq]
  obtain ⟨e,a,d⟩ := exactI x ok (wordBank w b h)
  exact ⟨e,a,d,visits _ _⟩
end Compact.Inside
#print axioms Compact.Inside.word_run
