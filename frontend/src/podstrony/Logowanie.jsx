export default function Logowanie({ pokazRejestracje }) {
  function zaloguj(e) {
    e.preventDefault()
  }

  return (
    <div className="ekran-konta d-flex align-items-center py-4">
      <div className="container">
        <div className="card shadow-sm mx-auto karta-konta">
          <div className="card-body p-4">
            <h1 className="h3 mb-1">Zaloguj się</h1>
            <p className="text-body-secondary mb-4">Wspólny budżet całego domu w jednym miejscu.</p>

            <form onSubmit={zaloguj}>
              <div className="mb-3">
                <label className="form-label">E-mail</label>
                <input type="email" name="email" className="form-control" required />
              </div>
              <div className="mb-3">
                <label className="form-label">Hasło</label>
                <input type="password" name="haslo" className="form-control" required />
              </div>

              <button type="submit" className="btn btn-primary w-100">
                Zaloguj się
              </button>
            </form>

            <p className="text-center mt-4 mb-0">
              Nie masz konta? <a href="#" onClick={pokazRejestracje}>Zarejestruj się</a>
            </p>
          </div>
        </div>
      </div>
    </div>
  )
}


