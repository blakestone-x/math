// Node.js: exact non-proof diagnostic for the eventual union formula.
let count=0,checks=0,yes=0,no=0,strict=null;
function gcd(x,y){while(y)[x,y]=[y,x%y];return x}
for(let mask=1;mask<1<<11;mask++){
 let A=[];
 for(let i=0;i<11;i++)if(mask>>i&1)A.push(i+2);
 if(A.length<2||A.reduce(gcd)!==1)continue;
 let R=[true],minimal=true;
 for(let s=1;s<=A.at(-1);s++){
   let reducible=A.some(x=>x<s&&R[s-x]);
   if(A.includes(s)&&reducible){minimal=false;break}
   R[s]=A.includes(s)||reducible
 }
 if(!minimal)continue;
 let a=A[0],b=A.at(-1),d=A.slice(1).map(x=>x-a).reduce(gcd),
 D=(b-a)/d,B=A.map(x=>(x-a)/d),C=B.map(x=>D-x),
 U=[...B,...C].filter(x=>x>0);
 let m=Math.max(1,D*(D-1)),K=Math.ceil(2*m*b/a),
 L=Math.floor((K+a)*b/a),bits=[1n],
 H=Array((K+a)*b*b+1).fill(false),V=Array(b+1).fill(false),W=Array(b+1).fill(false);
 H[0]=V[0]=W[0]=true;
 for(let h=1;h<H.length;h++)H[h]=U.some(x=>x<=h&&H[h-x]);
 for(let h=1;h<=b;h++){
   V[h]=B.some(x=>x>0&&x<=h&&V[h-x]);
   W[h]=C.some(x=>x>0&&x<=h&&W[h-x])
 }
 if(H[a])yes++;else no++;
 if(H[a]&&(!V[a]||!W[b])&&!strict)strict={A,a,b,d,B,C};
 // Bit s records that integer s is a sum of exactly k atoms.
 for(let k=1;k<=L;k++){
   let t=0n;
   for(let x of A)t|=bits[k-1]<<BigInt(x);
   bits.push(t)
 }
 for(let k=K;k<K+a;k++){
   for(let l=Math.ceil(k*a/b);l<=Math.floor(k*b/a);l++){
     let h=(l*b-k*a)/d,g=(k*b-l*a)/d;
     let predicted=(l-k)%d===0&&H[h]&&H[g];
     if(predicted!==Boolean(bits[k]&bits[l]))throw Error(JSON.stringify({A,k,l,h,g,predicted}));
     checks++
   }
 }
 count++;
}
console.log({count,checks,yes,no,strict});
// Expected: count=147, checks=71833, yes=143, no=4,
// strict={A:[3,7,8],a:3,b:8,d:1,B:[0,4,5],C:[5,1,0]}.
