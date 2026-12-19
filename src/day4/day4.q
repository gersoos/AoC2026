\cd ../day4
\pwd

examples: ("rgbrgbrgbr";"?rv";"o??v???y";"??bg?v??";"??b?????";"???");


("ovy" cross "ovy" cross "ovy") ~over[cross] 3#enlist "ovy";


variations:{ 
  // drop trailin ?
  x:{[x] if[x~"?";:""];if[not "?" =last x;:x];.z.s[-1_x] }x;
  if[0=count x;:enlist ""];  
  w:where x="?";
  cw:count w;
  if[0=cw;:enlist x];  
  dist:except[;enlist["?"]] distinct x;  
  va: over[cross] cw#enlist dist;
  ret:{[word;pos;b] word[pos]:b;word}[x;w]each va;:ret};
  
count each variations examples[0];

check:{[c;w] if[0=count w;:1];r:(count w)# raze (1+div[count w;c])# enlist c#w;$[r~w;c;.z.s[c+1;w]]};
    
sum {min check[1] each variations x} each examples;

sum {min check[1] each variations x} each read0 `$"input.txt";
