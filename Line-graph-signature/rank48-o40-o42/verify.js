
"use strict";
function ordinary(max=36){
const inf=-999;const B=Array.from({length:max+1},()=>Array(25).fill(inf)), C=B.map(r=>r.slice());for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;for(let r=1;r<25;r++){
const deficit=o-2*(r-1);if(o>=(r===1?6:r===2?8:r===3?10:r===4?11:12)&&deficit>=2&&!(deficit===2&&o<14)&&!(deficit===3&&o<13)&&!(deficit===4&&o<12)&&!(deficit===5&&o<11)){
const simple=r===1||r===2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
const double=(r>=3&&o>=6&&B[o-6][r-2]>=0)?1+B[o-6][r-2]:inf;C[o][r]=Math.max(simple,double);}
if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);}}
return B;}
const B=ordinary(42);
"use strict";
const ceil=(a,b)=>Math.ceil(a/b),Ord=42,R=26,mins={2:14,3:13,4:12,5:11},reached=[0,10,12,14,15,17,18,19,21];

function four(max){
 const C=Array.from({length:max+1},()=>Array(30).fill(-999)),B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;
 for(let r=1;r<25;r++){const min=r===1?4:r===2?5:Math.max(6,2*(r-1));
 if(o>=min){const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
 C[o][r]=Math.max(basic,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999);}
 if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];
 for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
 }}return {B,C};}
const strict={"15":5,"18":6,"19":6,"22":7,"26":8,"30":9,"33":10,"34":10,"37":11,"38":11,"41":12,"45":13,"49":14,"52":15,"53":15,"56":16,"57":16,"60":17,"63":18,"64":18,"67":19,"68":19,"71":20,"72":20,"75":21,"76":21,"78":22,"79":22,"82":23,"83":23};
const c=a=>Math.ceil(5*a/19);
const possible=a=>{for(let n=1;2*n<=a+1;n++){const m=4*n-a-1;if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))return true;}return false;};
{
 const a=82,target=23,{C}=four(36), cut=[],sub=[];
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
  const y=a-mode-x;if(!possible(x)||!possible(y)||c(x)+c(y)>=target)continue;
  if(mode&&x===3)continue;
  if(mode&&c(x)+c(y)===target-1&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
  if(Math.max(c(x),strict[x]||0)+Math.max(c(y),strict[y]||0)>=target)continue;
  if(mode&&x===11&&y===70){cut.push([x,y]);continue;}
  throw Error([a,mode,x,y]);
 }
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++){
  const v=n-C[n][3*n-a];if(v<23)throw Error([n,v]);sub.push(v);
 }
 console.log("factor",a,target,JSON.stringify(cut),sub.join(","));
}
function row(O,t){
 const R=47-O/2,Min={2:14,3:13,4:12,5:11};
 const memo=new Map();
 function go(Oleft,D,S,B0,c0){
  if(!Oleft)return D||S?[0,Infinity]:[1,0];
  if(c0>=Math.floor(3*t/2))return [0,Infinity];
  const k=[Oleft,D,S,B0,c0].join(",");
  if(memo.has(k))return memo.get(k);
  let count=0,minimum=Infinity;
  for(let b=B0;b<=D;b++)for(let o=Math.max(2,b-2);o<=Oleft;o++){
    if((o-b)%2)continue;
    const tree=o===b-2;
    if(tree&&t===3&&o<=3)continue;
    if(!tree&&(o<(Min[b]||6)||t===3&&o<=8||(t===4||t===5)&&o<=7))continue;
    for(let s=o%2;s<=Math.min(S,o,(3*o+b)/2);s+=2){
      const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1,r=m-n+1;
      if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4))||r>=B[o].length||B[o][r]<0)continue;
      const f=tree?n:Math.max(n-Math.min(B[o][r],Math.floor((o-1+r)/5)),Math.ceil((a+1)/4),c(a),strict[a]||0);
      const [nc,nf]=go(Oleft-o,D-b,S-s,b,c0+1);
      count+=nc;minimum=Math.min(minimum,f+nf);
    }
  }
  const result=[count,minimum];memo.set(k,result);return result;
 }
 const [n,m]=go(O-t,3*t,R,2,0);if(!n||m<23)throw Error([O,t,n,m]);console.log("row",O,R,t,n,m);
}
for(const t of [3,5,7,9])row(40,t);
for(const t of [4,6,8])row(42,t);
function b12cut(E,s,find=true){
 const n=12, p=(12-s)/2, M=Array.from({length:n},()=>[]);
 E.forEach((e,j)=>{M[e[0]].push(j);M[e[1]].push(j);});
 const F=E.concat(M.flatMap((a,v)=>a.length===2?[[v,-1]]:[]));
 for(let j=E.length;j<F.length;j++)M[F[j][0]].push(j);
 const rim=[];
 function goRing(A){const u=A.at(-1);if(A.length===6){if(E.some(([x,y])=>x===Math.min(u,A[0])&&y===Math.max(u,A[0])) && A[1]<u){
 const e=E.reduce((m,[x,y],i)=>A.some((v,j)=>v===x&&(A[(j+1)%6]===y||A[(j+5)%6]===y))?m|1<<i:m,0);rim.push(e);}return;}
 for(const j of M[u])if(j<E.length){const [x,y]=E[j],z=x+y-u;if(z>A[0]&&!A.includes(z))goRing(A.concat(z));}}
 for(let i=0;i<n;i++)goRing([i]);
 const used=new Set();let fail=0,exact=0,first=null;
 const target=(n+s)/2-2, leafs=F.length-E.length;
 function solve(mask,orig){
  const L=[];let a=n;
  for(let i=0;i<F.length;i++){
    const [x,y]=F[i];if(mask>>i&1){L.push([x,a]);if(y>=0)L.push([y,a]);a++;}
    else if(y>=0)L.push([x,y]);
  }
  const Adj=Array(a).fill(0);
  for(const [x,y] of L){Adj[x]|=1<<y;Adj[y]|=1<<x;}
  function clean(T){let left=T;
   while(left){let seen=0,Q=left&-left,twice=0,k=-1;
    while(Q){const lo=Q&-Q;Q-=lo;if(seen&lo)continue;seen|=lo;k++;let b=Adj[31-Math.clz32(lo)]&T;Q|=b&~seen;for(;b;b&=b-1)twice++;}
    if(twice!==2*k)return false;left&=~seen;
   }return true;
  }
  function match(A,T,d,c){if(!d)return true;if(c<2*d)return false;
   const x=A&-A;A^=x;
   for(let b=A&Adj[31-Math.clz32(x)];b;b&=b-1){const y=b&-b,z=T|x|y;if(clean(z)&&match(A^y,z,d-1,c-2))return true;}
   return match(A,T,d,c-1);
  }
  return match((1<<a)-1,0,target,a);
 }
 function assign(k,U,S){if(rim.some(m=>!(m&(S|U.slice(k).reduce((r,v)=>M[v].reduce((q,j)=>q|1<<j,r),0)))))return;
  if(k===U.length){if(used.has(S))return;used.add(S);exact++;if(!solve(S)){fail++;if(!first)first={S};}return;}
  for(const j of M[U[k]])if(!(S>>j&1))assign(k+1,U,S|1<<j);
 }
 function OO(i,left,S){if(!left){assign(0,Array.from({length:n},(_,v)=>v).filter(v=>!(S>>v&1)),0);return;}
  for(let j=i;j<E.length;j++){const [x,y]=E[j];if(!(S>>x&1)&&!(S>>y&1))OO(j+1,left-1,S|(1<<x)|(1<<y));}}
 OO(0,p,0);
 return {s,target,exact,fail,first,rim:rim.length};
}
const K12=[[0,1],[0,2],[0,8],[3,8],[1,9],[4,9],[1,5],[2,10],[6,10],[2,7],[3,4],[3,6],[4,7],[5,6],[5,11],[7,11]];
for(let s=0;s<=6;s+=2){const z=b12cut(K12,s);if(z.fail)throw Error(JSON.stringify(z));console.log("twelve",s,z.target,z.exact,z.fail,z.rim);}
