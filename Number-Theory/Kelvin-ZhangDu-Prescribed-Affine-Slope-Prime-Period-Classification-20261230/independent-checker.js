const assert=(x,m)=>{if(!x)throw Error(m)};
const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a};
const inv=(a,h)=>{for(let i=0;i<h;i++)if(a*i%h===1)return i;throw Error("inverse")};
const primeFactors=n=>{let p=[];for(let k=2;k*k<=n;k++)if(n%k===0){p.push(k);while(n%k===0)n/=k}if(n>1)p.push(n);return p};
let crt=0,positive=0;
for(let h=2;h<=260;h++)for(let a=1;a<h;a++)if(gcd(a,h)===1){
 let q=inv(a,h), direct=true, cover=new Set();
 for(let p=1;p<h;p++)if(gcd(p,h)===1)for(let x of [a+q*p,-a-q*p,a*p+q,-a*p-q])cover.add((x%h+h)%h);
 for(let n=0;n<h;n++)if([n+a,n-a,n+q,n-q].every(x=>gcd(x,h)>1)){direct=false;break}
 assert(direct===(cover.size===h),"residue cover");
 let ps=primeFactors(h), types=ps.map(p=>a*a%p===1?"A":a*a%p===p-1?"B":"C");
 let pred=h%2===1&&(ps.length===1||(ps.length===2&&!(types[0]===types[1]&&types[0]!=="C"))||(ps.length===3&&types.every(t=>t==="C")));
 assert(pred===direct,"CRT");crt++;positive+=+pred;
}
const mul=(A,B)=>[A[0]*B[0]+A[1]*B[2],A[0]*B[1]+A[1]*B[3],A[2]*B[0]+A[3]*B[2],A[2]*B[1]+A[3]*B[3]];
const det=A=>{let u=A[0]*A[3],v=A[1]*A[2];assert(Number.isSafeInteger(u)&&Number.isSafeInteger(v)&&Number.isSafeInteger(u-v),'safe integer');return u-v}, adj=A=>[A[3],-A[1],-A[2],A[0]];
const scale=(A,k)=>A.map(x=>x*k), sub=(A,B)=>A.map((x,j)=>x-B[j]), entrygcd=A=>A.reduce(gcd,0);
let fixtures=0,checks=0,integral=0,boundary=0;
for(let a=1;a<=4;a++)for(let b=1;b<=4;b++)for(let c=1;c<=4;c++)for(let e=1;e<=4;e++){
 let M=[a,b,c,e],r=det(M);if(r<=0)continue;
 for(let ux=-3;ux<=3;ux++)for(let uy=1;uy<=3;uy++)if(gcd(ux,uy)===1)
 for(let vx=-3;vx<=3;vx++)for(let vy=-3;vy<=3;vy++)if(gcd(vx,vy)===1){
   let P=[ux,vx,uy,vy],h=det(P);if(h<=0)continue;
   let m=r*h,K=scale(mul(mul(mul(P,[1,0,0,0]),adj(P)),M),r);
   let d=m/gcd(m,entrygcd(K)), complement=sub(scale(M,m),K);
   if(K.some(x=>x<=0)||complement.some(x=>x<=0))continue;
   let T=7;if(K.some((x,j)=>T*x<m*M[j]||T*complement[j]<m*M[j]))continue;
   fixtures++;
   for(let z=1;z<=r;z++)if(r%z===0)for(let sign of [-1,1])for(let p of [101,103]){
    for(let [k,l] of [[sign*z,-sign*r/z*p],[sign*z*p,-sign*r/z]]){
      let H=mul(mul(mul(P,[0,l,k,0]),adj(P)),M);
      for(let n=0;n<d;n++){
       let X=K.map((x,j)=>n*x+H[j]),Y=sub(scale(M,m*n),X);
       assert(det(X)===m*m*p&&det(Y)===m*m*p,"det");
       let a0=X.every(x=>x%m===0),a1=X.map((x,j)=>x+d*K[j]).every(x=>x%m===0);
       assert(a0===a1,"period");checks++;integral+=+a0;
       for(let j=0;j<4;j++){if(T*K[j]===m*M[j]){assert((T*X[j]>n*m*M[j])===(H[j]>0),"lower");boundary++}if(T*complement[j]===m*M[j]){assert((T*Y[j]>n*m*M[j])===(H[j]<0),"upper");boundary++}}
      }
    }
   }
 }
}
console.log(JSON.stringify({crt,positive,fixtures,checks,integral,boundary}));