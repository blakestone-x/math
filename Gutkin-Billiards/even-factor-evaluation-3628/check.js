// Run with Node.js. Exact integer replay; this is a finite check, not the proof.
const cases = Array.from({length:124},(_,i)=>4+2*i);
const bin = (n,j) => {if(j<0||j>n)return 0n;let c=1n;for(let i=1;i<=j;i++)c=c*BigInt(n-i+1)/BigInt(i);return c;};
function div(a,b){a=a.slice();let q=Array(a.length-b.length+1).fill(0n);for(let i=q.length-1;i>=0;i--){q[i]=a[i+b.length-1];for(let j=0;j<b.length;j++)a[i+j]-=q[i]*b[j];}if(a.some(Boolean))throw Error("division");return q;}
let cc={};function phi(d){if(d in cc)return cc[d];let f=Array(d+1).fill(0n);f[0]=-1n;f[d]=1n;for(let e=1;e<d;e++)if(d%e===0)f=div(f,phi(e));return cc[d]=f;}
function trim(a,p){a=a.map(x=>((x%p)+p)%p);while(a.length&&!a[a.length-1])a.pop();return a;}
function coprime(a,b,p){a=trim(a,p);b=trim(b,p);while(a.length){let c=b.slice(),k=1n;while(k*a[a.length-1]%p!==1n)k++;for(let i=c.length-a.length;i>=0;i--){let s=c[i+a.length-1]*k%p;for(let j=0;j<a.length;j++)c[i+j]=(c[i+j]-s*a[j])%p;}b=a;a=trim(c,p);}return b.length===1;}
let count=0,vertices=0,inequalities=0;
for(let n of cases)for(let u of [n-1])for(let p=5;p<=u;p+=2){
  if(u%p||Array.from({length:p-2},(_,i)=>i+2).some(i=>p%i===0))continue;
  let k=u,a=0;while(k%p===0){k/=p;a++;}let pB=BigInt(p);
  for(let d=1;d<=k;d++){if(k%d)continue;let st=d===1?3:0;let vs=[[st,a]];
    for(let i=1;i<=a;i++)if(p**i>st)vs.push([p**i,a-i]);
    if(vs.length===1&&vs[0][1]===0)continue;
    let F=phi(d);
    for(let j=st;j<=p**a;j++){let v=Array(d).fill(0n);for(let [power,c] of [[n+1,n-1],[n,-n-1],[1,n+1],[0,1-n]]){
       if(power>=j)v[(power-j)%d]+=BigInt(c)*bin(power,j);}
      for(let i=v.length-F.length;i>=0;i--){let r=v[i+F.length-1];for(let s=0;s<F.length;s++)v[i+s]-=r*F[s];}
      v=v.slice(0,F.length-1);
      let exact=vs.find(([x,y])=>x===j);
      if(exact){let m=pB**BigInt(exact[1]);if(v.some(x=>x%m)||!coprime(v.map(x=>x/m),F,pB))throw Error(JSON.stringify({n,u,p,d,j,exact}));vertices++;}
      else {let [,h]=vs.filter(([x,y])=>x<j).at(-1);let m=pB**BigInt(h);if(v.some(x=>x%m))throw Error(JSON.stringify({n,u,p,d,j,h}));inequalities++;}
    }
    count++;
  }
}
let evals=0;
for(const n of cases){
  const A=BigInt(n-1),B=BigInt(n+1),D=BigInt(n-2);
  const P=Array(n+2).fill(0n);
  P[0]=-A;P[1]=B;P[n]=-B;P[n+1]=A;
  const Q=div(P,[-1n,3n,-3n,1n]);
  const h=Q.reduce((x,c,j)=>x+c*A**BigInt(j)*B**(D-BigInt(j)),0n);
  const minus=Q.reduce((x,c,j)=>x+(j%2?-c:c),0n);
  if(h!==BigInt(n/2)*A**BigInt(n)||minus!==BigInt(n/2))throw Error("evaluation "+n);
  evals++;
}
const expected={5:[[2,2],[10,2],[12,8]],7:[],11:[]};
for(const q of [5,7,11]){
  const n=3*q+1,N=BigInt(n),p=BigInt(q),pairs=[];
  for(let d=2;d<n-2;d+=2)if(d%q===0||(d+3)%q===0)
    for(let c=1;c<=n/2;c++)if(n/2%c===0&&(BigInt(c)*3n**(N-1n)-2n**BigInt(d))%p===0n)
      pairs.push([d,c]);
  if(JSON.stringify(pairs)!==JSON.stringify(expected[q]))throw Error("finite residue mismatch");
  for(const [d,c] of pairs)if(N**BigInt(d)<=3n**N*BigInt(c)&&3n**N*BigInt(c)<=3n*(2n*N)**BigInt(d))
      throw Error("height mismatch");
}
console.log(JSON.stringify({count,vertices,inequalities,evals,finiteTables:3}));
