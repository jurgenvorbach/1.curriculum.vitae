#!/bin/sh
#: description
#
# a-shell script // for (;;i++), seq.., {1..4} don't work, et.al
# <table>                # ===== =====
#   <tr>
#      <td><img ../></td>
#      .. COLS times
#   </tr>
#   .. ROWS times
# </table>
# .. 1 time
# ______________________________________________________________
#: table:      set cols & rows here
#
COLS=6                # 1..8 implemented
ROWS=" 2 1"            # chk code below, rev list of nums!
#
#: ..table:     global default settings for <img ../>
#IMGSRC="./000.images/IMG_nnnn-compressed.jpeg"
IMGSRC="0.img/IMG_nnnn-compressed.jpeg"
IMGALT=""
# ______________________________________________________________
#: usage()
case $1 in
 -h)  echo "usage: table|chat
   table - creates a table tr td img /td /tr /table output
           cols , rows must be set inside $0
   chat  - creates a table 2 rows/cells .. reply vs request" 
   exit 0       
;;
esac
# ______________________________________________________________
# ----- -----             # ----- -----
# overwrite settings : cols rows
#case $1 in
#  table) if $2 ; then COLS=$1 ; fi
#         if $3 ; then ROWS=$2 ; fi
#  ;;
#  esac
#
# ===== =====            # ===== =====
__tag(){            #( a, tag, opts)
 case $1 in
  a)    echo "<$2$3>"        ;;
  c)    echo "</$2><$2$3>"    ;;
  z)    echo "</$2>"        ;;
  esac
}
__stag(){    echo "<$1$2/>"     ;} #(tag, opts)

# ===== =====
_img(){  __stag  "img"  " src=\"$1\" alt=\"$2\"" ;} #(src, alt)
_table(){ __tag $1  "table"     "" ;} #(arg)
_th(){      __tag $1  "th"     "" ;} #(arg)
_tr(){      __tag $1  "tr"      "" ;} #(arg)
_td(){      __tag $1  "td" $2     "" ;} #(arg)

_rem(){  echo "<!-- $1" ; echo "  --!>"  ;} #comment
_comment(){ _rem $1  ;} # dito

## td img n :  n td + images
td_img_n(){                        # n 
 #57  for (( i=0; $i<$1; $i++))
 #   do
      _td a
      _img  "$IMGSRC"  "$IMGALT" 
      _td z
 #   done
}

# ===== ===== ===== ===== ===== 
#: max 8 columns implemented, change if more needed 
table_cols_rows_img(){
 _table a
  _tr a
  for row in $ROWS
  do 
   _td a     ## cols  MAX = 8
   if [ "$COLS" -gt "7"  ]        ;   then
     _img $IMGSRC "image" ; _td c ;   fi  
   if [ "$COLS" -gt "6"  ]        ;   then
     _img $IMGSRC "image" ; _td c ;   fi  
   if [ "$COLS" -gt "5"  ]      ;   then
     _img $IMGSRC "image" ; _td c ;   fi
   if [ "$COLS" -gt "4"  ]        ;   then
     _img $IMGSRC "image" ; _td c ;   fi
   if [ "$COLS" -gt "3"  ]        ;   then
     _img $IMGSRC "image" ; _td c ;   fi
   if [ "$COLS" -gt "2"  ]        ;   then
     _img $IMGSRC "image" ; _td c ;   fi
   if [ "$COLS" -gt "1"  ]        ;   then
     _img $IMGSRC "image" ; _td c ;   fi
   if [ "$COLS" -gt "0"  ]        ;   then
     _img $IMGSRC "image"       ;   fi
  _td z
  if [ $row -ne "1" ] ; then
    _tr c  ##:=_tr z ; _tr a
  fi
  done 
  _tr z
 _table z
}

# ===== ===== ===== ===== =====
#: 
chat(){
 _table a    ; echo "<!-- firstrow --!>"
  _tr a    ;
    _td a ".colspan=\"4\".bgcolor=\"lightblue\""
    __tag a b; echo "REPLY:";     __tag z b    # bold
    __tag a code ; __tag z code            # <code> block
    _td c; _td z
  _tr c   
    _td a; _td z
    _td a ".colspan=\"4\".bgcolor=\"lightgreen\""
    __tag a i; echo "REQUEST:";     __tag z i     # italic
    __tag a code ; __tag z code                 # <code> block
    _td z
  _tr z        ; echo "<!-- endrow --!>"
 _table z
}

# ===== ===== ===== ===== =====
#: execute, based on argument $1 given
#.
case $1 in
 table)    table_cols_rows_img    ;;
 chat)    chat            ;;
esac
#
#
exit 0
