// Independent finite check of explicit disjoint Welter-zero witnesses.
const range=(a,b)=>Array.from({length:Math.max(0,b-a+1)},(_,i)=>a+i);
function W(S){let z=0;for(let i=0;i<S.length;i++){z^=S[i];for(let j=0;j<i;j++){let d=Math.abs(S[i]-S[j]);z^=d^(d-1);}}return z;}
function witness(k){
 if(k<=1||(k&(k-1))===0)throw Error("not non-power of two");
 if(k%2===1)return [range(0,k-2),range(k+1,2*k-1)];
 if(k%4===2)return [[...range(0,k-4),k-1,k],[k-2,...range(k+2,2*k-1)]];
 let l=k/2,[X,Y]=witness(l);
 return [[...range(0,l-1).map(x=>2*x),...X.map(x=>2*x+1)],[...range(l,2*l-1).map(x=>2*x),...Y.map(x=>2*x+1)]];
}
let pass=0,terms=0;
for(let k=2;k<=256;k++)if((k&(k-1))!==0){
 let [A,B]=witness(k),U=new Set([...A,...B]);
 if(A.length!==k-1||B.length!==k-1||U.size!==2*k-2||[...U].some(x=>x<0||x>=2*k)||W(A)!==0||W(B)!==0)throw Error("k="+k);
 pass++;terms+=(k-1)*(k-2);
}
console.log({pass,terms});
