const result = (()=>{
'use strict';
function fail(s){throw Error(s)}
function defect(M){let n=M.length,D=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){let c0=0,c1=0,c2=0;for(let k=0;k<n;k++){let a=(M[i][k]-M[j][k]+3)%3;if(a===0)c0++;else if(a===1)c1++;else c2++;}let a=c0-c2,b=c1-c2;D+=a*a-a*b+b*b;}return D;}
function trans(M){return M[0].map((_,j)=>M.map(r=>r[j]));}
function parity(M){return new Set(M.map(r=>r.reduce((x,y)=>x+y,0)%3)).size;}
function hasFlip(M){let n=M.length;for(let i=0;i<n;i++)for(let j=0;j<n;j++){let a=M[i][j];for(let t=1;t<=2;t++){M[i][j]=(a+t)%3;if(defect(M)===0){M[i][j]=a;return true;}}M[i][j]=a;}return false;}
function kron(A,B){let a=A.length,b=B.length;return Array.from({length:a*b},(_,i)=>Array.from({length:a*b},(_,j)=>(A[Math.floor(i/b)][Math.floor(j/b)]+B[i%b][j%b])%3));}
const F3=[[0,0,0],[0,1,2],[0,2,1]];
const T6=[[0,0,0,0,0,0],[0,0,1,1,2,2],[0,1,0,2,2,1],[0,1,2,0,1,2],[0,2,2,1,0,1],[0,2,1,2,1,0]];
function check(M,ctr,checkOne){let n=M.length,D=defect(M),D2=defect(trans(M));if(D!==D2)fail('transpose');if(D&&D<3*(n-1))fail('gap');if(D&&parity(M)===1&&parity(trans(M))===1&&D<=3*(n-1))fail('uniform');if(checkOne&&((D===3*(n-1))!==hasFlip(M)))fail('equality');ctr[D]=(ctr[D]||0)+1;}
let hist3={},count3=0,uniform3=0;
for(let mask=0;mask<19683;mask++){let x=mask;let M=Array.from({length:3},()=>Array.from({length:3},()=>{let a=x%3;x=Math.floor(x/3);return a;}));check(M,hist3,true);count3++;if(parity(M)===1&&parity(trans(M))===1)uniform3++;}
let flipHist={};for(let M of [T6,kron(F3,F3),kron(T6,F3),kron(kron(F3,F3),F3),kron(T6,T6)]){
 let n=M.length,ctr={},one=0,two=0;if(defect(M)!==0)fail('input BH');
 for(let x=0;x<n*n;x++){let i=Math.floor(x/n),j=x%n,a=M[i][j];for(let p=1;p<=2;p++){M[i][j]=(a+p)%3;check(M,ctr,false);if(defect(M)!==3*(n-1))fail('single flip');one++;}M[i][j]=a;}
 let first=n<=9?n*n:1;
 for(let x=0;x<first;x++)for(let y=x+1;y<n*n;y++){
 let i=Math.floor(x/n),j=x%n,k=Math.floor(y/n),l=y%n,a=M[i][j],b=M[k][l];for(let p=1;p<=2;p++)for(let q=1;q<=2;q++){M[i][j]=(a+p)%3;M[k][l]=(b+q)%3;check(M,ctr,false);two++;}M[i][j]=a;M[k][l]=b;}
 flipHist[n]={one,two,hist:ctr};
}
return {result:'PASS',count3,uniform3,hist3,flipHist};
})();
console.log(JSON.stringify(result,null,2));

