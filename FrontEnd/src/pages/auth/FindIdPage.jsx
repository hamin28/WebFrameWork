// src/pages/auth/FindIdPage.jsx — 아이디 찾기 폼과 이름·전화번호 입력 검증

import { useState } from 'react';
import { FiArrowLeft, FiUser } from 'react-icons/fi';
import BrandHomeButton from '../../components/layout/BrandHomeButton.jsx';
import './Auth.css';
import './AccountRecovery.css';

export default function FindIdPage({ onBack, onHome }) {
  const [message, setMessage] = useState('');

  function handleSubmit(event) {
    event.preventDefault();
    const form = event.currentTarget;
    const data = new FormData(form);

    if (!data.get('name').trim()) {
      setMessage('가입 시 등록한 이름을 입력해 주세요.');
      form.elements.namedItem('name').focus();
      return;
    }

    const phone = data.get('phone').replace(/[\s-]/g, '');
    if (!/^0\d{8,10}$/.test(phone)) {
      setMessage('전화번호를 확인해 주세요.');
      form.elements.namedItem('phone').focus();
      return;
    }

    setMessage('아이디 조회 기능은 준비 중입니다.');
  }

  return (
    <main className="login-page recovery-page">
      <BrandHomeButton onClick={onHome} />
      <section
        className="login-phone find-id-phone"
        aria-labelledby="find-id-title">
        <header className="find-id-header">

          {/* 기존 화면으로 돌아가는 버튼 */}
          <button
            className="find-id-back"
            type="button"
            onClick={onBack}
            aria-label="로그인 화면으로 돌아가기">
            {/* 왼쪽 화살표 버튼 */}
            <FiArrowLeft aria-hidden="true" />
            이전으로
          </button>

        </header>
        <div className="find-id-content">
          <div className="find-id-intro">
            <div className="find-id-icon" aria-hidden="true">
              <FiUser aria-hidden="true" />
            </div>
            <p>
              가입 시 등록한 이름과 전화번호를
              <br />
              입력하면 아이디를 확인할 수 있습니다.
            </p>
          </div>
          <form onSubmit={handleSubmit} onChange={() => setMessage('')}>
            <div className="find-id-fields">
              <label className="find-id-field">
                <span>
                  이름{' '}
                  <span className="find-id-required" aria-hidden="true">
                    *
                  </span>
                </span>
                <input
                  name="name"
                  autoComplete="name"
                  placeholder="가입 시 등록한 이름을 입력하세요"
                  required
                />
              </label>
              <label className="find-id-field">
                <span>
                  전화번호{' '}
                  <span className="find-id-required" aria-hidden="true">
                    *
                  </span>
                </span>
                <input
                  name="phone"
                  type="tel"
                  autoComplete="tel"
                  placeholder="010-0000-0000"
                  required
                />
              </label>
            </div>
            <button className="login-submit find-id-submit" type="submit">
              아이디 찾기
            </button>
            <p className="login-message" role="status">
              {message}
            </p>
          </form>
        </div>

      </section>
    </main>
  );
}
