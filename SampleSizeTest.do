*************************
**  POWER CALCULATIONS **
*************************
clear all

** Presets
	local sample = 1000		// number of observations
	scalar L1L2 = 2 		// more correlation betw L1 & L2 (1-5 => 0.4-0.7)
	scalar L2L3 = 2 		// more correlation betw L2 & L3 (1-5 => 0.4-0.7)

	scalar covariate1_var = 5
	scalar covariate1_var = 3
	
** Create data	
	set obs `sample'
	gen id = _n	
** In order
	* Create clusters
		gen cluster = 1
	forvalues i = 50(20)1400 {
		quietly replace cluster = `i'/10 if id > `i'
	}
	* Discrete Outcome Variables
		* Level 1
			gen rand1 = runiform()
			gen y1 = 0
				replace y1 = 1 if rand1 < 0.5
		* Level 2
			gen rand2 = (L1L2*rand1*runiform())+runiform()
			sum rand2, detail
				scalar y2_med = r(p50)
			gen y2 = 0
				replace y2 = 1 if rand2 > y2_med
		* Level 3
			gen rand3 = (L2L3*rand2*runiform())+runiform()
			sum rand3, detail
				scalar y3_med = r(p50)
			gen y3 = 0
				replace y3 = 1 if rand3 > y3_med
		* Data check, discrete outcome dependence
			corr rand*
	* Exogenous indicators
		gen 
		
		
		
		
		* Covariates
			gen x1 = rnormal(0, covariate1_var)
			gen x2 = rnormal(0, covariate2_var) + runiform()
















