#!/bin/bash
echo "moj pierwszy skrypt baszowy" #tekst w terminalu
echo "podaj swoje imie"            
read imie                          #zmienna pozwalajaca na wprowadzenie danych przez uzytkownika
echo "witaj $imie"                 #wywolanie zmiennej imie
echo ""                            #linia przerwy
echo "pobawimy sie w kalkulator"   #tekst w terminalu

while true                         #petla while true, by moc korzystac z kalkulatora az do zakonczenia dzialania programu

do                                 #instrukcja poczatku wykonywania petli

echo "wybierz kolejne dzialanie"   #tekst w terminalu
echo " 1. dodawanie"
echo " 2. odejmowanie"
echo " 3. mnozenie"
echo " 4. dzielenie"
echo " 0. Zakoncz"
echo ""

read -p " Twoj wybor:" wybor        #zmienna pozwalajaca na wybor opcji przez uzytkownika i wprowadzenie przez niego danych od 0-4


case  $wybor in                     #instrukcja case dla wybranej przez uzytkownika opcji
1)echo "Dodawnaie  (+)"             #tekst w terminalu
read liczba1                        #pobieranie pierwszej liczby od uzytkownika
read liczba2                        #pobieranie drugiej liczby od uzytkownika
dodawanie=$(($liczba1+$liczba2))    #zmienna sumujaca podane liczby
echo "=" $dodawanie                 #wyswietlenie wyniku
echo ""                             #linia przerwy
;;
2)echo "Odejmowanie  (-)"           #instrukcja case dla wybranej przez uzytkownika opcji
read liczba1                        #pobieranie pierwszej liczby od uzytkownika
read liczba2                        #pobieranie drugiej liczby od uzytkownika
odejmowanie=$(($liczba1-$liczba2))  #zmienna odjemujaca podane przez uzytkownika liczby
echo "=" $odejmowanie               #wyswietlenie wyniku
echo ""                             #linia przerwy
;;
3)echo "Mnozenie  (*)"              #instrukcja case dla wybranej przez uzytkownika opcji
read liczba1                        
read liczba2
mnozenie=$(($liczba1*$liczba2))     #zmienna iloczynu podanych przez uzytkownika liczb
echo "=" $mnozenie                  #wyswietlenie wyniku
echo ""
;;
4)echo "Dzielenie  (/)"
read liczba1
read liczba2
if [ $liczba2 -eq 0 ]; then
echo "nie dzielimy przez zero";
else
dzielenie=$(($liczba1/$liczba2))    #zmienna ilorazu podanych przez uzytkownika liczb
echo "=" $dzielenie             #wyswietlenie wyniku
fi
echo ""
;;
0) echo "zakoncz"                  #tekst w terminalu
echo "Do zobaczenie $imie"         #tekst zegnajacy uzytkownika kalkulatora
break;;                            #przerwanie dzialania petli while
esac                               #zakonczenie dzialania instrukcji case
done                               #zakonczenie dzialania petli while
