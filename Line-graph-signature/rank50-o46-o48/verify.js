
"use strict";
const INF = 1000000000;
function ordinaryCap(max){
 const C=Array.from({length:max+1},()=>Array(25).fill(-INF)), B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){
  C[o][0]=B[o][0]=0;
  for(let r=1;r<25;r++){
   const b=o-2*(r-1), min=r===1?6:r===2?8:r===3?10:r===4?11:12;
   if(o>=min&&b>=2&&o>=({2:14,3:13,4:12,5:11}[b]||6)){
    const simple=r<=2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
    C[o][r]=Math.max(simple,o>=6&&r>=3?1+B[o-6][r-2]:-INF);
   }
   if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);
   B[o][r]=C[o][r];
   for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)
    if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);
  }
 }
 return B;
}
const B=ordinaryCap(52), minCut={2:14,3:13,4:12,5:11};
const strict={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24};
const rows=[[46,2,304],[46,4,5413],[46,6,41335],[46,8,174383],[48,3,1700],[48,5,22398],[48,7,150637]];
function check(O,t){
 const R=49-O/2,memo=new Map();
 function visit(left,cut,units,lo,c){
  if(!left)return cut||units?[0,INF]:[1,0];
  if(c>=Math.floor(3*t/2))return [0,INF];
  const key=[left,cut,units,lo,c].join(",");
  if(memo.has(key))return memo.get(key);
  let count=0,mn=INF;
  for(let b=lo;b<=cut;b++)for(let o=Math.max(2,b-2);o<=left;o++){
   if((o-b)%2)continue;
   const tree=o===b-2;
   if(tree&&t<=3&&o<=3)continue;
   if(!tree&&(o<(minCut[b]||6)||t===3&&o<=8||(t===4||t===5)&&o<=7))continue;
   for(let s=o%2;s<=Math.min(units,o);s+=2){
    const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1,r=(o-b)/2+1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4))||r>=B[o].length||B[o][r]<0)continue;
    let f=tree?n:Math.max(n-Math.min(B[o][r],Math.floor((o-1+r)/5)),
       Math.ceil((a+1)/4),Math.ceil(5*a/19),strict[a]||0);
    if(b===2&&o===14&&s===10)f=Math.max(f,9);
    if(b===2&&o>=14&&o<=26||b===3&&o>=13&&o<=27||b===4&&o>=12&&(o<=24||o===28)||
       b===2&&s===18&&(o===28||o===32)||b===3&&o===29&&s===17||b===4&&o===26&&s===14)
      f=Math.max(f,n-Math.ceil(r/2));
    if(O===46&&t===2&&o===44)f=Math.max(f,24);
    const [n2,v2]=visit(left-o,cut-b,units-s,b,c+1);
    count+=n2;mn=Math.min(mn,f+v2);
   }
  }
  const value=[count,mn];memo.set(key,value);return value;
 }
 return visit(O-t,3*t,R,2,0);
}
for(const [O,t,expected] of rows){
 const [count,score]=check(O,t);
 if(count!==expected||score!==24)throw Error(JSON.stringify([O,t,count,score]));
 console.log("shore",O,49-O/2,t,count,score);
}

"use strict";
const E=[[0,1],[0,2],[0,8],[3,8],[1,9],[4,9],[1,5],[2,10],[6,10],[2,7],[3,4],[3,6],[4,7],[5,6],[5,11],[7,11]];
const P=[8,9,10,11];
const F=E.concat(P.map(v=>[v,-1]));
const I=Array.from({length:12},(_,v)=>F.flatMap(([x,y],i)=>x===v||y===v?[i]:[]));
const log = (...x)=>console.log(...x);
function solve(mask){
 let n=12, A=Array(22).fill(0);
 function add(x,y){A[x]|=1<<y;A[y]|=1<<x;}
 for(let i=0;i<F.length;i++){const [x,y]=F[i];if(mask>>i&1){add(x,n);if(y>=0)add(y,n);n++;}else if(y>=0)add(x,y);}
 const N=(1<<n)-1, seen=new Set(), idx=x=>31-Math.clz32(x);
 function search(M,k){
  if(seen.has(M))return false;
  seen.add(M);
  let R=M,C=M,leaf=-1;
  while(R){
   const x=R&-R;R^=x;
   const a=A[idx(x)]&C;
   if(!a||(a&(a-1))===0){C^=x;R|=a;}
  }
  if(!C){
   // A forest admits a perfect matching iff greedy leaf stripping can continue to empty.
   let W=M,h=k;
   while(W){
    let cut=0;
    for(let X=W;X;X&=X-1){
     const x=X&-X,Y=A[idx(x)]&W;
     if(!Y){if(!h)return false;W^=x;h--;cut=1;break;}
     if((Y&(Y-1))===0){W^=x|Y;cut=1;break;}
    }
    if(!cut)throw Error("forest invariant");
   }
   return true;
  }
  if(!k)return false;
  // Find a simple cycle by following a non-backtracking walk in the 2-core.
  let w=C&-C,p=0,Q=[],L=0;
  while(!(L&w)){L|=w;Q.push(w);const N0=A[idx(w)]&C&~p;p=w;w=N0&-N0;}
  for(let i=Q.length-1;i>=0;i--){if(search(M^Q[i],k-1))return true;if(Q[i]===w)break;}
  return false;
 }
 return search(N,4);
}
function rings(E,n){
 let A=Array.from({length:n},()=>[]);
 E.forEach(([x,y],i)=>{A[x].push([y,i]);A[y].push([x,i]);});
 let short=false,R=new Set();
 function walk(s,a,V,K,len){
  for(const [b,i] of A[a])if(b===s){if(len>=3&&len<6)short=true;if(len===6)R.add(K|(1<<i));}
  else if(len<6&&b>s&&!(V>>b&1))walk(s,b,V|(1<<b),K|(1<<i),len+1);
 }
 for(let i=0;i<n;i++)walk(i,i,1<<i,0,1);
 return {short,R:[...R].sort((a,b)=>a-b)};
}
const memo=new Map();
let placements=0;
for(const a of P)for(const b of P)if(a!==b){
 const [c,d]=P.filter(x=>x!==a&&x!==b);
 const L=E.concat([[12,13],[b,12],[c,13],[d,13]]);
 const {short,R}=rings(L,14);
 if(short)continue;
 let hits=0,fail=0,first=null,raw=0;const M=new Set();
 const p1=F.findIndex(e=>e[0]===b&&e[1]<0),p2=F.findIndex(e=>e[0]===c&&e[1]<0),p3=F.findIndex(e=>e[0]===d&&e[1]<0);
 for(const j of I[a].filter(j=>j<E.length)){
  const w=E[j][0]+E[j][1]-a;
  const avail=Array.from({length:12},(_,v)=>v).filter(v=>v!==a&&v!==w).sort((v,w)=>I[v].length-I[w].length);
  function visit(k,m){
   if(k===avail.length){
    if(M.has(m))return;
    M.add(m);raw++;
    const J=(m&65535)|((m>>p1&1)<<17)|((m>>p2&1)<<18)|((m>>p3&1)<<19);
    if(R.some(q=>(q&J)===0||(q&J)===q))return;
    hits++;if(!memo.has(m))memo.set(m,solve(m));
    if(!memo.get(m)){fail++;if(first===null)first=m;}
    return;
   }
   for(const i of I[avail[k]])if(!(m>>i&1))visit(k+1,m|(1<<i));
  }
  visit(0,0);
 }
 placements++;
 if(R.length!==20||raw!==17148||hits!==15610||fail!==0)throw Error(JSON.stringify([a,b,c,d,R.length,raw,hits,fail,first]));
 log("port14",a,b,c,d,R.length,raw,hits,fail);
}
if(placements!==4||memo.size!==57312)throw Error(JSON.stringify([placements,memo.size]));
log("distinct",memo.size);
