| sketch a b c d e f x y z A B C D E F G o1 o2 o O T X Y Z P conic pointOfPapposBlock pointOfPapposForPencilsBlock e1 f1 g1 e2 f2 g2 |
sketch _ DrGeoSketch new.

pointOfPapposForPencilsBlock _ [ :array1 :array2 |
	|
	pap1 pap2 
	pt3pt1 pt4pt1 pt5pt1
	pt3pt2 pt4pt2 pt5pt2
	pt4pt1pt5pt2
	pt5pt1pt4pt2
	pt3pt1pt5pt2
	pt5pt1pt3pt2
	|
	pt3pt1 _ array1 at:1.
	pt4pt1 _ array1 at:2.
	pt5pt1 _ array1 at:3.
	pt3pt2 _ array2 at:1.
	pt4pt2 _ array2 at:2.
	pt5pt2 _ array2 at:3.
	
	pt4pt1pt5pt2 _ sketch intersectionOf:pt4pt1 and:pt5pt2.
pt5pt1pt4pt2 _ sketch intersectionOf:pt5pt1 and:pt4pt2.
pt3pt1pt5pt2 _ sketch intersectionOf:pt3pt1 and:pt5pt2.
pt5pt1pt3pt2 _ sketch intersectionOf:pt5pt1 and:pt3pt2.
pap1 _ sketch line:pt4pt1pt5pt2 to:pt5pt1pt4pt2.
pt4pt1pt5pt2 hide.
pt5pt1pt4pt2 hide.
pt3pt1pt5pt2 hide.
pt5pt1pt3pt2 hide.
pap1 hide.
pap2 _ sketch line:pt3pt1pt5pt2 to:pt5pt1pt3pt2.
pap2 hide.
sketch intersectionOf:pap1 and:pap2.
	].

pointOfPapposBlock _ [ :centers :points |
		|
	pt1 pt2 pt3 pt4 pt5
	pt3pt1 pt4pt1 pt5pt1
	pt3pt2 pt4pt2 pt5pt2
	|
	pt1 _ centers at:1.
	pt2 _ centers at:2.
	pt3 _ points at:1.
	pt4 _ points at:2.
	pt5 _ points at:3.
	pt3pt1 _ sketch line:pt3 to:pt1.
	pt3pt1 hide.
	pt4pt1 _ sketch line:pt4 to:pt1.
	pt4pt1 hide.
	pt5pt1 _ sketch line:pt5 to:pt1.
	pt5pt1 hide.
	pt3pt2 _ sketch line:pt3 to:pt2.
	pt3pt2 hide.
	pt4pt2 _ sketch line:pt4 to:pt2.
	pt4pt2 hide.
	pt5pt2 _ sketch line:pt5 to:pt2.
	pt5pt2 hide.
	pointOfPapposForPencilsBlock value:{ pt3pt1. pt4pt1. pt5pt1 } value:{ pt3pt2. pt4pt2. pt5pt2 }
	].

o1 _ sketch point:(-3@3).
o1 cross.o1 name:'o'.
o2 _ sketch point:(3@1).
o2 cross.
o _ sketch line:o1 to:o2.

A _ sketch point:(0@1).
A cross.A name:'A'.
B _ sketch point:(-2@-3).
B cross.B name:'B'.
C _ sketch point:(2@-3).
C cross.C name:'C'.
D _ sketch point:(0@-2).
D cross.D name:'D'.
a _ sketch line:A to:C.
b _ sketch line:C to:B.
c _ sketch line:C to:D.
d _ sketch line:D to:B.
e _ sketch line:A to:B.
f _ sketch line:A to:D.
E _ sketch intersectionOf:e and:c.
E color:Color green.E name:'E'.
F _ sketch intersectionOf:a and:d.
F color:Color green.F name:'F'.
G _ sketch intersectionOf:f and:b.
G color:Color green.G name:'G'.
x _ sketch line:E to:F.
y _ sketch line:F to:G.
z _ sketch line:E to:G.
x color:Color green.
y color:Color green.
z color:Color green.

O _ OrderedCollection new.

O add:(sketch intersectionOf:a and:o).
O add:(sketch intersectionOf:b and:o).
O add:(sketch intersectionOf:c and:o).
O add:(sketch intersectionOf:d and:o).
O add:(sketch intersectionOf:e and:o).
O add:(sketch intersectionOf:f and:o).

(O at:1) name:'a'.
(O at:2) name:'b'.
(O at:3) name:'c'.
(O at:4) name:'d'.
(O at:5) name:'e'.
(O at:6) name:'f'.

e1 _ sketch line:C to:(O at:5).
e1 hide.
T _ sketch intersectionOf:e1 and:f.
T hide.
f1 _ sketch line:C to:(O at:6).
f1 hide.
X _ sketch intersectionOf:f1 and:e.
X hide.
g1 _ sketch line:T to:X.
g1 hide.
Y _ sketch intersectionOf:a and:g1.
Y name:'Y'.
Y color:Color green.

e1 _ sketch line:B to:(O at:1).
e1 hide.
T _ sketch intersectionOf:e1 and:c.
T hide.
f1 _ sketch line:B to:(O at:3).
f1 hide.
X _ sketch intersectionOf:f1 and:a.
X hide.
g1 _ sketch line:T to:X.
g1 hide.
Z _ sketch intersectionOf:b and:g1.
Z name:'Z'.
Z color:Color green.

conic _ OrderedCollection new.
conic add:E.
conic add:F.
conic add:G.
conic add:Y.
conic add:Z.

e1 _ sketch line:Y to:E.e1 hide.
f1 _ sketch line:Y to:F.f1 hide.
g1 _ sketch line:Y to:G.g1 hide.
e2 _ sketch line:Z to:E.e2 hide.
f2 _ sketch line:Z to:F.f2 hide.
g2 _ sketch line:Z to:G.g2 hide.

P _ pointOfPapposForPencilsBlock value:{ e1. f1. g1 } value:{ e2. f2. g2. }.
P name:'P'.

-3.75 to: 3.75 by:0.25 do: [ :i |
	| xc1 p |
X _ sketch point:(i@-3.5).
X cross.
x _ sketch line:X to:Y.
xc1 _ sketch intersectionOf:x and:g2.
xc1 hide.
p _ sketch line:P to:xc1.
p hide.
X _ sketch intersectionOf:p and:g1.
X hide.
p _ sketch line:Z to:X.
p hide.
X _ sketch intersectionOf:x and:p.
X color:(Color green).
conic add:X.
].