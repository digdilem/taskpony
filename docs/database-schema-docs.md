# Schema

Database schema: Taskpony uses Sqlite for simplicity and a small footprint.

Version upgrades will be handled automtically by Taskpony when it detects that the hardcoded version is higher than the current database version. This check is done on app start.

The schema is below.

/ TasksDb

    / TasksTb
        id
        Status (1 Active, 2 Completed)
        Title
        Description
        ListId = List this task belongs to
        AddedDate = When created
        StartDate =  Tasks can be deferred (Not yet used)
        CompletedDate = When set as done. Is reset if task unset
        - Following added in Schema 2
        IsRecurring = Boolean to denote when a task is recurring
        RecurringIntervalDay = How may days after being set as completed should this task reactivated?
        - Following added in Schema 3 (TP v0.6)
        TimesCompleted = Number of times this task has been set as completed (useful for Recurring tasks)
        - Following added in Schema 4 (TP v0.7)
        Priority = Task Priority. 0 - 3. Higher number, higher rank. Added in schema 4 / TP 0.7

    Schema 2 added:
        IsRecurring = on|off  Whether a task is set to repeat
        RecurringIntervalDay = Number of days after a task is completed before it is set active

    Schema 3 added:
        TimesCompleted = Int that increments each time a task is set as completed. Shown on Task Edit page.

    / ListsTb  (List of Lists)
        id
        Title
        AddedDate
        DeletedDate = NULL if active, otherwise when deleted
        Description
        Colour = TBC
        IsDefault = The default list is sorted top of the picklist regardless of its alphaness.

    /ConfigTb  (Configuration)
        (Various key pairs of configuration values and persistent internal states. Many configurable on the /config page)
        id
        key
        value


