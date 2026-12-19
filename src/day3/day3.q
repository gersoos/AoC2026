\cd ../day3
\pwd

map:(".#"!01b) read0 `$"input.txt";

// check each rows extract ordered pairs
hits:{o:where x;c:o cross o; c where { x[1]>x[0]} each c } each map;
 
// for each pair check if other 2 vertices exist 
sum count each {[hit;y] d:last deltas flip hit;x: first flip hit;x; r:flip {[x;y;d] (y,x,d, map[y+d;x] and map[y+d;x+d])}'[x;count[x]#y;d];r where r[3] }'[hits;til count hits]


map:(".#"!01b) read0 `$"input.txt";

// row,col  
marks: raze {x where 0<count each x} {[f;y] enlist[y] (,)/:f}'[where each map;til count map];
 
// pattern matching in parameters    
{[(a0;a1;b0;b1)] (a0;a1;b0;b1)} each marks cross marks

// first challange can be interpreted as b0=a0
count where {x[0]} each {[(a0;a1;b0;b1)] dx:b1-a1;dy:b0-a0;((b0>=a0) and (b1>a1) and map[a0+dx;a1-dy] and map[b0+dx;b1-dy];a0;a1;b0;b1) }each marks cross marks 

