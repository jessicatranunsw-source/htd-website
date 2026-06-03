# HTD Website — Setup Guide

## Folder Structure
```
htd-website/
├── public/
│   └── index.html        ← Main website (client-facing)
├── admin/
│   └── index.html        ← Admin panel (client edits here)
├── vercel.json           ← Routing config for Vercel
└── supabase-setup.sql    ← Run once to create database
```

## STEP 1 — Create Supabase account (10 min)

1. Go to **supabase.com** → Sign up free
2. Click **New Project**
   - Name: `htd-website`
   - Password: (save this!)
   - Region: `Southeast Asia (Singapore)`
3. Wait ~2 minutes for project to be ready

## STEP 2 — Setup database (5 min)

1. In Supabase → click **SQL Editor** (left sidebar)
2. Click **New Query**
3. Copy & paste the entire content of `supabase-setup.sql`
4. Click **Run**
5. You should see "Success" for each statement

## STEP 3 — Create Storage bucket (3 min)

1. In Supabase → click **Storage** (left sidebar)
2. Click **New Bucket**
3. Name: `htd-media`
4. Toggle **Public bucket** → ON
5. Click **Save**

## STEP 4 — Get your API keys (2 min)

1. In Supabase → **Settings** → **API**
2. Copy two values:
   - **Project URL** → looks like `https://xxxxx.supabase.co`
   - **anon public key** → long string starting with `eyJ...`

## STEP 5 — Add keys to both HTML files (5 min)

Open `public/index.html` and find line:
```js
const SUPABASE_URL = 'YOUR_SUPABASE_URL';
const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
```
Replace with your actual values.

Open `admin/index.html` and do the same.

Also set your admin password in `admin/index.html`:
```js
const ADMIN_PASSWORD = 'htd2024admin'; // Change this to something secure!
```

## STEP 6 — Deploy to Vercel (10 min)

1. Go to **github.com** → Create new repository named `htd-website`
2. Upload all files (drag & drop the entire folder)
3. Go to **vercel.com** → Sign up with GitHub
4. Click **New Project** → Import `htd-website` repo
5. Click **Deploy** → wait 1 minute
6. Vercel gives you a URL like `htd-website.vercel.app`

## STEP 7 — Connect htd-vn.com (30 min)

1. In Vercel → your project → **Settings** → **Domains**
2. Add `htd-vn.com`
3. Vercel shows DNS records to add
4. Go to your domain registrar → DNS settings → add those records
5. Wait 15–60 minutes → site is live at `htd-vn.com`

## STEP 8 — Test everything

- Visit `htd-vn.com` → website loads with empty content (normal)
- Visit `htd-vn.com/admin` → login with your password
- Add first project → upload PepsiCo.jpg → Save
- Go back to `htd-vn.com` → PepsiCo project appears!

---

## How client uses Admin Panel

Share this with client:

> **URL:** `htd-vn.com/admin`
> **Password:** (whatever you set)
>
> **To add a project:**
> 1. Go to Projects → click "Add Project"
> 2. Fill in title, location, upload image
> 3. Click Save → go to website to see it live
>
> **To add a client logo:**
> 1. Go to Clients & Partners → click "Add Client"
> 2. Enter company name, upload logo (PNG preferred)
> 3. Save
>
> **To upload a certification PDF:**
> 1. Go to Certifications → click "Add Certification"
> 2. Enter name, upload PDF file
> 3. Save → PDF link appears on website

---

## Costs

| Service | Cost |
|---------|------|
| Supabase | Free (up to 500MB storage, 2GB bandwidth) |
| Vercel | Free |
| Domain htd-vn.com | ~350k VND/year (you already have) |
| **Total** | **~350k VND/year** |
