# Insurance Renewal Manager

Responsive online-ready web app based on the 14-column Renewal Tracker workbook. Includes email/password login, per-user policy records, PDF text extraction, OCR fallback for scanned PDFs, editable extraction review, 7-day renewal status, search/filter, and Excel export.

## 1. Create the database and login
1. Create a project at https://supabase.com/.
2. In **SQL Editor**, run all of `supabase-schema.sql`.
3. In **Authentication → Providers**, enable Email. For a private single-user deployment, turn off public signups after creating your own account (or configure invite-only access).
4. In **Project Settings → API**, copy Project URL and anon/public key.

## 2. Configure and run
1. Install Node.js 20 or newer.
2. Copy `.env.example` to `.env` and fill in the Supabase URL and anon key.
3. In this folder run:

```bash
npm install
npm run dev
```

Open the local URL printed by Vite. Create your account and sign in.

## 3. Publish online
1. Push this folder to a private GitHub repository.
2. Import the repository into https://vercel.com/.
3. Add `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` in Vercel Project → Settings → Environment Variables.
4. Deploy. Add your deployed domain to Supabase Authentication → URL Configuration (Site URL and Redirect URLs).

The source package is prepared for deployment; it is not yet hosted and no live URL has been created. Hosting, Supabase account setup, and domain configuration require your own account approval.

## PDF extraction notes
The app reads embedded PDF text first. If the PDF is image-only, it tries English OCR in the browser. Insurance layouts differ, so extraction is a best-effort draft: verify all fields before saving. Fields absent from the document remain blank. Mobile number, vehicle type, and some insurer formats may need manual correction.

## Reminder behavior
The dashboard calculates status from the expiry date: Expired (past date), Renew within 7 days (0–7 days), Upcoming (8–30 days), Active (more than 30 days). The exported Excel includes reminder date (expiry minus 7 days), days left, and status. This version shows reminders inside the dashboard; it does not yet send automatic WhatsApp/SMS/email notifications.

## Security
Supabase Auth handles passwords; the app does not store passwords itself. Row Level Security limits policy records to the signed-in user. Do not publish the Supabase service-role key in the browser. For a single-user private tool, disable public signups after account creation.
