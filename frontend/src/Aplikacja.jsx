import { useState } from 'react'
import Logowanie from './podstrony/Logowanie'
import Rejestracja from './podstrony/Rejestracja'

function App() {
  const [ekran, ustawEkran] = useState('logowanie')

  return (
    <>
      {ekran == 'logowanie' && <Logowanie pokazRejestracje={() => ustawEkran('rejestracja')} />}
      {ekran == 'rejestracja' && <Rejestracja pokazLogowanie={() => ustawEkran('logowanie')} />}
    </>
  )
}

export default App