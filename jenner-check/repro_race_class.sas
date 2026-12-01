/* Simulated rows (n=100) with the same variable names as "project code.sas".
   Heart-attack rate by _RACE code (20 respondents per code):
   code 1: 20%, code 2: 60%, code 3: 20%, code 4: 60%, code 5: 20%. */
data biglogistic;
  do i = 1 to 100;
    _RACE = mod(i, 5) + 1;
    k = ceil(i / 5);
    if _RACE in (2, 4) then CVDINFR4 = (k <= 12);
    else CVDINFR4 = (k <= 4);
    output;
  end;
  keep CVDINFR4 _RACE;
run;

title 'Before: _RACE in MODEL only (fitted as one number)';
proc logistic data=biglogistic;
  model CVDINFR4(event='1') = _RACE;
run;

title 'After: _RACE in CLASS (one effect per race code)';
proc logistic data=biglogistic;
  class _RACE / param=ref;
  model CVDINFR4(event='1') = _RACE;
run;
