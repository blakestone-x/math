// Node.js exact small-input checks of the binary reduction.
// We compare brute subset sum against H-membership of a after independently
// checking d=1, gcd(a,b)=1 and all minimality-proving parity/size conditions.
let tests=0;
function gcd(x,y){while(y)[x,y]=[y,x%y];return x}
function hasSum(W,T,i=0){
 if(T===0)return true;if(T<0||i>=W.length)return false;
 for(let j=0;j*W[i]<=T;j++)if(hasSum(W,T-j*W[i],i+1))return true;
 return false
}
for(let n=2;n<=4;n++)for(let mask=0;mask<4**n;mask++){
 let v=Array.from({length:n},(_,i)=>1+Math.floor(mask/4**i)%4);
 for(let T=1;T<=v.reduce((x,y)=>x+y,0);T++){
   let yes=Array.from({length:1<<n},(_,m)=>v.reduce((z,x,i)=>z+(m>>i&1)*x,0)).includes(T);
   let R=Math.max(n,T,n*Math.max(...v))+2,W=[];
   let U=n*R**(n+1)+T;
   for(let i=0;i<n;i++){let b=R**(n+1)+R**(i+1);W.push(b,b+v[i]);U+=R**(i+1)}
   let a=2*U,g=W.reduce(gcd),D=2*a*g+1,
       B=[0,...W.map(x=>2*x),D],A=B.map(x=>a+x),d=B.reduce(gcd),
       H=[...new Set([...B,...B.map(x=>D-x)])].filter(x=>x>0&&x<=a);
   if(!Number.isSafeInteger(D)||d!==1||gcd(a,a+D)!==1||
      A.slice(0,-1).some(x=>x%2||x>=2*a)||A.at(-1)%2!==1||hasSum(H,a)!==yes)
       throw Error(JSON.stringify({n,v,T,yes,U,D,B}));
   tests++
 }
}
console.log({tests,result:"PASS"});
// Expected: { tests: 3120, result: 'PASS' }.
