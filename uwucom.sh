#!/bin/bash


clear
ext=$(echo $1 | cut -d "." -f 2)

error() {
	echo "ERROR: $1"
}

                        # trap 'error "compilation errors!"' ERR

if [ $ext != "uwu" ]; then
error "file extension MUST be '.uwu'"

else
echo "#!/bin/python3\nimport random\nimport time" >> final.py

cat $1 > tmp.txt
indent=0
nlin=$(wc -l < tmp.txt)

for i in $(seq $nlin)
do
	ncoli=$(grep -o " " $i | wc -l) +1
	line=$(head -$i $1 | tail -1)

	for j in $(seq $ncoli)
	do
		for k in $(seq $indent)
		do
		echo "    " >> final.py
		done

		word=$(cut -d " " -f $j $line)
		if [ $word == 'skibidi' ]; then
			inputname=${line#skibidi }

			echo "$inputname = input()" >> final.py
			break
		else if [ $word == 'toilet' ]; then
			thingtoprint=${line#toilet }

			echo "print($thingtoprint)" >> final.py
			break
		else if [ $word == 'miku' ]; then
			condition=${line#miku }

			echo "if ($condition):" >> final.py
			break
		else if [ $word == 'hatsunemiku' ]; then
			condition=${line#hatsunemiku }

			echo "elif ($condition):" >> final.py
			break
		else if [ $word == 'hatsune' ]; then
			echo "else:" >> final.py
			break
		else if [ $word == 'gumi' ]; then
			condition=${line#gumi }
			echo "while ($condition):" >> final.py
			break

		else if [ $word == 'haiii']; then
			indent+=1
		else if [ $word == ':3']; then
			indent-=1
		else 
			echo "$word" >> final.py
		fi

	done
	
done

cat final.py
./final.py

rm tmp.txt
rm final.py

fi
