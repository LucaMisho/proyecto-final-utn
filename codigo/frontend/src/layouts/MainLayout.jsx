import { useEffect, useRef, useState } from "react";
import { Outlet, useLocation } from "react-router-dom";
import Header from "./Header";
import Footer from "./Footer";

export default function MainLayout() {
  const { pathname, hash } = useLocation();
  const [anuncio, setAnuncio] = useState("");
  const primeraVez = useRef(true);

  useEffect(() => {
    if (hash) {
      const destino = document.querySelector(hash);
      if (destino) {
        destino.scrollIntoView();
        return;
      }
    }
    window.scrollTo({ top: 0, left: 0, behavior: "instant" });
  }, [pathname, hash]);

  // Al cambiar de página se lee el título nuevo para quienes usan lector de pantalla
  useEffect(() => {
    if (primeraVez.current) {
      primeraVez.current = false;
      return undefined;
    }

    const espera = setTimeout(() => setAnuncio(document.title), 300);
    return () => clearTimeout(espera);
  }, [pathname]);

  function saltarAlContenido(e) {
    e.preventDefault();
    const contenido = document.getElementById("contenido");
    contenido?.focus();
    contenido?.scrollIntoView();
  }

  return (
    <>
      <a href="#contenido" className="saltar-contenido" onClick={saltarAlContenido}>
        Saltar al contenido
      </a>
      <Header />
      <main id="contenido" tabIndex={-1}>
        <Outlet />
      </main>
      <Footer />
      <div className="sr-only" role="status" aria-live="polite">
        {anuncio}
      </div>
    </>
  );
}
