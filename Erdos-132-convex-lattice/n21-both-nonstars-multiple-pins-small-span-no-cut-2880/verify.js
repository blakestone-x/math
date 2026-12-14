// 2880: exact four-role atlas for strict-span two-nonstar forests without cuts.
// Node 20+ (stdlib only). No floating scout or nearest-angle test.
const assert=require("node:assert/strict");
const CASE=process.argv[2],shape=({a:"AV",c:"AVA",d:"VAV",e:"AVA"})[CASE];assert(shape);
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
const positive=(x)=>clip(x,[0,S]);
const ph=(a,b)=>a[0]<=b[1]&&b[0]<=a[1];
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

function chart(box){
 const [D,x0,absc,cos0]=box, sig=sub(D,U),D2=sq(D),P=sub(D2,U);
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

 const cv=sub(U,times(sq(v),2)),sv=times(mul(v,u),2);
 const rotate=([x,y],C,Sg)=>[sub(mul(x,C),mul(y,Sg)),add(mul(y,C),mul(x,Sg))];
 const angles=[...shape].map(z=>z==="A"?[cosA,sinA]:[cv,sv]);
 const ext=angles.reduce((v,a)=>rotate(v,...a),[U,[0,0]]);
 const psiC=sub(div(times(U,2),D2),U),psiS=div(times(rt(P),2),D2);
 const start=rotate([ct,st],psiC,psiS),far=rotate(start,...ext);
 const AA=[mul(x,si),mul(x,co)],B=[mul(D,u),neg(times(L,1,2))],C=[pt(0),pt(0)],E=[B[0],neg(B[1])],F=[AA[0],neg(AA[1])];
 const Y=[sub(B[0],mul(m,co)),add(B[1],mul(m,si))],Z=[Y[0],neg(Y[1])], anchors=[AA,B,C,E,F,Y,Z];
 const w=sub(rt(sub(D2,num(1,4))),times(rt(num(3)),1,2));
 const w2=sq(positive(w))[0],m2=sq(m)[0],act=[w2,S],iso=[m2,S];
 const base=[sq(m),U,D2,sq(x),sq(L)];
 for(let i=0;i<anchors.length;i++)for(let j=i+1;j<anchors.length;j++){
  if(j<5&&j===i+1||j===5&&[0,1,2].includes(i)||j===6&&[2,3,4].includes(i))continue;
  const k=clip(dd(anchors[i],anchors[j]),i>=5?iso:act);
  if(bad(k))return 1;base.push(k);
 }
 if(rank(base)>=11)return 3;
 const halfY=rt(clip(sub(U,sq(absc)),[0,S]));
 let why=1;
 for(const [K,left] of [[AA,true],[B,true],[E,false],[F,false]]){
  const uc=clip(cos0,left?[-start[0][1],far[0][1]]:[-far[0][1],start[0][1]]);
  if(bad(uc)){why=2;continue;}
  const us0=clip(sub(U,sq(uc)),[0,S]);if(bad(us0))continue;
  const us=rt(us0),norm=[uc,us],dx=mul(D,uc),dy=mul(D,us);
  const sweep=left?-1:1, dirs=[norm];
  for(const [C,SS] of angles)dirs.push(rotate(dirs.at(-1),C,times(SS,sweep)));
  const tx=clip(add(K[0],absc),[-S,S]);if(bad(tx))continue;
  for(const yy of [neg(halfY),halfY])for(const ts of [-1,1]){
   const ty=clip(add(K[1],yy),ts===1?[0,S]:[-S,0]);if(bad(ty))continue;
   const Q=[clip(sub(tx,times(dx,ts)),[-S,S]),clip(sub(ty,times(dy,ts)),ts===1?[-S,0]:[0,S])];
   if(Q.some(bad))continue;
   const T0=[tx,ty],A0=ts===1?Q:T0,A1=ts===1?T0:Q;
   for(const sc of [-1,1]){
     const points=sc===1?[A0,A1]:[A1,A0];
     for(let j=1;j<dirs.length;j++)points.push(vp(points[j],dirs[j].map(z=>times(mul(z,D),j%2?-sc:sc))));
     const root=base.slice();let ok=true;
     for(let i=0;i<points.length;i++){
      const Q0=points[i];
      for(const G of anchors){const z=G===K&&Q0===T0?U:clip(dd(Q0,G),act);if(bad(z)){ok=false;break;}root.push(z);}
      if(!ok)break;
      for(let j=0;j+1<i;j++){const z=clip(dd(Q0,points[j]),act);if(bad(z)){ok=false;break;}root.push(z);}
      if(!ok)break;
     }
     if(!ok)continue;
     if(rank(root)>=11){why=3;continue;}
     for(let j=1;j<points.length-1;j++)if(shape[j-1]==="A"&&(CASE!=="e"||j===1)){
      const bis=rotate(dirs[j-1],c,times(s,sweep)),offset=bis.map(z=>times(mul(z,m),j%2?-sc:sc));
      const seam=vp(points[j],offset);
      for(let k=0;k<points.length;k++)if(Math.abs(k-j)>1){const p=clip(dd(seam,points[k]),act);if(bad(p)){ok=false;break;}root.push(p);}
      if(!ok)break;
      for(let k=0;k<anchors.length;k++){const p=clip(dd(seam,anchors[k]),k<5?act:iso);if(bad(p)){ok=false;break;}root.push(p);}
      if(!ok)break;
     }
     if(!ok)continue;
     if(rank(root)>=11){why=3;continue;}
     return 0;
   }
  }
 }
 return why;
}
const depthMax=40,limit=1500000;
let nodes=0,open=0,depth=0;const vals=[0,0,0,0];
const stack=[[[[num(106731,100000)[0],num(7,6)[1]],[num(3,40)[0],num(9,20)[1]],[-S,S],[-S,S]],0]];
while(stack.length){
 const [x,d]=stack.pop();nodes++;depth=Math.max(depth,d);
 const r=chart(x);if(r){vals[r]++;continue;}
 let w=-1,j=-1;for(let k=0;k<4;k++){const y=(x[k][1]-x[k][0])*[7,3,1,1][k];if(y>w){w=y;j=k;}}
 if(d>=depthMax||x[j][1]-x[j][0]<2||nodes>limit){open++;if(open<=2)console.log("open",x,d);continue;}
 const [l,h]=x[j],m=dc(l+h,2),A=x.slice(),B=x.slice();A[j]=[l,m];B[j]=[m,h];stack.push([A,d+1],[B,d+1]);
}
assert.equal(2*(open+vals.reduce((a,b)=>a+b,0))-1,nodes);
console.log(JSON.stringify({CASE,nodes,depth,open,vals}));
assert.equal(open,0);
