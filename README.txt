e TV — PURPLE STREAMING WEBSITE
================================

Files:
- index.html: redesigned e TV streaming interface inspired by your reference screenshot.
- supabase_setup.sql: Supabase database and row-level security policies.
- README.txt: these instructions.

The website currently has an empty channel list until you add authorised channel feeds. Movie and series sections are visual placeholders; they do not contain playable copyrighted content.

SUPABASE SETUP
1. Create a NEW project at https://supabase.com. Do not reuse the eWATCH project.
2. Open SQL Editor and run all of supabase_setup.sql.
3. In Authentication > Users, create an admin email/password account.
4. Copy that user's UUID and run:
   insert into public.profiles(id,is_admin) values('YOUR_AUTH_USER_UUID',true)
   on conflict(id) do update set is_admin=true;
5. Open Project Settings > API. Copy the Project URL and anon/public key.
6. In index.html, replace the empty values:
   const SUPABASE_URL="";
   const SUPABASE_ANON_KEY="";
   Use the anon/public key only. Never put the service_role/secret key in a browser file.

DEPLOY WITH VERCEL
1. Upload index.html to a new GitHub repository named etv-website.
2. Import the repository at https://vercel.com and deploy.
3. Use the free vercel.app address initially; connect a domain later if desired.

ADD CHANNELS
1. Open the deployed website and choose Admin.
2. Sign in with the admin account.
3. Add a channel name, category, and a stream URL you own or are licensed to distribute.
4. Use HLS .m3u8 or MP4 streams that permit browser playback and embedding.

IMPORTANT
- No live channels, films, or series are preloaded. Only add material you own or have permission to broadcast.
- Some stream providers restrict embedding or require CORS configuration.
- Vercel/Supabase free plans have limits. Video bandwidth and licensed feeds may cost money as usage grows.
- Never publish Supabase service_role keys or user passwords.
