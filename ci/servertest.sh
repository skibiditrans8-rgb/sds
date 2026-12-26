#!/usr/bin/env bash
# Boots a real Forge dedicated server with the finished jar, runs ci/commands.txt and keeps the log.
set -u
JAR="$1"
V="1.20.1-47.3.0"
mkdir -p server && cd server
curl -sSfLo installer.jar "https://maven.minecraftforge.net/net/minecraftforge/forge/$V/forge-$V-installer.jar"
java -jar installer.jar --installServer > ../install.log 2>&1 || { echo "server=install-failed" >> ../status.txt; exit 1; }
mkdir -p mods && cp "../$JAR" mods/
echo "eula=true" > eula.txt
printf '%s\n' "online-mode=false" "level-type=minecraft\\:flat" 'generator-settings={"layers":[{"block":"minecraft:bedrock","height":1},{"block":"minecraft:dirt","height":30},{"block":"minecraft:grass_block","height":1}],"biome":"minecraft:plains"}' "max-players=2" "view-distance=4" "function-permission-level=2" > server.properties
echo "-Xmx2G" >> user_jvm_args.txt
mkfifo cmds
exec 3<>cmds
timeout 600 bash run.sh nogui < cmds > ../server.log 2>&1 &
PID=$!
for i in $(seq 1 240); do
  grep -q 'Done (' ../server.log && break
  kill -0 $PID 2>/dev/null || break
  sleep 2
done
if grep -q 'Done (' ../server.log; then
  echo "server=started" >> ../status.txt
  if [ -f ../ci/commands.txt ]; then
    while IFS= read -r line; do echo "$line" >&3; sleep 2; done < ../ci/commands.txt
  fi
  sleep 15
  echo "stop" >&3
else
  echo "server=NOT-STARTED" >> ../status.txt
fi
wait $PID
cd ..
echo "failed_functions=$(grep -c 'Failed to load function' server.log)" >> status.txt
echo "errors=$(grep -cE '/ERROR\]|Exception' server.log)" >> status.txt
grep -E "Failed to load function|Couldn't (parse|load)|Parsing error|Failed to (parse|load)|/ERROR\]|Exception|Caused by" server.log | cut -c1-400 | head -60 >> status.txt
