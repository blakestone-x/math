"use strict";
// Integer ordinary shore/retained-unit tuples, indexed by increasing cut size.
// Permutations of equal cuts are retained; no ordinary host or marking census.
const inherited={...{15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24},90:25,91:25,93:26,94:26,95:26,97:27,98:27};

const literalBase=a=>Math.max(inherited[a]||0,Math.ceil((a+1)/4),Math.ceil(5*a/19));
'use strict';

// Kernel feedback caps for simple triangle-free subcubic graphs.

function obstructions(O,N,D,need,bridgeless){
const M={2:14,3:13,4:12,5:11},P=[];
for(let o=1;o<N;o++)for(let r=0;r<=Math.floor((o+2)/2);r++){const b=o+2-2*r;if(b<2||!(r%2))continue;
const cs=[];for(let c=o%2?3:2;c<=b;c+=2){
if(r>0&&o<(M[c]||6))continue;
if(c<=5&&O-o>c-2&&O-o<M[c])continue;


cs.push(c);
}
if(!cs.length)continue;
const f=b-(r%2?4:2);if(f>6+Math.max(0,D-need))continue;
P.push({o,r,b,f,cs});}
const bad=[];
function simple(A,X){const n=A.length,U=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)U.push([i,j]);const d=Array(n).fill(0),mask=Array(n).fill(0);function rec(i,left){if(!left){if(d.some((x,i)=>!x||x>A[i].b))return false;let S=1,prev=0;while(S!==prev){prev=S;for(let j=0;j<n;j++)if(S>>j&1)S|=mask[j];}return S===(1<<n)-1;}if(U.length-i<left)return false;const [u,v]=U[i];if(d[u]<A[u].b&&d[v]<A[v].b){d[u]++;d[v]++;mask[u]^=1<<v;mask[v]^=1<<u;if(rec(i+1,left-1))return true;mask[u]^=1<<v;mask[v]^=1<<u;d[u]--;d[v]--;}return rec(i+1,left);}return X>=n-1&&rec(0,X);}
function go(o,ds,f,lo,A){if(!o){const X=(ds-D)/2;if(A.length>=2&&f<=D-need&&X>=A.length-1+Number(bridgeless)&&Number.isInteger(X)&&simple(A,X))bad.push({X,A});return;}
for(let i=lo;i<P.length;i++){const x=P[i];if(x.o>o)break;go(o-x.o,ds+x.b,f+x.f,i,[...A,x]);}}
go(N,0,0,0,[]);const plain=bad.map(({X,A})=>[X,A.map(({o,r,b})=>[o,r,b])]);

return plain;
}



const lit={...inherited,48:14,63:18};
const shore=[0,0,14,13,12,11];
function check(O,t) {
 const R=55-O/2,N=O-t,B=3*t,h=(O+R-t)/2,maxC=t<=1?1:Math.floor(3*t/2);
 const score=a=>Math.max(lit[a]||0,Math.ceil((a+1)/4),Math.ceil(5*a/19));
 if(!t) return [O,t,1,"ordinary cotree"];
 const parts=Array.from({length:B+1},()=>[]);
 for(let b=2;b<=B;b++) for(let o=Math.max(2,b-2);o<=N;o++) {
  const r=1+(o-b)/2;
  if(!Number.isInteger(r)||r&&o<(shore[b]??6)||
     !r&&o<=3&&t<=3||r===1&&((t===3&&o<=8)||(t===4&&o<=7)||(o===6&&t<=5)))continue;
  for(let u=o%2;u<=Math.min(o,R);u+=2) {
   const n=(o+u)/2,m=(2*o+u-b)/2;
   if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
   const a=4*n-m-1;
   const connected=o===N&&b===B&&u===R;
   const f=connected&&(O===54&&t===2||O===56&&t===1)?27:score(a);
   parts[b].push([o,u,f,a,r]);
  }
 }
 const memo=new Map();
 function rec(o,b,u,low,left,n2) {
  if(!o)return !b&&!u?[1,0]:[0,Infinity];
  if(!left||b<low||u>o||b>o+2*left)return [0,Infinity];
  const key=[o,b,u,low,left,n2].join(",");
  if(memo.has(key))return memo.get(key);
  let count=0,min=Infinity;
  for(let p=low;p<=b;p++)for(const [v,s,f] of parts[p]) {
   if(v>o)break;
   if(s>u||u-s>o-v||b-p>o-v+2*(left-1)||o>v&&b-p<p||
      t===4&&v===2&&n2)continue;
   const [ways,pairs]=rec(o-v,b-p,u-s,p,left-1,t===4&&(n2||v===2)?1:0);
   count+=ways;min=Math.min(min,f+pairs);
  }
  const ans=[count,min];memo.set(key,ans);return ans;
 }

 const [count,raw]=rec(N,B,R,2,maxC,0), repairs={};
 function walk(o,b,u,p,left,n2,score,A){
  if(!o){
   if(!b&&!u&&score<27){
    const key=repair(O,t,A);
    repairs[key]=(repairs[key]||0)+1;
   }
   return;
  }
  if(!left||b<p||u>o||b>o+2*left||score+rec(o,b,u,p,left,n2)[1]>=27)return;
  for(let j=p;j<=b;j++)for(const [v,s,f,a,r] of parts[j]){
   if(v>o)break;
   if(s>u||u-s>o-v||b-j>o-v+2*(left-1)||o>v&&b-j<j||t===4&&v===2&&n2)continue;
   walk(o-v,b-j,u-s,j,left-1,t===4&&(n2||v===2)?1:0,score+f,[...A,[v,j,s,a,r]]);
  }
 }
 if(raw<27)walk(N,B,R,2,maxC,0,0,[]);
 return [O,t,count,raw,repairs];
}
function must(ok,data){if(!ok)throw Error(JSON.stringify(data));}
const Cache=new Map();
function lack(o,b,r){
 const k=[o,b,r].join(",");
 if(!Cache.has(k))Cache.set(k,obstructions(54,o,b,2*(3+r%2),b===2&&o<=26));
 return Cache.get(k);
}
function eligible(o,b){return b===2&&[14,18,22].includes(o)||b===3&&[15,19].includes(o);}
function deepN(o,b){return b===2?(o===14?0:3):4;}
function repair(O,t,A){
 must(O===54,[O,t,A]);
 if(t===2){
  if(A.length===3){
   must(A.every(p=>p[1]===2&&p[0]>=14),A);
   const os=A.map(p=>p[0]).sort((a,b)=>a-b).join(",");
   must(["14,14,24","14,16,22","14,18,20","16,16,20","16,18,18"].includes(os),A);
   return "threeTwoShores";
  }
  must(A.length===2,A);
  const v=A.map(([o,b,u,a,r])=>lack(o,b,r));
  if(v.every(x=>!x.length))return "twoUpper";
  must(!v.every(x=>x.length),A);
  const i=v[0].length?0:1,p=A[i],q=A[1-i];
  must(p[4]%2===0&&q[4]%2===1&&p[1]<=4,A);
  if(eligible(q[0],q[1])&&(q[0]-q[2])/2>=deepN(q[0],q[1]))
   return "deepComplement";
  for(const [X,B] of v[i]){
   must(B.every(([o,r,b])=>o<=26&&b<=4),[A,B]);
   must(X===1&&B.length===2||X===3&&B.length===3&&B.filter(([o,r,b])=>o===14&&b===2).length===2,[A,B]);
   const maxWithout=B.reduce((z,[o,r,b])=>z+(eligible(o,b)?deepN(o,b)-1:Math.floor(o/2)),X);
   must(B.some(([o,r,b])=>o===14&&b===2)||(p[0]-p[2])/2>maxWithout,[A,B]);
  }
  return "deepInternal";
 }
 const rings=A.filter(p=>p[4]===1), rest=A.filter(p=>p[4]!==1);
 if(t===4){
  must(rings.length===1&&rings[0][0]===8&&rings[0][1]===8,A);
  if(rest.length===1){must(rest[0][0]===42&&rest[0][1]===4&&rest[0][4]===20,A);return "old42";}
  must(rest.length===2&&rest.every(p=>p[1]===2&&p[0]<=28)&&rest.reduce((z,p)=>z+p[4],0)===21,A);
  return "twoTwoShores";
 }
 if(t===6){
  must(rings.length===2,A);
  if(rest.length===1){const p=rest[0];must(p[4]===16&&p[0]<=36&&p[1]<=6,A);return "rank16";}
  must(rest.length===2,A);
  if(rest.some(p=>!p[4])){
   must(rest.some(p=>p[0]===34&&p[1]===2&&p[4]===17),A);return "rank17AndTree";
  }
  must(rest.every(p=>p[0]<=22&&p[1]<=4)&&rest.reduce((z,p)=>z+p[4],0)===17,A);return "twoSmall";
 }
 must(t===8&&rings.length===3&&rest.length===2&&rest.some(p=>p[0]===26&&p[1]===2&&p[4]===13)&&rest.some(p=>!p[4]),A);
 return "rank13AndTree";
}

const expected=[
 [54,0,1,"ordinary cotree"],
 [54,2,1563,26,{"threeTwoShores":36,"deepComplement":9,"twoUpper":26,"deepInternal":20}],
 [54,4,24265,26,{"twoTwoShores":10,"old42":1}],
 [54,6,249288,26,{"twoSmall":10,"rank16":8,"rank17AndTree":1}],
 [54,8,1344737,26,{"rank13AndTree":1}],
 [56,1,1,27,{}],[56,3,6984,27,{}],[56,5,110738,27,{}],[56,7,917792,27,{}],[56,9,4196192,27,{}]
];
for(const want of expected){
 const [O,t]=want,row=check(O,t);
 must(JSON.stringify(row)===JSON.stringify(want),row);
 console.log(JSON.stringify(row));
}
const b=obstructions(56,55,3,8,false),w=[
 [4,[[12,5,4],[14,7,2],[14,7,2],[15,7,3]]],
 [4,[[13,5,5],[14,7,2],[14,7,2],[14,7,2]]],
 [2,[[14,7,2],[14,7,2],[27,13,3]]],
 [2,[[14,7,2],[15,7,3],[26,13,2]]],
 [2,[[14,7,2],[18,9,2],[23,11,3]]],
 [2,[[14,7,2],[19,9,3],[22,11,2]]],
 [2,[[15,7,3],[18,9,2],[22,11,2]]],
 [2,[[18,9,2],[18,9,2],[19,9,3]]]
];
must(JSON.stringify(b)===JSON.stringify(w),b);
console.log("O56 t1 ordinary parts "+JSON.stringify(b));
