export default function Login({ switchToRegister }) {
  return (
    <div className="login-box">
      <h2>Вхід</h2>

      <form>
        <input type="email" placeholder="Пошта" required />
        <input type="password" placeholder="Пароль" required />

        <button type="submit">Увійти</button>
      </form>

      <p className="switch-text">
        Не має акаунта?
        <button
          type="button"
          className="link-btn"
          onClick={switchToRegister}
        >
          Зареєструватись
        </button>
      </p>
    </div>
  );
}