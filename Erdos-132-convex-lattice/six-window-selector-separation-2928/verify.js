// 2928. Directed integer primitives adapted from 2858 via 2919 (sources.md).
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


function rankBad(list,m2) {
 const ceiling=times(m2,37321,10000)[1];
 // A true second-smallest squared label <= ceiling is required.
 return rankPlain(list)>=11 || rankPlain(list.filter(v=>v[0]>ceiling))>=9;
}


function gap(d2,p,twiceD,chords){
 let sa=pt(0),ca=U;
 for(const t of chords){
   const s=div(t,twiceD),c=rt(sub(U,sq(s)));
   const x=add(mul(s,ca),mul(c,sa));
   ca=sub(mul(c,ca),mul(s,sa));sa=x;
 }
 const hi=times(mul(d2,sub(U,sa)),1,2);
 return hi[1]>=p[0];
}

function home(B,mode){
 const [D,X]=B,TwoD=times(D,2),d2=sq(D),ds=mul(D,sub(D,U)),p=sub(d2,U);
 const x=clip(X,[num(1,13)[0],2*S-D[0]]);
 if(bad(x))return null;
 const a=div(x,TwoD),c=rt(sub(U,sq(a))),r=times(sq(x),1,4);
 const m=clip(sub(rt(sub(d2,r)),rt(sub(U,r))),lohi(1,13,1,5));
 if(bad(m))return null;
 const m2=sq(m),w=sub(rt(sub(d2,num(1,4))),times(rt(num(3)),1,2)),w2=sq(w);
 const span=[w[0],2*S-D[0]];
 if(x[1]<w[0])return null;
 let sel=[],t=[];
 if(typeof mode==="string"){
  // x: designated selector; o: unrestricted, including any extra selectors.
  for(let i=0,d=2;i<4;i++){
   if(mode[i]==="x"){sel.push(i+1);t.push(x);}
   else t.push(clip(B[d++],span));
  }
 }else{
  // Bare all-switches row with a single selector.
  const V=clip(add(a,div(p,mul(TwoD,x))),[0,S]); if(bad(V))return null;
  const W=rt(sub(U,sq(V)));
  const sv=sub(mul(V,c),mul(W,a)),cv=add(mul(W,c),mul(V,a));
  const hb=clip(times(sub(U,cv),1,2),[0,S]); if(bad(hb))return null;
  const sb=clip(rt(hb),div(sv,rt(times(add(U,cv),2)))); if(bad(sb))return null;
  const L=clip(mul(TwoD,sb),[Math.max(w[0],div(ds,x)[0]),span[1]]);
  if(bad(L))return null;
  t=mode===1?[x,L,x,L]:[L,x,L,x];sel=[mode];
 }
 if(t.some(bad))return null;
 for(let i of [0,1,2,1,0]){
  t[i+1]=clip(t[i+1],[div(ds,t[i])[0],span[1]]);
  if(bad(t[i+1]))return null;
  t[i]=clip(t[i],[div(ds,t[i+1])[0],span[1]]);
  if(bad(t[i]))return null;
 }
 if(!gap(d2,p,TwoD,t))return null;
 function flank(u,v,sign){
  const s=div(u,TwoD),c=rt(sub(U,sq(s))),a=div(v,TwoD),b=rt(sub(U,sq(a)));
  const sn2=times(mul(a,b),2),cs2=sub(U,times(sq(a),2));
  const sn=add(mul(s,cs2),mul(c,sn2)),cs=sub(mul(c,cs2),mul(s,sn2));
  const M=[mul(D,cs2),neg(mul(D,sn2))];
  const P=[mul(u,sn),mul(u,cs)];
  const Y=[sub(M[0],mul(m,cs)),add(M[1],mul(m,sn))];
  const Z=[mul(m,b),neg(mul(m,a))];
  return [P,M,Y,Z].map(q=>sign>0?q:[sub(D,q[0]),q[1]]);
 }
 const [P0,P1,Y1,Y2]=flank(t[0],t[1],1),[P5,P4,Y4,Y3]=flank(t[3],t[2],-1);
 const P=[P0,P1,[pt(0),pt(0)],[D,pt(0)],P4,P5],Y=[null,Y1,Y2,Y3,Y4];
 const nodes=P.concat(sel.map(i=>Y[i])),ranks=[m2,d2,U,...t.map(sq)];
 for(let j=0;j<nodes.length;j++)for(let i=0;i<j;i++){
   if(j<6&&j-i<=2)continue;
   if(i<6&&j>=6&&Math.abs(sel[j-6]-i)<=1)continue;
   const l=clip(dd(nodes[j],nodes[i]),[i<6?w2[0]:m2[0],S]);
   if(bad(l))return null;
   ranks.push(l);
 }
 return {t,sel,P,nodes,m2,w2,ranks,D,m,form:mode,active:6,alphaHalfSin:a,alphaHalfCos:c};
}

function outside(q){
 const {D,m2,ranks,nodes,w2}=q,d2=sq(D);
 const low=times(m2,37321,10000)[1];
 let picks=[],high=[];
 const sorted=ranks.slice().sort((a,b)=>a[1]-b[1]);
 for(const t of sorted){
   if(!picks.length||picks.at(-1)[1]<t[0])picks.push(t);
   if(t[0]>low&&(!high.length||high.at(-1)[1]<t[0]))high.push(t);
 }
 let P;
 if(picks.length===10)P=picks;
 else if(high.length===8)P=[m2,[w2[0],low],...high];
 else return true;

 P[0]=m2;P[8]=U;P[9]=d2;
 const vals=P.slice(1,9).map(t=>clip(t,[w2[0],S]));
 if(vals.some(bad))return false;
 const A=[];
 for(const p of vals)for(const r of vals){
   const x=div(add(d2,sub(p,r)),times(D,2));
   const h=clip(sub(p,sq(x)),sub(r,sq(sub(D,x))));
   if(bad(h)||h[1]<0)continue;
   const y=rt(h);
   for(const v of [y,neg(y)]){
    let ok=true;const T=[x,v];
    for(const i of [0,5,1,4,6,7]){
      if(i>=nodes.length)continue;
      const f=dd(T,nodes[i]);
      if(!vals.some(a=>ph(a,f))){ok=false;break;}
    }
    if(!ok)continue;
    A.push(T);
    if(A.some(B=>ph(dd(T,B),d2)))return true;
   }
 }
 return false;
}

function partner(z,i){
 const {P,nodes,active,ranks,m2,w2,D,m,alphaHalfSin:a,alphaHalfCos:c}=z;
 const options=[];
 const X=P[i];
 for(const r of [i-1,i+1])if(r>=0&&r<=5){
  const B=P[r];
  const dx=div(sub(B[0],X[0]),D),dy=div(sub(B[1],X[1]),D);
  for(const sign of [-1,1]){
   const Y=[add(X[0],mul(m,sub(mul(c,dx),times(mul(a,dy),sign)))),
            add(X[1],mul(m,add(mul(c,dy),times(mul(a,dx),sign))))];
   const L=[];let ok=true;
   for(let j=0;j<nodes.length;j++)if(j!==i&&nodes[j]!==B){
     const e=clip(dd(Y,nodes[j]),[j<active?w2[0]:m2[0],S]);
     if(bad(e)){ok=false;break;}
     L.push(e);
   }
   if(ok&&!rankBad(ranks.concat(L),m2))options.push([Y,L]);
  }
 }
 return options;
}
function possibility(z){
 const [i,j]=z.form===1?[2,4]:[1,3],a=partner(z,i),b=partner(z,j);
 for(const [A,L] of a)for(const [B,M] of b){
  const e=clip(dd(A,B),[z.m2[0],S]);
  if(!bad(e)&&!rankBad(z.ranks.concat(L,M,[e]),z.m2))return true;
 }
 return false;
}
function test(mode){
 const single=typeof mode==="number",state=[lohi(16,15,7,6),lohi(1,13,14,15)];
 if(!single)state.push(lohi(1,13,14,15),lohi(1,13,14,15));
 let stack=[[state,0]],boxes=0,depth=0,geo=0,rank=0,wit=0;
 while(stack.length){
  const [B,d]=stack.pop();boxes++;depth=Math.max(depth,d);
  const q=home(B,mode);
  if(!q){geo++;continue;}
  if(rankBad(q.ranks,q.m2)){rank++;continue;}
  if(single?!possibility(q):(d>=22&&d%4===2&&!outside(q))){wit++;continue;}
  let i=-1,width=0;
  for(let j=0;j<B.length;j++){
   const w=(B[j][1]-B[j][0])*(j===0?(single?4:3):1);if(w>width){i=j;width=w;}
  }
  assert(d<80&&i>=0&&B[i][1]-B[i][0]>=2,"unresolved box");
  const l=B.slice(),r=B.slice(),mid=dc(B[i][0]+B[i][1],2);
  l[i]=[B[i][0],mid];r[i]=[mid,B[i][1]];
  stack.push([l,d+1],[r,d+1]);
 }
 assert.equal(2*(geo+rank+wit)-1,boxes);
 console.log("mode="+mode,"boxes="+boxes,"depth="+depth,"geometry="+geo,"rank="+rank,"witness="+wit,"open=0");
}
const modes=["xxoo","xoxo","xoox","oxxo",1,2];
function witnessControl(){
 const D=num(11,10),d2=sq(D),w2=sq(num(12,100)),m2=sq(num(1,10));
 const nodes=[2,3,0,10,4,6,7,8].map(i=>[times(D,i,10),pt(0)]);
 const ranks=[m2,num(3,100),num(6,100),...[0,1,2,3,5].map(i=>times(d2,25+i*i,100)),U,d2];
 const q={D,m2,ranks,nodes,w2};
 assert.equal(rankPlain(ranks),10);assert(outside(q));
 const weak=[m2,num(3,100),...[6,8,10,12,14,16].map(i=>num(i,100)),U,d2];
 assert.equal(rankPlain(weak),10);assert(!outside({...q,ranks:weak}));
 const partial=ranks.slice(0,1).concat(ranks.slice(2));
 assert.equal(rankPlain(partial),9);assert(outside({...q,ranks:partial}));
}
function localChecks(){
 const D=num(27,25),x=num(33,100),u=num(35,100),v=num(37,100);
 for(const mode of modes){
  const q=home([D,x,u,v],mode);assert(q);
  for(let i=0;i<5;i++)assert(ph(dd(q.P[i],q.P[i+1]),sq(D)));
  for(let i=0;i<4;i++)assert(ph(dd(q.P[i],q.P[i+2]),sq(q.t[i])));
  for(const [j,i] of q.sel.entries()){
   const Y=q.nodes[j+6];
   assert(ph(dd(Y,q.P[i]),q.m2));
   assert(ph(dd(Y,q.P[i-1]),U));assert(ph(dd(Y,q.P[i+1]),U));
  }
  if(typeof mode==="number")for(let i=0;i<3;i++)assert(ph(dd(q.P[i],q.P[i+3]),U));
 }
 witnessControl();console.log("six local profiles and saturation controls passed");
}
localChecks();
for(const mode of modes)test(mode);
