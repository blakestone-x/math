// Exact rational scalar checks for the five-witness upper-middle transfer.
function rat(x) {
  if (Array.isArray(x)) return x;
  const s=String(x);
  if(s.includes("/")) {const [a,b]=s.split("/");return [BigInt(a),BigInt(b)];}
  if(s.includes(".")){const [a,b]=s.split(".");return [BigInt((a||"0")+b),10n**BigInt(b.length)];}
  return [BigInt(s),1n];
}
const add=(a,b)=>{a=rat(a);b=rat(b);return [a[0]*b[1]+b[0]*a[1],a[1]*b[1]];};
const neg=a=>{a=rat(a);return [-a[0],a[1]];},sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>{a=rat(a);b=rat(b);return [a[0]*b[0],a[1]*b[1]];};
const div=(a,b)=>{b=rat(b);return mul(a,[b[1],b[0]]);};
const pow=(a,k)=>{a=rat(a);return [a[0]**BigInt(k),a[1]**BigInt(k)];};
const lt=(a,b)=>sub(a,b)[0]<0n;
let n=0;const requireLT=(a,b,label)=>{if(!lt(a,b))throw Error(label);n++;};
const one=rat(1),D=rat("263/250"),s=rat("13/250"),P=rat(".107"),B0=rat(".948"),p=sub(pow(D,2),one);
requireLT(p,P,"p ceiling");
requireLT(8,mul(pow(D,2),"7.23"),"sec 18 deg from sqrt5>2.23");
requireLT(pow("2.23",2),5,"sqrt5 bound");
requireLT(".64",sub(".893", "1/4"),"deficient singleton height");
requireLT(P,mul(".061",add(".061","1.732")),"minimum ceiling");
requireLT(pow("1.732",2),3,"sqrt3 lower");
requireLT(3,mul(4,pow(".867",2)),"sqrt3 half upper");
requireLT(pow(".37",2),sub(one,pow(".929",2)),"G lower");
requireLT(pow(".998",2),sub(one,div(pow(P,2),4)),"circle heights");
requireLT("16/9",div(sub(2,s),add(one,s)),"adjacent pivot AM-GM");
requireLT("16/9",div("1/3",s),"adjacent angle low endpoint");
requireLT(pow(D,2),2,"adjacent angle high endpoint");
requireLT(div(one,pow("2.7",2)),sub(one,pow(".928",2)),"arc derivative");
requireLT("2.7",div(sub(2,"4/9"),add("4/9",P)),"opposed-slot compensation");
requireLT(div(add(one,P),2),".6","opposed-slot z=1");
requireLT(div(add("2/3",div(P,"2/3")),2),".6","opposed-slot z=2/3");
requireLT(add(".867",div(P,mul(4,".7"))),"11/12","intact XYXY cosine");
requireLT("11/12",sub(one,div(pow("2/5",2),2)),"intact XYXY gap");
requireLT("5/12",sub("9/20",div(pow("9/20",3),6)),"intact XYXY sine");
const K=rat("2411/100000");
requireLT(div(sub(one,div(one,pow(D,2))),4),K,"missing XYXY product cutoff");
const sinLo=x=>sub(x,div(pow(x,3),6));
let prev=null;
for(const [C,U,T] of [[".5","11/21",".622"],[".806",".460",".529"],[".860",".420",".490"],[".879",".408",".478"]]){
  if(prev!==null){requireLT(C,sub(one,div(pow(prev,2),2)),"new C");requireLT(div(one,mul(mul(2,C),add(one,div(C,2)))),sinLo(U),"new U");}
  requireLT(K,mul(C,mul(sinLo(U),sinLo(sub(T,U)))),"excluded T");
  prev=T;
}
const CF=rat(".885");
requireLT(CF,sub(one,div(pow(prev,2),2)),"last C");
requireLT(pow(sub(div(2,CF),div(add(one,CF),2)),2),mul(2,CF),"outer-pair strict contraction");
requireLT(2,sub(mul(4,pow(B0,2)),one),"vacant endpoint k>2");
requireLT(2,mul(3,pow(B0,2)),"cut endpoint k>2");
requireLT(add(3,mul(4,s)),4,"cut endpoint k<4");
for(const terms of [[[3,9],[22,8],[59,7],[40,6],[327,3],[44,2]],[[4,7],[16,6],[7,5],[24,4],[126,3],[21,2]],[[4,6],[27,5],[40,2],[5,1]],[[4,5],[4,3],[18,2],[3,1]]]){
 const total=terms.reduce((sum,[a,k])=>add(sum,mul(a,pow(s,k))),rat(0));
 requireLT(total,one,"mixed XYZ positive monomials");
}
requireLT(add(sub(p,D),mul(add(D,one),".867")),".835","occupied mixed large horizontal");
requireLT(sub(D,mul(2,mul(".998",".37"))),".314","occupied mixed reverse horizontal");
requireLT(add(add(sub(p,D),mul(D,".867")),".6"),".568","occupied mixed small horizontal");
requireLT(sub(add(div(P,2),mul(D,".8")),mul(".998",".5")),".397","occupied mixed small vertical");
requireLT(sub(add(div(P,2),mul(D,".929")),mul(".998",".5")),".533","occupied mixed large vertical");
requireLT(add(pow(".835",2),pow(".397",2)),".893","occupied mixed norm I");
requireLT(add(pow(".568",2),pow(".533",2)),".893","occupied mixed norm II");
console.log(n + ' exact rational scalar inequalities verified');
