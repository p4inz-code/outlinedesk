<p align="center"><img src="docs/readme/banner.png" width="100%" alt="Outlinedesk. Production planning for animation, VFX and game studios, on your own disks. Windows and Linux. Works offline."></p>

<p align="center">
  <a href="../../releases"><img alt="Latest version" src="https://img.shields.io/github/v/release/p4inz-code/outlinedesk?include_prereleases&style=flat-square&label=version&color=14161a"></a>
  <a href="#download"><img alt="Windows and Linux" src="https://img.shields.io/badge/runs_on-Windows_%7C_Linux-14161a?style=flat-square"></a>
  <a href="https://p4inz-code.github.io/outlinedesk/download.html"><img alt="Free 27 day trial" src="https://img.shields.io/badge/free_trial-27_days-ffd21e?style=flat-square"></a>
  <a href="#privacy"><img alt="Works offline" src="https://img.shields.io/badge/works-offline-14161a?style=flat-square"></a>
</p>

<p align="center">
  <a href="https://p4inz-code.github.io/outlinedesk/download.html">Download</a> ·
  <a href="https://p4inz-code.github.io/outlinedesk/">Website</a> ·
  <a href="https://p4inz-code.github.io/outlinedesk/docs.html">Guides</a> ·
  <a href="https://p4inz-code.github.io/outlinedesk/pricing.html">Pricing</a> ·
  <a href="CHANGELOG.md">Release notes</a>
</p>

Outlinedesk is a desktop production planner for animation, VFX and game studios. You lay out sequences, shots and tasks and say which work waits for which. It works out the dates and shows you what is late or blocked.

Your project is one file on your own computer or shared drive. The app never uploads it. This repository is where you download Outlinedesk and read the guides. The source code is private.

<p align="center">
  <img src="docs/readme/views.gif" width="100%" alt="The same sample project as a graph, a table, a board, a timeline, a status grid and a home page.">
  <br><sub>One sample project in the graph, table, board, timeline, status grid and home page.</sub>
</p>

## Why studios pick it

When a shot slips, you need to know what else just moved. Change one length and every card that waits for it gets a new date.

There is no server to set up. A team shares a folder, each person writes their own log, and the app merges them. Clashes are listed for you to settle, and nothing is silently overwritten.

One price covers the studio. 25 seats cost ₹43,999 a year, about ₹147 a person each month. If you stop paying, your projects still open and export to Excel, CSV, Markdown or JSON.

<table>
<tr>
<td width="50%" align="center"><img src="docs/img/hd/timeline-light-1400.jpg" alt="Timeline view of a short film with shots and tasks as bars"><br><sub>Timeline</sub></td>
<td width="50%" align="center"><img src="docs/img/hd/grid-light-1400.jpg" alt="Status grid with one row per shot and one column per task"><br><sub>Status grid, one row per shot</sub></td>
</tr>
<tr>
<td width="50%" align="center"><img src="docs/img/hd/board-dark-1400.jpg" alt="Board view in the dark theme"><br><sub>Board, dark theme</sub></td>
<td width="50%" align="center"><img src="docs/img/hd/workload-dark-1400.jpg" alt="Workload per person in the dark theme"><br><sub>Who has too much this week</sub></td>
</tr>
</table>

## Download

The official release is 1 January 2027. Until then the files are a beta.

Get the files from the [Releases page](../../releases). You do not need a GitHub account.

| Version | System | File |
|---|---|---|
| 1.6.3, beta | Windows 10 and 11, 64-bit | `Outlinedesk-Setup-1.6.3.exe` |
| 1.6.3, beta | Linux, x86-64 | `Outlinedesk-1.6.3.AppImage` |

The installer needs no administrator rights. macOS is not supported.

Each release lists a SHA-256 checksum for every file. Compare it with your download before you run it. On Windows, `Get-FileHash .\Outlinedesk-Setup-1.6.3.exe` prints the value.

The installers are not code-signed yet, so Windows may say the publisher is unknown. Choose "More info", then "Run anyway".

## What it does

It shows one plan as a graph, table, board, timeline or status grid. It has dependencies, a working calendar with holiday packs, a critical path and baselines.

You can add your own columns and formulas, paste from Excel, and import or export Excel and CSV. Rules such as "when Layout is approved, mark Animation ready" run on your computer, along with checklists and handoffs between departments.

A home page shows progress, late cards, risks, a forecast and workload per person. Autosave, versions, backups and a recovery area look after your work.

There is a Blender add-on. Add-ons for Maya, Nuke and Houdini are included in the [same download](https://p4inz-code.github.io/outlinedesk/files/outlinedesk-addons.zip) but have not been tested yet.

Outlinedesk does not store assets, play review video or track time.

## Prices

Prices are in Indian rupees and stay fixed for the first 12 months after launch. Every plan starts with a free 27-day trial of everything, and the first payment has a 14-day refund.

| Plan | Seats | Per month | Per year |
|---|---|---|---|
| Solo | 1 | 149 | 1,599 |
| Team | up to 8 | 1,999 | 21,999 |
| Studio | up to 25 | 3,999 | 43,999 |
| Large | up to 50 | 7,999 | 87,999 |
| School or lab | up to 100 students | 1,999 | 21,999 |
| Student | 1 | not offered | 299 in the launch year, 649 after |
| Custom | more than 50 | 150 per seat, minimum 9,999 | quote |

Extra seats cost 250 a month on any plan. Email support is free for your first year. After that it is an optional add-on. Customers who start in the first year keep their price for 24 months. Setup help and custom work are priced separately, so ask.

When a plan ends, Outlinedesk becomes read-only. Your projects still open and export, and nothing is deleted. See [how licences work](guides/LICENSING.md). The [step by step guide for after you buy](https://p4inz-code.github.io/outlinedesk/after-buying.html) covers setting up a whole team.

To buy, email atharva.patil.cg@gmail.com with the plan you want. You pay by UPI and the licence key arrives by email.

## Common questions

### How does a licence key end?

Every paid key has an end date inside it, and the app reads it on your own computer. After a short grace period the app is read-only. Your projects still open and export.

### Can a key be withdrawn?

Yes, if it was refunded, replaced or misused. The list of withdrawn keys reaches the app through the update check.

### I have a new computer. Do I need a new key?

No. Install the app and paste the same key.

### Does it need internet?

No. The only network use is the optional update check.

[All questions and answers](guides/FAQ.md)

## Privacy

Project data stays on your computer. There is no telemetry and no account. The only network use is the optional update check, which you can turn off in Settings. Your licence key is checked on your own computer. The free trial keeps two dates on the computer and nothing about you. The full list is in [PRIVACY.md](PRIVACY.md).

## Guides

The [website](https://p4inz-code.github.io/outlinedesk/docs.html) has all of these, and so does this repository.

- [Quick start](guides/QUICK_START.md)
- [User guide](guides/USER_GUIDE.md)
- [After you buy](guides/AFTER_BUYING.md)
- [How licences work](guides/LICENSING.md)
- [Sharing a project with a team](guides/TEAM_FOLDERS.md)
- [Using a git shared folder](guides/GIT_SHARED_FOLDER_WORKFLOW.md)
- [Backups and recovery](guides/RECOVERY.md)
- [Questions and answers](guides/FAQ.md)
- [What works today and what does not](guides/WHAT_IS_REAL_TODAY.md)

The studio deployment kit (a settings policy file, an offline installer bundle, an internal update folder and an IT guide) is sent on request. Ask by email.

## Help

Email atharva.patil.cg@gmail.com. Settings, Licence has a "Copy support info" button that prepares a short summary for your message. It contains no project content and never your licence key. [SUPPORT.md](SUPPORT.md) says where to ask what. To report a security problem, read [SECURITY.md](SECURITY.md). Corrections to the guides are welcome, see [CONTRIBUTING.md](CONTRIBUTING.md).

Outlinedesk is made by Atharva Patil at P4inz Interactive Labs. Copyright P4inz Interactive Labs. All rights reserved. The terms are in [LICENSE](LICENSE), and the work of others that ships with the app is in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## More from P4INZ

- [Kanvaz](https://atharvapatil.tech/kanvaz/): Your references, connected.
- [BeamDrop](https://atharvapatil.tech/beamdrop/): Send files to your phone over your own Wi-Fi.
- [MINK](https://atharvapatil.tech/projects/mink/): A programming language that compiles to one native Windows .exe.
- [Project Ascent](https://atharvapatil.tech/ascent/): A climber, a rotten tower, and levels that re-roll every time you die.
- [Painz Browser](https://atharvapatil.tech/painz-browser/): A browser that keeps quiet.

All projects are on [atharvapatil.tech/work](https://atharvapatil.tech/work/), the portfolio is [atharvapatil.tech](https://atharvapatil.tech/), the code is at [github.com/p4inz-code](https://github.com/p4inz-code) and email is [atharva.patil.cg@gmail.com](mailto:atharva.patil.cg@gmail.com).
