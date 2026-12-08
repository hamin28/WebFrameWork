import { API_BASE_URL, apiRequest } from './client.js';

// 모임 등록
export function getMeetingImageUrl(imageUrl) {
  if (!imageUrl) return '';
  if (/^https?:\/\//i.test(imageUrl)) return imageUrl;
  return `${API_BASE_URL}${imageUrl.startsWith('/') ? '' : '/'}${imageUrl}`;
}

export async function createMeeting({ token, meeting, images = [] }) {
  const formData = new FormData();
  formData.append(
    'meeting',
    new Blob([JSON.stringify(meeting)], { type: 'application/json' }),
  );

  images.slice(0, 3).forEach((image) => formData.append('images', image));

  return apiRequest(
    '/api/meetings',
    {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${token}`,
      },
      body: formData,
    },
    {
      parseResponse: 'optional',
      fallbackMessage: (response) =>
        `모임 등록에 실패했습니다. (${response.status})`,
    },
  );
}

// 목록 조회
export async function getMeetings(
  token,
  { bounds, category, keyword, signal } = {},
) {
  const params = new URLSearchParams();
  if (bounds) {
    for (const key of ['south', 'north', 'west', 'east']) {
      params.set(key, String(bounds[key]));
    }
  }
  if (category && category !== '전체') params.set('category', category);
  if (keyword?.trim()) params.set('keyword', keyword.trim());

  const query = params.toString();

  // bounds가 있으면 주변 목록 API, 없으면 전체 목록 API를 호출하도록 나누기
  const path = bounds ? '/api/meetings/nearby' : '/api/meetings';

  // 현재 위치에서 검색 버튼 클릭 시 백엔드에 데이터 전달하는 코드
  return apiRequest(
    `${path}${query ? `?${query}` : ''}`,
    {
      signal,
      headers: { Authorization: `Bearer ${token}` },
    },
    {
      fallbackMessage: (response) =>
        `모임 목록을 불러오지 못했습니다. (${response.status})`,
      errorFields: [],
    },
  );
}

// 내가 만든 모임 목록
export async function getMyMeetings(token) {
  return apiRequest(
    '/api/meetings/mine',
    {
      headers: { Authorization: `Bearer ${token}` },
    },
    {
      fallbackMessage: (response) =>
        `내 모임을 불러오지 못했습니다. (${response.status})`,
      errorFields: [],
    },
  );
}

// 공유 링크로 진입한 모임 상세 정보
export async function getJoinedMeetings(token) {
  return apiRequest(
    '/api/meetings/participating',
    {
      headers: { Authorization: `Bearer ${token}` },
    },
    {
      fallbackMessage: (response) =>
        `참여 예정 모임을 불러오지 못했습니다. (${response.status})`,
      errorFields: [],
    },
  );
}

// 공유 링크로 진입한 모임 상세 정보
export async function getMeetingById(meetingId) {
  return apiRequest(
    `/api/meetings/${meetingId}`,
    {},
    {
      fallbackMessage: (response) =>
        `모임 정보를 불러오지 못했습니다. (${response.status})`,
      errorFields: [],
    },
  );
}

export async function confirmMeeting(token, meetingId, announcement) {
  return apiRequest(
    `/api/meetings/${meetingId}/confirm`,
    {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${token}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ announcement }),
    },
    {
      parseResponse: 'optional',
      fallbackMessage: (response) =>
        `모임 확정에 실패했어요. (${response.status})`,
      errorFields: ['message', 'detail'],
    },
  );
}

export async function deleteMeeting(token, meetingId) {
  return apiRequest(
    `/api/meetings/${meetingId}`,
    {
      method: 'DELETE',
      headers: { Authorization: `Bearer ${token}` },
    },
    {
      parseResponse: 'optional',
      fallbackMessage: (response) =>
        `모임 삭제에 실패했어요. (${response.status})`,
      errorFields: ['message', 'detail'],
    },
  );
}

async function requestParticipation(token, meetingId, method = 'GET') {
  return apiRequest(
    `/api/meetings/${meetingId}/participation`,
    {
      method,
      headers: { Authorization: `Bearer ${token}` },
    },
    {
      parseResponse: 'optional',
      fallbackMessage: (response) =>
        `참여 정보를 처리하지 못했습니다. (${response.status})`,
      errorFields: ['message', 'detail'],
    },
  );
}

export function getMeetingParticipation(token, meetingId) {
  return requestParticipation(token, meetingId);
}

export function joinMeeting(token, meetingId) {
  return requestParticipation(token, meetingId, 'POST');
}

export function leaveMeeting(token, meetingId) {
  return requestParticipation(token, meetingId, 'DELETE');
}
