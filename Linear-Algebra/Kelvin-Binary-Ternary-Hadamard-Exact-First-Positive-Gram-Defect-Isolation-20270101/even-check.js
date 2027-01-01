const result = (()=>{
'use strict';
function fail(s){throw Error(s)}
function defect(M){let n=M.length,D=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){let g=0;for(let k=0;k<n;k++)g+=M[i][k]*M[j][k];D+=g*g;}return D;}
function trans(M){return M[0].map((_,j)=>M.map(r=>r[j]));}
function parity(M){return new Set(M.map(r=>r.reduce((x,y)=>x*y,1))).size;}
function Had(M){return defect(M)===0}
function hasFlip(M){let n=M.length;for(let i=0;i<n;i++)for(let j=0;j<n;j++){M[i][j]*=-1;let v=Had(M);M[i][j]*=-1;if(v)return true;}return false;}
function syl(n){return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>{let a=i&j,p=0;while(a){p^=1;a&=a-1;}return p?-1:1;}))}
function check(M,ctr,checkOne){let n=M.length,D=defect(M),D2=defect(trans(M));if(D!==D2)fail('transpose');if(D&&D<4*(n-1))fail('gap');if(D&&parity(M)===1&&parity(trans(M))===1&&D<=4*(n-1))fail('uniform');if(checkOne&&((D===4*(n-1))!==hasFlip(M)))fail('equality');ctr[D]=(ctr[D]||0)+1;}
let hist4={}, count4=0, uniform4=0;
for(let mask=0;mask<65536;mask++){
 let M=Array.from({length:4},(_,i)=>Array.from({length:4},(_,j)=>(mask>>(4*i+j)&1)?-1:1));
 check(M,hist4,true);count4++;
 if(parity(M)===1&&parity(trans(M))===1)uniform4++;
}
let flipHist={};for(let n of [8,16,32,64]){
 let M=syl(n),ctr={},one=0,two=0;
 for(let x=0;x<n*n;x++){M[Math.floor(x/n)][x%n]*=-1;check(M,ctr,false);if(defect(M)!==4*(n-1))fail('single flip');M[Math.floor(x/n)][x%n]*=-1;one++;}
 // All two-flips at n=8,16; deterministic symmetry representatives one first entry at n=32,64.
 let first=n<=16?n*n:1;
 for(let x=0;x<first;x++)for(let y=x+1;y<n*n;y++){
 M[Math.floor(x/n)][x%n]*=-1;M[Math.floor(y/n)][y%n]*=-1;check(M,ctr,false);if(defect(M)===4*(n-1))fail('two flip threshold');M[Math.floor(y/n)][y%n]*=-1;M[Math.floor(x/n)][x%n]*=-1;two++;
 }
 flipHist[n]={one,two,hist:ctr};
}
return {result:'PASS',count4,uniform4,hist4,flipHist};
})();
console.log(JSON.stringify(result,null,2));

