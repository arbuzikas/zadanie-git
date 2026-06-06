#!/bin/bash

show_help() {
    echo "Uzycie: ./skrypt.sh [OPCJA] [ARGUMENT]"
    echo "Opcje:"
    echo "  --date, -d       Wyswietla dzisiejsza date"
    echo "  --logs, -l       Tworzy pliki log (domyslnie 100)"
    echo "  --error, -e      Tworzy pliki error (domyslnie 100)"
    echo "  --init           Klonuje repozytorium i ustawia PATH"
    echo "  --help, -h       Wyswietla te pomoc"
}

case "$1" in
    --date|-d)
        date
        ;;
    --logs|-l)
        count=${2:-100}
        for i in $(seq 1 $count); do
            echo "Nazwa pliku: log$i.txt, Skrypt: $0, Data: $(date)" > "log$i.txt"
        done
        echo "Utworzono $count plikow log."
        ;;
    --help|-h)
        show_help
        ;;
    --error|-e)
        count=${2:-100}
        mkdir -p errorx
        for i in $(seq 1 $count); do
            echo "Nazwa pliku: error$i.txt, Skrypt: $0, Data: $(date)" > "errorx/error$i.txt"
        done
        echo "Utworzono $count plikow w folderze errorx."
        ;;
    --init)
       git clone . ../repo_klon
       export PATH=$PATH:$(pwd)
       echo "Repozytorium sklonowane i PATH zaktualizowany."
       ;;
    *)
        echo "Nieznana opcja. Uzyj --help, aby zobaczyc dostepne polecenia."
        ;;
esac