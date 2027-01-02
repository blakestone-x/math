import ActualTokenPatterns
namespace GelToken
variable {V W : Type*} [DecidableEq V] [DecidableEq W]

def mapEdge (f : V→W) (e : V×V) : W×W := (f e.1,f e.2)

theorem tokens_map (f : V→W) (hf : Function.Injective f) (es : List (V×V)) (v : V) :
    tokens (es.map (mapEdge f)) (f v)=f '' tokens es v := by
  induction es generalizing v with
  | nil=>simp [tokens]
  | cons e es ih=>
      rcases e with ⟨a,b⟩
      simp only [List.map_cons,mapEdge,tokens,hf.eq_iff]
      split
      · rw [ih,ih,Set.image_union]
      · exact ih v

theorem tokens_map_membership (f : V→W) (hf : Function.Injective f) (es : List (V×V)) (u v : V) :
    f u∈tokens (es.map (mapEdge f)) (f v) ↔ u∈tokens es v := by
  rw [tokens_map f hf]
  constructor
  · rintro ⟨w,hw,he⟩; exact hf he ▸ hw
  · exact fun hu=>⟨u,hu,rfl⟩

theorem noCollision_map (f : V→W) (hf : Function.Injective f) (es : List (V×V)) :
    noCollision (es.map (mapEdge f))↔noCollision es := by
  induction es with
  | nil=>rfl
  | cons e es ih=>
      rcases e with ⟨a,b⟩
      simp only [List.map_cons,mapEdge,noCollision,ih,hf.ne_iff,tokens_map f hf,Set.disjoint_image_iff hf]

theorem tokenPattern_map (f : V→W) (hf : Function.Injective f) (es : List (V×V)) (A : Set V) (u : V) :
    tokenPattern (es.map (mapEdge f)) (f '' A) (f u)=f '' tokenPattern es A u := by
  ext x
  constructor
  · rintro ⟨⟨v,hv,rfl⟩,ht⟩
    exact ⟨v,⟨hv,(tokens_map_membership f hf es u v).mp ht⟩,rfl⟩
  · rintro ⟨v,⟨hv,ht⟩,rfl⟩
    exact ⟨⟨v,hv,rfl⟩,(tokens_map_membership f hf es u v).mpr ht⟩

theorem occupiedPatterns_map (f : V→W) (hf : Function.Injective f) (es : List (V×V)) (A : Set V) :
    occupiedPatterns (es.map (mapEdge f)) (f '' A)=
      (fun P=>f '' P) '' occupiedPatterns es A := by
  ext Q
  constructor
  · rintro ⟨hQ,u,rfl⟩
    obtain ⟨x,⟨⟨v,hv,rfl⟩,ht⟩⟩:=hQ
    rw [tokens_map f hf] at ht
    obtain ⟨w,hw,rfl⟩:=ht
    rw [tokenPattern_map f hf]
    exact ⟨tokenPattern es A w,⟨⟨v,hv,hw⟩,w,rfl⟩,rfl⟩
  · rintro ⟨P,⟨hP,u,rfl⟩,rfl⟩
    refine ⟨?_,f u,(tokenPattern_map f hf es A u).symm⟩
    obtain ⟨v,hv,ht⟩:=hP
    exact ⟨f v,⟨v,⟨hv,ht⟩,rfl⟩⟩

end GelToken

#print axioms GelToken.mapEdge
#print axioms GelToken.tokens_map
#print axioms GelToken.tokens_map_membership
#print axioms GelToken.noCollision_map
#print axioms GelToken.tokenPattern_map
#print axioms GelToken.occupiedPatterns_map
