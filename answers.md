Name: Muhammad Arsam
ID: 65588
GitHub repo: https://github.com/Muhammad-Arsam/devops-assignment-1
My PR to my partner: https://github.com/M-ali-imran-2003/devops-assignment-1/pull/2
Partner's PR to me: https://github.com/Muhammad-Arsam/devops-assignment-1/pull/2


## Part 1

### Task 1: Two problems and how DevOps fixes them

Problem 1: The development team and the operations team work separately, so there is little teamwork and they blame each other when something breaks. Nobody owns the result. DevOps fixes this with shared responsibility. One team owns a feature from code to production, and everyone works together and takes responsibility.

Problem 2: The team releases code only once every three months, so each release is big and risky, and finished features wait a long time before users get them. DevOps fixes this with CI/CD pipelines that build, test and deploy automatically. Small changes go out often, bugs are found early, and each release carries less risk.

### Task 2: The eight stages of the DevOps lifecycle

1. Plan: GitHub Issues / Projects
2. Code: Git and GitHub
3. Build: Maven (or Docker)
4. Test: JUnit
5. Release: GitHub Actions
6. Deploy: Ansible (or Docker)
7. Operate: Kubernetes (or Linux systemd)
8. Monitor: Prometheus and Grafana

### Task 3: CALMS

- Culture: hold a short blameless meeting after every sprint to talk about what went wrong and how to improve.
- Automation: set up a GitHub Actions workflow that runs tests on every push.
- Lean: split work into small tasks and limit how many tasks are in progress at the same time.
- Measurement: track how long builds take and how many times we deploy each week.
- Sharing: keep a shared README and review each other's code with pull requests.

### Task 4: DORA metrics and the Three Ways

(a) The four DORA metrics are:
1. Deployment frequency (speed)
2. Lead time for changes (speed)
3. Change failure rate (stability)
4. Time to restore service (stability)

(b)
- An automated test that fails a push within minutes: Feedback
- A blameless review after an outage: Continual learning
- Releasing small changes every day instead of one big release every quarter: Flow

## Part 2

### Part 2, Task 1

Commands:
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux

Output:
/home/arsam/assignment/linux:
data

/home/arsam/assignment/linux/data:
archive reports

/home/arsam/assignment/linux/data/archive:

/home/arsam/assignment/linux/data/reports:

![Part 2 Task 1](screenshots/p2t1.png)

Explanation:

`mkdir -p` creates the full folder path in one command, including parent folders that do not exist yet. `ls -R` lists the folders and everything inside them.

### Part 2, Task 2

Commands:
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l

Output:
total 4
drwxr-xr-x 4 arsam arsam 4096 Dec 7 19:25 data
-rw-r----- 1 arsam arsam 0 Dec 7 19:27 report.txt
-rwxr-xr-- 1 arsam arsam 0 Dec 7 19:27 run.sh


![Part 2 Task 2](screenshots/p2t2.png)

Explanation:

report.txt uses 640 (rw-r-----). The owner can read and write, the group can only read, and others have no access.

run.sh uses 754 (rwxr-xr--). The owner can read, write and execute, the group can read and execute, and others can only read.

### Part 2, Task 3

Commands:
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep ERROR server.log | wc -l
grep WARN server.log | wc -l
grep ERROR server.log | grep disk

Output:
5
2
ERROR disk full
ERROR disk full
ERROR disk full


![Part 2 Task 3](screenshots/p2t3.png)

Explanation:

grep keeps only the lines that match a word. wc -l counts the lines it gets through the pipe. The last command sends the ERROR lines into a second grep, which keeps only the lines that also contain "disk".

### Part 2, Task 4

Commands:
sleep 600 &
ps
kill 1045
ps
sleep 600 &
ps
kill -9 1085
ps

Output:

[1] 1045
PID TTY TIME CMD
395 pts/0 00:00:01 bash
1045 pts/0 00:00:00 sleep
1055 pts/0 00:00:00 ps
[1]+ Terminated sleep 600
PID TTY TIME CMD
395 pts/0 00:00:01 bash
1075 pts/0 00:00:00 ps
[1] 1085
PID TTY TIME CMD
395 pts/0 00:00:01 bash
1085 pts/0 00:00:00 sleep
1095 pts/0 00:00:00 ps
[1]+ Killed sleep 600
PID TTY TIME CMD
395 pts/0 00:00:01 bash
1114 pts/0 00:00:00 ps


![Part 2 Task 4](screenshots/p2t4.png)

Explanation:

A plain kill sends SIGTERM, which asks the process to stop politely so it can clean up first. kill -9 sends SIGKILL, which the process cannot ignore and which stops it immediately. I use plain kill first, and kill -9 only when a process is frozen and ignores SIGTERM.

### Part 2, Task 5

Commands:
whoami
groups
sudo apt update


Output:

arsam
arsam adm cdrom sudo dip plugdev users
[sudo: authenticate] Password:
Hit:1 http://archive.ubuntu.com/ubuntu resolute InRelease
Hit:2 http://archive.ubuntu.com/ubuntu resolute-updates InRelease
Hit:3 http://archive.ubuntu.com/ubuntu resolute-backports InRelease
Get:4 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
Get:5 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Packages [789 kB]
Get:6 http://security.ubuntu.com/ubuntu resolute-security/main Translation-en [173 kB]
Get:7 http://security.ubuntu.com/ubuntu resolute-security/universe amd64 Packages [254 kB]
Get:8 http://security.ubuntu.com/ubuntu resolute-security/universe Translation-en [85.0 kB]
Fetched 1438 kB in 13s (114 kB/s)
120 packages can be upgraded. Run 'apt list --upgradable' to see them.


![Part 2 Task 5](screenshots/p2t5.png)

Explanation:

With sudo I get admin rights only for the single command that needs it, so a typo cannot damage the whole system. It also asks for my password and records who ran what. A root shell gives full power to every command I type, which is much riskier.

## Part 3

### Part 3, Task 1

Commands:
git config user.name
git config user.email


Output:

Muhammad Arsam
mohd.arsam11@gmail.com


![Part 3 Task 1](screenshots/p3t1.png)

Explanation:

I created the folder devops-assignment-1, started the repository with git init -b main and set my name and email with git config. The two commands above show the saved values.

### Part 3, Task 2

Commands:

git status
git add .
git commit -m "Part 3: initial commit with README, answers and .gitignore"
git status


Output:

On branch main

No commits yet

Untracked files:
(use "git add <file>..." to include in what will be committed)
.gitignore
README.md
answers.md
screenshots/
scripts/
tips/

nothing added to commit but untracked files present (use "git add" to track)
[main (root-commit) a9e81f4] Part 3: initial commit with README, answers and .gitignore
8 files changed, 5 insertions(+)
create mode 100644 .gitignore
create mode 100644 README.md
create mode 100644 answers.md
create mode 100644 screenshots/.gitkeep
create mode 100644 screenshots/p3t1.png
create mode 100644 screenshots/p3t2.png
create mode 100644 scripts/.gitkeep
create mode 100644 tips/.gitkeep
On branch main
nothing to commit, working tree clean


![Part 3 Task 2](screenshots/p3t2.png)

Explanation:

The .gitignore file tells Git to skip files that match *.log, tmp/ and .env. That is why server.log, tmp/ and .env do not appear in git status and were not committed. This keeps logs, temporary files and secrets out of the repository.

### Part 3, Task 3

Commands:

echo "This repo holds my DevOps Assignment 1 work." >> README.md
git status
git add README.md
git status
git commit -m "Part 3: update README"
git status


Output:

On branch main
Changes not staged for commit:
(use "git add <file>..." to update what will be committed)
(use "git restore <file>..." to discard changes in working directory)
modified: README.md

no changes added to commit (use "git add" and/or "git commit -a")
On branch main
Changes to be committed:
(use "git restore --staged <file>..." to unstage)
modified: README.md

[main a540da5] Part 3: update README
1 file changed, 1 insertion(+)
On branch main
nothing to commit, working tree clean


Explanation:

- After editing README.md, the change is only in the working directory (modified, not staged).
- After git add, the change is in the staging area (Changes to be committed).
- After git commit, the change is saved in the repository (working tree clean).

### Part 3, Task 4

Commands:

git remote -v
git log --oneline


Output:

origin git@github.com:Muhammad-Arsam/devops-assignment-1.git (fetch)
origin git@github.com:Muhammad-Arsam/devops-assignment-1.git (push)
1d107c6 (HEAD -> main, origin/main) Part 2: Linux command line answers
4ca0857 Part 1: complete answers with tools, CALMS actions and DORA
67a94b5 Part 1: DevOps concepts answers
a540da5 Part 3: update README
a9e81f4 Part 3: initial commit with README, answers and .gitignore


![Part 3 Task 4](screenshots/p3t4.png)

Explanation:

I created an empty public repository on GitHub, added it as origin using the SSH URL and pushed main with git push -u origin main. The log shows my commits so far.

## Part 4

### Part 4, Task 1

Commands:

git switch -c add-notes
echo "# Notes" > notes.md
git add notes.md
git commit -m "Add notes.md"
echo "DevOps is culture plus automation." >> notes.md
git commit -am "Edit notes.md"
git switch main
git merge add-notes
git branch -d add-notes
git log --oneline --graph


Output:
45f0008 (HEAD -> main) Edit notes.md
68ceb5f Add notes.md
32c0ede (origin/main) Part 3: Git and GitHub answers
1d107c6 Part 2: Linux command line answers
4ca0857 Part 1: complete answers with tools, CALMS actions and DORA
67a94b5 Part 1: DevOps concepts answers
a540da5 Part 3: update README
a9e81f4 Part 3: initial commit with README, answers and .gitignore

![Part 4 Task 1](screenshots/p4t1.png)

Explanation:

Yes, it was a fast-forward merge. main had no new commits after I created add-notes, so Git only moved the main pointer forward to the last commit of the branch. It did not need to create a merge commit, which is why the graph is a straight line.

### Part 4, Task 2

Commands:

echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add greeting.txt"
git switch -c branch-a
echo "Hello from A" > greeting.txt
git commit -am "Change greeting to A"
git switch main
git switch -c branch-b
echo "Hello from B" > greeting.txt
git commit -am "Change greeting to B"
git switch main
git merge branch-a
git merge branch-b
cat greeting.txt


![Part 4 Task 2 conflict](screenshots/p4t2a.png)

The file with the conflict markers:
<<<<<<< HEAD
Hello from A

Hello from B

branch-b


![Part 4 Task 2 markers](screenshots/p4t2b.png)

Resolution commands:

printf 'Hello from A\nHello from B\n' > greeting.txt
git add greeting.txt
git commit -m "Resolve merge conflict: keep both greetings"


Resolved file:

Hello from A
Hello from B


Explanation:

<<<<<<< HEAD marks the start of the version from the current branch (main, which already had branch-a merged). ======= separates the two versions. >>>>>>> branch-b marks the end of the version coming from branch-b. Git could not solve this by itself because both branches changed the same line in different ways from the same starting point, and Git cannot know which version is correct. I fixed it by keeping both greetings, removing the marker lines, and committing.


### Part 4, Task 3

My pull request to my partner (M-ali-imran-2003):

https://github.com/M-ali-imran-2003/devops-assignment-1/pull/2

![Part 4 Task 3 my PR](screenshots/p4t3a.png)

My partner's pull request to my repository:

https://github.com/Muhammad-Arsam/devops-assignment-1/pull/2

![Part 4 Task 3 my review](screenshots/p4t3b.png)
![Part 4 Task 3 my review](screenshots/p4t3c.png)

Explanation:

I forked my partner's repository (I renamed my fork because I already had a repository with the same name), created the branch add-arsam-tip, added tips/arsam.md with three lines of DevOps advice, pushed the branch and opened a pull request with a title and a description. I reviewed my partner's pull request: I left one comment on a specific line and a second comment in the review, then approved it and merged it. After that I ran git pull and tips/ali.md appeared in my repository.

### Part 4, Task 4

Commands:

echo "Part 6 notes: scripts and cron done." >> notes.md
git commit -am "Add Part 6 notes. Closes #1"
git push


Output:

[main 6e616b9] Add Part 6 notes. Closes #1
1 file changed, 1 insertion(+)
Enumerating objects: 5, done.
Counting objects: 100% (5/5), done.
Delta compression using up to 4 threads
Compressing objects: 100% (3/3), done.
Writing objects: 100% (3/3), 348 bytes | 69.00 KiB/s, done.
Total 3 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
To github.com:Muhammad-Arsam/devops-assignment-1.git
9679aa0..6e616b9 main -> main


Link to the closed issue:

https://github.com/Muhammad-Arsam/devops-assignment-1/issues/1

![Part 4 Task 4](screenshots/p4t4.png)

Explanation:

I created the issue "Add Part 6 notes" with the label documentation. When I pushed a commit to main with Closes #1 in the message, GitHub closed the issue automatically.

## Part 5

### Part 5, Task 1

Commands:

systemctl status apache2 --no-pager
sudo systemctl stop apache2
systemctl status apache2 --no-pager
systemctl is-active apache2
sudo systemctl start apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
journalctl -u apache2 --since today --no-pager


Output (status before stopping):

● apache2.service - The Apache HTTP Server
Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
Active: active (running) since Mon 2026-12-07 18:54:14 PKT; 3h 3min ago
Invocation: fadf39cb052740b5b1af79463047957e
Docs: https://httpd.apache.org/docs/2.4/
Main PID: 159 (apache2)
Status: "Total requests: 0; Idle/Busy workers 100/0;Requests/sec: 0; Bytes served/sec: 0 B/sec"
Tasks: 55 (limit: 4611)
Memory: 7.3M (peak: 8.2M)
CPU: 3.041s
CGroup: /system.slice/apache2.service
├─159 /usr/sbin/apache2 -k start -DFOREGROUND
├─317 /usr/sbin/apache2 -k start -DFOREGROUND
└─318 /usr/sbin/apache2 -k start -DFOREGROUND


Output (after stopping, proof that it is stopped):

○ apache2.service - The Apache HTTP Server
Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
Active: inactive (dead) since Mon 2026-12-07 22:00:19 PKT; 32s ago
Duration: 27.797s
Invocation: b6c4b5c08eae4a9e865b845340f98683
Docs: https://httpd.apache.org/docs/2.4/
Process: 1923 ExecStart=/usr/sbin/apachectl start (code=exited, status=0/SUCCESS)
Process: 1994 ExecStop=/usr/sbin/apachectl graceful-stop (code=exited, status=0/SUCCESS)
Main PID: 1923 (code=exited, status=0/SUCCESS)
Status: "Total requests: 0; Idle/Busy workers 100/0;Requests/sec: 0; Bytes served/sec: 0 B/sec"
Mem peak: 7.7M
CPU: 720ms
inactive


![Part 5 Task 1 stopped](screenshots/p5t1a.png)

Output (start, enable, is-enabled and today's journal):

Synchronizing state of apache2.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable apache2
enabled
Dec 07 21:59:51 DESKTOP-C6DPITS systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 07 21:59:51 DESKTOP-C6DPITS systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 07 22:00:19 DESKTOP-C6DPITS systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 07 22:00:19 DESKTOP-C6DPITS systemd[1]: apache2.service: Deactivated successfully.
Dec 07 22:00:19 DESKTOP-C6DPITS systemd[1]: Stopped apache2.service - The Apache HTTP Server.
Dec 07 22:02:17 DESKTOP-C6DPITS systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 07 22:02:18 DESKTOP-C6DPITS systemd[1]: Started apache2.service - The Apache HTTP Server.


![Part 5 Task 1 enabled and journal](screenshots/p5t1b.png)

Explanation:

systemctl start runs the service right now, but it will not come back after a reboot. systemctl enable makes the service start automatically at boot, but it does not start it right now.

### Part 5, Task 2

Commands (terminal 1):

export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV


Output (terminal 1):

staging
staging


![Part 5 Task 2 terminal 1](screenshots/p5t2a.png)

Commands (new terminal 2):

echo $APP_ENV
printenv APP_ENV


Output (terminal 2):

![Part 5 Task 2 terminal 2](screenshots/p5t2b.png)

Explanation:

In the first terminal the variable showed staging. In the new terminal it was empty, because export only sets the variable in the current shell and its child processes, and a new terminal is a different shell. To make it permanent, I would add export APP_ENV=staging to ~/.bashrc.

### Part 5, Task 3

I could not reach a partner's machine from WSL, so I used ssh localhost, as the assignment allows.

Commands:

systemctl is-active ssh
hostname -I
ssh-keygen -t ed25519 -f ~/.ssh/id_devops
ssh-copy-id -i ~/.ssh/id_devops.pub $USER@localhost
ssh -i ~/.ssh/id_devops localhost
exit
cd /tmp && echo "hi from arsam" > hello-from-arsam.txt
scp -i ~/.ssh/id_devops hello-from-arsam.txt localhost:~/
ls ~/hello-from-arsam.txt
cat ~/.ssh/authorized_keys


Output (IP address, key pair, key installation and password-less login):

active
192.168.95.26
Generating public/private ed25519 key pair.
Enter passphrase for "/home/arsam/.ssh/id_devops" (empty for no passphrase):
Enter same passphrase again:
Your identification has been saved in /home/arsam/.ssh/id_devops
Your public key has been saved in /home/arsam/.ssh/id_devops.pub
The key fingerprint is:
SHA256:TaYHYs1SiQEhTKjJvagoCX9YO6xRgMlj4ru7R3xof3w arsam@DESKTOP-C6DPITS
/usr/bin/ssh-copy-id: INFO: Source of key(s) to be installed: "/home/arsam/.ssh/id_devops.pub"
The authenticity of host 'localhost (127.0.0.1)' can't be established.
ED25519 key fingerprint is: SHA256:O7hkk1aazJ0ybd1XAHuelLesc4xv/t0EPhJdaRnLf/s
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
/usr/bin/ssh-copy-id: INFO: attempting to log in with the new key(s), to filter out any that are already installed
/usr/bin/ssh-copy-id: INFO: 1 key(s) remain to be installed -- if you are prompted now it is to install the new keys
arsam@localhost's password:

Number of key(s) added: 1

Now try logging into the machine, with: "ssh -i /home/arsam/.ssh/id_devops 'arsam@localhost'"
and check to make sure that only the key(s) you wanted were added.

Welcome to Ubuntu 26.04.1 LTS (GNU/Linux 6.18.58.1-microsoft-standard-WSL2 x86_64)

System information as of Mon Dec 7 22:14:27 PKT 2026

System load: 0.13 Processes: 38
Usage of /: 0.2% of 1006.85GB Users logged in: 1
Memory usage: 10% IPv4 address for eth0: 192.168.95.26
Swap usage: 0%

arsam@DESKTOP-C6DPITS:~$ exit
logout
Connection to localhost closed.


![Part 5 Task 3 keys and login](screenshots/p5t3a.png)

Output (scp and authorized_keys):

hello-from-arsam.txt 100% 14 6.5KB/s 00:00
/home/arsam/hello-from-arsam.txt
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKVm4q0neDlUN63dNGtYyYrxPCtU3Krl57+zQ+C8maSv arsam@DESKTOP-C6DPITS


![Part 5 Task 3 scp and authorized_keys](screenshots/p5t3b.png)

Explanation:

I created a key pair with ssh-keygen and installed the public key with ssh-copy-id. After that, ssh logged me in without asking for a password. I copied hello-from-arsam.txt to my home directory with scp, and authorized_keys contains my public key.

The private key (id_devops, without .pub) must stay secret. Only the public key (.pub) is shared. If someone gets my private key, they can log in as me on every machine that trusts my public key, and I would have to remove the key from authorized_keys and create a new key pair.

## Part 6

### Part 6, Task 1

Script `scripts/sys_report.sh`:

```bash
#!/bin/bash
# Prints a short system report

HOSTNAME_VAL=$(hostname)
DATE_VAL=$(date +%Y-%m-%d)

echo "Hostname: $HOSTNAME_VAL"
echo "Date: $DATE_VAL"
echo "Current user: $(whoami)"
echo "Disk usage of /:"
df -h /
```

Commands:

```
chmod +x scripts/*.sh
./scripts/sys_report.sh
```

Output:

```
Hostname: DESKTOP-C6DPITS
Date: 2026-12-07
Current user: arsam
Disk usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  2.0G  954G   1% /
```

![Part 6 Task 1](screenshots/p6t1.png)

Explanation:

The script stores the hostname and today's date (YYYY-MM-DD) in variables using command substitution `$(...)`. It then prints them together with the current user and the disk usage of `/` from `df -h /`.

### Part 6, Task 2

Script `scripts/backup_linux.sh`:

```bash
#!/bin/bash
# Backs up ~/assignment/linux into ~/assignment/backups

SOURCE_DIR="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
STAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: source folder $SOURCE_DIR does not exist" >&2
    exit 1
fi

mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/linux-$STAMP.tar.gz" -C "$HOME/assignment" linux
echo "Backup created: $BACKUP_DIR/linux-$STAMP.tar.gz"
```

Commands:

```
./scripts/backup_linux.sh
echo $?
ls ~/assignment/backups
tar -tzf ~/assignment/backups/linux-2026-12-07-2248.tar.gz
mv ~/assignment/linux ~/assignment/linux_old
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux_old ~/assignment/linux
ls ~/assignment
```

Output:

```
Backup created: /home/arsam/assignment/backups/linux-2026-12-07-2251.tar.gz
0
linux-2026-12-07-2248.tar.gz  linux-2026-12-07-2251.tar.gz
linux/
linux/run.sh
linux/report.txt
linux/data/
linux/data/reports/
linux/data/archive/
linux/server.log
Error: source folder /home/arsam/assignment/linux does not exist
1
backups  linux
```

![Part 6 Task 2](screenshots/p6t2.png)

Explanation:

The script saves the source and backup paths and a timestamp in the format YYYY-MM-DD-HHMM. If the source folder does not exist, it prints an error to stderr and exits with code 1. Otherwise it creates the backup folder with `mkdir -p` (so it works even if the folder is missing) and makes a compressed archive with `tar -czf`. The first run exited with code 0 and the archive contents show the `linux` folder. After I renamed the source folder, the second run printed the error and returned exit code 1. I then renamed the folder back.

### Part 6, Task 3

Script `scripts/site_check.sh`:

```bash
#!/bin/bash
# Checks whether the local web server answers with HTTP 200

STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$STATUS" -eq 200 ]; then
    echo "OK"
else
    echo "FAIL $STATUS"
    exit 1
fi
```

Commands:

```
sudo systemctl start apache2
./scripts/site_check.sh
echo $?
sudo systemctl stop apache2
./scripts/site_check.sh
echo $?
sudo systemctl start apache2
```

Output:

```
OK
0
FAIL 000
1
```

![Part 6 Task 3](screenshots/p6t3.png)

Explanation:

`curl -s -o /dev/null -w "%{http_code}"` stays silent, throws away the page and prints only the HTTP status code. With apache2 running the code was 200, so the script printed OK and exited with 0. With apache2 stopped, curl could not connect and returned 000, so the script printed `FAIL 000` and exited with code 1.

### Part 6, Task 4

Commands:

```
crontab -e
tail ~/assignment/cron.log
crontab -l
```

Line added to the crontab:

```
*/2 * * * * /home/arsam/devops-assignment-1/scripts/site_check.sh >> /home/arsam/assignment/cron.log 2>&1
```

Output of `tail ~/assignment/cron.log`:

```
OK
OK
```

Output of `crontab -l`:

```
# Edit this file to introduce tasks to be run by cron.
#
# Each task to run has to be defined through a single line
# indicating with different fields when the task will be run
# and what command to run for the task
#
# To define the time you can provide concrete values for
# minute (m), hour (h), day of month (dom), month (mon),
# and day of week (dow) or use '*' in these fields (for 'any').
#
# Notice that tasks will be started based on the cron's system
# daemon's notion of time and timezones.
#
# Output of the crontab jobs (including errors) is sent through
# email to the user the crontab file belongs to (unless redirected).
#
# For example, you can run a backup of all your user accounts
# at 5 a.m every week with:
# 0 5 * * 1 tar -zcf /var/backups/home.tgz /home/
#
# For more information see the manual pages of crontab(5) and cron(8)
#
# m h  dom mon dow   command

*/2 * * * * /home/arsam/devops-assignment-1/scripts/site_check.sh >> /home/arsam/assignment/cron.log 2>&1
```

![Part 6 Task 4 crontab](screenshots/p6t4.png)

Explanation:

`*/2 * * * *` means "every 2 minutes". The script path is absolute, because cron does not run in my current folder. `>> cron.log 2>&1` appends the normal output to the log file and also redirects errors (stderr) into the same file. After waiting more than 4 minutes the log contained two OK lines, so cron ran the script at least twice.

Crontab time fields (written only, not installed):

- (a) Every day at 14:30: `30 14 * * *`
- (b) Every Monday to Friday at 06:00: `0 6 * * 1-5`
