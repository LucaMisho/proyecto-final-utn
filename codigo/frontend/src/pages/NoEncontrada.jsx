import { Link } from "react-router-dom";
import useTitulo from "../hooks/useTitulo";
import "../styles/NoEncontrada.css";

export default function NoEncontrada() {
  useTitulo("Página no encontrada");

  return (
    <section className="no-encontrada">
      <p className="no-encontrada-codigo" aria-hidden="true">404</p>
      <h1>No encontramos esta página</h1>
      <p>
        Puede que el enlace esté mal escrito o que la página ya no exista.
      </p>
      <div className="no-encontrada-acciones">
        <Link to="/" className="no-encontrada-boton">
          Volver al inicio
        </Link>
        <Link to="/talleres" className="no-encontrada-enlace">
          Ver los talleres
        </Link>
      </div>
    </section>
  );
}
