// Run with node verify.js. All assertions use exact rational arithmetic.
const F=(n,d=1)=>[BigInt(n),BigInt(d)];
const add=([a,b],[c,d])=>[a*d+c*b,b*d], neg=([a,b])=>[-a,b];
const sub=(a,b)=>add(a,neg(b)), mul=([a,b],[c,d])=>[a*c,b*d], sq=a=>mul(a,a);
const lt=([a,b],[c,d])=>a*d<c*b;
function atanBracket(q,n){
  let a=F(0);
  for(let j=0;j<n;j++)a=add(a,F((-1)**j,BigInt(2*j+1)*BigInt(q)**BigInt(2*j+1)));
  const b=add(a,F((-1)**n,BigInt(2*n+1)*BigInt(q)**BigInt(2*n+1)));
  return lt(a,b)?[a,b]:[b,a];
}
const [a,b]=atanBracket(5,9),[c,d]=atanBracket(239,4);
const pl=sub(mul(F(16),a),mul(F(4),d)), ph=sub(mul(F(16),b),mul(F(4),c));
const sl=F(173205,100000), sh=F(173206,100000);
const kl=sub(mul(F(4,3),pl),sh), gl=add(mul(F(2,3),pl),mul(F(1,4),sl));
const ju=add(F(4,5),add(mul(F(1,3),ph),mul(F(1,2),sh)));
const K=F(15673,10000), C=F(12533,10000);
const checks=[lt(sq(sl),F(3)),lt(F(3),sq(sh)),lt(sq(K),kl),lt(sq(C),mul(F(1,2),pl)),lt(ju,F(2714,1000))];
const small=(x,v)=>checks.push(lt(sq(x),v));
const r04=F(6324,10000), r039=F(6244,10000), r0192=F(4381,10000), r0592=F(7694,10000), r0208=F(4560,10000);
small(r04,F(2,5));small(r039,F(39,100));small(r0192,F(24,125));small(r0592,F(74,125));small(r0208,F(26,125));
checks.push(lt(F(1),mul(sq(C),F(79,100))),lt(mul(C,r0592),F(1)));
checks.push(lt(ju,add(F(1),add(mul(C,add(r04,r039)),mul(K,F(1,10))))));
checks.push(lt(ju,add(mul(C,add(r0592,add(r04,r0192))),mul(K,r0208))));
small(F(14130,10000),mul(F(79,100),gl));
checks.push(lt(mul(F(2),ph),sq(F(25067,10000))));
checks.push(lt(ju,sub(F(28260,10000),mul(F(1,10),sub(F(25067,10000),K)))));
checks.push(lt(ju,add(F(2),mul(K,r039))),lt(ju,F(3)),lt(F(9,100),kl));
const mu=F(182,1000);
checks.push(lt(sub(mul(F(1,3),ph),mul(F(1,2),sl)),mu));
checks.push(lt(mul(mu,sq(F(2,5))),F(39,200)));
checks.push(lt(add(F(1,8),mul(mu,add(F(1,4),F(1,16)))),F(39,200)));
if(!checks.every(Boolean))throw Error("Failed guard "+checks.findIndex(x=>!x));
globalThis.console?.log("PASS: "+checks.length+" exact rational guards");
checks.length;
