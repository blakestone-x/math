function verify(){
 const mod=(x,n)=>(x%n+n)%n; let out=[],E1=0,E2=0,total=0;
 for(let r=4;r<=10;r++){
   let m=3**(r-2), k=m/3,t=(m+1)/2,N=3*m,size=3*N;
   const e=j=>j>=2*k&&2*j<=5*k-3?1:2;
   const B=(i,j)=>{if(i===1)return Math.floor(mod(j+t,m)/k);if(i===0){if(j===0)return 2;if(j===2*k)return 0;return Math.floor(j/k)}let z=mod(j+1,m);if(z===0)return 1;return Math.ceil(z/k)-1+(z===2*k?1:0)};
   // independent beta2 endpoint correction: z=k ->0, k<z<2k ->1, z=2k->2, z>2k->2
   for(let i=0;i<3;i++)for(let j=0;j<k;j++){let s=new Set([B(i,j),B(i,j+k),B(i,j+2*k)]);if(s.size!==3)throw Error('E1');E1++}
   for(let d=0;d<m;d++){let vals=[];for(let i=0;i<3;i++){let j=mod(t*(d-i),m);vals.push(mod(B(i,j)-i*e(j)-(j+d>=m?1:0),3))}if(new Set(vals).size!==3)throw Error('E2');E2++}
   const n=BigInt(N),M=BigInt(m),A=[1n,1n+M,((1n+M)**2n)%n],norm=x=>((x%n)+n)%n;
   const mul=(p,q)=>[norm(p[0]+A[p[1]]*q[0]),(p[1]+q[1])%3];
   const inv=p=>[norm(-A[(3-p[1])%3]*p[0]),(3-p[1])%3];
   const id=p=>3*Number(p[0])+p[1];
   const read=a=>[BigInt(Math.floor(a/3)),a%3];
   const sigma=new Int32Array(size),tau=new Int32Array(size);
   for(let j=0;j<m;j++)for(let i=0;i<3;i++)for(let h=0;h<3;h++){
     let x=[BigInt(j+m*mod(2*j*h+i*e(j),3)),h];
     let y=[BigInt(mod(3*j+i,m)+m*mod((1-j)*h+B(i,j)+(1+j-i)*i,3)),mod(-h+i,3)];
     sigma[id(x)]=id(y);tau[id(y)]=id(x);
   }
   function record(l,ys){for(let i=0;i<4;i++){let a=id(ys[i]);if(l[i][a])throw Error('collision');l[i][a]=1;}}
   let old=Array.from({length:4},()=>new Uint8Array(size)),latest=Array.from({length:4},()=>new Uint8Array(size));
   for(let a=0;a<size;a++){
     let x=read(a),s=read(sigma[a]),t=read(tau[a]);
     record(old,[s,mul(s,x),mul(inv(x),s),mul(mul(inv(x),s),x)]);
     record(latest,[t,mul(x,t),mul(inv(x),t),mul(mul(inv(t),x),t)]);
   }
   if([...old,...latest].some(s=>s.some(v=>v!==1)))throw Error('omission');
   total+=size;out.push({r,size});
 }
 return {E1,E2,total,checks:8*total,out};
}
console.log(JSON.stringify(verify()));