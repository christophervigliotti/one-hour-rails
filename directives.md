#  Directives

* Ignore task lists, to-dos and "next steps" from previous iterations (`_previous`, older `build-notes`, `_multiverse`). Only the current request and the current repo root define the work.
* Treat `_previous` and `_multiverse` as read-only reference. Don't edit them, and don't unzip `_multiverse` unless asked.  Don't be a Thanos. The one exception is the "Archive and iterate" procedure below, which the user has authorized.
* The repo root is the only place to build. Don't run `rails new` or destructive generators in the root without asking first.
* This is a learning drill. Give hints, the next step, and the reasoning before full solutions. Write complete code only when asked or when stuck after a hint.
* Stay inside the one-hour scope. Name the hour's goal at the start, and prefer small steps that can be checked by running the app or tests.
* Ruby is pinned in `.ruby-version` (4.0.6). The database is SQLite. Lint with `bin/rubocop` (rubocop-rails-omakase); don't autocorrect offenses without asking.
* Don't install or run the Playwright suite (`e2e/`) unless asked. It lives only in `_previous`.
* Keep this iteration's goals and build notes in `you_can_get_with_this.md`. The readme is for introduction and setup only.
* Don't commit, push, or re-initialize git unless asked.
* Keep the user's own words in build notes. Don't add Claude's commentary to them unless asked.
* when preparing for a new hour/rep
    bin/rails db:reset

## Archive and iterate

When the user asks to archive and iterate, do these two steps, in order, and nothing else:

1. **Duplicate the active code into `_previous/`.** Copy the repo root into `_previous/`, replacing what's there. Leave out `_previous/`, `_multiverse/`, `.git/`, `tmp/`, `log/`, `storage/`, `node_modules/`, and `.DS_Store`. Before overwriting, copy the current `_previous/` to the scratchpad so it can be recovered.
2. **Archive the active code into `_multiverse/`.** Create `_multiverse/one-hour-rails-app-YYYY-MM-DD.zip` using today's date. Build it from a staging copy whose top-level folder is `one-hour-rails-app-YYYY-MM-DD/`, with the same exclusions as step 1. Don't zip the repo root directly.

Don't commit, push, or run `db:reset` as part of this procedure. Don't change `you_can_get_with_this.md` or the rest of the root.

## Clear out

When the user asks to clear out, reduce the app to what `rails new` creates, and nothing else:

1. **Back up the databases.** Copy `storage/` to the scratchpad before deleting anything, since the archive doesn't include it.
2. **Delete this hour's generated work.** Remove the generated models, controllers, helpers, views, tests, fixtures, `db/migrate/`, and `db/schema.rb`. Remove the database files in `storage/`.
3. **Restore `config/routes.rb`** to its committed version, which has no `resources` lines.
4. **Keep the notes.** Leave `readme.md`, `you_can_get_with_this.md`, `directives.md`, and `cheatsheet.md` in place.

Don't commit, push, or run `rails new`. Clearing out doesn't start a new iteration, so don't run `db:reset` or archive as part of it.