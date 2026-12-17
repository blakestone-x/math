// Exact diagnostics for the multi-summand dichotomy. No role in proof.
const mods=[[5],[7],[8],[2,4],[2,2,2],[9],[3,3],[10],[12],[2,6],[15],[16],[4,4],[18],[3,6],[20],[24],[4,6],[27],[3,3,3],[30]];
function group(ds){
 const n=ds.reduce((a,b)=>a*b,1),A=Array.from({length:n},()=>new Uint16Array(n));
 for(let x=0;x<n;x++)for(let y=0;y<n;y++){let a=x,b=y,z=0,m=1;for(const d of ds){z+=((a%d+b%d)%d)*m;a=Math.floor(a/d);b=Math.floor(b/d);m*=d;}A[x][y]=z;}
 return {n,A};
}
let cases=0, pos=0, low=0, sharp=0, state=12648430;
function rand(){state^=state<<13;state^=state>>>17;state^=state<<5;return state>>>0;}
function test(G,sets,expect=false){
 const {n,A}=G,k=sets.length,s=sets.reduce((z,x)=>z+x.length,0),T=Math.min(...sets.map(x=>x.length));let arr=Array(n).fill(0);arr[0]=1;
 for(const set of sets){const next=Array(n).fill(0);for(let a=0;a<n;a++)if(arr[a])for(const b of set)next[A[a][b]]+=arr[a];arr=next;}
 const R_min=Math.min(...arr.filter(r=>r>0));
 for(let t=1;t<=T;t++){
  cases++;const d=t*(s-(k-1)*t)-arr.reduce((z,v)=>z+Math.min(t,v),0);if(d<=0){if(t===expect)throw Error("missing positive sharp witness");continue}
  pos++;
  const R=R_min>=t?R_min:Math.max(...arr.filter(r=>r>0&&r<t));
  const X=arr.map(v=>v>=t),h=Array.from({length:n},(_,i)=>i).filter(y=>X.every((z,a)=>z===X[A[a][y]])).length;
  if(!X.includes(true)||arr.includes(t)||h<=t)throw Error("gap/stabilizer");
  const b=R>=t?(k-1)*t*(h-t):(t-1)*(h-(k-1)*t)-(R-1)*(h-t);
  if(d>b||(R<t&&h<=(k-1)*t))throw Error("deficit");
  if(R<t)low++;
  if(t===expect){if(d!==b||R>=t)throw Error("wrong sharpness");sharp++;}
 }
}
for(const ds of mods){const G=group(ds),n=G.n;
 for(let k=3;k<=6;k++)for(let j=0;j<500;j++){
  const sets=Array.from({length:k},()=>[]);
  for(let i=0;i<k;i++){
   const density=40+rand()%910;
   for(let a=0;a<n;a++)if(rand()%1000<density)sets[i].push(a);
   if(!sets[i].length)sets[i].push(rand()%n);
  }
  test(G,sets);
 }
}
for(let k=3;k<=8;k++)for(let h=2;h<=20;h++){const G=group([h,k]);
 for(let t=2;t<=h;t++)for(let R=1;R<t;R++){
  if((t-1)*(h-(k-1)*t)-(R-1)*(h-t)<=0)continue;
  const H=Array.from({length:h},(_,i)=>i);
  const sets=[H.concat(H.slice(0,R).map(x=>x+h)),...Array.from({length:k-2},()=>H.concat([h])),H];
  test(G,sets,t);
 }
}
const result={cases,pos,low,sharp};globalThis.console?.log(JSON.stringify(result));result;