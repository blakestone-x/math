"use strict";

function ordinary(max=36){
const inf=-999;const B=Array.from({length:max+1},()=>Array(36).fill(inf)), C=B.map(r=>r.slice());for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;for(let r=1;r<36;r++){
const deficit=o-2*(r-1);if(o>=(r===1?6:r===2?8:r===3?10:r===4?11:12)&&deficit>=2&&!(deficit===2&&o<14)&&!(deficit===3&&o<13)&&!(deficit===4&&o<12)&&!(deficit===5&&o<11)){
const simple=r===1||r===2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
const double=(r>=3&&o>=6&&B[o-6][r-2]>=0)?1+B[o-6][r-2]:inf;C[o][r]=Math.max(simple,double);}
if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);}}
return B;}
const B=ordinary(70);

const lit={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,53:15,56:16,57:16,60:17,64:18,67:19,68:19,71:20,72:20,75:21,76:21,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29,108:30,109:30,110:30,111:31,112:31,113:31,114:31,115:32,116:32,117:32};
const mins={2:14,3:13,4:12,5:11};
function cell(O,t){
 const R=67-O/2,memo=new Map(), rows=Array.from({length:3*t+1},()=>[]);
 for(let b=2;b<=3*t;b++)for(let o=Math.max(2,b-2);o<=O-t;o++){
  if((o-b)%2)continue;
  const tree=o===b-2,r=1+(o-b)/2;
  if(tree&&(t===2&&o<=2||t===3&&o<=3))continue;
  if(!tree&&(o<(mins[b]||6)||t===3&&o<=8||[4,5].includes(t)&&o<=7))continue;
  if(mins[b]&&O-o>b-2&&O-o<mins[b])continue;
  for(let s=o%2;s<=Math.min(o,R);s+=2){
   if(b===2&&o>=14&&o<=24&&s>2*Math.floor((o/2+2)/2)||o===15&&b===3&&s>9||o===12&&b===4&&s>10)continue;
   const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;
   if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4))||B[o][r]<0)continue;
   const f=tree?n:Math.max(n-Math.min(B[o][r],Math.floor((o-1+r)/5)),Math.ceil((a+1)/4),Math.ceil(5*a/19),lit[a]||0);
   if(!Number.isFinite(f))throw Error([O,t,o,b,s,n,m,r]);
   rows[b].push([o,b,s,f]);
  }
 }
 function evalp(Orem,Brem,Srem,lo){
  if(!Orem)return !Brem&&!Srem?[1,0]:[0,Infinity];
  if(Brem<lo||Srem>Orem)return [0,Infinity];
  const key=[Orem,Brem,Srem,lo].join(), prev=memo.get(key);if(prev)return prev;
  let count=0,min=Infinity;
  for(let b=lo;b<=Brem;b++)for(const [o,,s,f] of rows[b]){
   if(o>Orem)break;if(s>Srem)continue;
   const [c,a]=evalp(Orem-o,Brem-b,Srem-s,b);count+=c;min=Math.min(min,a+f);
  }
  const z=[count,min];memo.set(key,z);return z;
 }
 const bad=[];
 function find(Orem,Brem,Srem,lo,parts,score){
  if(score+evalp(Orem,Brem,Srem,lo)[1]>=33)return;
  if(!Orem){if(parts.length>1)bad.push([parts,score]);return;}
  for(let b=lo;b<=Brem;b++)for(const [o,,s,f] of rows[b]){
   if(o>Orem)break;if(s>Srem)continue;
   find(Orem-o,Brem-b,Srem-s,b,[...parts,[o,b,s]],score+f);
  }
 }
 const [count,min]=evalp(O-t,3*t,R,2);find(O-t,3*t,R,2,[],0);
 return [O,t,count,bad];
}

function obstructions(O,N,D,need,bridgeless){
const M={2:14,3:13,4:12,5:11},P=[];
for(let o=1;o<N;o++)for(let r=0;r<=Math.floor((o+2)/2);r++){const b=o+2-2*r;if(b<2||!(r%2))continue;
const cs=[];for(let c=o%2?3:2;c<=b;c+=2){
if(r>0&&o<(M[c]||6))continue;
if(c<=5&&O-o>c-2&&O-o<M[c])continue;


cs.push(c);
}
if(!cs.length)continue;
const f=b-(r%2?4:2);if(f>8+Math.max(0,D-need))continue;
P.push({o,r,b,f,cs});}
const bad=[];
function simple(A,X){const n=A.length,U=[];if(A.reduce((s,x)=>s+Math.min(x.b,n-1),0)<2*X)return false;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)U.push([i,j]);const d=Array(n).fill(0),mask=Array(n).fill(0);function rec(i,left){if(!left){if(d.some((x,i)=>!x||x>A[i].b))return false;let S=1,prev=0;while(S!==prev){prev=S;for(let j=0;j<n;j++)if(S>>j&1)S|=mask[j];}return S===(1<<n)-1;}if(U.length-i<left)return false;const [u,v]=U[i];if(d[u]<A[u].b&&d[v]<A[v].b){d[u]++;d[v]++;mask[u]^=1<<v;mask[v]^=1<<u;if(rec(i+1,left-1))return true;mask[u]^=1<<v;mask[v]^=1<<u;d[u]--;d[v]--;}return rec(i+1,left);}return X>=n-1&&rec(0,X);}
function go(o,ds,f,lo,A){if(!o){const X=(ds-D)/2;if(A.length>=2&&f<=D-need&&X>=A.length-1+Number(bridgeless)&&Number.isInteger(X)&&simple(A,X))bad.push({X,A});return;}
for(let i=lo;i<P.length;i++){const x=P[i];if(x.o>o)break;go(o-x.o,ds+x.b,f+x.f,i,[...A,x]);}}
go(N,0,0,0,[]);const plain=bad.map(({X,A})=>[X,A.map(({o,r,b})=>[o,r,b])]);

return plain;
}






const exceptional=new Map();
const all=[[70,2],[70,4],[70,6],[70,8],[70,10]].map(x=>cell(...x)), C=new Map(), rows=[], repairs=[], profiles=new Map(), tags=new Map();
function cb(O,o,b,r){
 const k=[O,o,b].join();if(C.has(k))return C.get(k);let p=r%2,w=[];
 for(let x=p+2;x<=Math.min(r,Math.floor(o/6));x+=2){const a=obstructions(O,o,b,2*(x+1),false);if(!a.length)break;p=x;w=a;}
 const q=[(r+p)/2,w];C.set(k,q);return q;
}
function dep([o,r,b]){return b===2&&[14,18,22,26].includes(o)||b===3&&[15,19].includes(o);}
function rob([o,r,b]){return b===2&&[14,18,22].includes(o)||o===12&&b===4||o===6&&r===1;}
function generic(X,A){
 if(!A.some(dep)||X<A.length-1||X>A.length)return false;
 if(X===A.length-1)return true;
 return A.length-A.filter((row,j)=>rob(row)&&A.some((x,l)=>l!==j&&dep(x))).length<3;
}
for(const [O,t,n,bad] of all){
 let k=0;
 for(const [P] of bad){
  if(P.length===1)continue;
 const F=P.map(([o,b,s])=>{const r=1+(o-b)/2;return r?Math.min(B[o][r],Math.floor((o-1+r)/5),cb(O,o,b,r)[0]):0;});
  const z=P.map(([o,b,s],i)=>{const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;return Math.max(n-F[i],Math.ceil((a+1)/4),Math.ceil(5*a/19),lit[a]||0);});
  const V=z.reduce((a,b)=>a+b,0);
  if(V>=33)continue;
  if(V!==32)throw Error("more than one quotient deficit");
  k++;
  const loss=(O+67-O/2-t)/2-33, d=F.reduce((a,b)=>a+b,0)-loss;
  if(d<1||d>2)throw Error("unexpected ordinary overage");
  const D=P.map(([o,b,s],i)=>[o,b,s,i]).filter(([o,b,s,i])=>dep([o,1+(o-b)/2,b])&&F[i]>=(1+(o-b)/2+1)/2);
  let choice;
  if(D.length>=d)choice=["deep",...D.slice(0,d).map(x=>x[3])];
  else if(d===1)for(let i=0;i<P.length;i++){
   const [o,b,s]=P[i],r=1+(o-b)/2;const a=cb(O,o,b,r);
   if(a[0]!==F[i]||!a[1].length)continue;
   if(a[1].every(([X,A])=>generic(X,A))){
    choice=["split",i];profiles.set([O,o,b].join(),a[1]);break;
   }
  }
  if(!choice){
   const canon=P.map(x=>x.join("/")).sort().join(";");
   const shape=P.map(([o,b])=>[o,b].join("/")).sort().join(";");
   const names={
    "14/2;54/4":"double54","28/2;40/4":"double28+40","26/4;42/2":"double26+42",
    "16/4;52/2":"repair52","12/4;56/2":"repair56","23/3;45/3":"repair45"
   };
   const name=t===2?names[shape]:t===4&&canon==="12/4/8;24/6/12;30/2/12"?"repair24":null;
   const want=name&&(["double54","double28+40","double26+42","repair56"].includes(name)?2:1);
   if(!name||d!==want)throw Error(JSON.stringify(["uncovered",O,t,P,F,z]));
   choice=[name,...P.map((_,j)=>j)];
   exceptional.set(name,1+(exceptional.get(name)||0));
   for(const [o,b] of P){
    const r=1+(o-b)/2,w=cb(O,o,b,r)[1];if(w.length)profiles.set([O,o,b].join(),w);
   }
   if(name==="repair56")profiles.set("70,56,2,xi2",obstructions(70,56,2,6,false));
  }
  const label=[choice[0],...choice.slice(1).map(i=>P[i].slice(0,2).join("/"))].join(" ");
  repairs.push([O,t,P,d,choice]);tags.set(label,(tags.get(label)||0)+1);
 }
 rows.push([O,t,n,bad.length,k]);console.log('row', ...rows.at(-1));
}


const summary=[rows,repairs.length,[...tags]];
console.log("summary",JSON.stringify(summary));
for(const [tag,replay] of profiles) if(["70,28,2","70,40,4","70,42,2","70,26,4","70,52,2","70,56,2","70,56,2,xi2","70,45,3"].includes(tag))console.log("exception",tag,JSON.stringify(replay));

const expectedRows=[[70,2,4320,318,236],[70,4,216857,1089,533],[70,6,3598855,967,318],
 [70,8,32679371,267,26],[70,10,181605296,25,0]];
const expectedSpecial=[["double54",1],["double28+40",5],["double26+42",5],["repair52",3],
 ["repair56",2],["repair45",4],["repair24",1]];
if(JSON.stringify(rows)!==JSON.stringify(expectedRows)||JSON.stringify([...exceptional])!==JSON.stringify(expectedSpecial)||
   repairs.length!==1113)throw Error(JSON.stringify([rows,[...exceptional],repairs.length]));
console.log("specials",JSON.stringify([...exceptional]));
for(const tag of ["70,54,4","70,24,6"]){
 if(!profiles.has(tag))throw Error("missing new ordinary split proof");
 console.log("new exception",tag,JSON.stringify(profiles.get(tag)));
}
