// Exact rational guards for the two independently prescribed exceptional areas.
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
const eq=([a,b],[c,d])=>a*d===c*b;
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
const gu=add(mul(F(1,6),ph),mul(F(1,4),sh));
const Gl=add(mul(F(2,3),pl),mul(F(1,4),sl));
const Gh=add(mul(F(2,3),ph),mul(F(1,4),sh));
check(lt(q("2.456"),kl)&&lt(kh,q("2.457")),"K squared");
check(lt(sq(q("1.567")),kl)&&lt(kh,sq(q("1.568"))),"K");
check(lt(kh,pl),"K < sqrt pi");
check(lt(mul(F(2),gu),q("1.914")),"equal cost");
check(lt(sq(q("2.24")),mul(F(2),Gl))&&lt(mul(F(2),Gh),sq(q("2.25"))),"planar R0");
const M=q(".182");
check(lt(sub(mul(F(1,3),ph),mul(F(1,2),sl)),M),"M(beta)");
check(lt(q(".4"),sub(mul(F(2,9),pl),mul(F(1,6),sh))),"M(2 beta)");
check(lt(mul(M,F(1,4)),q(".07")),"chart lower endpoint");
check(lt(add(F(1,24),mul(M,add(F(1,36),F(1,16)))),q(".07")),"small x,z");
check(lt(add(F(1,4),mul(M,F(1,2))),q(".36")),"nominal x");
check(lt(add(q(".18"),mul(M,q(".85"))),q(".36")),"nominal y");
check(lt(div(q("1.2"),sl),q(".7")),"imbalance gradient");
check(lt(add(gu,mul(q(".7"),q(".045"))),F(1)),"strict end gap");
check(lt(q(".914"),mul(sub(kl,F(1)),q(".72"))),"dominant block");
check(lt(add(q(".9"),q(".914")),F(2)),"unique saturation");
check(lt(div(sq(q(".814")),q("2.456")),q(".27")),"spill cap");
check(lt(mul(F(2),q(".814")),q("2.456")),"minimum mass monotonicity");
check(lt(q(".14"),sub(q(".36"),div(sq(q(".724")),q("2.456")))),"inside lower mass");
check(lt(mul(F(9),q(".27")),kl),"K sqrt(u) > 3u for positive spill");
check(lt(sq(q(".37")),q(".14"))&&lt(F(1),mul(q(".97"),q("1.1"))),"square-root deficit");
check(lt(q(".293"),div(q(".14"),q(".45"))),"corner ratio");
check(lt(q("1.814"),add(F(1),mul(q("1.567"),q(".6")))),"cap");
check(lt(q("1.814"),mul(q("1.567"),q("1.2"))),"quarters");
check(lt(mul(q("1.1"),q("1.568")),F(3))&&lt(mul(q("1.1"),q("2.25")),F(3)),"spill compensation");
check(lt(mul(F(4),q(".45")),sq(q("2.24"))),"planar monotonicity");
check(eq(sub(mul(q("2.24"),q(".6")),q(".36")),q(".984"))&&lt(q("1.914"),mul(F(2),q(".984"))),"planar lower gap");
check(lt(q("2.814"),F(3)),"double band");
globalThis.console?.log("PASS: "+guard.length+" exact rational guards");
guard.length;
