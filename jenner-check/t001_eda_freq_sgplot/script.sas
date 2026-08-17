/* Adapted from MYDAP_CODES_TP032076.sas (LOAN_APPLICATION_TRAIN_TP032076)
   Original reads LIB32076.LOAN_APPLICATION_TRAIN_TP032076 via an external
   LIBNAME; here the same rows are supplied inline via DATALINES so the
   univariate EDA block (PROC FREQ + PROC SGPLOT on GENDER) runs standalone.
   PROC statements and options are unchanged from the source script. */

DATA TRAIN_DS_TP032076;
INPUT SME_LOAN_ID_NO $ GENDER $ MARITAL_STATUS $ EMPLOYMENT $ QUALIFICATION $;
DATALINES;
LN001 Male   Yes No  Graduate
LN002 Male   Yes No  Graduate
LN003 Male   No  Yes Graduate
LN004 Female Yes No  Under_Graduate
LN005 Male   No  No  Graduate
LN006 Male   Yes Yes Under_Graduate
LN007 Male   Yes No  Graduate
LN008 Male   No  No  Graduate
LN009 Female Yes No  Graduate
LN010 Male   Yes Yes Under_Graduate
LN011 Male   Yes No  Graduate
LN012 Male   Yes No  Graduate
LN013 Male   No  No  Under_Graduate
LN014 Female No  No  Graduate
LN015 Male   Yes No  Under_Graduate
;
RUN;

/* UNIVARIATE FOR GENDER */
PROC FREQ DATA = TRAIN_DS_TP032076;
TABLE GENDER;
RUN;

ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;

PROC SGPLOT DATA = TRAIN_DS_TP032076;
VBAR GENDER;
TITLE 'UNIVARIATE ANALYSIS OF THE CATEGORICAL VARIABLE: GENDER';
RUN;
