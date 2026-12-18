// Run with Node.js. Exact integer replay; this is a finite check, not the proof.
const cases = Array.from({length:96},(_,i)=>5+2*i);
const bin = (n,j) => {if(j<0||j>n)return 0n;let c=1n;for(let i=1;i<=j;i++)c=c*BigInt(n-i+1)/BigInt(i);return c;};
function div(a,b){a=a.slice();let q=Array(a.length-b.length+1).fill(0n);for(let i=q.length-1;i>=0;i--){q[i]=a[i+b.length-1];for(let j=0;j<b.length;j++)a[i+j]-=q[i]*b[j];}if(a.some(Boolean))throw Error("division");return q;}
let cc={};function phi(d){if(d in cc)return cc[d];let f=Array(d+1).fill(0n);f[0]=-1n;f[d]=1n;for(let e=1;e<d;e++)if(d%e===0)f=div(f,phi(e));return cc[d]=f;}
function trim(a,p){a=a.map(x=>((x%p)+p)%p);while(a.length&&!a[a.length-1])a.pop();return a;}
function coprime(a,b,p){a=trim(a,p);b=trim(b,p);while(a.length){let c=b.slice(),k=1n;while(k*a[a.length-1]%p!==1n)k++;for(let i=c.length-a.length;i>=0;i--){let s=c[i+a.length-1]*k%p;for(let j=0;j<a.length;j++)c[i+j]=(c[i+j]-s*a[j])%p;}b=a;a=trim(c,p);}return b.length===1;}
let count=0,vertices=0,inequalities=0;
for(let n of cases)for(let u of [n-1,n,n+1])for(let p=3;p<=u;p+=2){
  if(u%p||Array.from({length:p-2},(_,i)=>i+2).some(i=>p%i===0)||p===3&&u!==n)continue;
  let k=u,a=0;while(k%p===0){k/=p;a++;}let pB=BigInt(p);
  for(let d=1;d<=k;d++){if(k%d)continue;let st=d===1?3:d===2?1:0;let vs=[[st,a-(u===n&&p===3&&d===1?1:0)]];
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
console.log(JSON.stringify({count,vertices,inequalities}));
