let count=0,eq=0,non=0;
for(let D=2;D<=6;D++) for(let m=2;m<=24;m++) {
 let a=[];
 function rec(j,last,left){
  if(j===D-1){
   if(left>last)return;
   a[j]=left;
   if(a.filter(x=>x>0).length<=1)return;
   for(let t=1;t<=5;t++){
    let M=BigInt(m),d=BigInt(D),T=BigInt(t),P=M**T,Q=M**(2n*T);
    let S=a.reduce((s,x)=>s+BigInt(x)*(P-BigInt(x)**T)**2n,0n);
    let U=M*Q-a.reduce((s,x)=>s+BigInt(x)**(2n*T+1n),0n);
    let L=S*(d**T+1n),R=U*(d**T-1n);
    count++;
    if(L>R)throw Error(JSON.stringify({a,D,m,t}));
    if(L===R){eq++;if(!(D===2&&t===1)&&!a.every(x=>x===a[0]))throw Error("unexpected equality")}
    else non++;
   }
   return;
  }
  for(let x=Math.min(last,left);x>=Math.ceil(left/(D-j));x--){a[j]=x;rec(j+1,x,left-x)}
 }
 rec(0,m,m)
}
console.log({count,eq,non});
