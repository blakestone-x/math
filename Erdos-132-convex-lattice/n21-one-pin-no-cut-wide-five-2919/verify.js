// 2919. Directed integer primitives and witness test adapted from 2858 and 2913 (see sources.md).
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
const endpoints=[0,1,3,4];
const flip=[1,-1];

function rankBad(list,m2) {
 const ceiling=times(m2,37321,10000)[1];
 // A true second-smallest squared label <= ceiling is required.
 return rankPlain(list)>=11 || rankPlain(list.filter(v=>v[0]>ceiling))>=9;
}

function home([D,z],form){
 const TwoD=times(D,2),d2=sq(D),ds=mul(D,sub(D,U)),p=sub(d2,U),sigmaX=rt(ds);
 const x=form==="last"||form==="nolegs"?sigmaX:clip(z,[sigmaX[0],2*S-D[0]]);
 if(bad(x))return null;
 const a=div(x,TwoD),c=rt(sub(U,sq(a))),r=times(sq(x),1,4);
 const m=clip(sub(rt(sub(d2,r)),rt(sub(U,r))),lohi(1,13,1,5));
 if(bad(m))return null;
 const m2=sq(m),w2=sq(sub(rt(sub(d2,num(1,4))),times(rt(num(3)),1,2)));
 const span=[m[0],2*S-D[0]];
 function mate(t){
  const y=clip(t,span);
  if(bad(y))return null;
  const s=div(y,TwoD),n=rt(sub(U,sq(s)));
  const V=clip(add(s,div(p,mul(TwoD,y))),[0,S]); if(bad(V))return null;
  const W=rt(sub(U,sq(V)));
  const sv=sub(mul(V,n),mul(W,s)),cv=add(mul(W,n),mul(V,s));
  const hb=clip(times(sub(U,cv),1,2),[0,S]); if(bad(hb))return null;
  const sb=clip(rt(hb),div(sv,rt(times(add(U,cv),2)))); if(bad(sb))return null;
  const L=clip(mul(TwoD,sb),[Math.max(m[0],div(ds,y)[0]),span[1]]);
  if(bad(L))return null;
  return {L,sv,cv};
 }
 let target=null;let t1=x,t2=x,t3=x,sel=[1,2,3];
 if(form==="last"){
   t3=clip(z,[sigmaX[0],span[1]]);sel=[1,2];
 } else if(form!=="all"&&form!=="nolegs"){
   const beta=mate(x); if(!beta)return null;
   switch(form){
    case "first": t2=beta.L;sel=[1];break;
    case "mid": t1=t3=beta.L;sel=[2];break;
    case "twot": t2=beta.L;sel=[1,3];break;
    case "twosplit": t2=mul(TwoD,beta.sv);sel=[1,3];break;
    case "twoah": case "twoa": t3=beta.L;sel=[1,2];break;
    case "twoasplit":{
      target=beta;
      const b=div(beta.L,TwoD),d=rt(sub(U,sq(b)));
      const omega=mul(TwoD,sub(mul(a,d),mul(c,b)));
      const third=mate(omega); if(!third)return null;
      t3=third.L;sel=[1,2];break;
    }
    default:throw Error("bad mode");
   }
 }
 t1=clip(t1,span);t2=clip(t2,span);t3=clip(t3,span);
 if([t1,t2,t3].some(bad))return null;
 const v=div(t2,TwoD),e=rt(sub(U,sq(v)));
 function pair(t,sign){
   const s=div(t,TwoD),d=rt(sub(U,sq(s)));
   const sn=add(mul(s,e),mul(d,v)),cs=sub(mul(d,e),mul(s,v));
   const q=mul(D,e),b=times(t2,-sign,2);
   return [[mul(t,sn),times(mul(t,cs),sign)],[q,b],[sub(q,mul(m,cs)),add(b,times(mul(m,sn),sign))]];
 }
 const [A,B,Y]=pair(t1,1),[F,E,Z]=pair(t3,-1);
 const P=[A,B,[pt(0),pt(0)],E,F];
 let active=P;
 if(form==="twoah"){
  const j=1;
  const G=P[j],delta=t3,sp=div(delta,TwoD),cp=rt(sub(U,sq(sp)));
  const ct=sub(U,times(sq(sp),2)),st=times(mul(sp,cp),-2);
  const X=[add(sub(G[0],mul(ct,G[0])),mul(st,G[1])),sub(sub(G[1],mul(ct,G[1])),mul(st,G[0]))];
  active=active.concat([X]);
 }
 if(form==='twosplit')active=active.concat([[D,pt(0)]]);
 if(target)active=active.concat([[mul(D,add(mul(e,target.cv),mul(v,target.sv))),mul(D,sub(mul(e,target.sv),mul(v,target.cv)))]]);
 const nodes=active.concat(sel.map(i=>[null,Y,[m,pt(0)],Z][i]));
 const ranks=[m2,d2,U,sq(t1),sq(t2),sq(t3)];
 for(let j=0;j<nodes.length;j++)for(let k=0;k<j;k++){
  if(j<5&&j-k===1||j===5&&k===(form==="twoah"?1:2)&&active.length===6)continue;
  const e=clip(dd(nodes[j],nodes[k]),[m2[0],S]);if(bad(e))return null;
  ranks.push(e);
 }
 return {P,nodes,sel,active:active.length,ranks,m2,w2,D,m,alphaHalfSin:a,alphaHalfCos:c,form};
}

function partner(z,i){
 const {P,nodes,active,ranks,m2,w2,D,m,alphaHalfSin:a,alphaHalfCos:c}=z;
 const options=[];
 const X=P[i];
 for(const r of [i-1,i+1])if(r>=0&&r<=4){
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
 const sel=z.sel;
 let targets=[0,1,2,3,4].filter(i=>!sel.includes(i));
 // Any other pivot with the selected span is forced unmatchable.
 let skip=1;
 if(z.form==="first"){targets=targets.filter(t=>t!==3);skip=0;}
 const A=targets.map(i=>partner(z,i));
 A.sort((x,y)=>x.length-y.length);
 function rec(i,omit,R,W){
   if(i>=A.length||A.length-i<=omit)return true;
   if(omit>0&&rec(i+1,omit-1,R,W))return true;
   for(const [Y,L] of A[i]){
    const M=R.concat(L);
    let ok=true;
    for(const Q of W){
     const e=clip(dd(Q,Y),[z.m2[0],S]);
     if(bad(e)){ok=false;break;}
     M.push(e);
    }
    if(ok&&!rankBad(M,z.m2)&&rec(i+1,omit,M,W.concat([Y])))return true;
   }
   return false;
 }
 return rec(0,skip,z.ranks,[]);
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
 const H=P[[1,0,4,3][code>>1]];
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


function run(form,method) {
 const vacancy=method==="V";
 const upper=form==="twosplit"?lohi(16,15,113,100):lohi(16,15,7,6);
 const start=[upper,lohi(1,4,14,15)];
 if(vacancy)start.push([-S,S]);
 const stack=[[start,0,255]],counts=Array(8).fill(0);
 let boxes=0,depth=0,geometry=0,palette=0,witness=0;
 while(stack.length) {
  const [B,d,flags]=stack.pop();boxes++;depth=Math.max(depth,d);
  const base=home(B,form);
  if(!base){geometry++;continue;}
  if(rankBad(base.ranks,base.m2)){palette++;continue;}
  let next=flags;
  if(method==="M"){
   if(!possibility(base)){witness++;continue;}
  }else if(vacancy){
   next=0;
   for(let j=0;j<8;j++)if(flags&(1<<j)){
     counts[j]++;
     if(survived(B,j,base))next|=1<<j;
   }
   if(!next){witness++;continue;}
  }else assert.equal(method,"H");
  let width=0,key=-1;
  const scale=vacancy?[8,2,1]:[4,form==="nolegs"?0:1];
  for(let j=0;j<B.length;j++){
   const size=(B[j][1]-B[j][0])*scale[j];
   if(size>width){width=size;key=j;}
  }
  if(d>=64||key<0||B[key][1]-B[key][0]<2)
    throw Error(JSON.stringify({form,d,next,B}));
  const [low,high]=B[key],mid=dc(low+high,2),a=B.slice(),b=B.slice();
  a[key]=[low,mid];b[key]=[mid,high];
  stack.push([a,d+1,next],[b,d+1,next]);
 }
 assert.equal(2*(geometry+palette+witness)-1,boxes);
 if(vacancy)assert(counts.every(x=>x>0));
 const row={form,method,boxes,depth,geometry,palette,witness,open:0};
 if(vacancy)row.attempts=counts;
 console.log(JSON.stringify(row));
}


function controls(){
 const D=num(27,25);
 const forms=[
  ["first",41,1,1],["mid",55,1,1],["twoa",55,0,1],["nolegs",55,1,1],
  ["twosplit",42,0,0],["twoah",57,0,1],["twoasplit",58,0,0],
  ["twot",41,1,1],["last",53,1,0],["all",44,0,0]
 ];
 for(const [form,k,left,right] of forms){
  const q=home([D,num(k,100)],form);assert(q);
  const P=q.P;
  function mark(i,j,bit){
   const t=dd(q.nodes[i],q.nodes[j]);
   if(bit)assert(ph(t,U));else assert(t[1]<S);
  }
  mark(0,3,left);mark(1,4,right);
  for(let i=0;i<4;i++)assert(ph(dd(P[i],P[i+1]),sq(D)));
  if(q.active===6){
   if(form==="twoah"){
    assert(ph(dd(P[1],q.nodes[5]),sq(D)));mark(5,3,1);
   }else{
    assert(ph(dd(P[2],q.nodes[5]),sq(D)));mark(0,5,1);mark(4,5,1);
   }
  }
  q.sel.forEach((i,j)=>{
   const Y=q.nodes[q.active+j];
   assert(ph(dd(P[i],Y),q.m2));mark(i-1,q.active+j,1);mark(i+1,q.active+j,1);
  });
  // Rotate one terminal support ray both ways; these local incidences alone
  // do not assert feasibility of the remaining distances.
  const G=P[0],dx=div(sub(P[1][0],G[0]),D),dy=div(sub(P[1][1],G[1]),D);
  const m=q.m,c=q.alphaHalfCos,a=q.alphaHalfSin;
  for(const sign of [-1,1]){
   const X=[add(G[0],mul(m,sub(mul(c,dx),times(mul(a,dy),sign)))),
            add(G[1],mul(m,add(mul(c,dy),times(mul(a,dx),sign))))];
   assert(ph(dd(X,G),q.m2)&&ph(dd(X,P[1]),U));
  }
 }
 console.log("local geometry checks",forms.length);
}
controls();

for(const f of ["first","mid","twoa","nolegs"])run(f,"M");
for(const f of ["twosplit","twoah","twoasplit"])run(f,"H");
for(const f of ["twot","last","all"])run(f,"V");
