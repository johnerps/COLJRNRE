# COLJRNRE - Collect Journal Record Entries

COLJRNRE is an IBM i (f.k.a. AS/400) command that collects journal entries into a file and makes the before/after images (the data in the journalled file) easily readable, unlike DSPJRN.


## Description

When using DSPJRN the record data (before/after image) is not easily readable. Command COLJRNRE reads journal entries for record operations (BR, DL, DR, IL, PT, PX, UB, UP, and UR) and adds a record to a file (keyword OUTFILE) for each entry. Besides columns for journal data such as entry type, command COLJRNRE creates a column for each column in the journalled file, having the same type, the same column name and the same nullability. The data of the before/after images for the journalled file is put in these columns so it is presented just like the data in the journalled file (e.g. with RUNQRY).

**Note:** The names of the columns in the OUTFILE which contain journal data (i.e. the columns that are not from the journalled file) are prefixed with X.

## Installation

Copy the sources (members) in folders QCLLESRC, QRPGLESRC and QCMDSRC into their respective sourcefiles in some library (&lt;lib&gt;) on the host.

| Source          | Membertext                             |
|-----------------|----------------------------------------|
| COLJRNRE0.CLLE  | Collect Journal Record Entries - Pgm 0 |
| COLJRNRE1.CLLE  | Collect Journal Record Entries - Pgm 1 |
| COLJRNRE2.CLLE  | Collect Journal Record Entries - Pgm 2 |
| COLJRNRE_B.CLLE | COLJRNrE - Build                       |
| COLJRNRE_T.CLLE | COLJRNrE - Create Test Scenario        |
| COLJRNRE3.RPGLE | Collect Journal Record Entries - Pgm 3 |
| COLJRNRE.CMD    | Collect Journal Record Entries         |

Then compile COLJRNRE_B into &lt;lib&gt;.

Next, compile all sources:
```
CALL <lib>/CALJRNRE_B '<lib>     '
```
The argument for CALJRNRE_B (&lt;lib&gt;) is the library where the *PGM and *CMD objects are created. If this is different from the library containing the sources then specify a second argument with the source library (they both must be padded with blanks to exactly 10 chars).


## Usage

### General

For example, to collect journal entries for journalled file LIB/COLJRNRE_T into QTEMP/X.

First, add &lt;lib&gt; to the librarylist.

```
ADDLIBLE LIB
```
Next:
```
COLJRNRE OUTFILE(QTEMP/X)     
         FILE(COLJRNRE_T)     
         FROMTIME(010726 0900)
         TOTIME(010726 1700)  
```
Then:
```
RUNQRY *N QTEMP/X
```
![](screenshots/1.png)
![](screenshots/2.png)
![](screenshots/3.png)

### Command Keywords

- OUTFILE (mandatory)
  - The file to contain the journal entries. It will be replaced if it already exists.
- FILE (mandatory)
  - The journalled file (and member).
- FROMTIME (mandatory)
  - Collect journal entries with a timestamp greater than or equal to the specified date and time. The format is the same as used for the DSPJRN command.
- TOTIME (mandatory)
  - Collect journal entries with a timestamp less than or equal to the specified date and time. The format is the same as used for the DSPJRN command.
- JRN
  - The journal from which to read the journal entries. Specify *FILE (the default) to use the current journal.
- INCLESD
  - Specify *YES to include the raw data string (consisting of all the data in the record) as column XJOESD in the outfile.
- JOB
  - Specify *ALL (the default) to include all jobs, or specifiy a specific job to include in the outfile.
- PGM
  - Specify *ALL (the default) to include all programs, or specify a specific program name to include in the outfile.
- USRPRF
  - Specify *ALL (the default) to include all user-id&quot;s, or specify a specific user-id to include in the outfile.
  
## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
