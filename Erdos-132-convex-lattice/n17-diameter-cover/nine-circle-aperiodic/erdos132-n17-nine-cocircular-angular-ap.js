// Node.js >=16. Exact critical angular nine-term progression audit.
// X=2*cos(theta/2). All recurrence, arithmetic, and gcd work is
// in integer polynomials (field operations are over Q).
const Z=0n,O=1n;
const sq=x=>m(x,x);
const zero=x=>x.every(y=>y===Z);
const trim=a=>{while(a.length>1&&!a.at(-1))a.pop();return a;};
const plus=(a,b,k=O)=>trim(Array.from({length:Math.max(a.length,b.length)},(_,j)=>(a[j]??Z)+(b[j]??Z)*k));
const scale=(a,k)=>trim(a.map(x=>x*k));
function m(a,b){let c=Array(a.length+b.length-1).fill(Z);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c);}
const ig=(a,b)=>{if(a<Z)a=-a;if(b<Z)b=-b;while(b)[a,b]=[b,a%b];return a;};
function primitive(a){
 if(zero(a))return [Z];let g=a.reduce((u,v)=>ig(u,v),Z);if(a.at(-1)<Z)g=-g;
 return a.map(x=>x/g);
}
function gcd(a,b){
 a=primitive(a);b=primitive(b);
 while(!zero(b)){
   if(b.length===1)return [O];
   const B=b.at(-1);
   while(a.length>=b.length&&!zero(a)){
     const d=a.length-b.length,A=a.at(-1);
     a=primitive(scale(a,B).map((v,i)=>v-A*(b[i-d]??Z)));
   }
   [a,b]=[b,a];
 }
 return a;
}
function quot(a,b){
 a=primitive(a);b=primitive(b);
 const B=b.at(-1), q=Array(Math.max(1,a.length-b.length+1)).fill(Z);
 while(a.length>=b.length&&!zero(a)){
  const d=a.length-b.length,A=a.at(-1);
  for(let i=0;i<q.length;i++)q[i]*=B;
  q[d]+=A;
  a=trim(scale(a,B).map((v,i)=>v-A*(b[i-d]??Z)));
 }
 if(!zero(a))throw Error("nonexact division");
 return primitive(q);
}

function ck(ok,msg){if(!ok)throw Error(msg);}
function remove(a,f){
 let g;
 while(a.length>1&&(g=gcd(a,f)).length>1)a=quot(a,g);
 return a;
}

const T=[[2n],[0n,1n]];
for(let i=2;i<=34;i++)T.push(plus(m(T[i-1],T[1]),T[i-2],-O));
const W=Array.from({length:8},(_,i)=>plus([2n],T[2*i+2],-O));
const forbidden=Array.from({length:17},(_,i)=>plus(T[2*i+2],[2n],-O));
function checkArc(a){
 const s=[...new Set(Array.from({length:9},(_,r)=>Math.abs(2*(r-4)-a)))].map(j=>T[j]), n=s.length;
 let total=0,constant=0,phase=0,circle=0,unresolved=0;
 const By=[],memo=new Map();
 const perm=(n,k)=>{let r=1;for(let i=0;i<k;i++)r*=n-i;return r;};
 function strip(g){
  if(zero(g)||g.length<2)return g;
  g=primitive(g);
  const k=g.join();
  if(!memo.has(k)){
   for(const f of forbidden)g=remove(g,f);
   memo.set(k,g);
  }
  return memo.get(k);
 }
 for(let u=0;u<8;u++)for(let v=0;v<8;v++)if(u!==v){
  const alpha=plus(W[v],W[u],-O), beta=plus(s[0],s[1],-O);
  const alpha2=sq(alpha), beta2=sq(beta), unit=plus(alpha2,beta2,-O);
  if(zero(unit)){
   const cnt=perm(6,n-2);total+=cnt;circle+=cnt;continue;
  }
  const anchor=primitive(plus(plus(m(beta2,plus([O],W[u],-O)),alpha2),m(m(alpha,beta),s[0]),-O));
  const R=s.map(sk=>W.map(w=>primitive(plus(m(alpha,plus(s[0],sk,-O)),m(beta,plus(w,W[u],-O)),-O))));
  const C=[u,v];
  function dfs(k,g,used){
   if(!zero(g)&&g.length===1){const cnt=perm(8-k,n-k);total+=cnt;constant+=cnt;return;}
   g=strip(g);
   if(!zero(g)&&g.length===1){const cnt=perm(8-k,n-k);total+=cnt;phase+=cnt;return;}
   if(!zero(g)&&gcd(g,unit).length===g.length){
    const cnt=perm(8-k,n-k);total+=cnt;circle+=cnt;return;
   }
   if(k===n){
    total++;unresolved++;By.push([C.slice(),g.map(String)]);return;
   }
   for(let w=0;w<8;w++)if(!(used&(1<<w))){
    C.push(w);
    dfs(k+1,gcd(g,R[k][w]),used|(1<<w));
    C.pop();
   }
  }
  dfs(2,anchor,(1<<u)|(1<<v));
 }
 return {a,n,total,constant,phase,circle,unresolved,By};
}

const expected=[[5,6720,5740,600,380,0],[5,6720,6220,360,140,0],[6,20160,17580,1080,1500,0],[6,20160,19260,720,180,0],[7,40320,36600,720,3000,0],[7,40320,39120,720,480,0],[8,40320,36360,720,3240,0],[8,40320,39720,0,600,0]];
for(let a=0;a<8;a++){
 const {By,...r}=checkArc(a);
 if(By.length||[r.n,r.total,r.constant,r.phase,r.circle,r.unresolved].join()!==expected[a].join())throw Error("audit counts changed");
 console.log(JSON.stringify(r));
}
