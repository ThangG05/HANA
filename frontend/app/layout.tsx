import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Hana Premium CRM",
  description: "Quản lý hành trình khách hàng Hana Premium",
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="vi">
      <head>
        <link rel="icon" type="image/svg+xml" href="/favicon.svg" />
      </head>
      <body>{children}</body>
    </html>
  );
}
