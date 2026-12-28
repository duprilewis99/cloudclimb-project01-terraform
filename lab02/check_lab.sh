#!/usr/bin/env bash
set -euo pipefail

exist(){
	if [ -f "./lab02/main.tf" ]; then
		echo "main file is present"
		return 0
	else
		echo "main does not exist "
		return 1
	fi
}


#exist



todo_2(){
	terraform -chdir=lab02 fmt -check main.tf
}


#todo_2

todo_3(){
	terraform -chdir=lab02 validate
}

#todo_3


all_checks(){
	if exist && todo_2 && todo_3; then
		echo "success"
	else
		echo " one or more checks failed"
		return 1
	fi
}
all_checks
