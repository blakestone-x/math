# GAP 4.14.0. Built-in permutation groups only.
expect:=[7/15,5/12,17513/20160,19889/45360];;
for ni in [1..4] do
 n:=[5,6,8,9][ni];; G:=AlternatingGroup(n);; sum:=0;;
 for p in Set(FactorsInt(Size(G))) do
  P:=SylowSubgroup(G,p);; O:=Orbit(G,P,OnPoints);;
  b:=Number(O,Q->Size(Intersection(P,Q))>1);;
  q:=b/Length(O);; sum:=sum+q;;
  Print("A",n," p=",p," ",b,"/",Length(O),"=",q,"\n");
 od;
 if sum<>expect[ni] or sum>=1 then Error("alternating risk failure"); fi;
 Print("A",n," TOTAL ",sum,"\n");
od;
G:=PSU(4,2);;
if Size(G)<>25920 then Error("group order");fi;
P2:=SylowSubgroup(G,2);; P3:=SylowSubgroup(G,3);; P5:=SylowSubgroup(G,5);;
if List([P2,P3,P5],Size)<>[64,81,5] then Error("Sylow orders");fi;
O2:=Orbit(G,P2,OnPoints);; O3:=Orbit(G,P3,OnPoints);;
if [Length(O2),Length(O3),Index(G,Normalizer(G,P5))]<>[135,160,1296] then Error("Sylow counts");fi;
A2:=Filtered([1..Length(O2)],i->Size(Intersection(P2,O2[i]))=1);;
all:=Concatenation(O2,O3);; H:=ActionHomomorphism(G,all,OnPoints);; U:=Image(H);;
if Size(U)<>Size(G) then Error("action is not faithful");fi;
L:=Filtered(AsList(U),x->1^x in A2);;
ON:=Orbits(Image(H,Normalizer(G,P2)),[136..295]);;
if List(ON,Length)<>[32,32,96] or Length(L)<>12288 then Error("orbit or good2 count");fi;
Print("U4(2) G ",Size(G)," U ",Size(U)," Sylow counts ",Length(O2)," ",Length(O3)," N2 orbit sizes ",List(ON,Length)," good2 ",Length(L),"\n");
mat:=[];;
for R in ON do
 i:=R[1];; good3:=Filtered([136..295],k->Size(Intersection(O3[i-135],O3[k-135]))=1);;
 row:=[];;
 for S in ON do
  j:=S[1];; Add(row,Number(L,x->j^x in good3));
 od;
 Add(mat,row);
od;
if mat<>[[6048,6264,6264],[6264,6048,6264],[6264,6264,6192]] then Error("intersection count matrix");fi;
b5:=Size(Normalizer(G,P5));;
if b5<>20 or Minimum(Concatenation(mat))<=b5 then Error("p5 exclusion");fi;
Print("U4(2) count matrix ",mat," min ",Minimum(Concatenation(mat))," p5 bad ",b5,"\n");
Print("PASS exact finite group checks\n");
QUIT;
