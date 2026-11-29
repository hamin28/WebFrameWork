import { apiRequest } from './client.js';

export async function getFavoriteMeetings(token) {
  return apiRequest(
    '/api/favorites',
    {
      headers: { Authorization: `Bearer ${token}` },
    },
    {
      fallbackMessage: (response) =>
        `찜 목록을 불러오지 못했습니다. (${response.status})`,
      errorFields: ['message', 'error'],
    },
  );
}

export async function addFavoriteMeeting(token, meetingId) {
  await apiRequest(
    `/api/favorites/${meetingId}`,
    {
      method: 'POST',
      headers: { Authorization: `Bearer ${token}` },
    },
    {
      parseResponse: false,
      fallbackMessage: (response) =>
        `찜 목록에 저장하지 못했습니다. (${response.status})`,
      errorFields: ['message', 'error'],
    },
  );
}

export async function removeFavoriteMeeting(token, meetingId) {
  await apiRequest(
    `/api/favorites/${meetingId}`,
    {
      method: 'DELETE',
      headers: { Authorization: `Bearer ${token}` },
    },
    {
      parseResponse: false,
      fallbackMessage: (response) =>
        `찜을 해제하지 못했습니다. (${response.status})`,
      errorFields: ['message', 'error'],
    },
  );
}
