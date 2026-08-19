# 🖥️ Misha's Homelab

> *"Production-ready infrastructure, built on a budget, tested 24/7"*

Домашняя лаборатория для изучения DevOps, системного администрирования и автоматизации. Всё работает в режиме, приближенном к промышленному — с мониторингом, бэкапами и CI/CD.

---

## ⚙️ Hardware

| Компонент | Характеристики |
|-----------|----------------|
| **CPU** | 2 × Intel Xeon X5690 (12 ядер / 24 потока) |
| **RAM** | 96 GB ECC RDIMM DDR3 |
| **Материнская плата** | Supermicro X8DTL-iF |
| **Хранилище** | SSD + HDD |

---

## 🏗️ Основные проекты

- **Виртуализация**: Proxmox VE (pfSense, Ubuntu, Windows Server, PBS)
- **Файловый сервер**: Nextcloud + OnlyOffice с автоматическими бэкапами
- **Сеть**: pfSense (firewall/VLAN/DHCP) 
- **Мониторинг**: Zabbix (уведомления в Telegram) + Prometheus + Grafana 
- **Kubernetes**: k3s (nginx Deployment + Service, мониторинг)
- **Резервное копирование**: Proxmox Backup Server + Symantec + rsync

---

## 🤖 Автоматизация

- **Ansible** — управление конфигурациями
- **GitHub Actions** — CI/CD для деплоя в k3s
- **Bash / PowerShell** — скрипты бэкапов и обновлений

---

## 🛠️ Технологический стек

| Категория | Технологии |
|-----------|------------|
| **ОС** |  Linux (Ubuntu | CentOS) 
| **Виртуализация** | Proxmox VE
| **Контейнеризация** | Docker, Kubernetes (k3s) |
| **Мониторинг** | Zabbix, Prometheus, Grafana |
| **Автоматизация** | Ansible, Bash, PowerShell, GitHub Actions |

---

## 📁 Структура репозитория

```
homelab/
├── ansible/          # Playbooks и inventory
├── k8s/              # Kubernetes-манифесты
├── scripts/          # Bash/PowerShell скрипты
├── monitoring/       # Конфиги Prometheus/Grafana
└── docs/             # Схемы и документация
```

---

## 🚀 Планы

- [ ] Terraform для Proxmox
- [ ] ELK Stack для логов
- [ ] GitLab Runner

---

> ⚡ *"This lab runs 24/7, just like my motivation to learn and improve."*

---

### 📝 Примечание
