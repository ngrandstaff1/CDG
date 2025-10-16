**************************
**   SAMPLE SELECTION   **
**************************
	clear all
	set maxvar 12000	

* Globals
	global dropbox "C:\Users\ngran\Dropbox"
	global data "$dropbox\09. Main study\09. Data"
	global data_CDG "$dropbox\CDG Folder\01. Data"

****************	
**   CENSUS   ** -- keep relevant districts
****************
	use "$data\01. Census\census_clean_nopii_final.dta", replace
		drop if dist == "1" | dist == "3"
		//drop consent-number4_15 // drop hh member identifiers
		//drop inter_hhma_1-resp_rea_osp_4 // reasons for not working

*************		
**   VIP   ** -- note which variables are taken
*************
	merge 1:1 compid using "C:\Users\ngran\Dropbox\09. Main study\09. Data\20. Generated\treatment\wave1_wave2_randomized_final.dta"		
		gen VIP = (_merge == 3)
		drop if _merge == 2
		drop _merge
		
		
		
		
		
		
		
*************		
**   CDG   ** -- note which variables remain		
*************
	merge 1:1 compid using "$data_CDG\Sampled_Compounds.dta"
		gen CDG = (_merge == 3)
		drop comp_order
		drop treatment-Schedule

** Cleaning up balance metrics		
	* 2.1 Asset based Wealth Index
		rename refigerator refrigerator
		pca radio television refrigerator cabinet watch account ///
			water_source toilet_facilty cooking_fuel ///
			floor_material, component(1)
		predict pc1, score
		egen wealth_index = std(pc1) 
		label var wealth_index "Asset Based Wealth Index"
	* Income
		replace hh_income =. if hh_income < 0		

***************************** BALANCE *********************************	
	* Wealth Index, via Assets
		codebook wealth_index // for full sample
		tabstat wealth_index, by(VIP) stat(mean n) // for VIP
		tabstat wealth_index, by(CDG) stat(mean n) // for CDG
		tabstat wealth_index, by(VIP) stat(p10 p25 p50 p75 p90)
		tabstat wealth_index, by(CDG) stat(p10 p25 p50 p75 p90)
	* Income, monthly
		codebook hh_income // for full sample
		tabstat hh_income, by(VIP) stat(mean n) // for VIP
		tabstat hh_income, by(CDG) stat(mean n) // for CDG
		tabstat hh_income, by(VIP) stat(p10 p25 p50 p75 p90)
		tabstat hh_income, by(CDG) stat(p10 p25 p50 p75 p90)
	* Total meal "if you had to add the expenses of all HH members..."
		codebook total_meal // for full sample
		tabstat total_meal, by(VIP) stat(mean n) // for VIP
		tabstat total_meal, by(CDG) stat(mean n) // for CDG
		tabstat total_meal, by(VIP) stat(p10 p25 p50 p75 p90)
		tabstat total_meal, by(CDG) stat(p10 p25 p50 p75 p90)		

	
***************************** PAIRWISE ********************************	
	* Compare (1) - (2)
		ttest wealth, by(VIP)
		ttest hh_income, by(VIP)
		ttest total_meal, by(VIP)
	* Compare (1) - (3)
		ttest wealth, by(CDG)
		ttest hh_income, by(CDG)
		ttest total_meal, by(CDG)	
	* Compare (2) - (3)
		gen CDG_VIP = CDG
			replace CDG_VIP = . if VIP ==0 & CDG == 0
		ttest wealth, by(CDG_VIP)
		ttest hh_income, by(CDG_VIP)
		ttest total_meal, by(CDG_VIP)	
	
	
************************* Z-SCORES by DISTRICT *************************
	* Priors
		// drop if CDG == 0
		tab district
	* Z-scores
		* Means and SDs
			bysort dist: egen mean_w = mean(wealth)
			bysort dist: egen mean_i = mean(hh_income)
			bysort dist: egen mean_e = mean(total_meal)
			bysort dist: egen sd_w = sd(wealth)
			bysort dist: egen sd_i = sd(hh_income)
			bysort dist: egen sd_e = sd(total_meal)
		* Z-scores
			gen z_wealth = (wealth - mean_w)/sd_w
			gen z_income = (wealth - mean_i)/sd_i
			gen z_expend = (wealth - mean_e)/sd_e
		
** Drop by ranking
	* Wealth
		sort z_wealth
		gen n_w = _n
		gen wealth_cut = (n_w < 951)

	* Cut if wealth index is too high
		drop if wealth_cut == 0
		drop mean_w-sd_e CDG CDG_VIP VIP mopup sample _merge
	
	* Keep relevant HHs
		keep compid dist commcode 
	
	* Save
		save "$data_CDG\Selected_HHs.dta", replace
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	