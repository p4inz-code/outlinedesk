# You bought a plan. What now?

The example is a studio of 25 people on the Studio plan. Team (8 seats) and Large (50 seats) work the same way. One person can do all of this in an afternoon.

## Before you pay

1. Install Outlinedesk on one computer and try it for free. No account is needed.
2. Email atharva.patil.cg@gmail.com with the plan you want and your studio name.
3. You get UPI payment details. If UPI does not work for you, say so in the same email.

## Step 1. Get your key

After the payment arrives you get an email with your licence key (it starts with `DESK-`), a file called `licence.deskkey` and a payment receipt. This usually takes one business day. Save the file somewhere your IT person can reach. Do not post the key where people outside the studio can read it.

## Step 2. Download once

Get the installer from the [download page](https://p4inz-code.github.io/outlinedesk/download.html). You do not need a GitHub account or any account. Download it once, put it on your shared drive, and install the same file on every computer.

## Step 3. Set up the first computer

1. Run the setup file.
2. Open Settings, then Licence.
3. Paste the whole key and press Activate, or drop `licence.deskkey` on that page.
4. Check that the page shows your plan, 25 seats and the end date.

## Step 4. Share your project

1. Make a folder on your file server or NAS that everyone on the team can read and write. On Windows, map it to a drive letter. Addresses like `\\server\share` are not accepted.
2. Open your project, or start one from a template, or bring in your sheet: press Ctrl+K and choose Import a table.
3. Choose File, then Share with team, and pick the folder.

Your original file is not changed.

## Step 5. Set up the other 24 computers

Install the same setup file on each one. Then add the key in one of two ways.

By hand: send `licence.deskkey` to each person. They drop it on Settings, Licence.

With a script, so nobody sees a licence page. Run it on each computer, as the person who will use the app, while Outlinedesk is closed.

- [Windows script](../docs/files/seed-licence.ps1)
- [Linux script](../docs/files/seed-licence.sh)

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File seed-licence.ps1 -KeyFile Z:\it\licence.deskkey
```

```sh
sh seed-licence.sh /mnt/studio/licence.deskkey
```

## Step 6. Everyone joins

Each person chooses File, then Join team project, picks the same folder and types their name. The status line says "Saved to the team folder" after each change.

## Step 7. Check it works

Change a card on one computer and watch it appear on another. Open Settings, then Team, to see who has joined and how many seats are in use. Keep the team folder in your normal backups.

## Later

| What happens | What to do |
| --- | --- |
| A computer is replaced or reinstalled | Settings, Team, Remove from seats for the old one. Add the key to the new one. |
| More people than seats | A reminder appears and nothing is locked. Email us to move to a bigger plan and pay the difference for the rest of the period. |
| The plan is about to end | The app warns you. Email us, pay, and add the new key the same way. |
| The key is lost | Email us and we send it again for free. |
| Something is wrong in the first 14 days | The first payment can be refunded, no questions asked. |

## You are never locked in

Your projects are files on your own disks. If you stop paying, the app has a short grace period (7 days on yearly plans, 3 on monthly), then becomes read-only. You can still open every project, save it, export it to Excel, CSV, Markdown or JSON, and leave a team project with a copy. Nothing is deleted.

## Stuck?

Email atharva.patil.cg@gmail.com. In Settings, Licence, the button "Copy support info" copies your plan details without the key, so you can paste them into the email.
