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
