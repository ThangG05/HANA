import type { NextConfig } from "next";

// Cùng một Supabase project với backend. Ưu tiên biến gốc để tránh
// NEXT_PUBLIC_* cũ trỏ sang project khác khi đăng nhập.
// Chỉ đưa anon key công khai vào bundle; tuyệt đối không đưa service_role.
const nextConfig: NextConfig = {
  env: {
    NEXT_PUBLIC_SUPABASE_URL: process.env.SUPABASE_URL ?? process.env.NEXT_PUBLIC_SUPABASE_URL ?? "",
    NEXT_PUBLIC_SUPABASE_ANON_KEY: process.env.SUPABASE_ANON_KEY ?? process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY ?? "",
  },
};

export default nextConfig;
