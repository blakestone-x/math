# A straight-core decomposition; coefficient one remains open here

Use the hypotheses and notation of theorem.md: no ambient distance in (lambda,L), sqrt(2+sqrt(3))*lambda<L<=2lambda, eta=sqrt(4lambda^2-L^2). All graphs below are the full lambda-distance graph of the given point set.

Call a vertex straight if two of its neighbors have mutual distance greater than lambda; call it bent otherwise. These names concern neighbors, not whether the vertex lies on a literal line.

## Exact reduction
1. Every connected component induced by bent vertices has ambient diameter at most lambda. Its lambda-edges therefore form a pseudoforest.
2. At each straight vertex the neighbors partition into exactly two nonempty classes. Distances within each class are at most lambda; every cross distance is at least L. Each class has ambient diameter at most L*eta/lambda.
3. If bent A has a straight neighbor B, every other lambda-neighbor D of A satisfies BD<=eta. Thus the entire neighbor set of A is in the closed eta-ball about B.
4. At a straight vertex A, every within-class pair of neighbors having at least one straight endpoint is at distance at most eta.

These hold at eta=0 (L=2lambda) as well. They neither prove the factor-one inequality m_lambda<=N+S nor assert that a failed endpoint extension supplies a second common unit neighbor. In particular no exact rhombus is inferred from BD<eta.

## Proof of 1
Scale lambda=1. If a bent induced component contained x,z with xz>1, minimize their graph distance inside that component. A one-edge path is impossible. A two-edge path immediately makes its middle vertex straight. For a longer shortest path, let y,p,z be its final three vertices. Minimality gives xy,xp<=1; yp=pz=1 implies angle xpy<=90 degrees. Since xz>=L>sqrt(2+sqrt(3)), the cosine law gives angle xpz>150 degrees, hence angle ypz>60 degrees and yz>1, contradicting minimality. Thus the component has diameter at most one. If it has any edge its diameter equals one and its edges are diametral pairs. The classical planar diameter bound gives at most as many edges as vertices. Since the component is connected, it has at most one cycle.

## Proof of 2
At a vertex, the smaller angular distance between two unit rays is either at most60 degrees or at least pi-phi, where

phi=2 arccos(L/2)<pi/6.

For three rays, if the first and second are at angular distance at most60, and the second and third are too, then the first and third have angular distance at most120. They cannot belong to the other allowed interval (>150), so are again at most60 apart. Thus the relation 'endpoint distance<=1' is an equivalence relation on the neighbors. There are at most two classes: among any three rays some pair makes an angle at most120 degrees. Straightness gives at least two classes, hence exactly two. Cross distances must be at least L.

Fix a ray from the other class. Every ray of the chosen class lies in the closed angular arc of radius phi about its antipode. The class width is at most2phi<pi/3, so its endpoint diameter is at most2 sin(phi)=L*eta. Rescale to obtain L*eta/lambda.

## Proofs of 3 and 4
The endpoint lemma in theorem.md gives this precise implication: if A-B-C is straight, D is another neighbor of A, and BD>eta, then D-A-B is straight. It uses the strict inequality BD>eta, not equality, and it does not require the unit graph to be induced.

For3, since B is straight, part2 shows that every neighbor A of B has a partner C in the opposite class. Thus A-B-C is straight. If BD>eta for another neighbor D of A, endpoint extension would make A straight, a contradiction.

For4, suppose B,D are within one class at A and B is straight. As above choose C so that A-B-C is straight. If BD>eta, extension would force BD>lambda, contrary to the within-class condition. Thus BD<=eta.

## What this isolates
The bent induced components contribute no positive edge surplus on their own. Their attachments to straight vertices have the exact small-neighbor constraint in3. The remaining difficulty for coefficient one is a global accounting of these attachments and the two neighbor classes at straight vertices; local failed extension need not be a rhombus. The double-witness example in theorem.md only disproves one-edge neutralization as a means of eliminating every short wedge. It does not disprove coefficient one.

This is a further reuse of the geometric argument of batch1319 and the companion pseudoforest lemma, not a new diameter theorem. The same bounded prior-art screen and no-priority disclaimer apply.
