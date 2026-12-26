#!/bin/bash


clear
ext=$(echo $1 | cut -d "." -f 2)

error() {
	echo "ERROR: $1"
}

trap 'error "compilation errors!"' ERR

if [ $ext != "uwu" ]; then
error "file extension MUST be '.uwu'"

else
echo -e "#!/bin/python3\nimport random\nimport time" > final.py

indent=0
nlin=$(( 1 + $(wc -l < $1)))

for i in $(seq $nlin)
do
	
	line=$(head -$i $1 | tail -1)
	ncoli=$(($(echo "$line" | grep -o " " | wc -l) +1))

	for j in $(seq $ncoli)
	do
		

		word=$(echo "$line" | cut -d ' ' -f $j)

		if [[ $word == 'haiii' ]]; then
			indent=$((indent + 1))
			break

		elif [[ $word == ':3' ]]; then
			indent=$((indent - 1))
			break
		fi


		for k in $(seq $indent)
		do
			echo -n "    " >> final.py
		done
		# echo -n "$indent" >> final.py 	# debug


		if [[ $word == 'skibidi' ]]; then
			inputname=${line#skibidi }
			echo "$inputname = input()" >> final.py
			break

		elif [[ $word == 'toilet' ]]; then
			thingtoprint=${line#toilet }
			echo "print($thingtoprint)" >> final.py
			break

		elif [[ $word == 'zzz' ]]; then
			snoring=${line#zzz }
			snores=$(echo "$snoring" | grep -o "m" | wc -l)
			echo "time.sleep(0.2 * $snores)" >> final.py
			break

		elif [[ $word == 'gambling' ]]; then
			wholeline=${line#gambling }
			int1=$(echo "$wholeline" | cut -d ' ' -f 2)
			int2=$(echo "$wholeline" | cut -d ' ' -f 3)
			randintname=$(echo "$wholeline" | cut -d ' ' -f 1)
			echo "$randintname = random.randint($int1, $int2)" >> final.py
			break

		elif [[ $word == 'miku' ]]; then
			condition=${line#miku }
			echo "if ($condition):" >> final.py
			indent=$((indent + 1))
			break

		elif [[ $word == 'hatsunemiku' ]]; then
			condition=${line#hatsunemiku }
			echo "elif ($condition):" >> final.py
			indent=$((indent + 1))
			break

		elif [[ $word == 'hatsune' ]]; then
			echo "else:" >> final.py
			indent=$((indent + 1))
			break

		elif [[ $word == 'gumi' ]]; then
			condition=${line#gumi }
			echo "while ($condition):" >> final.py
			indent=$((indent + 1))
			break

		
		elif [[ $word == '#' ]]; then
			break

		else 
			echo "$word" >> final.py

		fi
	done
done

# cat final.py 		# debug
echo "--- $1 ---"
echo -e "# old username: mihalispsarakis // mihalis psarakis\n# password: sigmamegpoid2009\n# join date: 04062026\n# first message: hellawwwwr everyone" > answers.txt
python3 final.py
echo "--- END ---"
echo "[Press any key to continue]"
read anykey
rm final.py
rm answers.txt
fi
clear

# special thanks to: kely :P