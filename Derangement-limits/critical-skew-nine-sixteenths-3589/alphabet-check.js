const N=8;
function* permutations(n,pre=[],used=0){
 if(pre.length===n){yield pre.slice();return;}
 for(let x=1;x<=n;x++) if(!(used>>x&1)){
  pre.push(x);yield* permutations(n,pre,used|1<<x);pre.pop();
 }
}
const cat=[1,1,2,5,14,42,132,429,1430];
function avoiding123(p){
 for(let a=0;a<p.length;a++)for(let b=a+1;b<p.length;b++)if(p[a]<p[b])for(let c=b+1;c<p.length;c++)if(p[b]<p[c])return false;return true;
}
function descending(p){return p.every((x,i)=>i===0||p[i-1]>x);}
function factors(p,skew){
 let out=[], start=0,min=Infinity,max=0;
 for(let i=0;i<p.length;i++){
  min=Math.min(min,p[i]);max=Math.max(max,p[i]);
  if(skew?min===p.length-i:max===i+1){out.push(p.slice(start,i+1));start=i+1;}
 }
 return out;
}
function onlyOneOrTwo12(p){
 let f=factors(p,true),d=f.filter(x=>x.length===2&&x[0]<x[1]);
 return f.length>=2&&f.every(x=>x.length===1||(x.length===2&&x[0]<x[1]))&&
 (d.length===1||(d.length===2&&f[0].length===2));
}
function type(p){
 if(!p.length||factors(p,true).length!==1)return 0;
 if(avoiding123(p))return 1;
 let f=factors(p,false),idx=f.map((b,i)=>descending(b)?-1:i).filter(i=>i>=0);
 if(idx.length===0)return f.length>=3?2:0;
 if(idx.length>1)return 0;
 let a=idx[0],b=f.length-1-a,q=f[a];if(!avoiding123(q))return 0;
 if((a===1&&b===0)||(a===0&&b===1)||(a===1&&b===1))return 3;
 if((a===2&&b===0)||(a===0&&b===2))return onlyOneOrTwo12(standard(q))?4:0;
 return 0;
}
function standard(p){return p.map(x=>1+p.reduce((s,y)=>s+(y<x),0));}
function mult(A,B){return A.map((_,i)=>A.slice(0,i+1).reduce((s,a,j)=>s+a*B[i-j],0));}
let I=[0,...Array(N).fill(1)],I2=mult(I,I),I3=mult(I2,I),F=cat.map((x,n)=>n?x-I[n]-I2[n]:0),F0=cat.map((x,n)=>Math.max(0,n-1)-(n===2)+Math.max(0,n-3)),B=[0];for(let n=1;n<=N;n++)B[n]=I3[n]+B.reduce((a,b)=>a+b,0);
let C=mult(I.map((x,n)=>2*x+I2[n]),F),D=mult(I2,F0).map(x=>2*x),pat=0,all=0,norm=[];
for(let n=1;n<=N;n++){
 let T=[0,0,0,0,0];
 for(let p of permutations(n)){
  all++;
  let t=type(p);T[t]++;if(!t)continue;
  for(let mask=1;mask<1<<n;mask++){
   let q=standard(p.filter((_,i)=>mask>>i&1));pat++;
   if(factors(q,true).length===1&&!type(q))throw Error('pattern '+p+' => '+q);
  }
 }
 let E=[cat[n-1],B[n],C[n],D[n]];
 if(T.slice(1).some((x,j)=>x!==E[j]))throw Error('coefficient '+n+' '+T+' '+E);norm.push(T.slice(1));
}
console.log(JSON.stringify({all,pat,norm}))
