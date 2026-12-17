// Exact rational guards for the phase transitions of the global two-exception profile.
// Run: node verify-phases.js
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
const [x,y]=atanBracket(5,12),[z,t]=atanBracket(239,4);
// Machin identity: pi = 16 atan(1/5) - 4 atan(1/239).
const pl=sub(mul(F(16),x),mul(F(4),t)),ph=sub(mul(F(16),y),mul(F(4),z));
const sl=q("1.73205080756887"),sh=q("1.73205080756888");
check(lt(sq(sl),F(3))&&lt(F(3),sq(sh)),"sqrt3");
const kl=sub(mul(F(4,3),pl),sh),kh=sub(mul(F(4,3),ph),sl);
const gu=add(mul(F(1,6),ph),mul(F(1,4),sh));
const gl=add(mul(F(1,6),pl),mul(F(1,4),sl));
const zero=F(0),one=F(1),two=F(2),three=F(3);
const hl=div(one,kh),hu=div(one,kl);
check(lt(q(".4070435802"),hl)&&lt(hu,q(".4070435803")),"h");
const dlower=q(".14957118"),dupper=q(".14957119");
const ddiag=(v,g)=>sq(sub(mul(two,add(v,g)),one));
check(lt(mul(F(4),mul(kh,dlower)),ddiag(dlower,gl))&&
      lt(ddiag(dupper,gu),mul(F(4),mul(kl,dupper))),"lower diagonal");
check(lt(q(".54338852"),sub(F(3,2),gu))&&lt(sub(F(3,2),gl),q(".54338853")),"upper diagonal");
const al=q(".02077806"),ah=q(".02077809");
const nl=q(".69189549"),nh=q(".69189562");
check(lt(q("19.59003"),div(hl,ah))&&lt(div(hu,al),q("19.59007")),"high ratio");
check(lt(q("1.6998069"),div(nl,hu))&&lt(div(nh,hl),q("1.6998073")),"low ratio");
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
const bl=q(".52359877559829"),bh=q(".52359877559830");
check(lt(mul(F(6),bl),pl)&&lt(ph,mul(F(6),bh)),"beta enclosure");
function witness(label,X,Y,Dl,Dh){
  const X0=q(X),Y0=q(Y),Z0=sub(one,Y0),t0=sub(Y0,Z0);
  const dl=q(Dl),dh=q(Dh),z0=div(mul(two,mul(Y0,Z0)),X0);
  // tan(dl) < t/(sqrt(3)+z0) < tan(dh).
  check(lt(mul(trig(dl,1)[1],add(sh,z0)),mul(trig(dl,0)[0],t0))&&
        lt(mul(trig(dh,0)[1],t0),mul(trig(dh,1)[0],add(sl,z0))),label+" delta");
  const D=slot(dl,dh),P=slot(add(bl,dl),add(bh,dh)),N=slot(sub(bl,dh),sub(bh,dl));
  const A=i=>sub(add(mul(X0,Y0),mul(sq(Y0),P[i])),mul(sq(X0),D[1-i]));
  const B=i=>add(add(mul(X0,Z0),mul(sq(Z0),N[i])),mul(sq(X0),D[i]));
  const J=i=>mul(two,add(mul(X0,D[i+2]),add(mul(Y0,P[i+2]),mul(Z0,N[i+2]))));
  const lo=mul(two,B(0)),hi=mul(two,B(1)),bn=mul(two,A(0)),bu=mul(two,A(1));
  check(lt(lo,hi)&&lt(bn,bu)&&lt(J(0),J(1))&&lt(two,J(0)),label+" ordered");
  if(label==="C-"){
    check(lt(al,lo)&&lt(hi,ah)&&lt(q(".407"),bn)&&lt(bu,hl),label+" areas");
    check(lt(mul(kh,hi),sq(sub(J(0),two))),label+" cost");
  }else if(label==="C+"){
    check(lt(al,lo)&&lt(hi,ah)&&lt(hu,bn)&&lt(bu,q(".408")),label+" areas");
    check(lt(sq(sub(J(1),two)),mul(kl,lo)),label+" cost");
  }else if(label==="S-"){
    check(lt(nl,bn)&&lt(bu,nh)&&lt(hu,lo)&&lt(hi,q(".408")),label+" areas");
    check(lt(J(1),three),label+" cost");
  }else if(label==="S+"){
    check(lt(nl,bn)&&lt(bu,nh)&&lt(q(".407"),lo)&&lt(hi,hl),label+" areas");
    check(lt(three,J(0)),label+" cost");
  }else throw Error("unknown chart witness");
}
witness("C-",".0496724466",".85398734",".104462184640",".104462184642");
witness("C+",".0496724825",".85398727",".104462189214",".104462189217");
witness("S-",".4479390021",".60930092",".078054705797",".078054705800");
witness("S+",".4479390487",".60930096",".078054738408",".078054738411");

// The score deficit and ordinary-area cutoff.
const prod=(...xs)=>xs.reduce(mul,one),sum=(...xs)=>xs.reduce(add,zero);
function sqrtCheck(l,h,min,max,label){
 const a=q(l),b=q(h);check(lt(sq(a),min)&&lt(max,sq(b)),label);return [a,b];
}
const [K0,K1]=sqrtCheck("1.56739892","1.56739893",kl,kh,"K");
const [A0,A1]=sqrtCheck("2.50662827","2.50662828",mul(two,pl),mul(two,ph),"alpha");
const [r0,r1]=sqrtCheck(".14414596",".14414608",al,ah,"sqrt a0");
const [s0,s1]=sqrtCheck(".63799967",".63799968",hl,hu,"sqrt h");
const cl=sub(prod(two,K0),A1),cu=sub(prod(two,K1),A0);
check(lt(zero,cl)&&lt(hu,div(two,ph))&&lt(div(two,pl),q(".637")),"ordered breakpoints");
const ql=mul(cl,add(r0,s0)),qu=mul(cu,add(r1,s1));
check(lt(q(".4913"),ql)&&lt(qu,q(".4914")),"peak");
check(lt(q(".98782"),div(sq(add(two,ql)),mul(two,ph)))&&
      lt(div(sq(add(two,qu)),mul(two,pl)),q(".98783")),"tau");
check(lt(prod(two,hu),q(".98")),"fit");
check(lt(prod(two,q(".75"),q(".38"),div(ph,three)),sl),"root-pressure order");
check(lt(q(".449"),sub(sub(three,mul(two,gu)),q(".637")))&&
      lt(q(".543"),sub(F(3,2),gu)),"SS area floors");
check(lt(sq(q(".670")),q(".449"))&&lt(sq(q(".736")),q(".543"))&&
      lt(sub(F(4),mul(A0,q("1.406"))),q(".491")),"SS bound");
const cs=(r,b)=>lt(sq(sub(sum(two,mul(cu,r)),q(".491"))),mul(sq(A0),b));
const w0=q(".30");
check(cs(w0,sub(sum(two,mul(K0,w0)),sum(mul(two,gu),sq(w0)))),"CS smaller endpoint");
check(cs(s1,sub(three,sum(mul(two,gu),hu))),"CS larger endpoint");
check(cs(w0,q(".46")),"CS away from first triple");
check(lt(prod(two,q(".74"),q(".19")),sub(hl,q(".09"))),"CS t floor");
check(lt(sub(div(sum(q(".09"),q(".46")),two),q(".09")),q(".18501"))&&
      eq(sub(div(sum(q(".09"),q(".46")),two),q(".09")),q(".185")),"CS x bound");
for(const row of [[".19",".81",".07695",".821"],[".81",".90",".045",".493"]]){
 const [i,j,v,w]=row.map(q),zt=t=>div(prod(t,sub(one,t)),two);
 check(!lt(zt(i),v)&&!lt(zt(j),v)&&
       lt(sum(mul(sh,q(".185")),div(sub(one,sq(i)),two)),w)&&
       lt(sub(one,div(v,w)),q(".912")),"CS pressure "+row[0]);
}
check(lt(div(sh,q("1.90")),q(".912"))&&
      lt(mul(sq(q(".912")),q(".46")),div(pl,F(8))),"CS derivative gap");
globalThis.console?.log("PASS: "+guard.length+" exact rational guards");
guard.length;
