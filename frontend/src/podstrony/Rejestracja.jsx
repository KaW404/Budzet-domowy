export default function Rejestracja({ pokazLogowanie }) {
  function zarejestruj(e) {
    e.preventDefault()
  }

  return (
    <div className="ekran-konta d-flex align-items-center py-4">
      <div className="container">
        <div className="card shadow-sm mx-auto karta-konta">
          <div className="card-body p-4">
            <h1 className="h3 mb-1">Załóż konto</h1>
            <p className="text-body-secondary mb-4">
              Prowadź budżet sam albo dołącz do domowników kodem zaproszenia.
            </p>

            <form onSubmit={zarejestruj}>
              <div className="mb-3">
                <label className="form-label">Imię</label>
                <input name="imie" className="form-control" required />
              </div>
              <div className="mb-3">
                <label className="form-label">E-mail</label>
                <input type="email" name="email" className="form-control" required />
              </div>
              <div className="mb-3">
                <label className="form-label">Hasło</label>
                <input type="password" name="haslo" className="form-control" required />
                <div className="form-text">Co najmniej 8 znaków.</div>
              </div>
              <div className="mb-3">
                <label className="form-label">Powtórz hasło</label>
                <input type="password" name="powtorz" className="form-control" required />
              </div>
              <div className="mb-3">
                <label className="form-label">Kod zaproszenia od domownika</label>
                <input name="kodZaproszenia" className="form-control" placeholder="np. K7P-92X" />
                <div className="form-text">Zostaw puste, jeśli zakładasz własny budżet.</div>
              </div>

              <button type="submit" className="btn btn-primary w-100">
                Załóż konto
              </button>
            </form>

            <p className="text-center mt-4 mb-0">
              Masz już konto? <a href="#" onClick={pokazLogowanie}>Zaloguj się</a>
            </p>
          </div>
        </div>
      </div>
    </div>
  )
}
