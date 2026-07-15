
/*MIT License                                                                 */

/*Copyright (c) 2026 John Erps                                                */

/*Permission is hereby granted, free of charge, to any person obtaining a copy*/
/*of this software and associated documentation files (the "Software"), to    */
/*deal in the Software without restriction, including without limitation the  */
/*rigths to use, copy, modify, merge, publish, distribute, sublicense, and/or */
/*sell copies of the Software, and to permit persons to whom the Software is  */
/*furnished to do so, subject to the following conditions:                    */

/*The above copyright notice and this permission notice shall be included in  */
/*all copies or substantial portions of the Software.                         */

/*THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR  */
/*IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,    */
/*FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE */
/*AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER      */
/*LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING     */
/*FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS*/
/*IN THE SOFTWARE.                                                            */


             CMD        PROMPT('Collect Journal Record Entries')

             PARM       KWD(OUTFILE) TYPE(OUTFILE0) MIN(1) +
                          PROMPT('Output file (will be replaced)')
 OUTFILE0:   QUAL       TYPE(*NAME) LEN(10)
             QUAL       TYPE(*NAME) LEN(10) MIN(1) PROMPT('Library')

             PARM       KWD(FILE) TYPE(FILE0) MIN(1) +
                          PROMPT('Journaled file')
 FILE0:      ELEM       TYPE(FILE00) PROMPT('File')
             ELEM       TYPE(*NAME) LEN(10) DFT(*FIRST) +
                          SPCVAL((*FIRST)) PROMPT('Member')
 FILE00:     QUAL       TYPE(*NAME) LEN(10)
             QUAL       TYPE(*NAME) LEN(10) DFT(*LIBL) +
                          SPCVAL((*LIBL) (*CURLIB)) PROMPT('Library')

             PARM       KWD(FROMTIME) TYPE(FROMTIME0) MIN(1) +
                          PROMPT('Starting date and time')
 FROMTIME0:  ELEM       TYPE(*DATE) PROMPT('Starting date')
             ELEM       TYPE(*TIME) MIN(1) PROMPT('Starting time')

             PARM       KWD(TOTIME) TYPE(TOTIME0) MIN(1) +
                          PROMPT('Ending date and time')
 TOTIME0:    ELEM       TYPE(*DATE) PROMPT('Ending date')
             ELEM       TYPE(*TIME) MIN(1) PROMPT('Ending time')

             PARM       KWD(JRN) TYPE(JRN0) PROMPT('Journal')
 JRN0:       QUAL       TYPE(*NAME) LEN(10) DFT(*FILE) SPCVAL((*FILE))
             QUAL       TYPE(*NAME) LEN(10) DFT(*LIBL) +
                          SPCVAL((*LIBL) (*CURLIB)) PROMPT('Library')

             PARM       KWD(INCLESD) TYPE(*CHAR) LEN(4) RSTD(*YES) +
                          DFT(*NO) VALUES(*YES *NO) PROMPT('Include +
                          XJOESD (Entry Sp Data)')

             PARM       KWD(JOB) TYPE(JOB0) PROMPT('Job name')
 JOB0:       QUAL       TYPE(*NAME) LEN(10) DFT(*ALL) SPCVAL((*ALL))
             QUAL       TYPE(*NAME) LEN(10) PROMPT('User')
             QUAL       TYPE(*CHAR) LEN(6) RANGE(000000 999999) +
                          FULL(*YES) PROMPT('Number')

             PARM       KWD(PGM) TYPE(*NAME) LEN(10) DFT(*ALL) +
                          SPCVAL((*ALL)) PROMPT('Program')

             PARM       KWD(USRPRF) TYPE(*NAME) LEN(10) DFT(*ALL) +
                          SPCVAL((*ALL)) PROMPT('User profile')

