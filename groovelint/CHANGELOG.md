# Changelog

All changes are in the [full changelog](https://github.com/gbomacfly/groovelint/blob/main/CHANGELOG.md).

## 0.25.1

### Fixed
- In the app for Home Assistant, nothing could be saved: already the first *Next* in the setup said
  *request from another website*.
- Folders that groovelint creates when renaming or sorting hand on their group to new files again, if the old folder did. This got lost if
  groovelint is not in that group, and the files in them could no longer be changed.
- If a file belongs to a group that groovelint is not in, the message now says so and names the solution, instead of just
  *Operation not permitted*. The [guide](docs/GUIDE.md#if-the-music-belongs-to-another-group) explains it.

## 0.25.0

### Added
- Nearly everything that *Other data* only showed can now be changed and emptied in the *file browser*, also for many files at once:
  websites, comments and lyrics with a description, stars, play counters, terms of use, IDs of databases, and what the iTunes Store has
  written. Only what programs have calculated for themselves stays as it is, such as beat grids.
- Producer, engineer, arranger and others are stored in MP3 files where other programs look for them. More fields have a place of their own,
  among them the first release, podcasts and classical works.
- The page [All tags](docs/TAGS.md) says which entries groovelint only shows.

### Fixed
- The page [All tags](docs/TAGS.md) named the most important fields as groovelint calls them, and not as they are called in the file. Several
  explanations there and in the *file browser* are clearer, such as that of the track number.

## 0.24.0

- First version as an app of Home Assistant.
