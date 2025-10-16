**********************************************
**     Full Census Characteristics - CDG    **
**                  4/17/2025               **
**********************************************
clear all
set maxvar 12000

** Priors
	global dropbox "C:\Users\ngran\Dropbox"
	global data "$dropbox\09. Main study\09. Data"

*--------------------------------*
** ALL COMPOUNDS IN THE CENSUS  **	all districts, consented
*--------------------------------*
** Base Census Data - all households whether or not they qualify or are used
	use "$data\01. Census\census_clean_nopii_final.dta"
	
** Filter to selected HHs (4331 = n)
	keep if hhid_sel != ""
	
** Respondent characteristics
	// keep district_id commcode compid hhmid_* age_* gender_* ///
	//	marital_status_* member	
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
	* Filter to respondents (n=4205)
		split member, p(_)
		destring member2, replace
		keep if num == member2
				
		
		
		
		
		dddd
	reshape long hhmid_ age_ gender_ marital_status_ ///
		number_spouse_ hh_spouse_ hh_spouse_a_ pregnancy_status_ ///
		work_engage_ schooling_ disable_ ///
		relation_head_ relation_head_a_ work_engage_ occupation_ ///
		occupation_1_ occupation_2_ occupation_3_ occupation_4_ ///
		occupation_5_ occupation_6_ occupation__666_ agricwork_ ///
		hhm_live_eat_ hhm_lang_ other_lang_	hhm_lang_a_ ///
		schooling_, i(compid) j(rid)
		drop if member != hhmid_
	
	
		
		
		
		ddd
		dddd
		

	reshape long hhmid_ age_ gender_ marital_status_ ///
		number_spouse_ hh_spouse_ hh_spouse_a_ pregnancy_status_ ///
		work_engage_ relation_head_ schooling_ disable_ ///
		relation_head_ relation_head_a_ work_engage_ occupation_ ///
		occupation_1_ occupation_2_ occupation_3_ occupation_4_ ///
		occupation_5_ occupation_6_ occupation__666_ agricwork_ ///
		hhm_live_eat_ hhm_lang_ other_lang_	hhm_lang_a_ ///
		schooling_, i(compid) j(rid)
		drop if member != hhmid_		
		
		
		
		
		
		
		