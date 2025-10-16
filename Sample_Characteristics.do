****************************************
**    Sample characteristics - CDG    **
**              6/13/2025             **  For the Excel sheet
****************************************
clear all
set maxvar 12000

** Priors
	global dropbox "C:\Users\ngran\Dropbox"
	global data "$dropbox\09. Main study\09. Data"
	global data_CDG "$dropbox\CDG Folder\01. Data"
	
*--------------------------------*
** SUBSAMPLES OF VIP COMPOUNDS  **	all districts, consented
*--------------------------------*
** Base Census Data - all households whether or not they qualify or are used
	use "$data\01. Census\census_clean_nopii_final.dta", replace
	
** Identify Main Study participants
	merge 1:1 compid using "$data\02. Baseline\VIP_Baseline_Survey_nopii.dta", force	
	
** Choose subsample
	keep if _merge == 3
	
** Summary stats
	* Compounds by dist
		tab dist
	* Consent
		tab consent
	* Eating groups (count)
		tab dist eating_group
	* Number of members by eating group
		tabstat hh_count_1, by(dist) stat(mean p50)
		tabstat hh_count_2, by(dist) stat(mean p50)
		tabstat hh_count_3, by(dist) stat(mean p50)
	* Number of adult members by eating group
		tabstat hhadult_count_1, by(dist) stat(mean p50)
		tabstat hhadult_count_2, by(dist) stat(mean p50)
		tabstat hhadult_count_3, by(dist) stat(mean p50)
	* Eligible households
		tab dist hheligible_1
		tab dist hheligible_2
		tab dist hheligible_3
	* HH members
		destring hh_size, replace
		tabstat hh_size, by(district) stat(mean median)

	
	
	
	
	
	
	
	
**************************
** For Unused Compounds **
**************************
	use "$data_CDG\Sampled_Compounds.dta", replace
		* Compound IDs
			tab dist
		* Consent
			tab consent
		* Eating groups
			tab eating_group dist
		* HH members by Eating Group
			tabstat hh_count_1 , by(dist) stat(mean p50)
			tabstat hh_count_2 , by(dist) stat(mean p50)
			tabstat hh_count_3 , by(dist) stat(mean p50)	
			tabstat hh_count_4 , by(dist) stat(mean p50)	
			tabstat hh_count_5 , by(dist) stat(mean p50)	
			sum hh_count_*
		* Adult HH members by Eating Group
			tabstat hhadult_count_1 , by(dist) stat(mean p50)
			tabstat hhadult_count_2 , by(dist) stat(mean p50)
			tabstat hhadult_count_3 , by(dist) stat(mean p50)	
			tabstat hhadult_count_4 , by(dist) stat(mean p50)	
			tabstat hhadult_count_5 , by(dist) stat(mean p50)	
			sum hhadult_count_*		
		* Eligible Households
			tab hheligible_1 dist
			tab hheligible_2 dist
			tab hheligible_3 dist
			tab hheligible_4 dist
		* HH members count (hhm_sel_count)
			cap destring hhm_sel_count, replace
			tab hhm_sel_count dist if hhm_sel_count < 4
			tab hhm_sel_count dist if hhm_sel_count < 8
			tab hhm_sel_count dist if hhm_sel_count < 12
			tab hhm_sel_count dist if hhm_sel_count < 16
		* HH members stats
			tabstat hhm_sel_count, by(dist) stat(mean p50)
		* HH Head present
			tab hh_head_present dist		
		* Asset stats
			tab radio dist 
			tab television dist 
			tab refrigerator dist  
			tab cabinet dist  
			tab watch  dist 
			tab account  dist 
			tab water_source dist  
			tab toilet_facilty dist  
			tab cooking_fuel dist 
		* HH Characteristics
			tabstat number_rooms, by(dist) stat(mean p50)
			tab roofing_material dist
			tab wall_materia dist
			tab floor_material dist
		* HH income
			tabstat hh_income, by(dist) stat(mean p10 p25 p50 p75 p90 n)
		* Difficulty with lean season	
			tab hh_cope dist
		* Number of eligible females in a household for VIP intervention
			tab work_group_count dist
		* Mental health
			tab feelingnevous dist
			tab control_worrying dist
			tab littleinterest dist
			tab feelingdown dist
		* If you add the expenses of all HH members...
			tabstat total_meal, by(dist) stat(mean p10 p50 p90)
		* Do you or any member receive...
			tab cashreceived dist
		* Interventions reported
			tab intervent_org dist
		* In the last 10 days did you or any other member...
			tab skip_meals dist
	** Demographics of the household head (1036/1036 member = 1)
		* Age
			tabstat age_1, by(dist) stat(mean p10 p50 p90)
		* Gender
			cap gen male = (gender_1 == 1)
			tab male dist
	
	
	** Create list of outcomes for balance with Census
		* assume census is representative
		* Sum stats by district
		* Census v. CDG
		* choose which outcomes are needed for weights (gender, village size)
			* wealth index
			* income
			* hh_size
			* Children
			* number working
			* type of work
			* education
			* number of wives
			* distance to tamale
			* number of clusters by district
	
	ddd
	
		* Create Asset-based Wealth Index  (equitytool.org/ghana/)
		rename refigerator refrigerator
		pca radio television refrigerator cabinet watch account ///
			water_source toilet_facilty cooking_fuel floor_material, component(1)
		predict pc1, score
		egen wealth_index = std(pc1) 
		label var wealth_index "Asset Based Wealth Index"
	
	
* For respondent characteristics	
	split member, parse(_)
	destring member2, replace
	gen occupation_2 = ""
	gen occupation_3 = ""
	gen occupation_4 = ""
	gen occupation_5 = ""
	gen occupation_6 = ""
	gen occupation__666 = ""
			
	
	
	foreach i in 1 2 3 4 5 6 7 8 9 12 {
		replace occupation_2 = occupation_2_`i'
	}


occupation_2_`i'
occupation_3_`i'
occupation_4_`i'
occupation_5_`i'
occupation_6_`i'
occupation__666_`i'























	
	
	