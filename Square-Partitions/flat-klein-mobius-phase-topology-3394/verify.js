// Exact rational sanity checks for the algebraic constants in the Klein phase portrait.
// Run with Node 18+: node verify-constants.js. No chart sweep or root solving.
function gcd(a,b){while(b){[a,b]=[b,a%b];}return a<0n?-a:a;}
function rat(x) {
 if(typeof x==="bigint") return [x,1n];
 const s=String(x); if(!s.includes(".")) return [BigInt(s),1n];
 const [a,b]=s.split("."); const d=10n**BigInt(b.length);
 const n=BigInt(a)*d+(a.startsWith("-")?-BigInt(b):BigInt(b)); return [n,d];
}
function R(n,d){if(d<0n){n=-n;d=-d;} const g=gcd(n,d);return [n/g,d/g];}
const add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const sub=(a,b)=>add(a,[-b[0],b[1]]);
const mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>R(a[0]*b[1],a[1]*b[0]);
const sq=a=>mul(a,a);
const lt=(a,b)=>a[0]*b[1]<a[1]*b[0];
const val=s=>rat(s);
const assert=(test,name)=>{if(!test)throw new Error(name);};
function atanBound(den,N){const acc=limit=>{let a=rat(0n);for(let i=0;i<limit;i++){let v=[i%2?-1n:1n,BigInt(2*i+1)*BigInt(den)**BigInt(2*i+1)];a=add(a,v);}return a;};return [acc(2*N),acc(2*N+1)];}
const [at5L,at5U]=atanBound(5,6),[at239L,at239U]=atanBound(239,2);
const piL=val("3.14159"),piU=val("3.14160"),sL=val("1.73205"),sU=val("1.73206");
assert(lt(piL,sub(mul(val("16"),at5L),mul(val("4"),at239U))) && lt(sub(mul(val("16"),at5U),mul(val("4"),at239L)),piU),"Machin bounds");
assert(lt(sq(sL),val("3"))&&lt(val("3"),sq(sU)),"sqrt(3) bounds");
const hL=add(div(piL,val("3")),div(sL,val("2"))),hU=add(div(piU,val("3")),div(sU,val("2")));
const c2L=sub(div(mul(val("8"),piL),val("3")),mul(val("2"),sU));
const c2U=sub(div(mul(val("8"),piU),val("3")),mul(val("2"),sL));
const cL=val("2.2166"),cU=val("2.2167");
assert(lt(sq(cL),c2L)&&lt(c2U,sq(cU))&&lt(c2U,val("4.92")),"lens constant");
const k2L=mul(val("16"),add(div(mul(val("2"),piL),val("3")),div(sL,val("4"))));
const k2U=mul(val("16"),add(div(mul(val("2"),piU),val("3")),div(sU,val("4"))));
const kL=val("6.359"),kU=val("6.360");
assert(lt(sq(kL),k2L)&&lt(k2U,sq(kU)),"planar equal-area constant");
assert(lt(mul(kU,val(".31623")),add(val(".4"),hL))&&lt(add(val(".72"),hU),mul(kL,val(".42426")))&&lt(add(val("4"),hU),kL),"planar/chain diagonal roots");
assert(lt(val(".10"),sq(val(".31623")))&&lt(sq(val(".42426")),val(".18")),"planar/chain rational roots");
assert(lt(sq(val(".59076")),val(".349"))&&lt(val(".3494"),sq(val(".59111")))&&lt(sq(val(".59109")),val(".3494")),"chain/lens rational roots");
const phiL=(m,sU)=>sub(add(mul(val("4"),val(m)),hL),add(val("2"),mul(cU,val(sU))));
const phiU=(m,sL)=>sub(add(mul(val("4"),val(m)),hU),add(val("2"),mul(cL,val(sL))));
assert(lt(phiU(".349",".59076"),val("0"))&&lt(val("0"),phiL(".3494",".59111")),"chain/lens diagonal root bracket");
assert(lt(val("3.309"),add(val("2"),mul(cL,val(".59076"))))&&lt(add(val("2"),mul(cU,val(".59111"))),val("3.311")),"D* bracket");
const eL=sub(div(piL,val("3")),val("1"));
assert(lt(val(".047"),eL)&&lt(val(".118"),add(sub(div(piL,val("3")),div(val("3.311"),val("3"))),val(".1745"))),"wedge margin");
const poly=x=>sub(mul(div(val("4"),val("4.92")),sq(add(x,val(".047")))),add(add(mul(val(".38"),x),mul(val(".1444"),val(".153"))),mul(val(".034"),sq(x))));
assert(lt(val(".0016"),poly(val(".452"))),"B boundary polynomial");
assert(lt(val("0"),sub(mul(div(val("8"),val("4.92")),add(val(".452"),val(".047"))),add(val(".38"),mul(val(".068"),val(".452"))))),"B boundary derivative");
assert(lt(val(".068"),div(val("8"),val("4.92"))),"B boundary convexity");
const v=val(".663"),v2=sq(v);
const segU=div(mul(v,add(sub(div(val("1"),val("3")),div(v2,val("15"))),div(mul(val("2"),sq(v2)),val("315")))),sq(sub(val("1"),div(v2,val("6")))));
assert(lt(segU,val(".236")),"segment Taylor bound");
assert(lt(add(mul(val(".236"),sq(val(".62"))),mul(val(".182"),sq(val(".38")))),val(".117")),"weighted segment bound");
assert(lt(mul(sq(val("1.61")),val(".38")),val("1")),"G_y pressure derivative");
assert(lt(add(sub(val("1"),mul(val("2"),val(".539"))),mul(mul(mul(val("2"),val("1.61")),val(".034")),sub(val("1"),val(".539")))),val("0")),"G_y angular bracket");
assert(lt(val("0"),sub(sub(val("2"),mul(mul(mul(val("2"),val("1.61")),val("2.4")),val(".11"))),val(".11"))),"G_x pressure derivative");
assert(lt(div(sq(val("1.85")),val("5.76")),val(".6")),"extended chain large-pressure bound");
console.log("PASS: exact constant inequalities");
