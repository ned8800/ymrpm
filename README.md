# ymrpm

### -- en --
This repository contains means for creating .rpm package of Yandex Music from official .deb package of Yandex Music.

I do not claim any rights to the Yandex Music app. All rights to the original application belong to Yandex.

This repository only offers tools for building (converting) the .rpm package of Yandex Music app from the official .deb package, and will be archived as soon as Yandex releases the official version of the application in .rpm format.

The built packages are tested on Fedora 43.

Latest built package located in [releases](https://github.com/ned8800/ymrpm/releases/latest) page.

## Docker
The Docker container is the recommended way to build the package.

### Requirements
- Linux x86_64 host with Docker Engine and the Docker Compose v2 plugin (`docker compose version` must work).
- The container downloads the latest Yandex Music `.deb` package.
- Permission to run Docker: your user must be in the `docker` group (`sudo usermod -aG docker $USER`, then log in again), or run the commands with `sudo`.

### Installation
1. Install Docker Engine and the Compose plugin: <https://docs.docker.com/engine/install/>.<br>
   On Ubuntu with the Docker CE repository enabled: `sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin && sudo systemctl enable --now docker`.<br>
   On Fedora with the Docker CE repository enabled: `sudo dnf install docker-ce docker-compose-plugin && sudo systemctl enable --now docker`.
2. Check the installation:
   ```bash
   docker compose version
   ```
3. Clone the repository and go to its directory:
   ```bash
   git clone https://github.com/ned8800/ymrpm.git
   cd ymrpm
   ```

No other setup is needed. `Dockerfile` creates the build environment: Ubuntu 22.04, user `makerpm`, `alien`, `rpmbuild`, and the conversion script.

### Launch
In the repository directory, run:
```bash
docker compose run --rm --build ymrpm
```
The first build takes a few minutes. Then the script downloads the latest Yandex Music `.deb` package and converts it to `.rpm`. The file `yandexmusic-<version>.rpm` appears in the current directory (the directory from which you run the command). The container is removed after it finishes.

To get the package in another directory, point Compose to the Compose file:
```bash
cd ~/Downloads
docker compose -f "/path/to/ymrpm/docker-compose.yaml" run --rm ymrpm
```

### Options and notes
- `--rm` removes the container after it finishes.
- `--build` rebuilds the image before launch. Use it after you update the script or the Dockerfile. If the image `ymrpm:local` is missing, Compose builds it automatically.
- On SELinux systems (for example, Fedora), the mount option `:z` in `docker-compose.yaml` allows the container to write to the directory.

---

### -- ru --
Этот репозиторий содержит средства для создания .rpm-пакета Яндекс Музыки из официального .deb-пакета Яндекс Музыки.

Я не претендую на какие-либо права на приложение Яндекс Музыки. Все права на оригинальное приложение принадлежат Яндексу.

Этот репозиторий содержит только инструменты для создания (конвертации) .rpm-пакета приложения Яндекс Музыки из официального .deb-пакета и будет заархивирован, как только Яндекс выпустит официальную версию приложения в формате .rpm.

Собранные пакеты протестированы на Fedora 43.

Последний собранный пакет находится на странице [releases](https://github.com/ned8800/ymrpm/releases/latest) .

## Docker
Docker-контейнер — рекомендуемый способ сборки пакета. Он заменяет ручную настройку виртуальной машины с Ubuntu 22.04, описанную выше.

### Что нужно для работы
- Хост Linux x86_64 с Docker Engine и плагином Docker Compose v2 (команда `docker compose version` должна работать).
- Контейнер скачивает актуальный `.deb`-пакет Яндекс Музыки.
- Право запускать Docker: ваш пользователь должен состоять в группе `docker` (`sudo usermod -aG docker $USER`, затем войдите в систему заново) или запускать команды через `sudo`.

### Установка
1. Установите Docker Engine и плагин Compose: <https://docs.docker.com/engine/install/>.<br>
   В Ubuntu с подключённым репозиторием Docker CE: `sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin && sudo systemctl enable --now docker`.<br>
   В Fedora с подключённым репозиторием Docker CE: `sudo dnf install docker-ce docker-compose-plugin && sudo systemctl enable --now docker`.
2. Проверьте установку:
   ```bash
   docker compose version
   ```
3. Склонируйте репозиторий и перейдите в его каталог (или используйте локальную копию):
   ```bash
   git clone https://github.com/ned8800/ymrpm.git
   cd ymrpm
   ```

### Запуск
В каталоге репозитория выполните:
```bash
docker compose run --rm ymrpm
```
Первая сборка занимает несколько минут. Затем скрипт скачивает актуальный `.deb`-пакет Яндекс Музыки и конвертирует его в `.rpm`. Файл `yandexmusic-<версия>.rpm` появляется в текущем каталоге (том, из которого запущена команда). После завершения контейнер удаляется.

Чтобы получить пакет в другом каталоге, укажите Compose файл явно:
```bash
cd ~/Downloads
docker compose -f "/путь/к/ymrpm/docker-compose.yaml" run --rm --build ymrpm
```

### Флаги и примечания
- `--rm` удаляет контейнер после завершения.
- `--build` пересобирает образ перед запуском. Используйте его после обновления скрипта или `Dockerfile`. Если образа `ymrpm:local` нет, Compose соберёт его сам.
- В системах с SELinux (например, Fedora) опция монтирования `:z` в `docker-compose.yaml` даёт контейнеру право писать в каталог.

