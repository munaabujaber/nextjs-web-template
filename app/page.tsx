export default function Home() {
  return (
    <main className="grid min-h-svh place-items-center bg-slate-50 px-6 text-center">
      <div>
        <h1 className="text-4xl font-semibold tracking-tight text-balance text-slate-950 sm:text-6xl">
          Next.js Web Template
        </h1>
        <p className="mt-5 text-slate-600 sm:text-lg">
          Edit{" "}
          <code className="rounded bg-indigo-100 px-1.5 py-0.5 text-indigo-900">app/page.tsx</code>{" "}
          to get started.
        </p>
      </div>
    </main>
  );
}
