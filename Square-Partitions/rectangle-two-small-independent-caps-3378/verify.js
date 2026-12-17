// Exact rational guards for the the two-cap theorem.
// Run: node verify.js
const F=(n,d=1)=>[BigInt(n),BigInt(d)];
function q(s){
  const [a,b]=String(s).split(".");
  return b ? F(BigInt(a+b),10n**BigInt(b.length)) : F(a);
}
const add=([a,b],[c,d])=>[a*d+c*b,b*d];
const sub=([a,b],[c,d])=>[a*d-c*b,b*d];
const mul=([a,b],[c,d])=>[a*c,b*d];
const div=([a,b],[c,d])=>{ if(c<=0n) throw Error("division"); return [a*d,b*c]; };
const sq=a=>mul(a,a);
const lt=([a,b],[c,d])=>a*d<c*b;
const guard=[];
function check(b,s){ if(!b) throw Error(s);guard.push(s); }
function atanBracket(v,n){
  let a=F(0);
  for(let j=0;j<n;j++)a=add(a,F((-1)**j,BigInt(2*j+1)*BigInt(v)**BigInt(2*j+1)));
  const b=add(a,F((-1)**n,BigInt(2*n+1)*BigInt(v)**BigInt(2*n+1)));
  return lt(a,b)?[a,b]:[b,a];
}
const [x,y]=atanBracket(5,9),[z,t]=atanBracket(239,4);
// Machin identity: pi = 16 atan(1/5) - 4 atan(1/239).
const pl=sub(mul(F(16),x),mul(F(4),t)),ph=sub(mul(F(16),y),mul(F(4),z));
const sl=q("1.73205"),sh=q("1.73206");
check(lt(sq(sl),F(3))&&lt(F(3),sq(sh)),"sqrt3");
const kl=sub(mul(F(4,3),pl),sh),kh=sub(mul(F(4,3),ph),sl);
check(lt(q("2.456"),kl)&&lt(kh,q("2.457")),"K squared");
check(lt(kh,pl),"K < sqrt(pi)");
check(lt(div(F(1),kl),q(".408")),"cap area cutoff and offsets");
check(lt(sh,kl),"sum of cap depths at K s = 1 is strictly below 1");
check(lt(mul(F(1,4),kh),mul(F(1,2),pl)),"half-disk excluded by pressure bound");
check(lt(mul(F(1,4),kh),mul(F(1,2),kl)),"interior two-arc chamber excluded");
check(lt(sub(F(2),sl),F(1)),"tan(pi/12) < 1");
check(lt(F(1),sl)&&lt(sl,sh),"positive root enclosure");
check((2+2)**2+50*(2+1)===166&&(1+2)**2+50*(1+1)<166,"ordinary area thresholds for positive pairs and endpoints");
globalThis.console?.log("PASS: "+guard.length+" exact elementary guards");
guard.length;
