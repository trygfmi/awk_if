#!/bin/bash
# ./start_awk-if.sh
# "$(find . -type f -name "start_awk-if.sh")"


awk 'NF >=5 {print "oneline:"$0}' test.txt

awk '
{
    if (NF >= 5) {
        print "multiple line:" $0
    }
}
' test.txt
