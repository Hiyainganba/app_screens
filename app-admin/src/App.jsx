function App() {
  return (
    <main className="min-h-screen bg-slate-950 text-slate-100">
      <header className="border-b border-slate-800 bg-slate-900">
        <div className="mx-auto max-w-6xl px-6 py-5">
          <h1 className="text-xl font-semibold">Admin Dashboard</h1>
        </div>
      </header>
      <section
        className="mx-auto max-w-6xl px-6 py-10"
        aria-label="System status"
      >
        <div className="max-w-md rounded-lg border border-slate-800 bg-slate-900 p-6">
          <p className="text-sm text-slate-400">System Status</p>
          <p className="mt-2 text-lg font-medium text-emerald-400">Ready</p>
        </div>
      </section>
    </main>
  )
}

export default App
