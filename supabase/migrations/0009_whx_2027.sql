-- ============================================================================
-- WHX Dubai 2027 회차 오픈 (MEDICA 2026 종료 후)
-- 실행 위치: Supabase Dashboard → SQL Editor
--
-- 일정·운영시간 출처: https://www.worldhealthexpo.com/events/healthcare/dubai
--   2027-01-25(월) 11:00–18:00 / 01-26·27 10:00–18:00 / 01-28(목) 10:00–17:00
-- 부스: N27.A58, Dubai Exhibition Centre (사용자 확인; 2026은 N27.B58)
-- 로고: logo_url 없음 → 히어로에 로고 없이 표시 (2026 로고는 날짜가 박혀 있어 쓰지 않음)
-- 담당자: 실제 선택 목록은 hosts 테이블(관리자 "담당자 관리")이 우선, 아래 hosts는 fallback
--
-- 메인 주소(/)는 "가장 가까운 예정 회차"로 이동하므로 이 행만 생기면 WHX 2027로 간다.
-- 반복 실행해도 안전.
-- ============================================================================

insert into public.editions
  (id, event_key, year, name, start_date, end_date, operating_hours,
   booth, location, city, hosts, registration_open, is_current)
values (
  'whx-2027', 'whx', 2027, 'WHX Dubai 2027', '2027-01-25', '2027-01-28',
  '{
     "2027-01-25": {"start": "11:00", "end": "18:00"},
     "2027-01-26": {"start": "10:00", "end": "18:00"},
     "2027-01-27": {"start": "10:00", "end": "18:00"},
     "2027-01-28": {"start": "10:00", "end": "17:00"}
   }'::jsonb,
  'N27.A58', 'Dubai Exhibition Centre', 'Dubai, UAE',
  '["Michael","Bruce","Anna","Walter","Haylee","Marc"]'::jsonb,
  true, true
)
on conflict (id) do nothing;

-- /whx 로 들어오면 2027로 가도록 WHX의 현재 회차를 2027 하나로
update public.editions set is_current = false where id = 'whx-2026';

-- 끝난 MEDICA 2026 예약 접수 닫기 (/medica/2026 직접 접속 시 "마감" 표시)
update public.editions set registration_open = false where id = 'medica-2026';

-- 확인용
-- select id, start_date, end_date, booth, registration_open, is_current from public.editions order by start_date;
