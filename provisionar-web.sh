echo "Iniciando provisionamento..."

echo "1 - Atualizando pacotes..."
apt update

echo "2 - Instalando atualizações..."
apt upgrade -y

echo "3 - Instalando apache..."
apt install apache2 -y

echo "4 - Instalando unzip..."
apt install unzip -y

echo "5 - Baixando app web do git..."
cd \tmp
wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip

echo "6 - Descompactando arquivo baixado..."
unzip main.zip

echo "7 - Copiando arquivos para o diretorio certo..."
cd linux-site-dio-main
cp -R * /var/www/html/

echo "Fim do provisionamento"
