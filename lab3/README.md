# Лабораторна робота №3. Continuous Integration на прикладі GitHub Actions

## Мета роботи

Налаштувати CI-процес для Python-проєкту: за допомогою GitHub Actions автоматично перевіряти код, збирати Docker-образ і завантажувати його на Docker Hub.

## Завдання

1. Проаналізувати репозиторій [dandrushko/python-lab](https://github.com/dandrushko/python-lab), зокрема `Dockerfile` та `.github/workflows/sample-ci.yml`.
2. Для власного Python-проєкту створити `Dockerfile`, `requirements.txt` та сценарій GitHub Actions.
3. Створити персональний токен на Docker Hub.
4. Додати в репозиторій GitHub секрети `DOCKERHUB_USERNAME` і `DOCKERHUB_TOKEN`.
5. Виконати `git commit` та `git push`, перевірити успішність CI та наявність образу на Docker Hub.
6. Опціонально: запустити контейнер локально.

## Реалізація

Як основу для роботи створено вебзастосунок на Flask. Для проєкту підготовлено:

- `Dockerfile` — інструкції для збирання Docker-образу;
- [requirements.txt](requirements.txt) — перелік Python-залежностей;
- [.github/workflows/sample-ci.yml](.github/workflows/sample-ci.yml) — сценарій GitHub Actions;
- тести для перевірки роботи застосунку.

### 1. Токен Docker Hub

У налаштуваннях облікового запису Docker Hub (Account settings → Personal access tokens) створено персональний токен із правами Read & Write.

### 2. Секрети GitHub

У репозиторії (Settings → Secrets and variables → Actions) створено два секрети:

- `DOCKERHUB_USERNAME` — логін на Docker Hub;
- `DOCKERHUB_TOKEN` — персональний токен.

Завдяки секретам дані для входу не зберігаються у відкритому вигляді в коді.

![Секрети репозиторію](images/1-secrets.png)

### 3. Відправлення проєкту на GitHub

Для завантаження workflow-файлу токену GitHub було надано право `workflow`. Проєкт відправлено командами:

```bash
cd ~/lab3
git init
git add .
git commit -m "Lab 3: CI with GitHub Actions"
git branch -M main
git remote add origin https://github.com/Lucid-2849/python-lab3.git
git push -u origin main
```

### 4. Перевірка CI

Після `git push` на вкладці Actions перевірено виконання сценарію. Зелена позначка означає, що всі кроки завершилися успішно.

![Успішний запуск GitHub Actions](images/2-actions.png)

### 5. Образ на Docker Hub

Після завершення CI на Docker Hub з'явився репозиторій `lab3-python` з тегом `latest`.

![Образ на Docker Hub](images/3-dockerhub.png)

### 6. Запуск контейнера

Замість `DOCKER_LOGIN` потрібно вказати свій логін Docker Hub.

```bash
sudo apt update && sudo apt install -y docker.io
sudo systemctl start docker
sudo docker run -p 5000:5000 DOCKER_LOGIN/lab3-python:latest
```

Після запуску застосунок доступний за адресою http://localhost:5000.

![Застосунок у браузері](images/4-browser.png)

## Результати

У результаті роботи налаштовано CI-процес на базі GitHub Actions. Після відправлення змін у репозиторій Docker-образ збирається та завантажується на Docker Hub автоматично. Працездатність образу перевірено локальним запуском контейнера.

## Висновки

Під час виконання роботи отримано практичні навички створення `Dockerfile`, опису залежностей Python, написання сценаріїв GitHub Actions та безпечного зберігання облікових даних у секретах. Continuous Integration зменшує кількість ручних дій і допомагає раніше виявляти помилки.
