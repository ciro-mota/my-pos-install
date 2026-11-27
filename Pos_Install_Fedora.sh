#!/usr/bin/env bash

echo "#################################################################################################"
echo "###################################### INSTALAÇÃO FEDORA $(head /etc/fedora-release | sed 's/.* \([0-9]\+\) .*/\1/') #####################################"
echo "Escolha a opcao desejada:"
echo "1 - Aplicar requerimentos"
echo "2 - Execução base"
echo "3 - Pós instalação"
echo "4 - Execução completa"
echo "0 - Sair"
read -p "Digite o numero da opcao desejada: " opcao

if rpm -q make >/dev/null 2>&1; then
	echo "Make já está instalado."
else
	echo "Make não está instalado. Instalando..."
	sudo dnf install -y make
fi

case $opcao in
	1)
		echo "Aplicando requerimentos..."
		$(MAKE) apply-requirements
		;;
	2)
		echo "Executando base..."
		$(MAKE) apply-base
		;;
	3)
		echo "Executando pós instalação..."
		$(MAKE) apply-post-installation
		;;
	4)
		echo "Executando completa..."
		$(MAKE) apply-complete
		;;
	0)
		echo "Saindo."
		exit 0
		;;
	*)
		echo "Opção inválida! Saindo."
		exit 1
		;;
esac