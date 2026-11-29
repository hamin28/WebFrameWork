import { apiRequest } from './client.js';

// 마이페이지 프로필 불러오기
export async function getMyProfile(token) {
  return apiRequest(
    '/api/members/me',
    {
      headers: { Authorization: `Bearer ${token}` },
    },
    {
      fallbackMessage: (response) =>
        `회원 정보를 불러오지 못했습니다. (${response.status})`,
      errorFields: ['message', 'error'],
    },
  );
}

export async function updateMyProfile(token, profile) {
  return apiRequest(
    '/api/members/me',
    {
      method: 'PATCH',
      headers: {
        Authorization: `Bearer ${token}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        name: profile.name,
        address: profile.address,
        addressDetail: profile.addressDetail,
        introduction: profile.introduction,
        mapLocationAddress: profile.mapLocationAddress,
        locationLatitude: profile.locationLatitude,
        locationLongitude: profile.locationLongitude,
      }),
    },
    {
      fallbackMessage: (response) =>
        `프로필을 저장하지 못했습니다. (${response.status})`,
      errorFields: ['message', 'error'],
    },
  );
}
