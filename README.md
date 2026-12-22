> "A small and simple self-hosted personal tasks organiser"

![Foss](https://img.shields.io/badge/-FOSS-brightgreen) ![Selfhosted](https://img.shields.io/badge/-Self--Hosted-purple) ![Docker](https://img.shields.io/badge/-Docker-blue) ![Productivity](https://img.shields.io/badge/-Productivity-orange)

# Taskpony

Taskpony is a task manager you run yourself. It’s designed to be fast, distraction‑free and easy to host on anything from a home server or Raspberry Pi to a small VPS.

- Self‑contained: no external services, trackers or internet access required to run.
- Works everywhere: responsive web UI that feels at home on desktop, tablet and mobile.
- Durable: all data lives in a single SQLite file that’s easy to back up and move.

## Why TASKPONY?

- ![T](https://img.shields.io/badge/-T-blue) ransparent – Open source and openly described. Even the database schema is documented.
- ![A](https://img.shields.io/badge/-A-blue) ir-gapped – Runs entirely without internet access, external services, or tracking.
- ![S](https://img.shields.io/badge/-S-blue) imple – Easy to install. Easy to understand. Easy to operate.
- ![K](https://img.shields.io/badge/-K-blue) eep everything – Unlimited tasks and unlimited lists.
- ![P](https://img.shields.io/badge/-P-blue) rivate – Your data stays with you. No cloud. No telemetry. Easily exported.
- ![O](https://img.shields.io/badge/-O-blue) pen – Export tasks to CSV, PDF, clipboard, or print cleanly.
- ![N](https://img.shields.io/badge/-N-blue) o clutter – A focused interface that shows only what you actually need.
- ![Y](https://img.shields.io/badge/-Y-blue) ours – Free to use and always will be. No commercial edition, no hosted upsell version.

| Desktop View                                                | Mobile View                                      |
|-------------------------------------------------------------|--------------------------------------------------|
| <img src="docs/tasklist.jpg" height="600" align="center"> | <img src="docs/taskpony_mobile.jpg" height="600" align="center"> |

See [more screenshots](#screenshots)

# Features

Taskpony is a self-hosted tasks app. Unlike many, it's explicitly a single-user app intended to be simple to pick up and use. Whilst there are a great many features, the interface aims to stay clean, configurable and uncluttered.

- No phone app required – just a browser.
- Responsive layout that scales well from desktop to small screens.
- No trackers and no required internet access – all assets are bundled.
- Live auto‑reload when another browser updates the database so you always see the latest state.

[Release Notes](docs/release-notes.md)

# Demo

- [Try the Demo!](https://relieved-irma-digital-dilemma2-5693a6d5.koyeb.app/)
- [Demo Site 2](https://taskpony.onrender.com)

# AI Disclosure

Taskpony is *not* vibe-coded. The code is entirely written by an experienced Perl programmer who wrote their first code in 1981. Copilot is enabled in Vscode for autocomplete and linting, and occasionally I will use use a chatbot to explore ideas and methods, and it did the logo, but no LLM changes the code. This code is human maintainable.

# Quick start

Pick one of these options and then visit port `5000` in your browser:

- **Docker Compose (recommended)** – from the directory containing `docker-compose.yml`:

  ```bash
  docker compose up -d
  ```

- **Docker run** – pull and run the latest image directly:

  ```bash
  docker run -d -p 5000:5000 digdilem/taskpony:latest
  ```

- **Linux systemd service** – install to `/opt/taskpony` and start the supplied `taskpony.service` unit.

Then open `http://localhost:5000` (or the host's IP on port 5000) to start using Taskpony.

## Table of contents

- [Features](#features)
- [Demo](#demo)
- [Quick start](#quick-start)
- [Table of contents](#table-of-contents)
- [Installation](#installation)
  - [![Docker Compose](https://img.shields.io/badge/docker-compose-brightgreen)](#docker-compose-recommended)
  - [![Docker Run](https://img.shields.io/badge/docker-run-brightgreen)](#docker)
  - [![Linux Systemd Service](https://img.shields.io/badge/linux-systemd_service-blue)](#linux-service)
- [Security](#security)
- [FAQ](#faq)
- [Upgrading](#upgrading)
  - [Version History / Releases](docs/release-notes.md)
- [Documentation](#documentation)
  - [About Tasks](#about-tasks)
  - [About Lists](#about-lists)
  - [Schema](docs/database-schema-docs.md)
  - [Web paths](docs/web-endpoints.md)
- [Backups](#backups)
- [Goals](#goals)
  - [Supporting Taskpony](#support)
  - [Roadmap](docs/roadmap.md)
- [Screenshots](#screenshots)
- [Credits](#credits)
- [Licence](#licence)

# Installation

Taskpony is intended to be easy to install and maintain. You can run it with [Docker Compose](#docker-compose-recommended), [Docker](#docker) or as a standalone Linux [systemd service](#linux-service).

## Docker Compose [Recommended]

There is an example `docker-compose.yml` file in the repository which should work for most situations.

Copy this to your chosen directory, inspect and adjust as desired, and run: `docker compose up -d`

On completion, Taskpony should be available on http://localhost:5000

The default compose file mounts a persistant volume in `./data` where the Sqlite database `taskpony.db` will be created automatically.

* Stopping Docker-Compose Taskpony: Change to the directory where you saved `docker-compose.yml` and type `docker compose stop`

### Troubleshooting Docker Compose

1. View output logs with `docker compose logs` from the directory the `docker-compose.yml` file is in.

## Docker

> The latest version of Taskpony is on [Dockerhub](https://hub.docker.com/repositories/digdilem) as `digdilem/taskpony:latest`

Install docker and run something like the following.

`docker run -d -p 5000:5000 digdilem/taskpony:latest`

Within a few seconds, Taskpony should be available to your web browser on port 5000

If you want it to run on a different port, change the *first* 5000 to something else.

* Stopping Docker Taskpony: `docker stop $(docker ps -q --filter ancestor=digdilem/taskpony:latest)`

### Troubleshooting Docker

1. Find the container id with `docker ps` (the random string left of `digdilem/taskpony:latest `)
2. View output logs with `docker logs STRING`  - replacing STRING with the above.

## Linux Service

### Installing the program

*It's assumed that Taskpony will be installed to `/opt/taskpony` but it shouldn't matter. As of 0.4 it will detect its installation dir and as long as it has write privileges there it should be happy. Just remember to change the `ExecStart` and `WorkingDirectory` lines in `taskpony.service`

1. Change to `/opt` and install `git` if it isn't already. Then pull the files in from Github

```
cd /opt
git clone https://github.com/digdilem/taskpony.git
```

2. Install the perl modules that taskpony requires

Debian 13

```
apt-get install libdbi-perl libdbd-sqlite3-perl libplack-perl perl
```

RHEL, Rocky, Alma (EL distros)

```
dnf install perl-Plack perl-DBI perl-DBD-SQLite
```

For other distros, then cpan or cpanm could be used to install these:

```
Plack::Request
Plack::Response
Plack::Builder
DBI
```

3. Copy the supplied `taskpony.service` to `/etc/systemd/system` and start and enable it

```
cp /opt/taskpony/taskpony.service /etc/systemd/system
systemctl daemon-reload
systemctl enable --now taskpony
```

4. Visit port 5000 of that machine with your web browser. Eg, if it's localhost: `http://localhost:5000` and you should see Taskpony initial list.

Or if it's on a machine with, say, an IP of 10.0.0.16, then `http://10.0.0.16:5000`

### Notes:

If you want to use another port instead of 5000, edit `taskpony.service` and change the plackup line. Eg: `ExecStart=/usr/bin/plackup -r -p 5001 /opt/taskpony/taskpony.psgi`

Taskpony expects to be installed in `/opt/taskpony`. If you want it to exist elsewhere, you'll need to:

1. Edit `taskpony.psgi` and change `my $db_path = '/opt/taskpony/db/taskpony.db';` to point to the intended location of the database file that Taskpony will create.

2. Amend `taskpony.service` and change these lines to match your new path:

```
ExecStart=/usr/bin/plackup -r -p 5000 /opt/taskpony/taskpony.psgi
WorkingDirectory=/opt/taskpony
```

* Uninstalling Linux Service: `systemctl disable --now taskpony` to permanently stop the service, then remove files from `/opt/taskpony`

### Troubleshooting

See output logs with `journalctl -u taskpony` or the current status with `systemctl status taskpony`

# Security

Part of Taskpony's design choice is that there are no authentication systems built in. If you require authentication, such as a multi-user LAN or you are accessing Taskpony from the internet, you are strongly encouraged to use a reverse proxy with authentication in front of it. This could be [Nginx Proxy Manager](https://nginxproxymanager.com/), [Apache](https://httpd.apache.org/) configured to operate with a reverse proxy, or a cloud solution such as [Cloudflare Tunnels](https://www.cloudflare.com) protected by an Access policy.

# FAQ

> Can I tell you about bugs or suggest improvements?

Please do! The best place is to use [Github issues](https://github.com/digdilem/taskpony/issues) and raise a `New Issue`

> How do I back up my tasks?

All tasks, lists and settings are kept within the single file, `taskpony.db` stored in `/opt/taskpony/db` (Local if systemd, within `./data` if docker). This can be copied somewhere safe to back it up. If you need to restore a backup, just stop Taskpony, copy that file to where Taskpony expects it and restart Taskpony. As of v0.3, Taskpony will make daily backups of this file, named taskpony.db.0 and incrementing by day age to the value defined in /config

> Is there an Android or IOS app?

Sorry, no. Taskpony was designed to be a responsive web app and works well on both desktop and smaller devices, so an app is not considered necessary. (If you use a phone for your tasks as I do, create a shortcut on the desktop to Taskpony so it instantly opens in a browser)   If anyone wants to create an app for Taskpony, that's great, and if it's good then let me know and I'll reference it here.

> When will support for multiple users, groups or teams be added?

Never, sorry. This is a hard design choice to keep Taskpony small and simple. There are a lot of alternative projects with groupware ability if that is important to you.

> But I really want to run a copy for more than one person!

One way around this is to run multiple instances, each with their own port.

> How do I add HTTPS?

Use a reverse proxy - see [#security](#security)

> How do I protect Taskpony with a username and password?

Use a reverse proxy - see [#security](#security)

> Does Taskpony support Caldav?

No. It may do in the future but there are no initial plans to do so.

> Can I export my tasks?

Yes, there are three ways.

1. If "Display Export Buttons" is toggled, you can export any of the existing lists by clicking "Copy" or "CSV" buttons to copy that list's tasks to Clipboard or to save as a CSV file
2. Under Lists -> List Actions, click "Export all tasks" to save a CSV file of all tasks, active and and completed, from all lists.
3. The Taskpony database is a simple Sqlite3 database. It can be read by any compatible database tool like HeidiSql or interacted with on the command line.

> Can I import tasks from other Task Managers?

No - or at least, this is not a feature I have planned. If you think there's a strong need, please suggest it on [the github page](https://github.com/digdilem/taskpony)

> Can I import tasks from other copies of Taskpony?

Yes, just copy `db/Taskpony.db` from one installation to another. All configuration, tasks and lists are contained within it.

Do make sure that the version of Taskpony you're copying to is the same or a later version than the one you're copying from, otherwise it may not know about any database changes.

> Can I print my tasks?

Yes, if "Display Export Buttons" is toggled, then there are "PDF" or "Print" buttons that print to PDF or produce a clean and printable view. This is especially useful for creating paper shopping lists and the like.

> Can I use a different database type?

Not presently. SQLite was chosen to keep things small and simple. I think it should suffice for a task application.

> When I return to Taskpony, it has changed list.

If another client changes the Active List, then all other clients will load that when they check for database changes. If it's switching between lists, check that you don't have any clients using a bookmark or shortcut that includes`?lid=N` as a URL argument as that will change the Active List.

# Upgrading

Upgrading Taskpony should be easy - overwrite all files but ensure taskpony.db survives.

There is no need to upgrade Taskpony sequentially - any later version should install over the top of an older version and be fine. Just pick the latest version when you wish to upgrade.

## Upgrading Docker-Compose

Change to the directory you put your `docker-compose.yml`

Compare the compose file with that of the new version to see if there are any changes required.

Then run from the compose directory:

```
docker compose down
docker compose pull
docker compose up -d
```

## Upgrading Linux Systemd Service

1. Read the [Release Notes](docs/release-notes.md) for any breaking changes
2. Make a copy of the old `/opt/taskpony` directory, especially the `db/taskpony.db` database as a backup.
3. Download the latest files from https://github.com/digdilem/taskpony/ (Code -> Download ZIP)
4. Unzip its contents into /opt/taskpony, overwriting the existing files.

Taskpony should restart itself automatically when its own file changes, this will be shown in its log with `-- /opt/taskpony/taskpony.psgi updated`. If there are any issues, restarting Taskpony with `systemctl restart taskpony` is advised.

If the upgrade includes any database schema changes, Taskpony should automatically detect and apply any updates when it's first started, see logs; `journalctl -u taskpony`

## Upgrading Docker

Stop the existing container and repeat [the installation instructions](#docker) to pull the new image.

# Documentation

Follow the [install guides](#installation) above, and you should be able to access Taskpony on http port 5000 with your web browser.

## About Tasks

- Clicking on the Taskpony Logo will load the default list. Clicking on the Taskpony name will reload the current list.

  - The default page shows a pulldown menu at the top with an entry for the Default List (change this in the Lists page) followed by "All Lists" followed by an alpha-sorted list of the remaining Lists.

  - Next to that, if "Quick Switch Pills" are enabled, could be a row of dots that will switch to different lists. They show the number of active tasks in that list.

  - Below that is a quick entry form that allows you to add a task to the current list. Because it's autofocused, you can enter multiple tasks by typing, hitting enter, then typing the next one without needing to reselect it with the mouse. This quick form will be missing if "All lists" is selected.

  - Then the main tasks lists is shown.

- Tick the checkbox to mark a task as *completed* which removes it from the *active* tasks. If you make a mistake, you can select the "Show completed Tasks" icon at the top and click the undo button to set it as active.

- To reduce clutter, the dates and list name for tasks can be hidden in the main tasks list be disabling  `Show Dates` and `Show Lists` in Settings.

- A Filter or Search box is displayed top right if `Display Filter Box` is selected in Settings that will only display matching strings.

- Hover over the task Title to see a popup of the task's description if one was set. Tasks can be edited, and descriptions added to them, by clicking the title and completing the resulting form.

- Tasks can be set as Repeating by clicking the Task title to visit the Edit Task form.

- The tasks list can be sorted by clicking the header values.

- If there are enough tasks to trigger the `Number of Tasks to show on each page` value in Settings, then the list will automatically paginate and show the number of pages together with Next/Previous buttons below it.

- If `Display export buttons` is selected in Settings, then extra "Export" buttons appear under the list. These are:

![The Export Buttons](docs/buttons.jpg)

- `Copy` = Copy the contents of the List into the clipboard, allowing you to paste it elsewhere.
- `CSV` = Triggers a download of the chosen tasks as a CSV file allowing you to import them into a spreadsheet.
- `PDF` = Generates a PDF of the tasks and downloads it.
- `Print` = Creates a clean, printable page and triggers the Print dialog, allowing you to make the tasklist physical. (Such as printing out a shopping list)

- If `Show Priority icon` is enabled in Settings, then a small chevron appears next to the task. This makes the task "Important" and all such tasks will now appear at the top of the tasks list.

- If `Show Snooze icon` is enabled in Settings, an alarm icon appears on the tasks list for each task. Selecting this will "Snooze" it until the next day (or until Taskpony is restarted) and remove it from the list. You can also wake up all Snoozing tasks by clicking the Bell icon in the tasks lists gutter.

- To change the view from active to completed tasks, use the curled arrow button above the list. Completed Tasks can be reverted to Active with the curled undo arrow next to them in the list.

### Repeating Tasks

![Repeating Tasks](docs/repeating-task-list.jpg)

Tasks can be set to repeat a set number of days after completing. This is useful for tasks that need to be done every NN days - watering the plants, taking the bins out and so on.

To enable this, create a task as normal and then click on it to Edit the task, then you can check these two fields to enable Repeat behaviour and set the number of days.

![Repeating Task Settings](docs/repeating-form.jpg)

When this task is next checked as completed, it will disappear as normal. Once that number of days has passed, it will re-appear in the list as before.

To stop a task for repeating, you can either

- Edit the Task, Untick the `Repeat this Task` box, or
- Edit the Task and click `Delete Task` to permanently remove it.

## About Lists

Each task normally belongs to a Task List allowing you to group multiple types of things together.

In usage, you swap between Task Lists by selecting them from the Pulldown at the top of every page, and navigate back to the Tasks page for that List by clicking the Logo, top left.

In most places, Lists are Alpha-sorted and are case sensitive, so 'A-Z' then 'a-z'

### Creating and Managing Lists

Click on the "Manage Lists" icon at the top right, which takes you to the /lists page. Here's you'll find three cards.

#### Active Lists

This shows all the currently Active Lists, showing their Name, Description and a count of Active and Completed Tasks belonging to them.

##### Edit List

You can click on the Title of each List to edit it, and there's a link at the bottom of each Tasks List which takes you to the same Edit List page, directly from Tasks.

List Editing allows you to change the Name and Description, and also set a Highlight Colour. This Colour will replace the global `Default Highlight Colour` when displaying pages related to that particular List, and may be useful to remind yourself which list you're in.

If you want to revert to the Default Highlight Colour for that list, just tick the `Clear Highlight Colour` checkbox and then click Save List.

#### Back on the Active List Panel

There's also four Actions you can perform on each List: (Hover over each to get a short description)

1. `Make Default` Only one List can be the Default, which means that it's placed at the top of the Pulldown at the top of each page, making it easier to load. This might be for your daily, most used List.
2. `Set all Tasks Active` This Action will change the status of every Task in this List to "Active". This can be useful if you have something like a regular shopping list which you tick off items as you buy them, but want to start over again next time you go shopping.
3. `Set all Tasks Completed` As above, but marks all tasks as Completed.
4. `Delete List` This actually makes the list Inactive, so it can be made Active again later (see below). When clicked, you'll be prompted with several options about what to do with the tasks within that list.

#### Add a New List

Simply allows you to create a new list with a description. There are no limit to the number of lists you can create.

#### Inactive Lists

Any list set as Inactive from the `Active Lists` panel will move here.

This is a sort of holding area for Lists. It allows you to recover an accidentally "deleted" List, but also put Lists that aren't in current use. For example, I have a list for my Christmas Dinner process which lives here until December when I make it Active again.

The options here are:

1. `Set this List as Active`  This will return the List to the `Active Lists` panel, and it will again appear in the Picklist.
2. `Permanently Delete all Tasks`  This will permanently delete all Tasks belonging to this List.
3. `Permanently Delete This List`  This will delete the List, but not its tasks.

Deleting a List without first removing its Tasks will make them Orphans. They will still exist in the State they were previously, and will show up in the "Show all Lists" Tasks List.

## Backups

Each day, Taskpony will automatically make a backup of its database by copying `taskpony.db` to `taskpony.db.0`, and rename any previous backups incrementally (.1 to .2, .0 to .1 etc) You can configure how many backups to keep in Settings -> `Number of daily database backups to keep`.

Restoring a database is a manual process:

1. Stop Taskpony. (Either `systemctl stop taskpony` or if Docker, change to the compose location and `docker compose down`)
2. Change to the directory containing taskpony.db (`cd /opt/taskpony/db` or if docker `cd data`)
3. Move the existing taskpony.db elsewhere (`mv taskpony.db taskpony.db.old`)
4. Copy the chosen backup to taskpony.db (`cp taskpony.db.3 taskpony.db`)
5. Restart Taskpony and it should now be using the restored database.

Any issues during this process are likely to be file or permission related, and Taskpony should show them in its console. (`journalctl -u taskpony` or `docker compose logs`)

Because Taskpony's database is a simple sqlite3 file, it would be possible to automate this process allowing some interesting thoughts about resetting a demo instance or swapping datasets around for some purpose.

## Misc

- The http endpoint `/api/ping` exists for external health checks. It will return 200 and "pong" if it's able to.
- The supplied docker-compose.yml file contains an internal healthcheck compatible with Docker's Health monitoring.

## Goals

1. Remain focused on providing single user Tasks and Lists.
2. Be a small, fast and responsive web based app that is usable on all devices by a standard browser.
3. Be free and open in all senses of the word. No telemetry or tracking, no lock-in, no registration, no monetising.
4. Be linux native or docker for easy self-hosting.
5. Adhere to the [KISS principle](https://en.wikipedia.org/wiki/KISS_principle) It should be easy for any user to pick up and use. Features should be self explaining as much as possible, with in-context help available through tooltips.
6. Remain simple to install and update, with automated database upgrades.

## Non-goals
- Not become over featured.
- Not spread into Teamware, a Ticketing system or become group-based.
- Not add complex systems like Gantt Charts, Kanbans etc.

## The Name?
 - This software was written on Dartmoor in England. There is a Dartmoor Pony grazing outside of my window as I write this. Dartmoor Ponies are compact, tough and hard working. Also, cute.

## Support

It would help others learn about Taskpony if you [gave it a GitHub star](https://github.com/digdilem/taskpony) and mentioned it to your friends.

In terms of helping the project, filing bug reports and suggestions for improvement via [GitHub Issues](https://github.com/digdilem/taskpony/issues) is very helpful.

It's not necessary to pay to use Taskpony, but if you wish to show appreciation, then thank you!

<a href="https://www.buymeacoffee.com/digdilem">
  <img
    src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png"
    alt="Buy Me A Coffee"
    width="108"
    height="30">
</a>

# Screenshots

![Main Task List](docs/tasklist.jpg)

![Main Task List with Backround Picture enabled](docs/tasklist_background.jpg)

![Main Tasks List with dates and lists hidden](docs/tasklist_justtasks.jpg)

![List Management Page](docs/lists.jpg)

![Editing a Task](docs/edittask.jpg)

![Settings Page](docs/settings.jpg)

![Lists Pulldown](docs/lists_pulldown.jpg)

![List Actions](docs/list_actions.jpg)

![Statistics](docs/stats.jpg)

![Subtle Alerts appear below the fold](docs/taskpony_alert.jpg)

# Credits

Taskpony is built with the help of this great FOSS software:

- [Perl 5](https://www.perl.org/)
- [Plack](https://plackperl.org/)
- [SQLite](https://sqlite.org/index.html)
- [Bootstrap 5](https://getbootstrap.com/) (Bundled)
- [JQuery](https://jquery.com/) (Bundled)
- [Datatables](https://datatables.net/) (Bundled)
- [Tabler Icons](https://tabler.io/) (Embedded and included SVGs)
- [Tyna_Janoch](https://pixabay.com/photos/forest-nature-trees-beech-autumn-7573541/) for the example background image


# Licence

Taskpony is released under the MIT Licence.

You may use, copy, modify, and distribute your code for any purpose, as long as they include my original copyright notice and licence text.

\# End of file
