import { useState, useEffect } from "react";
function TestPolaczenia() {
    const [wiadomosc, setWiadomosc] = useState("");
    useEffect(() => {
        fetch("http://localhost/Budzet-domowy/backend/test.php")
            .then(response => {
                if (!response.ok) {
                    throw new Error("Blad");
                }
                return response.json();
            })
            .then(data => {
                setWiadomosc(data.wiadomosc);
            })
            .catch(() => {
                setWiadomosc("ni wyszlo");
            });

    }, []);

    return (<div>
        <p>{wiadomosc}</p>
    </div>)
}
export default TestPolaczenia;