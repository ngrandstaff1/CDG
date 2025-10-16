***************************************
**    Participant Selection - CDG    **
**             4/21/2025             **
***************************************
clear all

** Priors
	global dropbox "C:\Users\ngran\Dropbox\"
	global data_VIP "$dropbox\09. Main study\09. Data"
	global data_CDG "$dropbox\CDG Folder\01. Data"

** Data 
	use "$data_CDG\Eligible_Compounds.dta", replace	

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
		drop duration - hhmindex_15
		drop marital_status_15-wealth_cut
		
	* Save 
	




