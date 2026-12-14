// Outward integer atlas for the original two-pin retained P5 small-span residue.
// Node 20+ (stdlib only). No floating scout or nearest-angle test.
const assert=require("node:assert/strict");
const S=1<<24,U=[S,S], SB=BigInt(S);
const safe=x=>{assert(Number.isSafeInteger(x));return x;};
const dc=(a,b)=>{
 safe(a);safe(b);assert(b>0);let q=Math.floor(a/b);
 for(;;){
  const up=(q+1)*b,low=q*b;
  if(!Number.isSafeInteger(up)||!Number.isSafeInteger(low)){
    const A=BigInt(a),B=BigInt(b);let r=A/B;if(A<0n&&A%B!==0n)r--;return safe(Number(r));
  }
  if(up<=a){q++;continue;}if(low>a){q--;continue;}return q;
 }
};
const uc=(a,b)=>-dc(-a,b);
const pt=x=>[x,x], num=(a,b=1)=>[dc(a*S,b),uc(a*S,b)];
const add=(a,b)=>[safe(a[0]+b[0]),safe(a[1]+b[1])],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const bounds=(p)=>{
 let l=Math.min(...p),h=Math.max(...p);
 return [dc(l,S),uc(h,S)];
};
function Bfloor(p){let q=p/SB; if(p<0n&&p%SB!==0n)q--;return safe(Number(q));}
function mul(a,b){
 let p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];
 if(p.every(Number.isSafeInteger))return bounds(p);
 const pp=[BigInt(a[0])*BigInt(b[0]),BigInt(a[0])*BigInt(b[1]),BigInt(a[1])*BigInt(b[0]),BigInt(a[1])*BigInt(b[1])];
 let l=pp[0],r=pp[0];for(const e of pp){if(e<l)l=e;if(e>r)r=e;}
 return [Bfloor(l),-Bfloor(-r)];
}
const times=(a,k,d=1)=>k>=0?[dc(safe(a[0]*k),d),uc(safe(a[1]*k),d)]:neg(times(a,-k,d));
function div(a,b){
 if(b[1]<0)return neg(div(a,neg(b)));
 assert(b[0]>0);
 return mul(a,[dc(S*S,b[1]),uc(S*S,b[0])]);
}
const clip=(a,b)=>[Math.max(a[0],b[0]),Math.min(a[1],b[1])],bad=a=>a[0]>a[1];
function sq(a){
 if(a[1]<=0)return sq(neg(a));
 if(a[0]<0)return [0,sq(pt(Math.max(-a[0],a[1])))[1]];
 return mul(a,a);
}
function sqrt1(a){
 if(a<=0)return [0,0];
 const p=a*S;let r=Math.floor(Math.sqrt(p));
 if(Number.isSafeInteger(p)){
  while(r*r>p)r--;
  while((r+1)*(r+1)<=p)r++;
  return [r,r+(r*r!==p)];
 }
 const P=BigInt(a)*SB;
 while(BigInt(r)*BigInt(r)>P)r--;
 while(BigInt(r+1)*BigInt(r+1)<=P)r++;
 return [r,r+(BigInt(r)*BigInt(r)!==P)];
}
function rt(a){assert(a[1]>=0);return [sqrt1(a[0])[0],sqrt1(a[1])[1]];}
const dd=(a,b)=>add(sq(sub(a[0],b[0])),sq(sub(a[1],b[1])));
const dot=(a,b)=>add(mul(a[0],b[0]),mul(a[1],b[1]));
const vp=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],vm=(a,b)=>[sub(a[0],b[0]),sub(a[1],b[1])];
const half=a=>[times(a[0],1,2),times(a[1],1,2)];
const det=(a,b)=>sub(mul(a[0],b[1]),mul(a[1],b[0]));
const ph=(x,y)=>x[0]<=y[1]&&y[0]<=x[1];
const positive=(x)=>clip(x,[0,S]);
function rankPlain(M){
 const p=M.slice().sort((a,b)=>a[1]-b[1]);
 let k=0,r=-1;
 for(const z of p)if(z[0]>r){k++;r=z[1];}
 return k;
}
function rank(M){
 const plain=rankPlain(M);
 // Actual L>x follows from strict x^2<D(D-1) and Ptolemy, not box separation.
 const h=[Math.min(M[3][0],M[4][0]),Math.max(M[3][1],M[4][1])];
 const other=M.filter((p,i)=>i!==3&&i!==4&&!ph(p,h));
 return Math.max(plain,2+rankPlain(other));
}
const idsT=[1,3,4,5,6,7,8,9],idsOO=[0,3,4,5,6,7,8,9];
function hits(x,base,ids){return ids.some(k=>ph(x,base[k]));}

function chart(box){
 const [D,x0,absc]=box, sig=sub(D,U),D2=sq(D),P=sub(D2,U);
 const x=clip(x0,[num(1,13)[0],rt(mul(D,sig))[1]]);
 if(bad(x))return 1;
 const s0=div(x,times(D,2)),c0=rt(sub(U,sq(s0)));
 const V=clip(add(s0,div(P,times(mul(D,x),2))),[0,S]);if(bad(V))return 1;
 const W=rt(sub(U,sq(V))),h=clip(times(sub(U,add(mul(W,c0),mul(V,s0))),1,2),[0,S]);
 if(bad(h))return 1;
 const L=clip(mul(times(D,2),rt(h)),[div(mul(D,sig),x)[0],2*S-D[0]]);
 if(bad(L))return 1;
 const m=clip(sub(rt(sub(D2,times(sq(x),1,4))),rt(sub(U,times(sq(x),1,4)))),[num(1,13)[0],num(1,5)[1]]);
 if(bad(m))return 1;
 const s=div(x,times(D,2)),c=rt(sub(U,sq(s))),v=div(L,times(D,2)),u=rt(sub(U,sq(v)));
 const si=add(mul(s,u),mul(c,v)),co=sub(mul(c,u),mul(s,v));
 const cosA=sub(U,times(sq(s),2)),sinA=times(mul(s,c),2);
 const ct=sub(mul(cosA,u),mul(sinA,v)),st=add(mul(sinA,u),mul(cosA,v));
 const c2=sub(div(times(U,2),D2),U),s2=div(times(rt(P),2),D2);
 const mxcos=clip(sub(mul(ct,c2),mul(st,s2)),[0,S]),mnsin=positive(add(mul(st,c2),mul(ct,s2)));
 if(bad(mxcos)||bad(mnsin))return 2;
 const ub=[-mxcos[1],mxcos[1]],vb=[mnsin[0],S];
 const AA=[mul(x,si),mul(x,co)],B=[mul(D,u),neg(times(L,1,2))],C=[pt(0),pt(0)],E=[B[0],neg(B[1])],F=[AA[0],neg(AA[1])];
 const Y=[sub(B[0],mul(m,co)),add(B[1],mul(m,si))],Z=[Y[0],neg(Y[1])], anchors=[AA,B,C,E,F,Y,Z];
 const w=sub(rt(sub(D2,num(1,4))),times(rt(num(3)),1,2));
 const w2=sq(positive(w))[0],m2=sq(m)[0];
 const iso=[m2,S], act=[w2,S];
 const base=[sq(m),U,D2,sq(x),sq(L),U,sq(times(AA[1],2)),sq(times(Y[1],2)),dd(Y,E),dd(Y,F)];
 for(let j=3;j<10;j++){base[j]=clip(base[j],iso);if(bad(base[j]))return 1;}
 if(rank(base)>=11)return 3;
 const full=rank(base)===10;
 const home=[AA,B,E,F],other=[B,AA,F,E];
 const m0=half(vp(AA,B)), m1=half(vp(F,E));
 const e0=vm(AA,B),e1=vm(E,F);
 const W1=sub(times(U,2),add(D2,mul(mul(D2,st),vb)));
 if(W1[1]<2*sq(m1[1])[0])return 2;

 function branch(H,K,T,jhome){
  const list=base.slice(), Td=[];
  for(const G of anchors){
    const p=G===K?U:clip(dd(T,G),act);
    if(bad(p)||full&&!hits(p,base,idsT))return 1;Td.push(p);
  }
  list.push(...Td);if(rank(list)>=11)return 3;
  const bT=vm(T,H);let sgn1=false,sgn2=false;
  for(const G of anchors.slice(0,5))if(G!==H){
    const o=det(bT,vm(G,H));if(o[0]>0)sgn1=true;if(o[1]<0)sgn2=true;
  }
  if(sgn1&&sgn2)return 4; // a selected ordinary side cannot split the known active vertices.
  let uc0=ub,us0=vb;
  for(let pass=0;pass<3;pass++){
   for(let j=0;j<anchors.length;j++){
    const G=anchors[j],a=sub(T[0],G[0]),b=sub(T[1],G[1]);
    const h=sub(div(add(P,Td[j]),times(D,2)),mul(b,us0))[0];
    if(a[0]>0)uc0=clip(uc0,[div(pt(h),a)[0],S]);
    if(a[1]<0)uc0=clip(uc0,[-S,div(pt(h),a)[1]]);
    if(bad(uc0))return 1;
   }
   const z=clip(sub(U,sq(uc0)),[0,S]);if(bad(z))return 1;
   us0=clip(us0,rt(z));if(bad(us0))return 1;
  }
  const vec=[mul(D,uc0),mul(D,us0)];
  const Q=[clip(sub(T[0],vec[0]),[-S,S]),clip(sub(T[1],vec[1]),[-S,0])];
  if(Q.some(bad))return 1;
  const qd=[];
  for(const G of anchors){
   const p=clip(dd(Q,G),act);if(bad(p)||full&&!hits(p,base,idsT))return 1;qd.push(p);
  }
  list.push(...qd);if(rank(list)>=11)return 3;
  const MX=half(vp(T,Q));
  for(const [a,b] of [[m0,e0],[m1,e1]]){
   const dm=vm(MX,a),h=half(vp(vec,b)),pr=dot(dm,h);
   const ap=Math.max(0,pr[0],-pr[1]);
   if(sq(dm[0])[0]+sq(dm[1])[0]+sq(h[0])[0]+sq(h[1])[0]+2*ap>S)return 1;
  }
  function otherVacancy(M,Ofirst){
    const turn=(jhome<2?-1:1);
    const rot=[sub(mul(vec[0],cosA),times(mul(vec[1],sinA),turn)),
               add(mul(vec[1],cosA),times(mul(vec[0],sinA),turn))];
    const R0=vm(T,rot),R1=vp(Q,rot);
    // [first facing endpoint(s) for the other vacancy, extra original star leaf or null].
    for(const [B0,B1,Rnew] of [[T,Q,null],[T,R0,R0],[R1,Q,R1]]){
      const MX=M.slice();
      if(Rnew){
       let okR=true;
       for(const G of anchors){const l=clip(dd(Rnew,G),act);if(bad(l)){okR=false;break;}MX.push(l);}
       if(!okR||rank(MX)>=11)continue;
      }
      for(const j of (jhome<2?[2,3]:[0,1])){
       const H2=home[j],K2=other[j];
       for(const [T2,Q2] of [[B0,B1],[B1,B0]]){
        if(!ph(dd(K2,T2),U))continue;
        const h=clip(dd(H2,T2),act);if(bad(h))continue;
        const q=rt(sub(div(U,h),num(1,4))),a=vm(T2,H2),b=half(vp(T2,H2)),
              jw=[mul(q,neg(a[1])),mul(q,a[0])];
        for(const sign of [-1,1]){
         const O2=vp(b,jw.map(x=>times(x,sign)));
         let good=true;const M2=MX.slice();
         for(const G of [...anchors,T,Q,...(Rnew?[Rnew]:[]),...Ofirst])if(G!==H2&&G!==T2){
          const is=G===Y||G===Z||Ofirst.includes(G),u=clip(dd(O2,G),is?iso:act);
          if(bad(u)){good=false;break;}
          M2.push(u);
         }
         if(good&&rank(M2)<11)return true;
        }
       }
      }
    }
    return false;
  }
  const zz=clip(dd(T,H),act);if(bad(zz))return 1;
  const R2=sub(div(U,zz),num(1,4));assert(R2[1]>=0);
  const R=rt(R2),halfTH=half(vp(T,H));
  const oC=[mul(R,neg(bT[1])),mul(R,bT[0])];
  for(const sg of [-1,1]){
    const O=vp(halfTH,oC.map(x=>times(x,sg)));
    const M=list.slice();let ok=true;
    for(const G of [...anchors,Q])if(G!==H){
      const is=G===Y||G===Z;
      const p=clip(dd(O,G),is?iso:act);
      if(bad(p)||full&&!hits(p,base,is?idsOO:idsT)){ok=false;break;}
       
      M.push(p);
    }
    if(ok&&rank(M)<11){
      if(ph(dd(H,Q),U)&&otherVacancy(M,[O]))return 0; // F1, both crossed legs actually unit.
      // A2: the other ordinary side KQ has a second actual noncut double.
      const z2=clip(dd(Q,K),act);if(bad(z2))continue;
      const t2=sub(div(U,z2),num(1,4));assert(t2[1]>=0);
      const rho=rt(t2),d=vm(Q,K),hh=half(vp(Q,K));
      const vv=[mul(rho,neg(d[1])),mul(rho,d[0])];
      for(const side of [-1,1]){
        const O2=vp(hh,vv.map(x=>times(x,side)));
        const M2=M.slice();let ok2=true;
        for(const G of [...anchors,T,O])if(G!==K){
          const iso2=G===Y||G===Z||G===O,p2=clip(dd(O2,G),iso2?iso:act);
          if(bad(p2)){ok2=false;break;}M2.push(p2);
        }
        if(ok2&&rank(M2)<11&&otherVacancy(M2,[O,O2]))return 0;
      }
    }
  }
  return 4;
 }
 const bb=clip(sub(U,sq(absc)),[0,S]);if(bad(bb))return 1;
 const yy=rt(bb);
 let res=1;
 for(let j=0;j<4;j++){
  const K=other[j],H=home[j];
  const tx=clip(add(K[0],absc),[-S,S]);if(bad(tx))continue;
  for(const y of [yy,neg(yy)]){
   const ty=clip(add(K[1],y),[0,S]);if(bad(ty))continue;
   res=branch(H,K,[tx,ty],j);if(!res)return 0;
  }
 }
 return res;
}

function run(){
 const vals=[0,0,0,0,0],init=(a,b,c,d)=>[num(a,b)[0],num(c,d)[1]];
 const stack=[[[init(16,15,7,6),init(3,40,9,20),[-S,S]],0]];
 let nodes=0,depth=0,open=0;
 while(stack.length){
  const [B,d]=stack.pop();nodes++;depth=Math.max(depth,d);
  const k=chart(B);if(k){vals[k]++;continue;}
  let w=0,j=-1;
  for(let i=0;i<3;i++){
   const z=(B[i][1]-B[i][0])*[7,3,1][i];if(z>w){w=z;j=i;}
  }
  if(j<0||B[j][1]-B[j][0]<2||d===54){
    open++;if(open<=3)console.log("open",B,d);continue;
  }
  const l=B[j][0],h=B[j][1],m=dc(l+h,2),A=B.slice(),Z=B.slice();
  A[j]=[l,m];Z[j]=[m,h];stack.push([A,d+1],[Z,d+1]);
 }
 assert(2*(open+vals.reduce((a,b)=>a+b))-1===nodes);
 console.log(JSON.stringify({nodes,depth,metric:vals[1],angle:vals[2],ranks:vals[3],ordinary:vals[4],open}));
 assert(open===0);
}
run();
