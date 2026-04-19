clear
set more off
capture log close
cd "/Users/troyhorton/Downloads/janpaper/
log using statesresults.log, replace
*1 Import CSV
import delimited "states.csv", clear

* Destring variables
destring uninsuredrate2010, ignore ("%") replace
destring uninsuredrate2015, ignore ("%") replace
destring uninsuredratechange20102015, ignore ("%") replace

*RENAME VARIABLES
rename uninsuredrate2010 rate2010
rename uninsuredrate2015 rate2015

*reshape from wide to long
reshape long rate, i(state) j(year)

*Define DiD variables
gen post = (year==2015)
gen treated = (statemedicaidexpansion2016=="True")

*Define DiD interaction 
gen did= treated * post


*REGRESSION
reg rate treated post did, robust





log close
