#!/bin/bash
# faze1st
mkdir -p ~/exam_results/audit
cd ~/exam_results/audit
touch notes.txt
echo -e "# empty text note" > notes.txt
touch cwd.txt
echo -e "# directory saved here" > cwd.txt
pwd >> cwd.txt
# faze2nd
touch users.txt
echo -e "# all usernames allowed" > users.txt
awk -F: '{print $1}' /etc/passwd >> users.txt
touch bash_users.txt
echo -e "# users wiht entering shell /bin/bash" > bash_users.txt
grep '/bin/bash' /etc/passwd | cut -d: -f1 >> bash_users.txt
touch shell_preview.txt
echo -e "# users with enetering shell /usr/bin/zch" > shell_preview.txt
head -n 5 /etc/passwd | sed 's|/bin/bash|/usr/bin/zsh|' >> shell_preview.txt
# faze3rd
touch sysinfo.txt
echo -e "# versian, curnel and system architecture" > sysinfo.txt
echo "$(uname -s) $(uname -r)" >> sysinfo.txt
arch >> sysinfo.txt
touch group_summry.txt
echo -e "# saving 3top & 2tail lines of group" > group_summry.txt
(head -n 3 /etc/group & tail -n 2 /etc/group) >> group_summry.txt
# faze4
touch conf_files.txt
echo -e "# save name of files with .conf" > conf_files.txt
ls /etc/*.conf >> ~/exam_results/audit/conf_files.txt
touch top_logs.txt
echo -e "# save name of big files in /var/log" > top_logs.txt
ls -S /var/log | head -n 10 >> top_logs.txt 
# faze5th
cp /etc/hosts ~/exam_results/audit/hosts.bak
chmod +rw hosts.bak
touch hosts_perm.txt
echo -e "# save result of the command" > hosts_perm.txt
ls -l hosts.bak >> hosts_perm.txt
# faze6th
#find -name "*.txt" ! -name "hosts_perm.txt" ! -name "notes.txt" -delete
