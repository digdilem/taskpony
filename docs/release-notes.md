# Taskpony Version History / Release Notes / Changelog

## To upgrade, follow the [Upgrade Instructions](../README.md#upgrading)

# 0.8 - Released December 28th 2026
- Fix potential exploit raised by nessus (Plugin #44135) for generic cookie injection.
- Removed "priority" column for default sorting for completed tasks, which is confusing when users expect to see most recently completed at the top.
- Fix bug that caused non-home pages to reload when the database mtime has changed.
- On the completed page, show Completion date for each task
- On the completed page, if there are long task titles sometimes only the Title column renders. Force them to wrap to a max of two lines
- In "List Edit" page `/list_edit`, change wording from "Remove from Quickswitcher" to "Hide in Quickswitcher" for clarity
- Ponder but discard idea to remove IsRecurring toggle and column and rely in RecurringIntervalDay not being 0 or NULL to determine whether a task is recurring. This would break the use-case where tasks may be toggled recurring on and off but the user wants to retain the RecurringIntervalDay value.
- When a task is marked as completed, added a link to Undo on the Popup "Task #NN marked as completed. NN tasks completed today!  Undo"
- Moved the Special date check outside of run_daily_tasks() as it was getting reset on taskpony restart and not updating until the day rolled over. Also add a global config variable to prevent is spamming console. Gotta have tinsel.

# 0.7 - Not released
- Searching added. New search icon on top right icon bar which opens a searchbox. This icon can be disabled in config. Results are shown in a new page `/search/searchterm` which displays a panel for active tasks that match, then a second panel for inactive matching tasks.
- CTRL+ENTER key combo added to Task Edit form to submit when in the description textarea.
- Changed sort of Archived-Lists from DeletedDate to Title
- Priority system. A configurable button now exists in Settings, "Show Priority icon". If enabled, each task will show an arrow to the right. Select it, and the task will be sorted before other tasks. Select it again to de-prioritise the task. This two-stage system is fairly intuitive and allows one to "bump up" tasks that need to be done first.
- Database automatically upgrades to Schema 4 to allow for the above priority addition.
- Tasks can snooze! If "Show Snooze icon" is enabled in Settings, then a new icon appears on the task list, allowing you to "Snooze" a task. This simply hides the task until the next day (or if Taskpony is restarted), for easy prevarication. If you change your mind, click on the alarm symbol in the gutter of the task bar that also appears with this config option, which will wake up all snoozing tasks.
- Made the Task completed/activate buttons fill the cell.

# 0.6

- This is almost a full rewrite to split all operations into their own functions to make ongoing development easier and safer. This was a huge operation and also included a lot of new and changed features as I re-assessed the whole project and where I felt it should be going. Despite that, full backward compatibility is kept so upgrading is as simple as before.

## Potentially Breaking Change
- Many URLs have changed to a new form. This may break bookmarks you have for specific areas in the task. An entirely new and more consistent url scheme has been adopted.

## Behaviour changes
- Clicking on the Logo now switches to the Default List. "Taskpony" reloads the Active List.
- List edit page: Fully remade. Title no longer edits the list, but jumps to it. Instead, there is an Edit List button in the Actions column. Tasks columns are combined to save space.
- Terminology: "Inactive" lists renamed to "Archived". Makes for betterer English. All links and references updated.
- Database schema raised to 3 to add a new column: TasksTb.TimesCompleted to record how many times a task has been ticked off. Taskpony will handle this upgrade automatically.

## Features

- New feature: Quickswitch pills. On each list you can set a Quickswitch colour which will appear at the top of every page containing the number of active tasks within that list. Click the dot to switch to that lis; just a little quicker than selecting from the list for frequently used lists. This replaces the Highlight Colour option which just changed the card header background, so to help remind you which list you're in there's a little flash at the top right of the card for highlighted lists. Lists page also shows what colour is selected for each list IF enabled.  All this is toggled on and off with the new "Show Quick Switcher" variable in the Settings page.
- New Features under Manage Lists -> List Actions tab
  - New Feature "Show all tasks"  Similar in scope to showing "All Tasks", but this displays a card for each list containing that list's tasks. Button under Lists -> List Actions
  - New Feature "Export all tasks" Generates a CSV with all tasks from all lists, active or not. Button under Lists -> List Actions
  - New Feature "Show recurring tasks" Shows a list of all recurring tasks, making it easier to find them whether they are active or pending. Button under Lists -> List Actions
  - New Feature "Show orphaned tasks" Similar to above but shows any active tasks that are assigned to an inactive or deleted list.
- New form to add a task with description. Accessed by the small "+" icon in the gutter of the tasks view.
- Tooltips now made prettier and added a 250ms delay before they show up.
- Added a proper 404 page
- Added an "Export all tasks" function with button from List Actions to generate and send a CSV containing everything.
- Added a new column to TaskTb, TimesCompleted. This increments by one each time a task is marked as completed. This may be useful to show how many times a recurring task, for example, has been ticked off. The count is shown in the gutter of the Edit Task page.
- Sound: Marking a task as completed or active now has a low click. This is disabled by default. Enable it in the Settings page.
- Background: The Settings page is reworked, moving it into its own tab and also including a thumbnail to the existing background image.

## Bugfixes

- More work on tidying output html and chasing down stray divs.
- Submitting a form after editing a list now returns you to either the active tasks or the List edit page, depending on where you came from.
- On long tasks, the page would shift left a few pixels when the scrollbar appeared on some browsers. Fixed.

# 0.5

## Features:

- Docker image building switched to alpine, which has shrunk the size of the Docker image from 450Mb to 183Mb
- Did performance testing using Starman instead of Plackup. Whilst there's no doubting Starman's benefits in concurrency, it uses a tad more memory and was no faster in my tests in single-threaded use, which is the intended role of Taskpony. So reverted to Plackup in the docker build. Systemd users can select Starman instead, should they wish, and commented line left in Dockerfile if anyone wants it in Docker.
- Completed Tasks now default sorted by CompletedDate instead of AddedDate
- Logo will change to a festive one close to Christmas
- On new installations, "Main" List now changed name to "Default List" to remove ambiguity
- Task list now has small gutter icon for a permanent link to that list
- Next to this is another new icon providing a link to edit the current List without needing to enter the Lists page
- Redone icons yet again. This time most are external SVGs with only a few left embedded
- Change re-activate task link to a form element instead of normal link to match completed link
- Each list can now have its own colour highlight. This is set with a new colour picker on the Edit List page. There's also a "Clear highlight" checkbox to revert this to the global Highlight colour
- Bugfix where human date reported "0 months ago" when at 29 or 30 days
- Added info buttons on Lists page to explain what each panel does
- Changed wording about Deleting an Active List - making it clearer that it's actually being made inactive

# 0.4

## Bugfixes

- Repeating tasks weren't showing a "human friendly" date after being reset. Fixed.
- Description line breaks are now preserved. This allows for better formatting in the Edit Task description field, and the hovering tooltip over a task in the Task List
- Quick task input was no longer auto-focusing. Fixed.

## Features:

- Reflow App/title onto one line to reduce some vertical height
- Taskpony will now automatically reload the page if the database has changed since the page was first loaded. This would normally happen if a task was changed from another client. Check interval set to 60s initially.
- Switched from Fontawesome to Tabler icons for a greater range.
- Changed tooltip placement to be auto instead of always top. More fluid, especially on smaller devices.
- Lists page now shows a third table allowing you to undelete or permanently delete a List. Reworked all tables to imrprove look. Also added ability to mass complete/uncomplete Tasks, and delete them and lists permanently from the Inactive Lists table.
- Task List page now has config options to toggle Dates and Lists independently instead of both together. This does mean that any existing config setting for this will be lost during upgrade and will need to be reset.
- Taskpony now identifies its installation directory on startup. This should avoid needing to manually set this if installed as a systemd service in a different directory.
- Styled checkbox to improve visuals
- Added /api/ping endpoint for lighter automated health checks. Updated docker-compose.yml to use this
- The self-page reload function would reload the page that was displayed. Great, except when it had been specified with a ?lid= parameter, which caused the active list to be repeatedly reset back to that, even if another client had changed it. Now the refresh calls a redirect to / instead of reloading the current. A manual change to a different list using the picklist should now 'stick' and update any sub-clients to reload the screen and also loading the new active task list.

# 0.3

## Features:

- You can now upload a JPG for a page background. There is a toggle in /config and a new upload form.
- "Show completed/active tasks" button now includes the number of tasks that will be shown. It can also be hidden entirely in Settings now for a cleaner look.
- Tasks that have a description now show an info icon in the list to indicate that they can be hovered to see it.
- Lots of work has gone into reducing page flicker on load. Task table now hides until Datatables is ready. You could see a flicker sometimes on page load with larger lists where it was re-rendered, and that's now gone. There's a few other places where this the UI has been improved.
- Settings page has been reworked for better clarity and future maintenance.
- A demo instance has been set up with Koyeb [here](https://qualified-eleanore-digital-dilemma-fc08fc19.koyeb.app/)
- The example `docker-compose.yml` now includes a simple health-check which checks for a http response once a minute.
- "Show active tasks" and "Show completed tasks" button that used to live at the bottom of the list now moved to the top button group.

# 0.2d  Released Christmas, 2025

## Bugfixes

- Fix a couple of regressions: favicon displaying, and rounded page bottoms.

# 0.2c  Released Christmas, 2025

"Improved orphan handing. Added repeating tasks, stats and database backups. Multiple bugfixes and UI improvements."

## Bugfixes

- Re-add html_escape() which had previously been merged with sanitize() and change calls to use it when displaying output. This corrects where tasks were stored and displayed with certain characters were made safe that didn't need to be. Quotes, single quotes, ampersands etc.

## Features:

- UX: Renamed "All Lists" to "All Tasks" @halcyonloon https://github.com/digdilem/taskpony/issues/1
- UX: Removed blue link colour for dates in main list. (Link only there for tooltip on hover)
- UX: Orphaned tasks in "All Tasks" list now have a new in-line icon before the task title, and their List name changed to "[--No List--]" (if List and dates enabled)
- UX: List Management - when deleting a list, user is now presented with several options so they can decide what happens to any tasks within that list.
- UX: Clicking the task's List in the "All tasks" List now jumps to that List.
- UX: Top-right buttons: "Lists" changed to icon. Stats button added. All benefit from description popups. Slight change to div to wrap them onto second line for small devices as they were flowing off screen. Slight tweak to background colour to match icon.
- UX: "N tasks completed today!" added to task completed banner and similar for tasks added.

- Feature: Local stats calculated. Rate limited to 1/hr to avoid performance hit.
- Feature: /stats page added with some basic statistics.

- Feature: Daily backups of the database are now created. Number of them is configurable in /settings
- Feature: Recurring tasks added. @DorkyP https://github.com/digdilem/taskpony/issues/2

- Change: Config save rewritten to make it easier to expand in the future.
- Change: Daily functions call added for backups and repeating task management.

- Documentation: Moved various blocks of documentation into their own file for neatness and future upgrade ability.

## 0.01 Initial release, 15th December 2025
