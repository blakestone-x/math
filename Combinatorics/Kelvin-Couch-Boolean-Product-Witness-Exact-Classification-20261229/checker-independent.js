// Direct sorted bit-reversal versus predicted residue classes (independent).
let total=0,yes=0,classes=[0,0,0],per=[];
const d=(x)=>x&-x;
for(let n=0;n<=16;n++){
 let h=n>>1,K=2**h,c=n%2+1,M=c*K,N=c*K*K,num=0;
 for(let k=1;k<=K;k++){
 let i=2*c*k,Q=2**Math.ceil(Math.log2(i));let rev=[];
 for(let z=0;z<i;z++){let b=0,x=z;for(let j=1;j<Q;j*=2){b=2*b+(x%2);x>>=1}rev.push(b)}
 rev.sort((a,b)=>b-a);
 for(let t=0;t<i;t++){
 let m=c*k*(k-1)+t;if(!m||m>N)continue;total++;
 let L=M*(2*k-1)+2*M*(t?Q-rev[t-1]:0)/Q;
 let disc=L*L-4*N*m;let s=Math.floor(Math.sqrt(Math.max(0,disc)));let ok=disc>=0&&s*s===disc&&(L+s)%2===0;
 let A=t%(k/d(k))===0,B=k>=2&&t>0&&t%((k-1)/d(k-1))===0&&t/((k-1)/d(k-1))<d(k-1),C=k<K&&(i-t)%((k+1)/d(k+1))===0&&(i-t)/((k+1)/d(k+1))<d(k+1)-Number((k+1)/d(k+1)===1);
 let a=[A,B,C];if(+A+ +B+ +C!==+ok)throw Error(JSON.stringify({n,k,t,m,L,disc,A,B,C}));
 if(ok){num++;yes++;for(let j=0;j<3;j++)if(a[j])classes[j]++}
 }
 }
 let expected=((c+1)*h+c-1)*K-h+1;if(num!==expected)throw Error("count");per.push(num)
}
console.log(JSON.stringify({total,yes,classes,per}));
