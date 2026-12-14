// 2931. Directed integer primitives adapted from 2858 via 2919 (sources.md).
// In particular sq([0,0]) is literal zero. Node 20+, standard library.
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
 if(a[1]<0)return sq(neg(a));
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
const ph=(x,y)=>x[0]<=y[1]&&y[0]<=x[1];
function rankPlain(M){
 const p=M.slice().sort((a,b)=>a[1]-b[1]);
 let k=0,r=-1;
 for(const z of p)if(z[0]>r){k++;r=z[1];}
 return k;
}

const lohi=(a,b,c,d)=>[num(a,b)[0],num(c,d)[1]];


function gap(d2,p,twiceD,chords){
 let sa=pt(0),ca=U;
 for(const t of chords){
   const s=pt(dc(safe(t[0]*S),twiceD[1])),c=rt(sub(U,sq(s)));
   const x=add(mul(s,ca),mul(c,sa));
   ca=sub(mul(c,ca),mul(s,sa));sa=x;
 }
 return mul(d2,ca)[1]>=times(rt(p),2)[0];
}

function home(B,mode){
 const [D,X]=B,TwoD=times(D,2),d2=sq(D),ds=mul(D,sub(D,U)),p=sub(d2,U);
 const x=clip(X,[num(1,13)[0],2*S-D[0]]);
 if(bad(x))return null;

 const span=[num(1,13)[0],2*S-D[0]];

 const k=mode; let t=[clip(x,span),...B.slice(2).map(v=>clip(v,span)),clip(x,span)];
 if(t.some(bad))return null;
 for(let ii=0;ii<2*k-2;ii++){
  const i=ii<k-1?ii:2*k-3-ii;
  t[i+1]=clip(t[i+1],[div(ds,t[i])[0],span[1]]);
  if(bad(t[i+1]))return null;
  t[i]=clip(t[i],[div(ds,t[i+1])[0],span[1]]);
  if(bad(t[i]))return null;
 }

 t[0]=t[k-1]=clip(t[0],t[k-1]);if(bad(t[0]))return null;
 if(!gap(d2,p,TwoD,t))return null;

 const disp=i=>sub(rt(sub(sq(pt(D[i])),times(sq(pt(t[0][i])),1,4))),rt(sub(U,times(sq(pt(t[0][i])),1,4))));
 const q=clip([disp(0)[0],disp(1)[1]],lohi(1,13,1,5));
 if(bad(q))return null;
 const q2=sq(q);
 const P=Array.from({length:k+2},()=>null),h=Math.floor((k+1)/2);
 P[h]=[pt(0),pt(0)];P[h+1]=[D,pt(0)];
 function flank(i,step){
   let sn=pt(0),cs=U,j=i;
   while(j>=1&&j<=k){
    const u=t[j-1],a=div(u,TwoD),b=rt(sub(U,sq(a)));
    const sn2=add(mul(sn,b),mul(cs,a)),cs2=sub(mul(cs,b),mul(sn,a));
    const X=P[j-step],sgn=(j-i)%2===0?1:-1;
    P[j+step]=[add(X[0],times(mul(u,sn2),sgn*step)),sub(X[1],times(mul(u,cs2),sgn))];
    if(j===1||j===k)return [sub(P[j][0],times(mul(q,cs2),sgn*step)),sub(P[j][1],times(mul(q,sn2),sgn))];
    sn=add(mul(sn2,b),mul(cs2,a));
    cs=sub(mul(cs2,b),mul(sn2,a));
    j+=step;
   }
 }
 const Y1=flank(h,-1),Yk=flank(h+1,1);
 for(let i=0;i<k+1;i++)if(!ph(dd(P[i],P[i+1]),d2))throw Error("edge");
 for(let i=0;i<k;i++)if(!ph(dd(P[i],P[i+2]),sq(t[i])))throw Error("chord");
 for(let [Y,i] of [[Y1,1],[Yk,k]]){
  if(!ph(dd(Y,P[i]),q2)||!ph(dd(Y,P[i-1]),U)||!ph(dd(Y,P[i+1]),U))return null;
 }
 const nodes=P.concat([Y1,Yk]),ranks=[q2,d2,U,...t.map(sq)];
 const n=k+2,sel=[1,k];
 for(let j=0;j<nodes.length;j++)for(let i=0;i<j;i++){
   if(j<n&&j-i<=2)continue;
   if(i<n&&j>=n&&Math.abs(sel[j-n]-i)<=1)continue;
   const l=clip(dd(nodes[j],nodes[i]),[0,S]);
   if(bad(l))return null;
   ranks.push(l);
 }
 return ranks;
}
function test(k){
 const state=[lohi(16,15,7,6),lohi(1,13,14,15)];
 for(let i=2;i<k;i++)state.push(lohi(1,13,14,15));
 let stack=[[state,0]],boxes=0,depth=0,geo=0,rank=0;
 while(stack.length){
  const [B,d]=stack.pop();boxes++;depth=Math.max(depth,d);
  const R=home(B,k);
  if(!R){geo++;continue;}
  if(rankPlain(R)>=11){rank++;continue;}
  let i=-1,width=0;
  for(let j=0;j<B.length;j++){
   const w=(B[j][1]-B[j][0])*(j===0?4:1);if(w>width){i=j;width=w;}
  }
  assert(d<80&&i>=0&&B[i][1]-B[i][0]>=2,"unresolved box");
  const l=B.slice(),r=B.slice(),mid=dc(B[i][0]+B[i][1],2);
  l[i]=[B[i][0],mid];r[i]=[mid,B[i][1]];
  stack.push([l,d+1],[r,d+1]);
 }
 assert.equal(2*(geo+rank)-1,boxes);
 console.log("k="+k,"boxes="+boxes,"depth="+depth,"geometry="+geo,"ranks="+rank,"open=0");
}
for(const k of [5,6]){
 const controls=home([num(1077,1000),...Array(k-1).fill(num(289,1000))],k);
 assert(controls&&rankPlain(controls)>=11);
 console.log("local k="+k,"visible="+rankPlain(controls));
 test(k);
}
