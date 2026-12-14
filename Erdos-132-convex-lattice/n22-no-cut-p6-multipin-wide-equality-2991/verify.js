// 2991: original retained P6 true no-cut equality boards.
// Directed primitives and ordinary-vacancy wrapper use exact public 2913.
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
const endpoints=[0,1,4,5];
const flip=[1,-1];

function rankBad(list,m2) {
 const ceiling=times(m2,37321,10000)[1];
 // A true second-smallest squared label <= ceiling is required.
 return rankPlain(list)>=11 || rankPlain(list.filter(v=>v[0]>ceiling))>=9;
}

function home([D],form) {
 const z=[pt(0),pt(0)], d2=sq(D), x=rt(mul(D,sub(D,U))), a=div(x,times(D,2)), c=rt(sub(U,sq(a)));
 const ah=[c,a], E=[[U,pt(0)]];
 const cm=(u,v)=>[sub(mul(u[0],v[0]),mul(u[1],v[1])),add(mul(u[0],v[1]),mul(u[1],v[0]))];
 const vc=(v,s)=>[mul(v[0],s),mul(v[1],s)];
 const va=(u,v)=>[add(u[0],v[0]),add(u[1],v[1])];
 for(let j=1;j<=10;j++)E.push(cm(E.at(-1),ah));
 const rs=times(sq(x),1,4);
 const m=clip(sub(rt(sub(d2,rs)),rt(sub(U,rs))),lohi(1,13,1,5));if(bad(m))return null;
 const m2=sq(m), w2=sq(sub(rt(sub(d2,num(1,4))),times(rt(num(3)),1,2)));
 const ts=form==="terminal"?[1,1,1,1]:[1,2,1,1];
 const selected=form==="terminal"?[1,4]:[1,3,4];
 // Orient alternating true path edges. E is indexed by multiples of alpha/2.
 const P=[z], bearing=[0], peaks=[];
 for(let j=0;j<5;j++){
  P.push(va(P[j],vc(E[bearing[j]],times(D,j%2?-1:1))));
  if(j<4){peaks[j+1]=bearing[j]+ts[j];bearing[j+1]=bearing[j]+2*ts[j];}
 }
 // Hidden role is the actual midpoint spoke at original pivot 2.
 const A=form==="hidden"?P.concat([va(P[2],vc(E[peaks[2]],D))]):P;
 const nodes=A.concat(selected.map(j=>va(P[j],vc(E[peaks[j]],times(m,j%2?-1:1)))));
 const active=A.length, ranks=[m2,d2,U,sq(x)];
 for(let j=0;j<nodes.length;j++)for(let k=0;k<j;k++){
   if((j<6&&j-k===1)||(j===6&&active===7&&k===2))continue;
   if(j>=active&&[selected[j-active]-1,selected[j-active],selected[j-active]+1].includes(k))continue;
   // Remaining active-active and active-seam pairs cannot have the sole short label.
   const lo=k<active?w2[0]:m2[0];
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
 const H=P[[1,0,5,4][code>>1]];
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
 // Middle coordinate is fixed: x=sqrt(D*(D-1)) is not an independent variable.
 const stack=[[[lohi(16,15,28,25),[0,0],[-S,S]],0,255]];
 const attempts=Array(8).fill(0);
 let boxes=0,depth=0,geometry=0,palette=0,witness=0;
 while(stack.length) {
  const [B,d,flags]=stack.pop();boxes++;depth=Math.max(depth,d);
  const base=home(B,form);
  if(!base){geometry++;continue;}
  if(rankBad(base.ranks,base.m2)){palette++;continue;}
  let next=0;
  for(let j=0;j<8;j++)if(flags&(1<<j)){
    attempts[j]++;
    if(survived(B,j,base))next|=1<<j;
  }
  if(!next){witness++;continue;}
  let width=0,key=-1;
  for(let j=0;j<3;j++){
   const size=(B[j][1]-B[j][0])*[8,0,1][j];
   if(size>width){width=size;key=j;}
  }
  if(d>=64||key<0||B[key][1]-B[key][0]<2)
    throw Error(JSON.stringify({form,d,next,B}));
  const [low,high]=B[key],mid=dc(low+high,2),a=B.slice(),b=B.slice();
  a[key]=[low,mid];b[key]=[mid,high];
  stack.push([a,d+1,next],[b,d+1,next]);
 }
 assert.equal(2*(geometry+palette+witness)-1,boxes);
 assert(attempts.every(x=>x>0));
 console.log(JSON.stringify({form,boxes,depth,geometry,palette,witness,attempts,open:0}));
}




for(const f of ["terminal","hidden"])run(f);
