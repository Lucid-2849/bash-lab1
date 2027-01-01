# Звіт: налаштування локальної ОС Linux за допомогою Ansible

**Виконав:** Прізвище Ім'я, група

## Мета

Налаштувати робочу станцію Linux так, щоб після перевстановлення системи одна команда повертала її до потрібного стану:

```bash
ansible-playbook local.yml -K
```

## Середовище

- Віртуальна машина VirtualBox з Kali Linux (замість Ubuntu із завдання)
- Ansible з репозиторію Kali, версія: [docs/ansible-version.txt](docs/ansible-version.txt)
- Локальне підключення `ansible_connection=local`, без SSH: [docs/inventory-graph.txt](docs/inventory-graph.txt)

## Структура проєкту

| Файл | Призначення |
|---|---|
| `ansible.cfg` | налаштування Ansible |
| `inventory.ini` | інвентар з localhost |
| `requirements.yml` | потрібні колекції |
| `local.yml` | головний playbook |
| `group_vars/local.yml` | змінні проєкту |
| `templates/` | шаблони Jinja2 |
| `docs/` | результати та скриншоти |

## Виконані задачі

| № | Що налаштовано |
|---|---|
| 5.1 | ім'я хоста, `/etc/hosts`, часовий пояс `Europe/Kyiv`, локаль `uk_UA.UTF-8` |
| 5.2 | оновлення системи, встановлення та видалення пакетів, `unattended-upgrades` |
| 5.3 | SSH-ключ ed25519 та `~/.ssh/config` |
| 5.4 | nginx на `127.0.0.1:8080`, handler, перевірка модулем `uri` |
| 5.5 | робочі каталоги та аліаси для zsh |
| 5.6 | глобальні налаштування git |
| 5.7 | firewall ufw: вхідні з'єднання заборонені |
| 5.8 | резервна копія `projects` і `bin` за розкладом cron |

> Опису задач 5.5–5.8 у наданому файлі завдання не було, тому їх реалізовано за припущенням на основі змінних і структури проєкту.

## Як запустити

```bash
sudo apt update && sudo apt install -y ansible git
git clone https://github.com/ВАШ_ЛОГІН/ansible-local.git
cd ansible-local
ansible-playbook local.yml -K
```

## Результати

### Стан системи

- До налаштування: [docs/before.txt](docs/before.txt)
- Після налаштування: [docs/after.txt](docs/after.txt)

### Перший запуск

Повний вивід: [docs/run1.txt](docs/run1.txt)

![PLAY RECAP першого запуску](docs/recap1.png)

### Повторний запуск (ідемпотентність)

Повний вивід: [docs/run2.txt](docs/run2.txt)

![PLAY RECAP повторного запуску](docs/recap2.png)

### Вебсторінка

![Сторінка http://127.0.0.1:8080](docs/site.png)

## Висновок

У роботі використано Ansible для локального налаштування робочої станції. Конфігурація описана кодом: playbook, змінні та шаблони зберігаються в git, тому середовище можна відтворити після перевстановлення системи. Повторний запуск не змінює вже налаштовані параметри, що демонструє ідемпотентність.
