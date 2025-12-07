# ERP Backend Deployment Guide

This guide details how to deploy the ERP Node.js backend to **Vercel** and set up a **MySQL database** on a cloud provider.

## Prerequisites
- A GitHub account.
- A Vercel account (linked to GitHub).
- A Cloud MySQL provider account (Recommended: **Aiven** or **Railway** for free/easy tiers).

---

## Part 1: Database Setup (MySQL)

Since Vercel is a frontend/serverless platform, it does not host MySQL databases. We need a 3rd party provider.

### Option A: Using Aiven (Free Tier available)
1.  Go to [Aiven Console](https://console.aiven.io/signup) and sign up.
2.  Click **Create Service**.
3.  Select **MySQL**.
4.  Choose the **Free Plan** (if available) or the smallest plan.
5.  Select a cloud region (e.g., AWS/Google Cloud).
6.  Click **Create Service**.
7.  Wait for the service to start (Status: *Running*).
8.  Copy the **Service URI** (looks like `mysql://user:password@host:port/defaultdb?ssl-mode=REQUIRED`).

### Option B: Using Railway
1.  Go to [Railway.app](https://railway.app/) and login with GitHub.
2.  Click **New Project** -> **Provision MySQL**.
3.  Click on the newly created MySQL service card.
4.  Go to the **Variables** or **Connect** tab.
5.  Copy the **MYSQL_URL** or the individual connection details (Host, User, Password, Database).

### Step 2: Import the Schema
You need to run the SQL commands from `db/schema.sql` to create your tables.

1.  Connect to your database using a local tool (like **MySQL Workbench**, **DBeaver**, or generic CLI).
    *   *Host*: copied from provider
    *   *Port*: copied from provider (usually varies, Aiven uses ~10000+, Railway varies)
    *   *User*: copied from provider
    *   *Password*: copied from provider
2.  Open the file `db/schema.sql` from this project.
3.  Run the entire script in your SQL client.
4.  Verify tables are created (you should see tables like `users`, `departments`, `faculty_profiles`, etc.).

---

## Part 2: Deploy to Vercel

### Step 1: Push to GitHub
Make sure your latest code (including `vercel.json` and `api/index.js`) is pushed to a GitHub repository.

### Step 2: Import Project in Vercel
1.  Go to [Vercel Dashboard](https://vercel.com/dashboard).
2.  Click **Add New...** -> **Project**.
3.  Select your `erp_back` repository and click **Import**.

### Step 3: Configure Environment Variables
In the "Configure Project" screen, look for **Environment Variables**. You need to add the database credentials you got in Part 1.

Add the following variables (match the names used in `src/config/db.js`):

| KEY | VALUE (Example) |
| :--- | :--- |
| `DB_HOST` | `mysql-service-xyz.aivencloud.com` |
| `DB_USER` | `avnadmin` |
| `DB_PASS` | `secure-password-here` |
| `DB_NAME` | `defaultdb` (or whatever your DB name is) |
| `DB_PORT` | `12345` |
| `PORT` | `3000` (Optional, Vercel handles this mostly, but good to have) |

**Note on SSL**: Some providers (like Aiven) require SSL. The `mysql2` driver generally handles basic SSL handshakes, but if you face connection errors, you might need to append `?ssl={"rejectUnauthorized":true}` to a connection string or configure the pool for SSL.
*For now, try the standard variables first.*

### Step 4: Deploy
1.  Click **Deploy**.
2.  Wait for the build to complete.
3.  Once finished, you will get a Production URL (e.g., `https://erp-back.vercel.app`).

---

## Part 3: Verification
1.  Open your browser to `https://<YOUR-APP-URL>/`.
    *   You should see: `{"message": "ERP Backend API is running"}`.
2.  Test an API endpoint (if you have data):
    *   `GET https://<YOUR-APP-URL>/api/courses`

## Troubleshooting
- **500 Server Error**: Check **Logs** -> **Functions** tab in Vercel. It usually means Database connection failed.
- **Database Connection Error**: Double-check `DB_HOST`, `DB_PORT`, and `DB_PASS`. Ensure the database allows external connections (most cloud DBs do by default).
