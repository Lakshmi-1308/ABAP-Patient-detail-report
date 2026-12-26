* program to prepare the patient_detail.

TYPES: BEGIN OF s_pat,
         pat_code(10) TYPE c,
         pat_type(1)  TYPE c,
         pat_name(25) TYPE c,
         gender(1)    TYPE c,
         address(50)  TYPE c,
         area(15)     TYPE c,
         adv_amt      TYPE p DECIMALS 2,
         ref_doct(20) TYPE c,
         date         TYPE i,
       END OF s_pat.

* program to prepare the labtest_detail.

TYPES: BEGIN OF s_ltd,
         test_code(6)  TYPE c,
         test_name(30) TYPE c,
         pat_code(10)  TYPE c,
         amt(5)        TYPE n,
       END OF s_ltd.

* program to prepare the roomservice_detail.

TYPES:BEGIN OF s_rsd,
        pat_code(10) TYPE c,
        room_no(3)   TYPE c,
        desc(30)     TYPE c,
        amt(5)       TYPE n,
      END OF s_rsd.


*TABLE DEFINITION

DATA:it_pat TYPE TABLE OF s_pat,
     wa_pat TYPE s_pat.
DATA:it_ltd TYPE TABLE OF s_ltd,
     wa_ltd TYPE s_ltd.
DATA:it_rsd TYPE TABLE OF s_rsd,
     wa_rsd TYPE s_rsd.
DATA: ta  TYPE p DECIMALS 2,
      tax TYPE p DECIMALS 2,
      ta1 TYPE p DECIMALS 2,
      net TYPE p DECIMALS 2,
      sn  TYPE i.

*FILLING PATIENT DETIAL.

wa_pat-pat_code = 'P01'.
wa_pat-pat_type = 'IN'.
wa_pat-pat_name = 'SIR'.
wa_pat-gender = 'M'.
wa_pat-address = 'CHENNAI'.
wa_pat-area = 'ANNA NAGAR'.
wa_pat-adv_amt = '1000'.
wa_pat-ref_doct = 'DR.MANI'.

APPEND wa_pat TO it_pat.
CLEAR wa_pat.

wa_pat-pat_code = 'P02'.
wa_pat-pat_type = 'IN'.
wa_pat-pat_name = 'SAM'.
wa_pat-gender = 'M'.
wa_pat-address = 'CHENNAI'.
wa_pat-area = 'VELACHERY'.
wa_pat-adv_amt = '1000'.
wa_pat-ref_doct = 'DR.KAVI'.

APPEND wa_pat TO it_pat.
CLEAR wa_pat.


wa_pat-pat_code = 'P03'.
wa_pat-pat_type = 'OU'.
wa_pat-pat_name = 'SRI'.
wa_pat-gender = 'M'.
wa_pat-address = 'CHENNAI'.
wa_pat-area = 'ANNA NAGAR'.
wa_pat-adv_amt = '6000'.
wa_pat-ref_doct = 'DR.MANI'.

APPEND wa_pat TO it_pat.
CLEAR wa_pat.


wa_pat-pat_code = 'P04'.
wa_pat-pat_type = 'IN'.
wa_pat-pat_name = 'MEENA'.
wa_pat-gender = 'M'.
wa_pat-address = 'CHENNAI'.
wa_pat-area = 'OMR'.
wa_pat-adv_amt = '5000'.
wa_pat-ref_doct = 'DR.PRIYA'.

APPEND wa_pat TO it_pat.
CLEAR wa_pat.


wa_pat-pat_code = 'P05'.
wa_pat-pat_type = 'OU'.
wa_pat-pat_name = 'SAM'.
wa_pat-gender = 'M'.
wa_pat-address = 'CHENNAI'.
wa_pat-area = 'VELACHERY'.
wa_pat-adv_amt = '5000'.
wa_pat-ref_doct = 'DR.KAVI'.

APPEND wa_pat TO it_pat.
CLEAR wa_pat.


wa_pat-pat_code = 'P06'.
wa_pat-pat_type = 'IN'.
wa_pat-pat_name = 'MEENA'.
wa_pat-gender = 'M'.
wa_pat-address = 'CHENNAI'.
wa_pat-area = 'OMR'.
wa_pat-adv_amt = '6000'.
wa_pat-ref_doct = 'DR.PRIYA'.

APPEND wa_pat TO it_pat.
CLEAR wa_pat.


*FILLING LABTEST  DETIAL.

wa_ltd-test_code = 'TO1'.
wa_ltd-test_name = ' BLOOD TEST'.
wa_ltd-pat_code = 'P01'.
wa_ltd-amt = '1000'.

APPEND wa_ltd TO it_ltd.
CLEAR wa_ltd.


wa_ltd-test_code = 'T0i'.
wa_ltd-test_name = 'X-RAY'.
wa_ltd-pat_code = 'P01'.
wa_ltd-amt = '500'.

APPEND wa_ltd TO it_ltd.
CLEAR wa_ltd.


wa_ltd-test_code = 'T03'.
wa_ltd-test_name = 'UT '.
wa_ltd-pat_code = 'P03'.
wa_ltd-amt = '800'.

APPEND wa_ltd TO it_ltd.
CLEAR wa_ltd.


wa_ltd-test_code = 'TO2'.
wa_ltd-test_name = ' BLOOD TEST'.
wa_ltd-pat_code = 'P02'.
wa_ltd-amt = '1000'.

APPEND wa_ltd TO it_ltd.
CLEAR wa_ltd.

wa_ltd-test_code = 'T02'.
wa_ltd-test_name = 'UT'.
wa_ltd-pat_code = 'P02'.
wa_ltd-amt = '1300'.

APPEND wa_ltd TO it_ltd.
CLEAR wa_ltd.


wa_ltd-test_code = 'T03'.
wa_ltd-test_name = ' BLOOD TEST'.
wa_ltd-pat_code = 'P03'.
wa_ltd-amt = '1500'.

APPEND wa_ltd TO it_ltd.
CLEAR wa_ltd.


*FILLING ROOM SERVICE DETIAL.

wa_rsd-pat_code = 'P03'.
wa_rsd-room_no = '103'.
wa_rsd-desc = 'ROOM RENT'.
wa_rsd-amt = '1500'.

APPEND wa_rsd TO it_rsd.
CLEAR wa_rsd.


wa_rsd-pat_code = 'P02'.
wa_rsd-room_no = '102'.
wa_rsd-desc = 'FOOD SERVICE'.
wa_rsd-amt = '1000'.

APPEND wa_rsd TO it_rsd.
CLEAR wa_rsd.


wa_rsd-pat_code = 'P01'.
wa_rsd-room_no = '101'.
wa_rsd-desc = 'MEDICIEN'.
wa_rsd-amt = '1500'.

APPEND wa_rsd TO it_rsd.
CLEAR wa_rsd.


wa_rsd-pat_code = 'P04'.
wa_rsd-room_no = '104'.
wa_rsd-desc = 'ROOM RENT'.
wa_rsd-amt = '1000'.

APPEND wa_rsd TO it_rsd.
CLEAR wa_rsd.


wa_rsd-pat_code = 'P01'.
wa_rsd-room_no = '107'.
wa_rsd-desc = 'FOOD SERVICE'.
wa_rsd-amt = '1O00'.

APPEND wa_rsd TO it_rsd.
CLEAR wa_rsd.


wa_rsd-pat_code = 'P05'.
wa_rsd-room_no = '106'.
wa_rsd-desc = 'MEDICIEN'.
wa_rsd-amt = '2000'.

APPEND wa_rsd TO it_rsd.
CLEAR wa_rsd.

wa_rsd-pat_code = 'P06'.
wa_rsd-room_no = '105'.
wa_rsd-desc = 'MEDICIEN'.
wa_rsd-amt = '2000'.

APPEND wa_rsd TO it_rsd.
CLEAR wa_rsd.



*PRINTING THE OUTPUT ONE BY ONE.

LOOP AT it_pat INTO wa_pat.
  ta = 0.
  sn = 0.
  ULINE: /5(103).
  WRITE: /5 sy-vline , 50 'PATIENT_DETAIL' ,107 sy-vline.
  ULINE: /5(103).
  WRITE: /5 sy-vline , 7 'PATIENT_NO:', wa_pat-pat_code, 65 'DATE:', sy-datum, 107 sy-vline.
  WRITE: /5 sy-vline , 7 'PATIENT_NAME:', wa_pat-pat_name, 65 'TYPE:', wa_pat-pat_type, 107 sy-vline.
  WRITE: /5 sy-vline , 7 'ADDRESS:', wa_pat-address, 107 sy-vline.
  WRITE: /5 sy-vline , 7 'REF_DOCTOR:',wa_pat-ref_doct, 107 sy-vline.
  ULINE: /5(103).
  WRITE: /5 sy-vline ,7 'SLNO', 15 sy-vline, 19 'DESCRIPTION/TEST NAME', 65 sy-vline, 70 'TEST NO/ROOM NO', 87 sy-vline, 90 'AMOUNT IN RS',107 sy-vline.
  ULINE: /5(103).
  WRITE: /5 sy-vline ,15 sy-vline, 19 'LAB TEST', 65 sy-vline,87 sy-vline, 107 sy-vline.
  LOOP AT it_ltd INTO wa_ltd WHERE pat_code = wa_pat-pat_code.
    sn = sn + 1.
    WRITE: /5 sy-vline ,7(3) sn, 15 sy-vline, 22  wa_ltd-test_name, 65 sy-vline, 70 wa_ltd-test_code,  87 sy-vline, 90 wa_ltd-amt, 107 sy-vline.
    ta = ta + wa_ltd-amt.
  ENDLOOP.
  WRITE: /5 sy-vline, 15 sy-vline,19 'ROOM SERVICE CHARGE', 65 sy-vline, 87 sy-vline, 107 sy-vline.
  LOOP AT it_rsd INTO wa_rsd WHERE pat_code = wa_pat-pat_code.
    sn = sn + 1.
    WRITE: /5 sy-vline, 7(3) sn, 15 sy-vline, 22 wa_rsd-desc, 65 sy-vline, 70 wa_rsd-room_no, 87 sy-vline, 90 wa_rsd-amt, 107 sy-vline.
    ta = ta + wa_rsd-amt.
  ENDLOOP.
  tax = ta * 8 / 100.
  ta1 = ta + tax.
  net = ta1 - wa_pat-adv_amt.
  ULINE: /5(103).
  WRITE: /5 sy-vline , 70 'TOTAL AMOUNT', 90(10) ta, 107 sy-vline.
  ULINE: /5(103).
  WRITE: /5 sy-vline , 70 'Service Tax',90(10) tax, 107 sy-vline.
  ULINE: /5(103).
  WRITE:  /5 sy-vline, 70 'Total',90(10) ta1, 107 sy-vline.
  ULINE: /5(103).
  WRITE: /5 sy-vline, 70 'Adv.Amount Paid',90(10) wa_pat-adv_amt, 107 sy-vline.
  ULINE: /5(103).
  WRITE: /5 sy-vline, 70 'Net Amount',90(10) net, 107 sy-vline.
  ULINE: /5(103).
  SKIP 3.
ENDLOOP.

