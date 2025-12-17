
echo ' '
echo  '\e[32mcreating logs directory'
echo  '=====================\e[0m'
echo  ' '

if [ -d './logs' ]; then 
echo  '\e[31m./logs directory already exists\e[0m'
echo  ' '

else
mkdir  logs
fi

echo  '\e[32mcreating configs directory'
echo  '======================\e[0m'
echo  ' '

if [ -d './configs' ]; then
echo  '\e[31m./config directory already exits'
echo  '======================================\e[0m'
echo  ' '

else
mkdir configs
fi

echo  '\e[32mcreate scripts directory'
echo  '========================\e[0m'
echo  ' '

if [ -d './scripts' ]; then
echo  '\e[31m./scripts directory already exists'
echo  '========================================\e[0m'
echo  ' '

else
mkdir  scripts
fi

echo   '\e[32mcreating system.log, app.config and backup.sh'
echo   '=============================================\e[0m'
echo   ' '
echo  "# these are system logs" > ./logs/system.log
echo  "# these are app configs" > ./config/app.config
echo  "# these are backup scripts" > ./scripts/backup.sh
echo  ' '

echo  '\e[32massigning and removing permissions'
echo  '==================================\e[0m'
echo  ' '
chmod a+r   ./logs/system.log

chmod g+r   ./logs/system.log
chmod o-x   ./config/app.config
chmod  o-x  ./scripts/backup.sh

echo  '\e[32minstalling tree'
echo '=====================\e[0m'
echo ' '

sudo apt install tree

echo  '\e[32mdisplay tree directory structure'
echo  '================================\e[0m' 
echo  ' '

tree

echo  '\e[32mdisplaying permission'
echo  '=====================\e[0m'
echo  ' '

ls -lR | grep '^-'


