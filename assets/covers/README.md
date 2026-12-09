# BOOK SP 연습용 쇼핑몰

## 파일 구성
- `index.html`: 쇼핑몰 화면
- `schema.sql`: Supabase 테이블, RLS 정책, 예시 상품
- `assets/covers/`: 직접 제작한 임시 책 표지 SVG 6개

## 시작하기
1. Supabase 프로젝트의 SQL Editor에 `schema.sql` 전체를 붙여 넣어 실행합니다.
2. `index.html`의 `SUPABASE_URL`, `SUPABASE_KEY` 두 값을 본인의 프로젝트 URL과 Publishable 또는 anon 공개 키로 바꿉니다.
3. `index.html`, `schema.sql`, `assets` 폴더를 GitHub 저장소에 올립니다.
4. GitHub 저장소 Settings > Pages에서 main 브랜치와 /(root)를 선택해 공개합니다.

## 주의
- 이 프로젝트는 연습용이며 실제 결제 기능이 없습니다.
- `SUPABASE_KEY`에는 Publishable 또는 anon 공개 키만 사용하세요. secret/service_role 키는 절대 넣지 마세요.
- 주문 테이블은 INSERT만 허용하며 주문 행을 다시 읽지 않습니다.
- 현재 6개 표지는 정식 출판사 표지가 아닌 자체 제작 임시 이미지입니다.
- 상품명, 순위, 판매가, 표지 주소는 실제 판매 자료를 확인한 뒤 갱신하세요.
- 브라우저에서 보내는 가격은 신뢰할 수 없으므로 실제 상용 판매에는 서버 측 가격 검증과 주문 검증이 필요합니다.
