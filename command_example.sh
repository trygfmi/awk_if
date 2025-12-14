#"!/bin/bash
# ./command_example.sh


file_absolute_path="$(readlink -f "$0")"
echo "$file_absolute_path"

# awk if
# echo 'test.txt' | xargs awk 'NF >=5 {print $0}'
awk 'NF >=5 {print "oneline:"$0}' test.txt


# エラー
awk '
if (NF >= 5) {
    print "multiple line:", $0
}
' test.txt

# 正常に動作
# awk if
awk '
{
    if (NF >= 5) {
        print "multiple line:" $0
    }
}
' test.txt

# awk if
awk '
{
    if (NF >= 3) {
        print "該当行:", $0
    }
}
' test.txt


awk 'NF >=5 {print "oneline:"$0}' test.txt

awk '
{
    if (NF >= 5) {
        print "multiple line:" $0
    }
}
' test.txt
