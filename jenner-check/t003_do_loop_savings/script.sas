/* Example code iterating through the DO Loop */

data YearlySavings;
    Amount=200;
    do Month=1 to 12; /* create index to go through */
       Savings+Amount; /* operations to do during each iteration */
       output;
    end;
    format Savings 12.2;
run;

/* Outputing each iteration of a DO loop using OUTPUT */

data retirement;
    do Year = 1 to 6; /* Output 6 iterations of 'Year' variable */
       Invest+10000;
       output;
    end;
run;

/* You can also nest DO loops and choose how you want to OUTPUT the iteration */

data retirement;
    do Year = 1 to 6;
       Invest+10000;
       do Quarter = 1 to 4;
          Invest+(Invest*(.075/4));
       end;
       output; /* Here the OUTPUT is going to be for the year iteratation */
    end;
run;

