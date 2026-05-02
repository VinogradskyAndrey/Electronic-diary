import { useState } from "react";
import Login from "../components/Login";
import Register from "../components/Register";
import "../css/EnterRegister.css";

export default function EnterRegister() {
  const [isLogin, setIsLogin] = useState(true);

  return (
    <div className="container">
      {isLogin ? (
        <Login switchToRegister={() => setIsLogin(false)} />
      ) : (
        <Register switchToLogin={() => setIsLogin(true)} />
      )}
    </div>
  );
}