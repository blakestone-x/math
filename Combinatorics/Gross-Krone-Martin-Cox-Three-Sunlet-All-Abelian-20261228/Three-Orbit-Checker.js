// Exact modular rank of reduced ordinary 3-sunlet Jacobian.
const P=1009, mod=x=>((x%P)+P)%P;
function pow(x,k){let z=1;while(k){if(k&1)z=mod(z*x);x=mod(x*x);k>>=1}return z}
function rank(R,N){let d=0;for(let c=0;c<N&&d<R.length;c++){let i=d;while(i<R.length&&!R[i][c])i++;if(i==R.length)continue;[R[i],R[d]]=[R[d],R[i]];let r=R[d],z=pow(r[c],P-2);for(let j=c;j<N;j++)r[j]=mod(r[j]*z);for(let i=d+1;i<R.length;i++){let v=R[i][c];if(v)for(let j=c;j<N;j++)R[i][j]=mod(R[i][j]-v*r[j])}d++}return d}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}

function test(p,d,h){
 let M=p**d, R=p**h, orb=a=>a==0?0:a<R?1:2, plus=(a,b)=>{let s=0,t=1;for(let i=0;i<d;i++,t*=p){s+=((a%p+b%p)%p)*t;a=Math.floor(a/p);b=Math.floor(b/p)}return s},idx=M/R;
 let E=idx==2?[1,0,1]:[1,1,1],F=idx==2?[0,1,0]:[0,0,1],D=[2,5,11],rows=[],patterns=new Set();
 for(let a=0;a<M;a++)for(let b=0;b<M;b++){let A=orb(a),B=orb(b),C=orb(plus(a,b));patterns.add([A,B,C].join());let z=mod(E[A]*D[C]+F[A]*D[B]),v=Array(15).fill(0);v[B]=z;v[3+C]=z;v[6+C]=mod(v[6+C]+E[A]*D[C]);v[6+B]=mod(v[6+B]+F[A]*D[B]);v[9+A]=D[C];v[12+A]=D[B];rows.push(v)}
 let r=rank(rows,15),e=idx==2?10:11,pcount=10+(R>=3?1:0)+(idx>=3?1:0);if(r!=e||patterns.size!=pcount)throw Error("bad "+[p,d,h,r,patterns.size]);return {p,d,h,M,R,idx,patterns:patterns.size,rank:r};
}
for(let p of [2,3,5])for(let d=2;d<=4;d++){if(p**d>100)continue;for(let h=1;h<d;h++)console.log(JSON.stringify(test(p,d,h)))}