# Answers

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
