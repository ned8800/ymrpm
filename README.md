# ymrpm

### -- en --
This repository contains means for creating .rpm package of Yandex Music from official .deb package of Yandex Music.

I do not claim any rights to the Yandex Music app. All rights to the original application belong to Yandex.

This repository only offers tools for building (converting) the .rpm package of Yandex Music app from the official .deb package, and will be archived as soon as Yandex releases the official version of the application in .rpm format.

## Build and create .rpm package
At the moment, the sequence of creating the .rpm package of Yandex Music is as follows:
1) create a virtual machine with a debian-based GNU Linux system (I used ubuntu-22.04). Log in to the machine.
2) Create a makerpm user with superuser privileges (sudo) !!!
3) Prepare the environment for assembly, the preparation instructions are located in the files "create_rpm_from_deb_command_history.txt" <br>
  and "How to Use rpmbuild on Ubuntu to Create an RPM Package.pdf" in the <a href="docs">docs</a> folder. <br>
4) Open the terminal and transfer script to makerpm user space using the command `sudo cp "/home/<your-username>/path/to/script/download_and_convert_script.sh " /home/makerpm/`. <br>
Log in to the terminal under the username "makerpm" using the command `su makerpm` and navigate to its home directory using the command `cd` without command line arguments. <br>
The script should be located inside the makerpm user's home directory, check for its presence with the command `ls -l`. <br>
Make the script owned by the makerpm user using the command `sudo chown makerpm:makerpm ./download_and_convert_script.sh `. <br>
Make the script executable using the `chmod +x' command./download_and_convert_script.sh ` command. <br>
Then run the script itself using the command: `./download_and_convert_script.sh `. <br>
The script will download the latest version of the Yandex Music .deb package from the official website and convert it to an .rpm package. <br> 
You will need to enter the makerpm sudo password when the script requests it, so that the alien and rpmbuild programs could use the system utilities and convert .deb package. <br>
The converted .rpm package will be located in the same directory from where the script was launched. <br>
You can transfer the received .rpm file of the Yandex Music application using 2 commands: <br>
`sudo cp yandexmusic-<latest-version-number>.x86_64.rpm  /home/<your-username>/` <br>
and `sudo chown <your-username>  /home/<your-username>/yandexmusic-<latest-version-number>.x86_64.rpm` . <br>
 5*) To prevent unexpected errors, I recommend running the script inside the "/home/makerpm" directory. <br>
   Then transfer the converted .rpm package to the directory of the main user of the VM using the `sudo cp ...` command. <br>


The built packages are tested on Fedora 43.

Latest built package located in [releases](https://github.com/ned8800/ymrpm/releases/latest) page.

## Docker
The Docker container is the recommended way to build the package. It replaces the manual Ubuntu 22.04 VM setup described above.

### Requirements
- Linux x86_64 host with Docker Engine and the Docker Compose v2 plugin (`docker compose version` must work).
- Internet access. The container downloads the latest Yandex Music `.deb` package.
- Permission to run Docker: your user must be in the `docker` group (`sudo usermod -aG docker $USER`, then log in again), or run the commands with `sudo`.

### Installation
1. Install Docker Engine and the Compose plugin: <https://docs.docker.com/engine/install/>.<br>
   On Ubuntu: `sudo apt update && sudo apt install docker.io docker-compose-v2`.<br>
   On Fedora with the Docker CE repository enabled: `sudo dnf install docker-ce docker-compose-plugin && sudo systemctl enable --now docker`.
2. Check the installation:
   ```bash
   docker compose version
   ```
3. Clone the repository and go to its directory (or use your local copy):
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
The first build takes a few minutes. Then the script downloads the latest Yandex Music `.deb` package and converts it to `.rpm`. The file `yandexmusic-<version>-1.x86_64.rpm` appears in the current directory (the directory from which you run the command). The container is removed after it finishes.

To get the package in another directory, point Compose to the Compose file:
```bash
cd ~/Downloads
docker compose -f "/path/to/ymrpm/docker-compose.yaml" run --rm --build ymrpm
```

### Options and notes
- `--rm` removes the container after it finishes.
- `--build` rebuilds the image before launch. Use it after you update the script or the Dockerfile. If the image `ymrpm:local` is missing, Compose builds it automatically.
- The script runs as user `makerpm` with passwordless `sudo`. No password is needed.
- The container user must be able to write to the target directory. By default, the UID/GID of `makerpm` is 1000. If your UID/GID differ, set them (do not use `sudo`, because `sudo` drops these variables):
  ```bash
  USER_UID=$(id -u) USER_GID=$(id -g) docker compose run --rm --build ymrpm
  ```
- On SELinux systems (for example, Fedora), the mount option `:z` in `docker-compose.yaml` allows the container to write to the directory.

---

### -- ru --
Этот репозиторий содержит средства для создания .rpm-пакета Яндекс Музыки из официального .deb-пакета Яндекс Музыки.

Я не претендую на какие-либо права на приложение Яндекс Музыки. Все права на оригинальное приложение принадлежат Яндексу.

Этот репозиторий содержит только инструменты для создания (конвертации) .rpm-пакета приложения Яндекс Музыки из официального .deb-пакета и будет заархивирован, как только Яндекс выпустит официальную версию приложения в формате .rpm.

## Сборка и создание .rpm пакета
На текущий момент последовательность создания .rpm пакета Яндекс Музыки следующая:
1) создать виртуальную машину с debian-based GNU Linux системой (я использовал ubuntu-22.04). Войдите в виртуальную машину.
2) Создать пользователя makerpm с привилегиями суперпользователя (sudo) !!! 
3) Подготовить окружение для сборки, инструкции по подготовке лежат в файлах "create_rpm_from_deb_command_history.txt" <br>
  и "How to Use rpmbuild on Ubuntu to Create an RPM Package.pdf" в папке <a href="docs">docs</a>. <br>
4) Войдите в терминал и перенесите скрипт в пространство пользователя makerpm, используя команду `sudo cp "/home/<ваше-имя-пользователя>/путь/к/скрипту/download_and_convert_script.sh" /home/makerpm/`. <br>
Войдите в терминал под именем пользователя "makerpm", используя команду `su makerpm` и перейдите в его домашнюю директорию используя команду `cd` без аргументов командной строки. <br>
Скрипт должен находиться в домашней директории пользователя makerpm, проверьте его наличие командной `ls -l`. <br>
Сделайте скрипт принадлежащим пользователю makerpm с помощью команды  `sudo chown makerpm:makerpm  ./download_and_convert_script.sh`. <br>
Сделайте скрипт исполняемым с помощью команды `chmod +x  ./download_and_convert_script.sh`. <br>
Затем запустите скрипт с помощью команды: `./download_and_convert_script.sh`.  <br>
Скрипт сам скачает последнюю версию .deb пакета Яндекс Музыки с официального сайта и конвертирует его в .rpm пакет. <br> 
Вам нужно будет ввести пароль суперпользователя makerpm, когда скрипт запросит его, это нужно, чтобы программы alien и rpmbuild могли использовать системные утилиты и конвертировать .deb пакет. <br>
Конвертированный .rpm пакет будет лежать в той же директории, откуда скрипт был запущен. <br>
Перенести полученный .rpm файл приложения Яндекс Музыки можно через 2 команды: <br>
`sudo cp yandexmusic-<номер-последней-версии>.x86_64.rpm  /home/<ваше-имя-пользователя>/`  <br>
и `sudo chown <ваше-имя-пользователя> /home/<ваше-имя-пользователя>/yandexmusic-<номер-последней-версии>.x86_64.rpm` . <br>
 5*) Для предотвращения непредвиденных ошибок, я рекомендую запускать скрипт внутри директории"/home/makerpm". <br>
   Затем перенести конвертированный .rpm пакет в директорию основного пользователя виртуальной машины с помощью команды `sudo cp ...`. <br>


Собранные пакеты протестированы на Fedora 43.

Последний собранный пакет находится на странице [releases](https://github.com/ned8800/ymrpm/releases/latest) .

## Docker
Docker-контейнер — рекомендуемый способ сборки пакета. Он заменяет ручную настройку виртуальной машины с Ubuntu 22.04, описанную выше.

### Что нужно для работы
- Хост Linux x86_64 с Docker Engine и плагином Docker Compose v2 (команда `docker compose version` должна работать).
- Доступ в интернет: контейнер скачивает актуальный `.deb`-пакет Яндекс Музыки.
- Право запускать Docker: ваш пользователь должен состоять в группе `docker` (`sudo usermod -aG docker $USER`, затем войдите в систему заново) или запускать команды через `sudo`.

### Установка
1. Установите Docker Engine и плагин Compose: <https://docs.docker.com/engine/install/>.<br>
   В Ubuntu: `sudo apt update && sudo apt install docker.io docker-compose-v2`.<br>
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

Другая настройка не нужна. `Dockerfile` сам создаёт среду сборки: Ubuntu 22.04, пользователя `makerpm`, `alien`, `rpmbuild` и скрипт конвертации.

### Запуск
В каталоге репозитория выполните:
```bash
docker compose run --rm --build ymrpm
```
Первая сборка занимает несколько минут. Затем скрипт скачивает актуальный `.deb`-пакет Яндекс Музыки и конвертирует его в `.rpm`. Файл `yandexmusic-<версия>-1.x86_64.rpm` появляется в текущем каталоге (том, из которого запущена команда). После завершения контейнер удаляется.

Чтобы получить пакет в другом каталоге, укажите Compose файл явно:
```bash
cd ~/Downloads
docker compose -f "/путь/к/ymrpm/docker-compose.yaml" run --rm --build ymrpm
```

### Флаги и примечания
- `--rm` удаляет контейнер после завершения.
- `--build` пересобирает образ перед запуском. Используйте его после обновления скрипта или `Dockerfile`. Если образа `ymrpm:local` нет, Compose соберёт его сам.
- Скрипт выполняется под пользователем `makerpm` с `sudo` без пароля. Пароль вводить не нужно.
- Пользователь контейнера должен иметь право писать в целевой каталог. По умолчанию UID/GID пользователя `makerpm` равны 1000. Если ваш UID/GID другие, задайте их (не используйте `sudo`: он сбрасывает эти переменные):
  ```bash
  USER_UID=$(id -u) USER_GID=$(id -g) docker compose run --rm --build ymrpm
  ```
- В системах с SELinux (например, Fedora) опция монтирования `:z` в `docker-compose.yaml` даёт контейнеру право писать в каталог.

