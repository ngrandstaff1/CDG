**********************************
**    Sample Selection - CDG    **
**          4/21/2025           **
**********************************
clear all

** Priors
	global dropbox "C:\Users\ngran\Dropbox\"
	global data_VIP "$dropbox\09. Main study\09. Data"
	global data_CDG "$dropbox\CDG Folder\01. Data"

** Data (n = 2839)
	use "$dropbox\CDG Folder\01. Data\Eligible_Participants.dta", replace

** Random seed
	set seed 993345

*----------------------------------------------*
**   Saving a dataset of eligible compounds   **	
*----------------------------------------------*
	* Randomize order of compound members 
		gen rand1 = runiform()
		sort compid rand
		bysort compid: gen HH_order = _n	
	* Select priority representatives for unique compounds
		gen sample0 = (HH_order == 1) // if [sample = 1] => HH representative
		* Save a temp file of all households
			drop if HH_order != 1
			save "$data_CDG\Eligible_Compounds.dta", replace	
	

	
	
	
	
	
	






