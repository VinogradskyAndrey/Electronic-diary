export default function Register({ switchToLogin }) {
  return (
    <div className="register-box">
      <h2>Реєстрація</h2>

      <form>
        <input type="text" placeholder="ПІБ" required />
        <input type="text" placeholder="Логін" required />
        <input type="email" placeholder="Пошта" required />
        <input type="tel" placeholder="Номер телефону" required />

        <label>Гендер:</label>
        <select required>
          <option value="">Оберіть</option>
          <option value="male">Чоловік</option>
          <option value="female">Жінка</option>
          <option value="other">Інше</option>
        </select>

        <label>Дата народження:</label>
        <input type="date" required />

        <input type="password" placeholder="Пароль" required />
        <input type="password" placeholder="Повторіть пароль" required />

        <button type="submit">Зареєструватись</button>
      </form>

      <p className="switch-text">
        Є акаунт?
        <button
          type="button"
          className="link-btn"
          onClick={switchToLogin}
        >
          Увійти
        </button>
      </p>
    </div>
  );
}