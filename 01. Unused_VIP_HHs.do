**********************************
**     Unused Villages - CDG    **
**          4/17/2025           **
**********************************
clear all
set maxvar 12000

** Priors
	global dropbox "C:\Users\ngran\Dropbox"
	global data "$dropbox\09. Main study\09. Data"

*-----------------------------*
** ALL UNUSED VIP COMPOUNDS  **	all districts, consented
*-----------------------------*
** Base Census Data - all households whether or not they qualify or are used
	use "$data\01. Census\census_clean_nopii_final.dta"
** Identify Main Study participants
	merge 1:1 compid using "$data\02. Baseline\VIP_Baseline_Survey_nopii.dta", force
		ren _merge merge2
		drop if merge2 == 3
		drop loan*	
			
** Keep relevant compounds and quick clean
	drop if consent != 1
	drop if district == ""
	keep district_id commcode compid
** Create data file of unused (by VIP) compounds
	save "$dropbox\CDG Folder\01. Data\Unused_VIP_HHs.dta", replace		

			
			
	
		

	
