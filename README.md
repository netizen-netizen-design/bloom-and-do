# 🌸 Bloom & Do

A cosy to-do garden: every finished task grows a flower. Each person in the family signs in with their own email and password, and their garden is saved online and syncs across their devices.

Files:

- `index.html`: the whole app
- `config.js`: your two Supabase keys go here
- `supabase-setup.sql`: run once in Supabase to make the storage

Setup takes about 10 minutes.

## 1. Make a free Supabase project

1. Go to [supabase.com](https://supabase.com) and sign up (signing in with GitHub is easiest).
2. Click **New project**. Pick any name (e.g. `bloom-and-do`), make up a database password (you won't need it again) and pick the region closest to you. Wait a minute while it gets ready.
3. In the left menu open **SQL Editor** and click **New query**. Copy everything in `supabase-setup.sql`, paste it in and click **Run**. You should see "Success. No rows returned".

## 2. Add your keys to `config.js`

1. In Supabase, open **Project Settings → API** (also listed under **Data API** or **API Keys** in newer layouts).
2. Copy the **Project URL** into `supabaseUrl`.
3. Copy the **anon public** key into `supabaseKey`.

Both are safe to have in a public website. The `service_role` / secret key is **not** safe: never put that one in.

If the folder is on GitHub, you can edit `config.js` right on github.com: open the file, click the pencil ✏️, paste, then **Commit changes**. Vercel redeploys by itself.

## 3. Put it online with Vercel

1. Go to [vercel.com](https://vercel.com) and sign up with GitHub.
2. Click **Add New → Project**, find the `bloom-and-do` repository and click **Import**.
3. Leave all settings as they are (Framework: "Other") and click **Deploy**.
4. Copy your new address, e.g. `https://bloom-and-do.vercel.app`.

## 4. Tell Supabase your address

So invitation and password-reset emails link back to your app:

1. In Supabase open **Authentication → URL Configuration**.
2. Set **Site URL** to your Vercel address.
3. Under **Redirect URLs** click **Add URL** and add the same address.

## 5. Turn off public sign-ups

Only people you give a login to can get in. The app has no "Create account" button, and this switch stops anyone signing up another way:

1. In Supabase open **Authentication → Sign In / Providers**.
2. Switch off **Allow new users to sign up** and save.

## Giving someone a login

In Supabase open **Authentication → Users → Add user**, then either:

- **Create new user**: type their email and a password, tick **Auto Confirm User**, and tell them the password. They can sign in straight away.
- **Send invitation**: type their email. They get an email link that opens the app and asks them to choose their own password.

The first time each person signs in, Pom asks what to call them. To remove someone, delete them from the same **Users** list; their garden is deleted with them.

## Good to know

- Without keys in `config.js`, the app skips sign-in and saves on that device only.
- Free Supabase projects pause after a week with nobody using them. If that happens, sign in to Supabase and click **Restore project**.
- To remove someone, go to **Authentication → Users** in Supabase; their garden is deleted with them.
