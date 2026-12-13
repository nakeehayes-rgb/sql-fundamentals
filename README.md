# Technology Conference Database

This project contains a small SQLite script for managing a technology conference schedule. It demonstrates creating a table, inserting and updating session details, adding a column, assigning rooms, deleting a canceled session, and viewing the remaining schedule.

## Database structure

The script creates a `sessions` table with these columns:

| Column | Description |
| --- | --- |
| `ID` | Automatically assigned integer primary key |
| `title` | Session title (required) |
| `speaker` | Speaker name (required) |
| `session_date` | Date of the session |
| `room` | Room assigned to the session; added later by the script |

## What the script does

1. Creates the `sessions` table.
2. Adds three sessions.
3. Updates the second session title to “Building Reliable REST APIs.”
4. Adds a `room` column and assigns rooms to the speakers.
5. Deletes the session presented by Elana Rivera.
6. Selects and displays the remaining sessions.

After the script completes, the table contains the sessions for Maya Chen and Jordan Patel. The Elana Rivera session is deleted.

## Run it

Run `technology_conference.sql` using a SQLite client. For example, with the SQLite command-line tool:

```sh
sqlite3 conference.db < technology_conference.sql
```

The script creates the table and alters its schema, so run it against a fresh database. Running it again against the same database will fail when it tries to create the table a second time.

## Scope

This example stores the speaker name directly in each session. It does not create separate speaker or topic tables, and it does not currently track session topics.
