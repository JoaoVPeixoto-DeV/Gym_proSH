#!/data/data/com.termux/files/usr/bin/bash
while [ -z "$musculo" ]; do
	echo "senhor, qual musculo treinaremos hoje?"
	echo "[01] peito"
	echo "[02] dorsal"
	echo "[03] perna/panturilha"
	echo "[04] braço"
	echo "[05] sair"
	read -p "senhor, em qual dessas opçoes posso te atender?   " opcao
	case $opcao in
		01|1|peito)
			musculo="peito"
			;;
		02|2|dorsal)
			musculo="dorsal"
			;;
		03|3|perna|pernas)
			musculo="perna"
			;;
		04|4|braço)
			musculo="braço"
			;;
		05|5|sair)
			exit
			;;
		*)
			echo "senhor, poderia tentar novamente?!"
			echo ""
			;;
	esac
done
echo "anotado!!"
while true; do
	read -p "muito bem, qual foi o exercicio?   " exercicio
	echo "exelente escolha"
	read -p "quantas series?   " serie
	while [ "$serie" -lt 1 ] || [ "$serie" -gt 6 ]; do
		echo "senhor, informe de novo😅"
		read -p "quantas series?   " serie
	done
	historico_series=""
	for i in $(seq 1 $serie); do
		echo "---Serie $i---"
		read -p "qual a carga da serie $i?   " carga
		read -p "e quantas reps na serie $i?   " reps
		data_atual=$(date "+%d/%m/%Y %H:%M")
		sqlite3 assistentedePRs.db "INSERT INTO historico (data, musculo, exercicio, serie, carga, repeticoes) VALUES ('$data_atual', '$musculo', '$exercicio', $i, '$carga', $reps);"
		historico_series="$historico_series\n Série $i: ${carga} KG com ${reps} reps"
	done
	echo "muito bem!"
	echo -e  "entao treinamos ${musculo} o exercicio foi ${exercicio} com ${serie} séries: ${historico_series}"
	read -p "deseja adicionar outro exercicio senhor?   " continuar
	case $continuar in
		s|sim|S|ss)
			manter_loop="sim"
			;;
		*)
			manter_loop="nao"
			;;
	esac
	if [ "$manter_loop" = "nao" ]; then
		echo "treino finalizado senhor, ancioso para ve-lo novamente"
		break
		exit
	fi
done
