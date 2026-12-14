// 2996 original retained P7, no cuts, two pins, strict-wide selected span.
// Directed closed primitives from exact public 2913.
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
const endpoints=[0,1];
const flip=[1,-1];

function rankBad(list,m2) {
 const ceiling=times(m2,37321,10000)[1];
 // A true second-smallest squared label <= ceiling is required.
 return rankPlain(list)>=11 || rankPlain(list.filter(v=>v[0]>ceiling))>=9;
}

const CM=(u,v)=>[sub(mul(u[0],v[0]),mul(u[1],v[1])),add(mul(u[0],v[1]),mul(u[1],v[0]))];
const CP=(u,v)=>CM(u,[v[0],neg(v[1])]);
const vc=(v,s)=>[mul(v[0],s),mul(v[1],s)];
const va=(u,v)=>[add(u[0],v[0]),add(u[1],v[1])];
const cd2={
 odd:[[0,1,0,1,0],[1,5],[]],
 even:[[1,0,1,0,1],[2,4],[]],
 triple:[[0,0,1,0,1],[1,2,4],[]],
 triple1:[[0,0,1,0,1],[1,2,4],[[1,0]]],
 doubles:[[0,0,1,0,0],[1,2,4,5],[]],
 doubles1:[[0,0,1,0,0],[1,2,4,5],[[1,0]]],
 doubles5:[[0,0,1,0,0],[1,2,4,5],[[5,1]]],
 doubles15:[[0,0,1,0,0],[1,2,4,5],[[1,0],[5,1]]],
};
function home([D,x0],form) {
 const d2=sq(D),p=sub(d2,U),ds=mul(D,sub(D,U));
 const x=clip(x0,[rt(ds)[0],2*S-D[0]]);if(bad(x))return null;
 const a=div(x,times(D,2)),c=rt(sub(U,sq(a)));
 const V=clip(add(a,div(p,times(mul(D,x),2))),[0,S]);if(bad(V))return null;
 const W=rt(sub(U,sq(V)));
 const sv=sub(mul(V,c),mul(W,a)),cv=add(mul(W,c),mul(V,a));
 const hb=clip(times(sub(U,cv),1,2),[0,S]); if(bad(hb))return null;
 const sb=clip(rt(hb),div(sv,rt(times(add(U,cv),2)))); if(bad(sb))return null;
 const L=clip(mul(times(D,2),sb),[div(ds,x)[0],x[1]]);if(bad(L))return null;
 const b=div(L,times(D,2)),d=rt(sub(U,sq(b))),A=[c,a],B=[d,b];
 const r=times(sq(x),1,4),m=clip(sub(rt(sub(d2,r)),rt(sub(U,r))),lohi(1,13,1,5));
 if(bad(m))return null;
 const m2=sq(m),w2=sq(sub(rt(sub(d2,num(1,4))),times(rt(num(3)),1,2)));
 const shape=cd2[form],ts=shape[0],sel=shape[1],hidden=shape[2],half=[A,B],full=[CM(A,A),CM(B,B)];
 const P=[[pt(0),pt(0)]],prev=[],peaks=[];let dir=[U,pt(0)];
 for(let j=0;j<6;j++){
   P.push(va(P[j],vc(dir,times(D,j%2?-1:1))));
   if(j<5){prev[j+1]=dir;peaks[j+1]=CM(dir,half[ts[j]]);dir=CM(dir,full[ts[j]]);}
 }
 // Original two exterior jumps each cost >=2 psi, hence sum(home turns)<=pi-4 psi.
 const C2=sub(div(times(U,2),d2),U),C4=sub(times(sq(C2),2),U);
 if(dir[0][1]<-C4[1]||dir[1][1]<0)return null;
 // A terminal omission meets its bordering marked original switch with atom v.
 const Act=P.concat(hidden.map(([j,mode])=>va(P[j],vc(CM(prev[j],mode?full[1]:CP(full[0],full[1])),times(D,j%2?-1:1)))));
 const nodes=Act.concat(sel.map(j=>va(P[j],vc(peaks[j],times(m,j%2?-1:1)))));
 const active=Act.length, ranks=[m2,d2,U,sq(x),sq(L)];
 for(let j=0;j<nodes.length;j++)for(let k=0;k<j;k++){
   if((j<7&&j-k===1)||(j>=7&&j<active&&k===hidden[j-7][0]))continue;
   if(j>=active&&[sel[j-active]-1,sel[j-active],sel[j-active]+1].includes(k))continue;
   const sib=j>=7&&j<active&&k===(hidden[j-7][0]===1?0:6);
   const lo=k<active&&!sib?w2[0]:m2[0];
   const e=clip(dd(nodes[j],nodes[k]),[lo,S]);if(bad(e))return null;
   ranks.push(e);
 }
 return {P,nodes,active,ranks,m2,w2};
}

function survived(B,code,base) {
 const {P,nodes,active,ranks,m2,w2}=base;
 const K=P[endpoints[code>>1]],xi=B[2],height=times(rt(sub(U,sq(xi))),flip[code&1]);
 const T=[add(K[0],xi),add(K[1],height)];
 const list=ranks.slice();
 for(let j=0;j<nodes.length;j++)if(nodes[j]!==K){
   const e=clip(dd(T,nodes[j]),[w2[0],S]);
   if(bad(e))return false;
   list.push(e);
 }
 if(rankBad(list,m2))return false;
 const H=P[[1,0][code>>1]];
 const ht=clip(dd(H,T),[w2[0],S]);
 const a=rt(sub(div(U,ht),num(1,4)));
 for(const sign of [-1,1]){
   const O=[sub(times(add(H[0],T[0]),1,2),times(mul(a,sub(T[1],H[1])),sign)),add(times(add(H[1],T[1]),1,2),times(mul(a,sub(T[0],H[0])),sign))];
   const L=list.slice();let ok=true;
   for(let j=0;j<nodes.length;j++)if(nodes[j]!==H){
     const e=clip(dd(O,nodes[j]),[j<active?w2[0]:m2[0],S]);
     if(bad(e)){ok=false;break;}
     L.push(e);
   }
   if(ok&&!rankBad(L,m2))return true;
 }
 return false;
}

function run(form) {
 const stack=[[[lohi(16,15,11,10),lohi(1,4,14,15),[-S,S]],0,15]];
 const attempts=Array(4).fill(0);
 let boxes=0,depth=0,geometry=0,palette=0,witness=0;
 while(stack.length) {
  const [B,d,flags]=stack.pop();boxes++;depth=Math.max(depth,d);
  const base=home(B,form);
  if(!base){geometry++;continue;}
  if(rankBad(base.ranks,base.m2)){palette++;continue;}
  let next=0;
  for(let j=0;j<4;j++)if(flags&(1<<j)){
    attempts[j]++;
    if(survived(B,j,base))next|=1<<j;
  }
  if(!next){witness++;continue;}
  let width=0,key=-1;
  for(let j=0;j<3;j++){
   const size=(B[j][1]-B[j][0])*[7,3,1][j];
   if(size>width){width=size;key=j;}
  }
  if(d>=48||boxes>=250000||key<0||B[key][1]-B[key][0]<2)
    throw Error(JSON.stringify({form,d,next,B}));
  const [low,high]=B[key],mid=dc(low+high,2),a=B.slice(),b=B.slice();
  a[key]=[low,mid];b[key]=[mid,high];
  stack.push([a,d+1,next],[b,d+1,next]);
 }
 assert.equal(2*(geometry+palette+witness)-1,boxes);
 assert(attempts.every(x=>x>0));
 console.log(JSON.stringify({form,boxes,depth,geometry,palette,witness,attempts,open:0}));
}




const mode=process.argv[2];
assert(Object.hasOwn(cd2,mode));
run(mode);
