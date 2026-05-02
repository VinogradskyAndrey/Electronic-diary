import "../css/Header.css";
import menuIcon from "../assets/menu.svg";
import diaryLogo from "../assets/diary_icon.png";

export default function Header() {
    return (
      <header className="header">
        <div className="left">
            <div className="burgerMenu">
                <img
                    src={menuIcon}
                    alt="menu"
                    className="icon"
                />
            </div>
          
            <div className="logo">
                
                <img
                    src={diaryLogo}
                    alt="logo-image"
                    className="logo-image"
                />
                

                <div className="logo-text">
                    My Diary
                </div>
            </div>

        </div>
  
        <div className="right">
            <img
                src="/assets/avatar.png"
                alt="profile"
                className="avatar"
            />

            <div className="profile-text">
                <div className="name">Ім'я Прізвище</div>
            </div>
        </div>
      </header>
    );
}