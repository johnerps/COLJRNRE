
       // Copyright (c) 2026 John Erps

       // Permission is hereby granted, free of charge, to any person obtaining a copy
       // of this software and associated documentation files (the "Software"), to deal
       // in the Software without restriction, including without limitation the rights
       // to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
       // copies of the Software, and to permit persons to whom the Software is
       // furnished to do so, subject to the following conditions:

       // The above copyright notice and this permission notice shall be included in all
       // copies or substantial portions of the Software.

       // THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
       // IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
       // FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
       // AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
       // LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
       // OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
       // SOFTWARE.


       ctl-opt actgrp(*new);

       dcl-f input    disk(32000) block(*yes);
       dcl-f output   disk(32000) usage(*output);
       dcl-f nullvals disk(20)    usage(*output);

       dcl-pi *n;
         inclesd   char(4);
         reclen    packed(5:0);
         names3    char(10) dim(500);
         names4    char(10) dim(500);
       end-pi;

       dcl-ds recin len(32000) qualified inz;
         buf0    char(5);   // joentl
         buf1a   char(10);  // joseqn
         buf1b   char(105); // jocode-joctrr
         buf2    char(1);   // joflag
         buf3    char(28);  // joccid-josynm
         buf4    char(20);  // joincdat-jores
         nullind char(1) dim(500);
         buf9    char(30000);
       end-ds;

       dcl-ds recout len(32000) qualified inz;
         buf1a char(10);
         buf1b char(105);
         buf3 char(28);
         buf9 char(30000);
       end-ds;

       dcl-ds recnull qualified inz;
         seqn char(10);
         fldn char(10);
       end-ds;

       dcl-s names4# int(10);
       dcl-s i       int(10);

       *inlr = *on;

       names4  = '';
       names4# = 0;

       read input recin;
       dow not %eof;
         recout.buf1a = recin.buf1a;
         recout.buf1b = recin.buf1b;
         recout.buf3  = recin.buf3;
         recout.buf9  = recin.buf9;
         if inclesd = '*YES';
           %subst(recout.buf9:reclen+1) = recin.buf9;
         endif;
         write output recout;
         for i = 1 to %elem(recin.nullind);
           if     recin.nullind(i) = '1'
              and names3(i) <> '';
             if %lookup(names3(i):names4:1:names4#) = 0;
               names4# += 1;
               names4(names4#) = names3(i);
             endif;
             recnull.seqn = recin.buf1a;
             recnull.fldn = names3(i);
             write nullvals recnull;
           endif;
         endfor;
         read input recin;
       enddo;

       close *all;

       return;

