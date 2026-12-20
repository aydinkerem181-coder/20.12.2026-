import { createClient } from '@supabase/supabase-js';

const url = typeof __SUPABASE_URL__ === 'string' ? __SUPABASE_URL__ : '';
const anonKey = typeof __SUPABASE_ANON_KEY__ === 'string' ? __SUPABASE_ANON_KEY__ : '';

window.cemeteryMapClient = url && anonKey ? createClient(url, anonKey) : null;
window.supabaseReady = Promise.resolve(window.cemeteryMapClient);
