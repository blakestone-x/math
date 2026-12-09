
"use strict";
const INF = 1000000000;
const minCut={2:14,3:13,4:12,5:11};
const strict={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29,108:30,109:30,110:30,112:31,113:31,114:31};


const c=a=>Math.ceil(5*a/19);
function possible(a){for(let n=1;2*n<=a+1;n++){
 const m=4*n-a-1;
 if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))return true;
}return false;}
const score=a=>Math.max(c(a),strict[a]||0);
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);

Object.assign(strict,{115:32,116:32,117:32});

Object.assign(strict,{29:9,40:12,44:13,48:14,59:17,74:21,85:24,89:25,100:28,104:29,111:31,118:33,119:33,120:33,121:33});

Object.assign(strict,{55:16,66:19,70:20,77:22,81:23,88:25,96:27,107:30,121:34,122:34,123:34,124:34,125:34});
function litcap(max,K=0){
 const C=Array.from({length:max+1},()=>Array(44).fill(-999)),B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;
 for(let r=1;r<43;r++){const min=r===1?4:r===2?5:Math.max(6,2*(r-1)),a=3*o-r;
 if(o>=min&&3*o-2*(o+r-1)>=1){const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
 C[o][r]=Math.min(Math.max(basic,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999),(strict[a]||0)>0&&a!==K?o-strict[a]:999);}
 if(o===10&&r===5)C[o][r]=Math.min(C[o][r],2);
 if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];
 for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
 }}return {B,C};}

Object.assign(strict,{36:11,47:14,51:15,62:18,69:20,73:21,80:23,84:24,91:26,92:26,99:28,103:29,110:31,114:32,124:35,125:35,126:35,127:35,128:35,129:35});

Object.assign(strict,{95:27,102:29,106:30,113:32,117:33,127:36,128:36,129:36});

Object.assign(strict,{54:16,58:17,76:22,127:36,128:36,129:36,130:36,131:36,132:36,133:36});

Object.assign(strict,{87:25,98:28,131:37,132:37,133:37,134:37,135:37,136:37});

strict[109]=31; strict[120]=34;
{
 const T=8,a=25;
 const bridge=[],cut=[];
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
   const y=a-mode-x;
   if(possible(x)&&possible(y)&&score(x)+score(y)<T&&(!mode||x!==3))(mode?cut:bridge).push([x,y]);
 }
 const orders=[];for(let n=10;n<=Math.floor(2*(a+1)/5);n++){
  const r=3*n-a;if(n!==10||r!==5||2*(a+1)-5*n!==2||3*(n-2)-(r-3)!==22||score(22)+1!==T)throw Error("a25 cross");
  orders.push(n);
 }
 if(!eq(bridge,[[11,14]])||!eq(cut,[[11,13]])||!eq(orders,[10])||3+score(15)!==T)throw Error("a25 split");
 console.log("factor-25",10,8,JSON.stringify(bridge),JSON.stringify(cut),22,7);
}
function omit(A,bridge){
 let count=0,minimum=Infinity;
 for(let d=1;d<=3;d++)for(let k=1;k<=(bridge?d:d===3?2:1);k++){
  function rec(left,h,lo,f){
   if(!h){if(!left){count++;minimum=Math.min(minimum,f);}return;}
   for(let x=lo;x*h<=left;x++)if(possible(x))rec(left-x,h-1,x,f+score(x));
  }
  rec(A-3+d-k,k,3,0);
 }
 if(!count)throw Error("missing omission instances");
 return [count,minimum];
}
const cut134=[
 [11,122,11],[14,119,14],[17,116,116],[21,112,21],[25,108,25],[28,105,105],
 [32,101,32],[39,94,39],[43,90,43],[50,83,50],[61,72,61],[65,68,65]
];
const stages=[
 [134,[[11,123]],cut134,[49,53,54]],
 [135,[],[[11,123,11]],[54]],
 [136,[],[],[]],
 [137,[],[],[55]],
 [138,[],[],[]],
 [139,[],[],[56]],
];
for(const [a,Ebridge,Ecut,exception] of stages){
 const T=38,bridge=[],cut=[],sub=[],missed=[],F=litcap(70,a);
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
  const y=a-mode-x;
  if(!possible(x)||!possible(y)||score(x)+score(y)>=T||mode&&x===3)continue;
  if(mode&&c(x)+c(y)===T-1&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
  (mode?cut:bridge).push([x,y]);
 }
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++){
  const r=3*n-a,b=F.C[n][r],d=2*(a+1)-5*n;
  if(!d){sub.push("cubic");missed.push(n);}
  else {if(!Number.isInteger(b)||b<0)throw Error([a,n,r,b]);sub.push(n-b);if(n-b<T)missed.push(n);}
 }
 if(!eq(bridge,Ebridge)||!eq(cut,Ecut.map(x=>x.slice(0,2)))||!eq(missed,exception))throw Error([a,bridge,cut,sub,missed]);
 console.log("factor",a,T,JSON.stringify(bridge),JSON.stringify(cut),sub.join(","));
 for(const [x,y,A] of Ecut){
  const J=x+y-A+2, [count,v]=omit(A,false), f=A===14?4:v, g=score(J);
  if(f+g<T)throw Error(["cut",a,x,y,A,J,count,f,g]);
  console.log("cut",a,A,J,count,f,g);
 }
 if(a===134){
  const [count,min]=omit(123,true);
  if(count!==930||min!==34||3+min+1!==T||F.B[46][14]!==11||50-1-F.B[46][14]!==T||49-4!==4*11+1||49-12+1!==T)throw Error(["a134 arithmetic",count,min,F.B[46][14]]);
  console.log("reserve",123,count,min);
  console.log("ring",134,49,13,12,1);
  console.log("peel",134,50,16,46,14,F.B[46][14],T);
 }
 const X={134:[[53,25,51,22,14],[54,28,52,25,15]],135:[[54,27,52,24,15]],137:[[55,28,53,25,16]],139:[[56,29,54,26,16]]}[a]||[];
 for(const [n,r,N,R,b] of X){
  const d=2*(a+1)-5*n;
  if(r!==3*n-a||N!==n-2||R!==r-3||F.B[N][R]!==b||N-b+1<T||d<0||d>5)throw Error([a,n,r,N,R,b,d,F.B[N][R]]);
  console.log("cross",a,d,n,r,N,R,b,N-b+1);
 }
 strict[a]=T;
}
for(const [v,lo,hi] of [[2,2,5],[4,1,2],[6,2,3]])for(let l=lo;l<=hi;l++){
 const n=v+l,r=v/2,p=135-(3*n-r),take=38-score(p);
 if(take!==n-1-(v===6?1:0))throw Error(["saturated leaf",v,l,n,r,p,take]);
 console.log("leaf",v,l,n,r,p,score(p),take);
}

function auditTheta(L){
 const routes=[],E=[];let V=2;
 for(let j=0;j<3;j++){const path=[0];for(let i=1;i<L[j];i++)path.push(V++);path.push(1);
 for(let i=0;i+1<path.length;i++)E.push([path[i],path[i+1]]);routes.push(path);}
 const Q=E,A=Array.from({length:V},()=>[]);
 Q.forEach(([v,w],i)=>{A[v].push(i);A[w].push(i);});
 const ring=[];for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)ring.push(routes[i].slice(0,-1).concat(routes[j].slice(1).reverse()));
 const ebit=(v,w)=>Q.findIndex(([x,y])=>x===v&&y===w||x===w&&y===v);
 function exact(E,ports,separation){
 const Adj=Array(2*V).fill(0);for(const [v,w] of E){Adj[v]|=1<<w;Adj[w]|=1<<v;}
 const FULL=(1<<(2*V))-1;
 for(let drop=0;drop<2*V;drop++)for(let miss=drop+1;miss<2*V;miss++){
 const full=FULL^(1<<drop);
  let M=full^(1<<miss),seen=0,edges=0,comps=0;
  for(let q=M;q;q&=q-1){const v=31-Math.clz32(q&-q);for(let Z=Adj[v]&M;Z;Z&=Z-1)edges++;
   if(seen>>v&1)continue;comps++;
   let T=1<<v;while(T){const w=T&-T;T^=w;if(seen&w)continue;seen|=w;T|=(Adj[31-Math.clz32(w)]&M)&~seen;}
  }
  if(edges!==2*(2*V-2-comps))continue;
 if(ports.every(v=>M>>v&1)){
  if(!separation)continue;
  let reach=0,Q=1<<ports[0];while(Q){let x=Q&-Q;Q^=x;if(reach&x)continue;reach|=x;Q|=Adj[31-Math.clz32(x)]&M&~reach;}if(reach>>ports[1]&1)continue;
 }
  let W=M;
  while(W){let chose=false;for(let q=W;q;q&=q-1){const x=q&-q,d=Adj[31-Math.clz32(x)]&W;
    if(d&&!(d&(d-1))){W^=x|d;chose=true;break;}}
   if(!chose)break;
  }
  if(!W)return true;
 }
 return false;
}

 for(let p=2;p<V;p++)for(let q=p+1;q<V;q++){
 if(routes.some(R=>R.includes(p)&&R.includes(q)))continue;
 const P=[p,q];let n=0,fail=0,sep=0;
 function solve(v,choices){
 if(v===V){
  const e=(h,i)=>choices[h]>>A[h].indexOf(i)&1;
  if(ring.some(R=>R.length+R.filter((v,i)=>e(v,ebit(v,R[(i+R.length-1)%R.length]))!==e(v,ebit(v,R[(i+1)%R.length]))).length<7))return;
  const E=Array.from({length:V},(_,j)=>[2*j,2*j+1]).concat(Q.map(([x,y],i)=>[2*x+e(x,i),2*y+e(y,i)]));
  const ports=P.map(v=>2*v+(choices[v]>>2&1));n++;
  if(!exact(E,ports,false)){if(exact(E,ports,true))sep++;else fail++;}
  return;
 }
 const deg=A[v].length+(P.includes(v)?1:0);
 for(let q=0;q<1<<deg;q++){if(q&1)continue;if(deg===3&&(q===0||q===7))continue;solve(v+1,choices.concat(q));}
 }
 solve(0,[]);
 if(fail)throw Error(["theta failure", L,p,q,n,sep,fail]);
 console.log("theta",...L,p,q,n,n-sep-fail,sep,fail);
 }
}
auditTheta([2,2,2]);auditTheta([1,3,3]);auditTheta([2,2,3]);

const BASE25=[[0,1],[1,2],[2,3],[3,0],[4,5],[5,6],[6,7],[7,4],[0,8],[4,8]];

function hard25(){
const adj0=Array(9).fill(0);for(const [v,w] of BASE25){adj0[v]|=1<<w;adj0[w]|=1<<v;}
const canon=E=>E.map(a=>a.join(":")).join("|");
function pop(m){let p=0;while(m){m&=m-1;p++;}return p;}
const bad=[];
for(let N=0;N<512;N++){if(pop(N)!==4||adj0.some((a,v)=>(N>>v&1)&&(a&N)))continue;
 const A=adj0.concat(N);for(let z=N;z;z&=z-1)A[31-Math.clz32(z&-z)]|=512;
 function forest(M){let e=0,c=0,se=0;for(let z=M;z;z&=z-1){const v=z&-z;e+=pop(A[31-Math.clz32(v)]&M);if(v&se)continue;c++;let t=v;while(t){const x=t&-t;t^=x;if(x&se)continue;se|=x;t|=A[31-Math.clz32(x)]&M&~se;}}return e===2*(pop(M)-c);}
 let good=false;for(let p=0;p<10;p++)for(let q=p+1;q<10;q++)if(forest(1023^(1<<p)^(1<<q)))good=true;
 const L=Array.from({length:9},(_,i)=>i).filter(i=>N>>i&1);
 if(!good)bad.push(L);

}
return bad.map(L=>L.reduce((m,v)=>m|(1<<v),0));
}
const try25=hard25();if(!eq(try25,[170,298,330,394,418,420,424]))throw Error(try25);
const bitindex25=b=>31-Math.clz32(b);
function verifyBad25(){
 for(const N of try25){
  const V=10,Q=BASE25.slice();
  for(let v=0;v<9;v++)if(N>>v&1)Q.push([v,9]);
  const A=Array.from({length:V},()=>[]);
  Q.forEach(([u,v],i)=>{A[u].push(i);A[v].push(i);});
  const cyc=[];
  function cycle(root,v,path,ids,seen){
   if(path.length>6)return;
   for(const i of A[v]){const [x,y]=Q[i],w=x^y^v;
    if(w===root&&path.length>=3&&path[1]<path.at(-1)){cyc.push([path,ids.concat(i)]);continue;}
    if(w<=root||seen>>w&1)continue;cycle(root,w,path.concat(w),ids.concat(i),seen|(1<<w));
   }
  }
  for(let v=0;v<V;v++)cycle(v,v,[v],[],1<<v);
  let pass=0,fail=0;
  function solve(v,D){
   if(v!==V){const d=A[v].length;for(let m=0;m<1<<d;m+=2){
     let s=0;for(let z=m;z;z&=z-1)s++;if(s>2||d-s>2)continue;solve(v+1,D.concat(m));
    }return;}
   const e=(u,i)=>D[u]>>A[u].indexOf(i)&1;
   for(const [P,edges] of cyc){let len=P.length;
    for(let k=0;k<P.length;k++)len+=e(P[k],edges[k])!==e(P[k],edges[(k+P.length-1)%P.length]);
    if(len<7)return;
   }
   const L=Array(2*V).fill(0);function add(u,v){L[u]|=1<<v;L[v]|=1<<u;}
   for(let v=0;v<V;v++)add(2*v,2*v+1);
   Q.forEach(([u,v],i)=>add(2*u+e(u,i),2*v+e(v,i)));
   let seen=new Set();
   function detect(M){
    const parent=Array(2*V).fill(-1),depth=Array(2*V).fill(0);
    let on=0;
    function walk(u,p){
     on|=1<<u;parent[u]=p;depth[u]=p<0?0:depth[p]+1;
     for(let z=L[u]&M;z;z&=z-1){const x=bitindex25(z&-z);if(x===p)continue;
      if(!(on>>x&1)){const ans=walk(x,u);if(ans)return ans;}
      else if(depth[x]<depth[u]){let R=(1<<u)|(1<<x),y=parent[u];while(y!==x){R|=1<<y;y=parent[y];}return R;}
     }
     return 0;
    }
    for(let z=M;z;z&=z-1){const x=bitindex25(z&-z);if(on>>x&1)continue;const ans=walk(x,-1);if(ans)return ans;}
    return 0;
   }
   function pairs(M){
    let n=0;
    while(M){let chose=false;
     for(let z=M;z;z&=z-1){const x=z&-z,F=L[bitindex25(x)]&M;
      if(!F){M^=x;chose=true;break;}
      if(!(F&(F-1))){M^=x|F;n++;chose=true;break;}
     }
     if(!chose)throw Error("pair forest");
    }return n;
   }
   function dfs(M,k){if(seen.has(M))return false;seen.add(M);
    const C=detect(M);if(!C)return pairs(M)>=8;if(!k)return false;
    for(let z=C;z;z&=z-1)if(dfs(M^(z&-z),k-1))return true;return false;
   }
   if(dfs((1<<(2*V))-1,4))pass++;else fail++;
  }
  solve(0,[]);
  if(fail||!pass)throw Error([N,pass,fail]);
  console.log("local-a25",N,cyc.length,pass,fail);
 }
}
verifyBad25();
