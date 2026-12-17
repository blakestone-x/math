// Exact rational guards for the two-exception phase diagram.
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

const zero=F(0),one=F(1),two=F(2),three=F(3);
const L=q("1.567"),U=q("1.568"),a=q(".36");
const gl=add(mul(F(1,6),pl),mul(F(1,4),sl));
const hl=q(".407"),hu=q(".4071"),Gu=q(".9567"),Glower=q(".9566"),loss=q(".172");
check(lt(hl,div(one,kh))&&lt(div(one,kl),hu),"cap threshold");
check(lt(Glower,gl)&&lt(gu,Gu),"g");
check(lt(sub(gu,mul(F(1,4),pl)),loss),"g minus pi/4");
check(lt(q(".543"),sub(F(3,2),gu))&&lt(sub(F(3,2),gl),q(".544")),"diagonal threshold");
const Mb=q(".182"),Me=q(".41");
const ml=sub(mul(F(1,3),pl),mul(F(1,2),sh)),mu=sub(mul(F(1,3),ph),mul(F(1,2),sl));
const el=sub(mul(F(2,9),pl),mul(F(1,6),sh)),eu=sub(mul(F(2,9),ph),mul(F(1,6),sl));
check(lt(q(".18"),ml)&&lt(mu,Mb)&&lt(q(".4"),el)&&lt(eu,Me),"M(beta), M(2 beta)");
check(lt(mul(Mb,sq(q(".51"))),q(".10")),"inverse lower endpoint");
check(lt(add(F(1,24),mul(Mb,add(F(1,36),F(1,16)))),q(".10")),"small x,z");
const coef=x=>sub(add(x,q(".18")),mul(q(".44"),sq(x)));
check(lt(q(".245"),mul(coef(q(".195")),q(".69"))),"clip first t");
check(lt(q(".30"),sub(q(".605"),mul(q(".205"),add(one,sq(q(".69")))))),"clip second x");
check(lt(q(".245"),mul(coef(q(".30")),q(".56"))),"clip second t");
check(lt(three,mul(two,sub(add(q(".605"),gl),mul(loss,sq(q(".56")))))),"clip score");
check(lt(mul(sh,hu),one)&&lt(hu,q(".54")),"cap fit");
check(lt(sub(mul(two,gu),one),mul(q(".72"),sub(kl,one))),"strict dominance");
check(lt(div(one,pl),q(".319")),"corner cutoff");
const spill=(v,k)=>sub(mul(k,v),sq(v)); // v = sqrt(u)
const offset=sub(two,mul(two,gu));
check(lt(mul(two,hu),one),"K sqrt(u)-u increasing on [0,h]");
check(lt(sq(q(".447")),q(".2"))&&lt(q(".51"),add(offset,sub(mul(L,q(".447")),q(".2")))),"end lower sum");
check(lt(q(".293"),div(sub(q(".51"),q(".319")),q(".319"))),"corner ratio");
check(lt(sub(add(mul(two,hu),mul(two,gu)),one),mul(q("1.2"),L)),"quarter gap");
check(lt(sub(mul(two,gu),one),add(mul(F(1,4),pl),spill(q(".1"),L))),"large end spill");
check(lt(two,add(q("1.215"),mul(F(1,4),pl))),"large end pair");
check(lt(q(".25"),mul(q(".43"),coef(q(".54")))),"low end t");
const gap=r=>lt(add(gu,mul(loss,sq(r))),one);
check(gap(q(".43")),"low end gap");
const cm=sub(mul(q(".76"),sq(q(".54"))),F(1,6));
check(lt(zero,cm)&&lt(q("1.52"),sl)&&lt(q(".68"),sub(q(".72"),div(cm,sl))),"high end coefficient");
check(lt(q("1.02"),add(offset,mul(L,q(".6"))))&&lt(sub(three,mul(two,gl)),q("1.09")),"s star range");
check(lt(U,mul(F(4),q(".6")))&&lt(sub(add(sub(two,mul(two,gl)),mul(U,q(".6"))),q(".70")),q(".328")),"s star imbalance");
check(gap(div(q(".328"),q(".68"))),"high end gap");
check(lt(mul(mul(two,loss),q(".515")),sq(q(".68"))),"high end monotonicity");
const fl=(v,t)=>lt(t,one)&&lt(mul(two,sq(t)),mul(pl,v));
check(lt(div(two,pl),q(".66"))&&lt(q(".66"),sub(add(offset,mul(L,q(".6"))),a)),"right endpoint saturation");
check(lt(sq(q(".387")),q(".15"))&&lt(q(".69"),add(offset,mul(L,q(".387")))),"left endpoint location");
check(fl(q(".21"),q(".57"))&&fl(q(".282"),q(".66"))&&fl(q(".54"),q(".92")),"f lower bounds");
check(lt(one,add(q(".57"),mul(L,q(".387"))))&&lt(two,add(q(".57"),add(q(".66"),q(".92")))),"spill interpolation gaps");
check(lt(mul(F(16),q(".15")),kl),"spill payment");
check(lt(sq(q(".4")),q(".21")),"planar deficit");
check(lt(sq(q(".9")),q(".85"))&&lt(three,mul(q("2.24"),q("1.5"))),"large planar gap");
check(lt(mul(F(4),q(".85")),sq(q("2.24"))),"planar monotonicity");
check(eq(sub(mul(q("2.24"),q(".6")),a),q(".984"))&&lt(gu,q(".984")),"small planar gap");
check(lt(mul(two,add(hu,gu)),q("2.730"))&&lt(q("2.940"),add(two,mul(L,q(".6")))),"low diagonal comparison");
check(lt(q(".513"),div(add(offset,mul(L,q(".6"))),two)),"tie sum floor");
check(lt(sub(F(3,2),div(pl,three)),q(".453")),"tie x ceiling");
const tieD=q(".123"),tieX=q(".453");
check(lt(div(F(1,3),add(sl,div(F(4,9),tieX))),tieD),"tie angular guard");
const mcoef=sub(mul(q(".38"),sq(tieX)),F(1,27));
check(lt(zero,mcoef)&&lt(add(add(div(tieX,three),div(Mb,F(9))),mul(mcoef,tieD)),q(".18")),"tie y ceiling");
check(lt(q(".375"),sub(q(".513"),mul(F(5,9),add(Mb,mul(q(".53"),tieD))))),"tie x floor");
check(lt(add(one,div(F(2,9),add(mul(sl,q(".375")),F(4,9)))),q("1.21"))&&lt(q("1.21"),div(kl,two)),"positive left slope");

// Chart witnesses. Every angle evaluated is strictly between 0 and 1 radian.
// Alternating series: six terms give a lower bound, seven an upper bound.
function trig(r,odd){
  if(!lt(zero,r)||!lt(r,one))throw Error("angle outside (0,1)");
  let term=odd?r:one,sum=term;
  for(let j=1;j<=6;j++){
    const k=2*j+odd;
    term=div(mul(term,sq(r)),F(k*(k-1)));
    if(j===6)return [sum,add(sum,term)];
    sum=j%2?sub(sum,term):add(sum,term);
  }
}
function mQ(r){
  const [sm,sp]=trig(r,1),[cm_,cp]=trig(r,0);
  if(!lt(zero,sm)||!lt(zero,cm_)||!lt(mul(sp,cp),r))throw Error("M numerator guard");
  return {ml:div(sub(r,mul(sp,cp)),mul(two,sq(sp))),
          mh:div(sub(r,mul(sm,cm_)),mul(two,sq(sm))),
          ql:div(r,sp),qh:div(r,sm)};
}
function slot(lo,hi){
  // M and Q are increasing. Evaluate bounds at their respective endpoints.
  const low=mQ(lo),high=mQ(hi);
  return [low.ml,high.mh,low.ql,high.qh];
}
const bl=q(".523598"),bh=q(".523599");
check(lt(mul(F(6),bl),pl)&&lt(ph,mul(F(6),bh)),"beta enclosure");
function witness(label,X,Y,Dl,Dh,bounds){
  const X0=q(X),Y0=q(Y),Z0=sub(one,Y0),t0=sub(Y0,Z0);
  const dl=q(Dl),dh=q(Dh),z0=div(mul(two,mul(Y0,Z0)),X0);
  // tan(dl) < t/(sqrt(3)+z0) < tan(dh).
  check(lt(mul(trig(dl,1)[1],add(sh,z0)),mul(trig(dl,0)[0],t0))&&
        lt(mul(trig(dh,0)[1],t0),mul(trig(dh,1)[0],add(sl,z0))),label+" delta");
  const D=slot(dl,dh),P=slot(add(bl,dl),add(bh,dh)),N=slot(sub(bl,dh),sub(bh,dl));
  const A=i=>sub(add(mul(X0,Y0),mul(sq(Y0),P[i])),mul(sq(X0),D[1-i]));
  const B=i=>add(add(mul(X0,Z0),mul(sq(Z0),N[i])),mul(sq(X0),D[i]));
  const J=i=>mul(two,add(mul(X0,D[i+2]),add(mul(Y0,P[i+2]),mul(Z0,N[i+2]))));
  [A,B,J].forEach((w,i)=>check(lt(q(bounds[i][0]),w(0))&&lt(w(1),q(bounds[i][1])),label+" "+["A","B","J"][i]));
}
witness("cap",".4173",".6305",".091368",".091369",
        [[".343",".344"],[".179",".18"],["2.942","2.943"]]);
witness("paired",".447",".608",".077033",".077034",
        [[".344",".345"],[".2038",".204"],["2.997","2.998"]]);
check(lt(add(two,mul(U,q(".6"))),q("2.942"))&&lt(hu,mul(two,q(".2038"))),"witness floor and ceiling");
globalThis.console?.log("PASS: "+guard.length+" exact rational guards");
guard.length;
