// 2873: exact original retained P8 six-role atlas and local seven-window checks.
// Node 20+ (stdlib only). No floating scout or nearest-angle test.
const assert=require("node:assert/strict");
const CASE=process.argv[2];
const cases=[
 {a:[1,3,5],h:2,w:["A","VV","A","V","A","V"]},
 {a:[1,3,5],h:4,w:["A","V","A","VV","A","V"]},
 {a:[1,3,6],h:4,w:["A","V","A","VA","V","A"]},
 {a:[1,3,6],h:5,w:["A","V","A","V","AV","A"]},
 {a:[1,3,6],h:0,w:["A","V","A","A","V","A"]},
 {a:[1,3,6],h:0,w:["A","V","A","V","V","A"]}
];
const win={
 win13:{a:[1,3],h:0,w:["A","V","A","V","A"]},
 win15:{a:[1,5],h:0,w:["A","V","A","V","A"]},
 win24:{a:[2,4],h:0,w:["V","A","V","A","V"]}
};
const info=/^[0-5]$/.test(CASE)?cases[Number(CASE)]:win[CASE];
assert(info);const SITES=info.a,HID=info.h,WOR=info.w,T=WOR.length+2;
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

function chart(box){
 const [D,x0]=box, sig=sub(D,U),D2=sq(D),P=sub(D2,U);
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
 const cosV=sub(U,times(sq(v),2)),sinV=times(mul(v,u),2);
 const rotate=(z,C,Sg)=>[sub(mul(z[0],C),mul(z[1],Sg)),add(mul(z[0],Sg),mul(z[1],C))];

 const exp=(ch)=>ch==="A"?[cosA,sinA]:[cosV,sinV];
 const turns=WOR.map(z=>[...z].reduce((v,c)=>rotate(v,...exp(c)),[U,[0,0]]));
 const C3=rt(clip(times(add(U,turns[2][0]),1,2),[0,S]));
 const S3=rt(clip(times(sub(U,turns[2][0]),1,2),[0,S]));
 const edge=Array(T-1);edge[2]=[C3,neg(S3)];edge[3]=[C3,S3];
 for(let j=4;j<=T-2;j++)edge[j]=rotate(edge[j-1],...turns[j-1]);
 for(let j=1;j>=0;j--)edge[j]=rotate(edge[j+1],turns[j][0],neg(turns[j][1]));
 const psiC=sub(div(times(U,2),D2),U),psiS=div(times(rt(P),2),D2);
 const left=rotate([edge[0][0],neg(edge[0][1])],psiC,psiS),right=rotate(edge[T-2],psiC,psiS);
 if(-left[0][1]>right[0][1])return 2;
 const Pts=Array(T);Pts[3]=[[0,0],[0,0]];
 const vv=j=>edge[j].map(z=>times(mul(z,D),j%2?1:-1));
 for(let j=3;j<=T-2;j++)Pts[j+1]=vp(Pts[j],vv(j));
 for(let j=2;j>=0;j--)Pts[j]=vm(Pts[j+1],vv(j));
 const YY=SITES.map(j=>vp(Pts[j],rotate(edge[j-1],c,s).map(z=>times(mul(z,m),j%2?1:-1))));
 const HH=HID?[vp(Pts[HID],rotate(edge[HID-1],...exp(WOR[HID-1][0])).map(z=>times(mul(z,D),HID%2?1:-1)))]:[];
 const anchors=[...Pts,...HH,...YY],firstSeam=T+HH.length;
 const w=sub(rt(sub(D2,num(1,4))),times(rt(num(3)),1,2));
 const w2=sq(positive(w))[0],m2=sq(m)[0],iso=[m2,S],act=[w2,S];
 const base=[sq(m),U,D2,sq(x),sq(L)];
 for(let i=0;i<anchors.length;i++)for(let j=i+1;j<anchors.length;j++){
  if(j<T&&j===i+1||HID&&j===T&&i===HID)continue;
  if(j>=firstSeam&&i<T&&Math.abs(i-SITES[j-firstSeam])<=1)continue;
  const sibling=HID&&j===T&&(HID===1&&i===0||HID===T-2&&i===T-1);
  const R=clip(dd(anchors[i],anchors[j]),i>=firstSeam||sibling?iso:act);
  if(bad(R))return 1;base.push(R);
 }
 return rank(base)>=11?3:0;
}
function run(){
 const vals=[0,0,0,0],init=(a,b,c,d)=>[num(a,b)[0],num(c,d)[1]];
 const stack=[[[init(16,15,7,6),init(3,40,9,20)],0]];
 let nodes=0,depth=0,open=0;
 while(stack.length){
  const [B,d]=stack.pop();nodes++;depth=Math.max(depth,d);
  const k=chart(B);if(k){vals[k]++;continue;}
  let w=0,j=-1;
  for(let i=0;i<2;i++){
   const z=(B[i][1]-B[i][0])*[7,3,1][i];if(z>w){w=z;j=i;}
  }
  if(j<0||B[j][1]-B[j][0]<2||d===54){
    open++;if(open<=3)console.log("open",B,d);continue;
  }
  const l=B[j][0],h=B[j][1],m=dc(l+h,2),A=B.slice(),Z=B.slice();
  A[j]=[l,m];Z[j]=[m,h];stack.push([A,d+1],[Z,d+1]);
 }
 assert(2*(open+vals.reduce((a,b)=>a+b))-1===nodes);
 console.log(JSON.stringify({CASE,SITES,nodes,depth,metric:vals[1],angle:vals[2],ranks:vals[3],open}));
 assert(open===0);
}
run();
