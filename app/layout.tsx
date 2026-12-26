import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Cat in the Loop",
  description: "The Cat in the Loop web app.",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
