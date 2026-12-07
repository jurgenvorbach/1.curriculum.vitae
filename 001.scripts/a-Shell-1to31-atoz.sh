#!/bin/sh
# a-shell script:                                                             
#                                                                        
# prints months 1..31 forward reverse inline or per line or reverse      
# dito a..z                                                              
# prints days :( sunday, sun, su, ..) in line or per line                
#                                                                        
nums="1 2 3 4 5 6 7 8 9 10\                                              
 11 12 13 14 15 16 17 18 19 20\                                          
 21 22 23 24 25 26 27 28 29 30\                                          
 31"                                                                     
revs="31\                                                                
 30 29 28 27 26 25 24 23 22 21\                                          
 20 19 18 17 16 15 14 13 12 11\                                          
 10 9 8 7 6 5 4 3 2 1"                                                   
#                                                                        
atoz="a b c d e f g h i j k l m n o p q r s t u v w x y z"               
ztoa="z y x w v u t s r q p o n m l k j i h g f e d c b a"               
days="sunday monday fuesday wednesday thursday friday saturday"          
days2="SU MO TU WE TH FR SA"                                             
days3="sun mon tue wed thu fri sat"                                      
mnth="jan feb mar apr mai jun jul aug sep oct nov dec"                   
mrev="dec nov oct sep aug jul jun mai apr mar fen jan"                   
#                                                                        
row=$nums                                                                
case $1 in                                                               
 -al)   echo $atoz      ; exit 0 ;;                                      
 -a)    row=$atoz                ;;                                      
 -ar)   row=$ztoa                ;;                                      
 -arl)  echo $ztoa      ; exit 0 ;;                                      
 -d)    row=$days       ;        ;;                                      
 -dl)   echo $days      ; exit 0 ;;                                      
 -d)    row=$days                ;;                                      
 -d2l)  echo $days2     ; exit 0 ;;                                      
 -d2)   row=$days2               ;;                                      
 -d3l)  echo $days3     ; exit 0 ;;                                      
 -d3)   row=$days3               ;;                                      
# -dr)                  ; exit 0 ;;  # reverse ?                         
 -ml)   echo $mnth      ; exit 0 ;;    
 -mrl)  echo $mrev      ; exit 0 ;;

 # rest later
