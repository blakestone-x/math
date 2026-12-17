// Exact rational guards for the global two-exception profile.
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
const sl=q("1.73205080"),sh=q("1.73205081");
check(lt(sq(sl),F(3))&&lt(F(3),sq(sh)),"sqrt3");
const kl=sub(mul(F(4,3),pl),sh),kh=sub(mul(F(4,3),ph),sl);
const gu=add(mul(F(1,6),ph),mul(F(1,4),sh));
check(lt(q("2.456"),kl)&&lt(kh,q("2.457")),"K squared");
check(lt(sq(q("1.567")),kl)&&lt(kh,sq(q("1.568"))),"K");
check(lt(kh,pl),"K < sqrt pi");
check(lt(mul(F(2),gu),q("1.914")),"equal cost");

const zero=F(0),one=F(1),two=F(2),three=F(3);
const L=q("1.567"),U=q("1.568");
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

witness("short chart",".44795",".60933",".0780769",".0780770",
   [[".34590",".34599"],[".20350",".203515"],["3.00002","3.00004"]]);

// Fit and disappearing chart branches (section 2).
const prod=(...xs)=>xs.reduce(mul,one),sum=(...xs)=>xs.reduce(add,zero);
check(lt(prod(sh,hu),one)&&lt(hu,q(".5")),"cap depth and width");
check(lt(q(".26"),sub(div(L,sh),div(one,L))),"d0 floor");
check(lt(Mb,div(kl,F(12)))&&lt(prod(Mb,sq(sub(hu,q(".4")))),div(sq(q(".26")),two)),"inverse domain");
check(lt(prod(two,gu),sub(sum(two,prod(L,q(".26"))),sum(hu,sq(q(".26"))))),"cap collision excludes independent phase");
check(lt(prod(kh,two,Mb),one),"x=0 or y=1 limits");
check(lt(two,prod(two,div(pl,three))),"zero mass continuity");

// Active pressure estimates.
check(lt(q(".20352"),div(one,mul(two,kh)))&&lt(div(one,mul(two,kl)),q(".20353")),"m1");
const X=q(".453"),bmax=q(".692"),coef=q(".388"),pmax=q(".941");
check(lt(sub(F(3,2),div(pl,three)),X),"short x bound");
check(lt(prod(two,coef,sum(mul(sh,X),F(1,2))),one),"pressure coefficient");
const red=r=>sub(one,prod(coef,r,sub(one,r)));
const t0=q(".19");
check(lt(red(t0),pmax),"middle t");
check(eq(prod(q(".85"),q(".15"),F(1,2)),q(".06375"))&&
      lt(sum(prod(sh,X),div(sub(one,sq(q(".81"))),two)),q(".958"))&&
      lt(sub(one,div(q(".06375"),q(".958"))),pmax),"upper t");
check(lt(div(sh,q("1.85")),pmax),"largest t");
check(lt(prod(bmax,sq(pmax)),div(kl,F(4)))&&lt(q(".60"),div(kl,F(4))),"both pressure margins");
check(lt(one,prod(q(".36"),sum(sl,div(sub(one,sq(t0)),mul(two,X))))),"low t delta");
check(lt(sum(X,Mb,prod(q(".36"),sum(prod(q(".53"),sq(q(".595"))),prod(q(".38"),F(1,4))))),q(".74")),"low t size difference");
const bf=sum(q(".544"),prod(q(".74"),t0),prod(loss,sq(t0)));
check(lt(bf,bmax)&&lt(q(".94"),red(t0))&&lt(prod(two,coef,bmax),prod(q(".74"),q(".94"))),"low t positive derivative");
check(lt(prod(bf,sq(red(t0))),div(kl,F(4))),"low t pressure margin");

// Stack stress, scale and geometry.
check(lt(kh,mul(two,pl))&&lt(mul(kh,bmax),two),"half disk and positive stress");
check(lt(hu,q(".5"))&&lt(bmax,mul(two,hl)),"rescaled equal cost impossible");
check(lt(div(sub(two,sl),two),q(".14")),"separator sagitta");

// End folding (sections 10-11).
const pi3=div(ph,three);
check(lt(q(".047"),sub(div(pl,three),one))&&lt(q(".523"),bl)&&lt(bh,q(".524")),"beta, pi/3");
check(lt(prod(q(".066"),sq(pi3)),sub(F(1,2),div(sum(div(prod(two,pi3),sl),F(1,2)),F(4)))),"outer-arm saving");
const net=(x,d)=>sub(prod(q(".066"),sq(q(".523"))),
  prod(sub(prod(q(".524"),x),prod(q(".066"),sum(one,prod(two,q(".523"),q("1.732"))))),sq(d)));
check(lt(zero,net(q(".47"),q(".524"))),"small x fold");
for(const vals of [[".47",".60",".70"],[".60",".75",".62"],[".75",".90",".50"],[".90","1",".40"]]){
  const [lo,hi,t]=vals.map(q);
  const w=div(sub(one,t),mul(two,lo));
  const d=div(t,sum(q("1.732"),div(sub(one,sq(t)),mul(two,hi))));
  check(lt(sum(w,prod(Mb,sq(w)),prod(q(".38"),d)),prod(hl,sq(sum(one,div(q(".047"),hi))))),"fold angular exclusion "+vals[0]);
  check(lt(zero,net(hi,d)),"fold saving "+vals[0]);
}
globalThis.console?.log("PASS: "+guard.length+" exact rational guards");
guard.length;
