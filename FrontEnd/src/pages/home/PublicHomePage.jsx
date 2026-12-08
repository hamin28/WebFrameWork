import { FiArrowUpRight, FiMapPin } from 'react-icons/fi';
import { flushSync } from 'react-dom';
import BrandHomeButton from '../../components/layout/BrandHomeButton.jsx';
import './PublicHomePage.css';
import moijaHero from '../../assets/moija-hero.png';
import PublicAuthPanel from '../auth/PublicAuthPanel.jsx';

const SAMPLE_MEETINGS = [
  {
    category: '카페',
    title: '주말에 새로 생긴 카페 같이 가요',
    place: '성수동 · 4명 모집',
    tone: 'peach',
  },
  {
    category: '운동',
    title: '퇴근 후 한강 러닝 크루',
    place: '뚝섬한강공원 · 3명 모집',
    tone: 'green',
  },
  {
    category: '전시',
    title: '사진전 보고 감상 나눠요',
    place: '서울숲 갤러리아포레 · 2명 모집',
    tone: 'yellow',
  },
];

function MoijaIllustration() {
  return (
    <img
      className="hero-illustration"
      src={moijaHero}
      alt="모임 카드가 보이는 휴대전화 주위로 두 사람이 다가오는 모습"
    />
  );
}

export default function PublicHomePage({
  isLoggedIn = false,
  userName = '',
  onLogin,
  onSignup,
  authMode,
  onCloseAuth,
  onAuthModeChange,
  onFindId,
  onFindPassword,
  onLoginSuccess,
  onHome,
  onProfile,
  onExplore,
  onCreate,
}) {
  const transitionAuth = (change) => {
    if (document.startViewTransition) {
      document.startViewTransition(() => flushSync(change));
    } else {
      change();
    }
  };

  const closeAuth = () => transitionAuth(onCloseAuth);

  return (
    <main className="public-home" id="top">
      <header className="site-header">
        <BrandHomeButton className="site-logo" onClick={onHome} />
        <div className="site-header-actions">
          {isLoggedIn ? (
            <button
              className="site-profile"
              onClick={onProfile}
              aria-label={`${userName || '내'} 프로필`}
              title="마이페이지">
              {userName?.slice(0, 1) || '내'}
            </button>
          ) : (
            <>
              <button
                className="site-login"
                onClick={() => transitionAuth(onLogin)}>
                로그인
              </button>
              <button
                className="site-signup"
                onClick={() => transitionAuth(onSignup)}>
                시작하기
              </button>
            </>
          )}
        </div>
      </header>

      <section
        className={`public-hero${authMode ? ' public-hero-auth' : ''}`}
        aria-labelledby="hero-heading">
        <div className="hero-visual">
          <MoijaIllustration />
        </div>
        {authMode && (
          <PublicAuthPanel
            mode={authMode}
            onClose={closeAuth}
            onModeChange={onAuthModeChange}
            onFindId={onFindId}
            onFindPassword={onFindPassword}
            onLoginSuccess={onLoginSuccess}
          />
        )}
        <div className="hero-copy">
          <p className="hero-eyebrow">
            <span className="hero-eyebrow-dot" aria-hidden="true" />
            취향이 맞는 사람들의 번개 모임
          </p>
          <h1 id="hero-heading">
            <span className="hero-title-desktop">
              좋아하는 게 같으면,
              <br />
              만남은 <em>더 쉬우니까.</em>
            </span>
            <span className="hero-title-mobile">
              좋아하는 사람과
              <br />
              <em>가볍게 모여요.</em>
            </span>
          </h1>
          <p className="hero-description">
            같이 해보고 싶던 취미부터 오늘 가능한 번개까지.
            <br className="desktop-break" /> 모이자에서 취향 맞는 사람들과
            가볍게 만나요.
          </p>
        </div>
      </section>

      <section
        className="public-meetings"
        id="meetings"
        aria-labelledby="meetings-heading">
        {/* <div className="section-heading" id="interests">
          <div>
            <span className="section-kicker">TODAY'S PICK</span>
            <h2 id="meetings-heading">지금 함께할 모임</h2>
            <p>당신의 관심사와 가까운 모임을 찾아보세요.</p>
          </div>
          <button onClick={onExplore}>
            전체 보기 <FiArrowUpRight />
          </button>
        </div>
        <div className="public-meeting-grid">
          {SAMPLE_MEETINGS.map((meeting) => (
            <button
              key={meeting.title}
              className="public-meeting-card"
              onClick={onExplore}>
              <span className={`meeting-art ${meeting.tone}`}>
                <span>{meeting.category}</span>
                <FiArrowUpRight />
              </span>
              <span className="meeting-card-title">{meeting.title}</span>
              <span className="meeting-card-place">
                <FiMapPin />
                {meeting.place}
              </span>
            </button>
          ))}
        </div> */}
      </section>
      {/* <footer className="public-footer">
        <span>모이자</span>
        <span>취향이 맞는 사람들의 번개 모임</span>
      </footer> */}
    </main>
  );
}
