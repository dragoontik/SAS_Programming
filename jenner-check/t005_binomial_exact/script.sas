/* mock liver data standing in for the author's Liver dataset */
data work.liver;
	input gender $ @@;
	datalines;
Female Male Female Female Male Female Male Female Female Male
Female Female Male Female Male Male Female Female Male Female
;
run;

* Binomial exact test ;

proc sort data=work.liver;
by descending gender ;
run;

proc freq data=Liver;
   tables gender / binomial(exact level="Female");
   title 'Gender Binomial Exact test';
run;

