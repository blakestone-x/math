#!/usr/bin/env node
'use strict';
const Q=1n<<44n;
function floor(a,b){if(b<=0n)throw Error("nonpositive denominator");return a<0n?-((-a+b-1n)/b):a/b;}
const ceil=(a,b)=>-floor(-a,b);
const exact=k=>[BigInt(k)*Q,BigInt(k)*Q];
function rat(a,b=1){return [floor(BigInt(a)*Q,BigInt(b)),ceil(BigInt(a)*Q,BigInt(b))];}
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]];
const neg=a=>[-a[1],-a[0]];
const sub=(a,b)=>add(a,neg(b));
function mul(a,b){
  let p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];
  let l=p.reduce((x,y)=>x<y?x:y),h=p.reduce((x,y)=>x>y?x:y);
  return [floor(l,Q),ceil(h,Q)];
}
function sq(a){
  let x=a[0]*a[0],y=a[1]*a[1];
  const l=a[0]<=0n && a[1]>=0n ? 0n : (x<y?x:y);
  return [floor(l,Q),ceil(x>y?x:y,Q)];
}
function scl(a,k){return mul(a,exact(k));}
const X=exact(1),Z=exact(0);
function distance(c,l){
  const cc=sq(c), r=sub(X,cc), h=add(X,c), a=[Z,scl(h,2)];
  a.push(scl(r,4), mul(a[1],sq(sub(scl(c,2),X))), scl(mul(cc,r),16),
         mul(a[1],sq(sub(sub(scl(cc,4),scl(c,2)),X))),
         scl(mul(r,sq(sub(scl(cc,4),X))),4));
  const d=sq(sub(X,l)), ll=sq(l), u=add(d,mul(l,a[1]));
  return {a,d,ll,u};
}
function disjointCount(L){
  L.sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);
  let n=0,h=null;
  for(const x of L) if(h===null||x[0]>h){h=x[1];++n;}
  return n;
}
function cut(c,l,st){
  const {a,d,ll,u}=distance(c,l);
  if (scl(u,2)[1]<a[1][0] || u[0]>a[1][1]) return 1; // 1/2≤1/D²≤1
  for(let h=2;h<=6;h++) if(a[h][0]>u[1])return 2; // no nonedge is diameter
  if(scl(d,169)[1]<u[0]) return 3; // m=q>1/13 in original scale
  const L=[];
  for(let h=1;h<=4;h++)L.push(mul(ll,a[h]));
  for(const h of [0,2,3,4,5])L.push(add(d,mul(l,a[h])));
  for(let h=2;h<=6;h++) if(a[h][1]<u[0]) L.push(a[h]);
  const n=disjointCount(L);
  if(n>=9){st.hist[n]++;return 4;}
  return 0;
}
const st={visits:0, depth:0, hist:Array(15).fill(0), reasons:Array(5).fill(0)};
const stack=[[[rat(1,2)[0],Q],[0n,rat(91,100)[1]],0]];
while(stack.length){
  const [c,l,j]=stack.pop(); st.visits++; if(j>st.depth)st.depth=j;
  let k=cut(c,l,st); if(k){st.reasons[k]++;continue;}
  if(j===48 || st.visits>2000000)throw Error(JSON.stringify({st,j,c:c.map(String),l:l.map(String)}));
  if(c[1]-c[0]>=l[1]-l[0]){
    const m=(c[0]+c[1])/2n;
    stack.push([[c[0],m],l,j+1],[[m,c[1]],l,j+1]);
  }else{
    const m=(l[0]+l[1])/2n;
    stack.push([c,[l[0],m],j+1],[c,[m,l[1]],j+1]);
  }
}
console.log(JSON.stringify(st));

function cyclo(n,b){n=BigInt(n);b=BigInt(b);return 8n*n**3n-4n*n*n*b-4n*n*b*b+b**3n;}
if(!(cyclo(9,10)<0n && cyclo(451,500)>0n))throw Error("heptagon root bracket");
const E=distance([rat(9,10)[0],rat(451,500)[1]],rat(43,50));
const B=h=>mul(E.ll,E.a[h]), C=h=>add(E.d,mul(rat(43,50),E.a[h]));
const control=[E.d,B(2),C(2),E.a[2],B(3),C(3),E.a[3],B(1),E.u,E.a[1]];
if(!control.every((a,i)=>i===0 ? a[0]>0n : control[i-1][1]<a[0]))throw Error("heptagon ranks");
if(!(scl(E.d,169)[0]>E.u[1]))throw Error("heptagon minimum guard");
console.log("four-pivot control: eight low labels, minimum > 1/13, heptagon root bracket");
