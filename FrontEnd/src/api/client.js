export const API_BASE_URL =
  import.meta.env.VITE_API_BASE_URL || 'http://localhost:8080';

export async function apiRequest(
  path,
  options = {},
  {
    fallbackMessage = `요청을 처리하지 못했습니다.`,
    errorFields = ['message', 'error', 'detail'],
    parseResponse = true,
  } = {},
) {
  const response = await fetch(`${API_BASE_URL}${path}`, options);

  if (!response.ok) {
    const body = await response.json().catch(() => null);
    const detail = errorFields.map((field) => body?.[field]).find(Boolean);
    const fallback =
      typeof fallbackMessage === 'function'
        ? fallbackMessage(response)
        : fallbackMessage;
    throw new Error(detail || fallback);
  }

  if (parseResponse === 'optional') return response.json().catch(() => null);
  return parseResponse ? response.json() : undefined;
}
