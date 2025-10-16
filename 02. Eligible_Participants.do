***************************************
**    Eligible Participants - CDG    **
**             4/21/2025             **
***************************************
clear all

* Priors
	global dropbox "C:\Users\ngran\Dropbox\"
	global data "$dropbox\09. Main study\09. Data"

*------------------------------------------------------*
** IMPOSE RESTRICTIONS FOR ELIGIBILITY SIMILAR TO VIP **
*------------------------------------------------------*
** Data (n = 2,729; consented from Kumbungu and Tolon)
	use "$dropbox\CDG Folder\01. Data\Unused_VIP_HHs.dta", replace
		* Keep specific district
			keep if district != "1" // drop karaga; district to the NE
			keep if district != "3"	// drop mion; district to the E
** Merge in VIP census and remove non-matches (those used in main study)
	merge 1:1 compid using "$data\01. Census\census_clean_nopii_final.dta"
		drop if _merge != 3
		drop _merge
** Reshape (lifed from VIP do-files)
	reshape long hhida_ age_ gender_ pregnancy_status_ agricwork_ ///
		occupation_1_ work_engage_ disable_, i(compid) j(num)
	drop if missing(hhida_) // drop empty lines
	* Rename variables
		rename hhida_ id
		rename age_ age
		rename gender_ male 
		rename pregnancy_status_ pregnant
		rename agricwork_ 	agriculture_work_main
		rename occupation_1_ salaried_work
		rename work_engage_ worked
		rename disable_ disability
	* Add categorical variables
		gen over_17 = age > 17 if !missing(age)
		gen over_15 = age > 15 if !missing(age)
		gen under_13 = age < 13 if !missing(age)	
		gen non_agri_work = agriculture_work_main == 2 & worked == 1	
	* Imputation - income and salaried work
		replace hh_income =. if hh_income < 0
		replace salaried_work = 0 if missing(salaried_work)
	/* Collapse variables to compound level
		collapse 	(max) salaried_work ///
					(sum) non_agri_work working_members=worked ///
							children=under_13 over_15 over_17 ///
					(count) roster_size=age, by(compid)
	*/
	* Add labels to variables
		label var non_agri_work "Number of Members engaged in Non-Agri work"
		//label var working_members "Number of members who report working"
		//label var children "Number of Children (< 13)"
		label var salaried_work "At least one salaried member"
		//label var roster_size "Number of surveyed individuals"	
	
******************************
** Apply Screening Criteria	**
******************************
	drop if disability == 1 // drops 31    obs
	drop if age > 60        // drops 326   obs
	drop if age < 18        // drops 4,169 obs
	
**# CHECK WITH CORNELL IRB
	drop if pregnant == 1   // drops 258 observations
	
** Save data 
	save "$dropbox\CDG Folder\01. Data\Eligible_Participants.dta", replace


** Extras
	tab district      // Kumbungu (n = 1462); Tolon (n = 1377)
	codebook compid   // 1,036 unique compounds
	tab comm          // 2,839 possible participants
	
	
	
	
	
	
	