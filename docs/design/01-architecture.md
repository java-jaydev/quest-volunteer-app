# 동네퀘스트 아키텍처

Spring Boot가 업무 규칙을 소유한다. Flutter와 Next.js는 그 API의 클라이언트다. Supabase는 쓰지 않는다.

배포, 화면 픽셀, 소셜 로그인 구현은 이 문서의 범위가 아니다.

## 도메인

시간은 `Asia/Seoul`이다. 식별자는 UUID다. 전화는 수집하지 않는다. 랭킹과 로그는 닉네임만 쓴다. 실명은 1365 인정에 동의한 사용자만, 닉네임과 따로 저장한다.

### 역할

역할은 한 컬럼으로 배타적이지 않다. 시민 기능은 모든 계정이 가진다. 기관 권한은 멤버십이다. 운영 권한은 계정 플래그다.

| 권한 | 판별 |
| --- | --- |
| 시민 | 로그인 계정. 퀘스트에 참여한다 |
| 기관 관리자 | `institution_members.memberRole = ADMIN`인 기관마다 |
| 운영자 | `users.operator = true`. 기관 가입 승인, 신고, 정지, 공지 |

한 계정이 시민이면서 여러 기관의 관리자일 수 있다. 관리 대상 기관은 요청의 `institutionId`와 멤버십으로 정한다. JWT에 기관을 하나만 넣지 않는다.

### User

| 필드 | 설명 |
| --- | --- |
| id | PK |
| nickname | 표시 이름. 랭킹에 나오는 유일한 이름 |
| operator | 플랫폼 운영자이면 true |
| birthYear | 출생 연도. 사용자가 입력한다 |
| neighborhoodId | 사용자가 고른 동네. GPS로 정하지 않는다 |
| status | `ACTIVE`, `SUSPENDED` |
| createdAt | |

14세 미만은 저장하지 않는다. 서울 기준 올해에서 `birthYear`를 뺀 값이 14 미만이면 파생된다. 그 계정이 참여하려면 `guardian_consents` 한 건이 있어야 한다.

| 동의 필드 | 설명 |
| --- | --- |
| userId | 동의 대상 계정 |
| guardianName | 동의한 사람 |
| consentedAt | 언제 |
| method | 방법. MVP는 `IN_APP` |
| recordedByUserId | 서버에 기록을 남긴 계정 |

소셜 계정은 `user_identities(userId, provider, providerUserId)`다. provider는 `KAKAO`, `APPLE`, `GOOGLE`. MVP는 인터페이스 뒤의 스텁이다.

PASS 본인확인은 `IdentityVerification` 인터페이스만 둔다. 구현은 없다.

### Institution

| 필드 | 설명 |
| --- | --- |
| id | PK |
| name | 기관명 |
| kind | `SCHOOL`, `PUBLIC`, `COMPANY` |
| neighborhoodId | 소재 동네 |
| status | `PENDING`, `ACTIVE`, `SUSPENDED` |
| approvedAt, approvedBy | 운영자가 가입을 승인한 시각과 계정 |

`PENDING` 기관은 퀘스트를 만들 수 없다.

### InstitutionMember

기관 명단이다. 한 사용자의 `ADMIN` 행은 여러 기관에 있을 수 있다.

| 필드 | 설명 |
| --- | --- |
| institutionId, userId | 복합 PK |
| memberRole | `ADMIN` 또는 `ROSTER` |
| nicknameSnapshot | 명단 표시용. 실명 아님 |

`ADMIN`이면 그 기관의 퀘스트, 명단, 승인, 내보내기를 한다. `ROSTER`는 명단 구성원이다. 명단 API는 웹만 연다. 기관 랭킹 점수는 명단이 아니라 그 기관이 승인한 참여 건수다.

### Quest

기관이 올리는 활동이다. 활동 종류는 자유 문자열이고, 화면 칩은 `산책`, `순찰`, `플로깅` 같은 값이다.

| 필드 | 설명 |
| --- | --- |
| id, institutionId | |
| title, summary, guideText | 제목, 한 줄 소개, 안내 문구 |
| activityType | |
| locationName, latitude, longitude | |
| areaMode | `RADIUS` 또는 `ROUTE` |
| radiusMeters | 반경 모드 |
| route | 경로 점 목록. 경로는 별도 `quest_route_points` |
| checkInPoints | 라벨, 좌표, 반경 미터. `quest_check_ins` |
| startsAt, endsAt | 일정 |
| expectedMinutes | 예정 시간 |
| capacity | 모집 인원 |
| requiredProof | `GPS`, `CHECK_IN`, `PHOTO` 집합 |
| maxCreditedHours | 퀘스트당 인정 시간 상한. 0 초과 8 이하 |
| status | `OPEN`, `CLOSED` |

1365로 보내는 자동 연동은 없다. 보상 필드도 없다.

### Participation

한 사용자와 한 퀘스트의 참여다. `(questId, userId)`는 유일하다.

상태 기계는 이 네 단계뿐이다. 다른 불리언으로 단계를 만들지 않는다.

```text
accepted → in_progress → submitted → approved
                                  ↘ rejected
```

| 상태 | 의미 |
| --- | --- |
| `accepted` | 참여를 수락했다. 기록은 아직 없다 |
| `in_progress` | GPS와 사진을 받는다. 일시정지는 이 상태의 `paused` 플래그다 |
| `submitted` | 사용자가 완료를 냈다. 기관 검토를 기다린다 |
| `approved` | 기관이 승인했다. 인정 시간이 확정된다. 랭킹에 센다 |
| `rejected` | 기관이 거절했다. 랭킹에 세지 않는다 |

일시정지는 상태가 아니다. `in_progress`에서만 `paused`를 켜고 끈다. 보류도 상태가 아니다. `submitted`인 참여에 메모만 남긴다.

승인 기록은 참여 행에 있다. 별도 승인 테이블은 두지 않는다. 결정은 하나고, 상태를 두 곳에 두면 어긋난다.

| 승인 필드 | 설명 |
| --- | --- |
| reviewerId | 승인한 기관 관리자 |
| reviewedAt | |
| reviewNote | 거절 사유, 또는 보류 메모. 보류여도 상태는 `submitted` |
| creditedHours | 인정 시간. 승인일 때만 값 |
| activeSeconds, distanceMeters | 제출 시점의 활동량 |
| flags | 서버가 붙인 증빙 플래그 코드 목록 |

인정 시간 계산은 서버만 한다.

1. 활동 초를 시간으로 바꾼다.
2. 퀘스트 `maxCreditedHours`로 자른다.
3. 같은 사용자의 서울 기준 그날 `approved` 합이 8시간을 넘지 않게 자른다.
4. 분 단위로 내린다.

잘린 이유는 `flags`에 `QUEST_CAP` 또는 `DAILY_CAP`으로 남긴다. 승인 자체는 막지 않는다.

### Evidence

참여가 `in_progress`일 때만 서버가 받는다.

`track_points`: 위도, 경도, `recordedAt`, 정확도 미터, 속도 m/s, `mockLocation`.

`check_ins`: 퀘스트 체크인 점 번호, 사용자 좌표, 시각, 거리, 반경 안 여부.

`photos`: 저장 키, 촬영 시각, 촬영 좌표, EXIF 시각, 파일 해시. 바이트는 DB에 넣지 않는다. `ObjectStorage`가 보관한다.

개발은 로컬 디스크, 운영은 Lightsail Object Storage(S3 호환)다. 엔드포인트, 버킷, 자격은 환경 변수다.

### Ranking

테이블이 아니다. `approved` 참여를 세는 조회다. 시간이 아니라 건수다.

| 축 | 값 |
| --- | --- |
| 기간 | 이번 주, 이번 달. 서울 달력 |
| 구간 | `INDIVIDUAL` 사용자, `NEIGHBORHOOD` 동네, `INSTITUTION` 학교·기관 |
| 표시 | 닉네임만. 상위 3명은 초록 등수. 왕관과 메달은 없다 |
| 내 순위 | 응답에 `me.rank`, `me.percentile`, `me.count` |

동네 점수는 그 동네를 고른 사용자들의 승인 건수 합이다. 기관 점수는 그 기관이 `approved`로 둔 참여만 센다. 명단 사용자가 다른 기관에서 받은 승인은 넣지 않는다.

### 운영 객체

`reports`: 신고자, 대상 종류(`USER`, `QUEST`, `PARTICIPATION`), 대상 id, 사유, `OPEN` 또는 `CLOSED`. 사진만 대상으로 한 신고는 없다.

`recognition_names`: 1365 인정에 동의한 계정만. `userId`, `realName`, `optedInAt`. 닉네임 수정과 다른 입력이다. 동의하지 않으면 행이 없다.

`notices`: 제목, 본문, `publishedAt`. 보상과 정산 테이블은 없다.

## ERD

```mermaid
erDiagram
  users ||--o{ user_identities : has
  users ||--o{ institution_members : joins
  users ||--o{ participations : joins
  users }o--|| neighborhoods : lives_in
  institutions }o--|| neighborhoods : located_in
  institutions ||--o{ institution_members : has
  institutions ||--o{ quests : publishes
  quests ||--o{ quest_route_points : has
  quests ||--o{ quest_check_ins : has
  quests ||--o{ participations : has
  participations ||--o{ track_points : records
  participations ||--o{ check_ins : records
  participations ||--o{ photos : records
  users ||--o{ guardian_consents : records
  users ||--o| recognition_names : opts_in
  users ||--o{ reports : files
  users ||--o{ notices : publishes

  users {
    uuid id PK
    string nickname
    int birth_year
    bool operator
    uuid neighborhood_id FK
    string status
  }
  institutions {
    uuid id PK
    string name
    string kind
    string status
    uuid neighborhood_id FK
  }
  institution_members {
    uuid institution_id PK
    uuid user_id PK
    string member_role
  }
  quests {
    uuid id PK
    uuid institution_id FK
    string title
    string area_mode
    numeric max_credited_hours
    string status
  }
  participations {
    uuid id PK
    uuid quest_id FK
    uuid user_id FK
    string state
    bool paused
    numeric credited_hours
    uuid reviewer_id
  }
```

## REST API

기본 경로는 `/api`. 인증은 `Authorization: Bearer` JWT다. 표시가 없는 엔드포인트는 Flutter와 웹이 같이 쓴다. `웹`은 Next.js만 호출한다.

### 인증과 나

| 메서드 | 경로 | 목적 | 호출자 |
| --- | --- | --- | --- |
| POST | `/api/auth/social` | 소셜 토큰을 우리 JWT로 바꾼다. 없으면 계정을 만든다 | 공개 |
| POST | `/api/auth/institution` | 기관 업무용 로그인. `ADMIN` 멤버십이 하나 이상이어야 한다 | 공개 |
| GET | `/api/me` | 프로필. 파생된 14세 미만 여부 포함 | 로그인 |
| PATCH | `/api/me` | 닉네임, 출생 연도, 고른 동네 | 로그인 |
| PUT | `/api/me/recognition-name` | 1365용 실명 동의 저장 또는 철회 | 로그인 |
| POST | `/api/me/guardian-consent` | 보호자 동의 기록. 누가, 언제, 방법 | 로그인 |

### 퀘스트

| 메서드 | 경로 | 목적 | 호출자 |
| --- | --- | --- | --- |
| GET | `/api/quests` | 근처의 열린 퀘스트 | `USER` |
| GET | `/api/quests/{id}` | 상세 | 로그인 |
| GET | `/api/institutions/{id}/quests` | 그 기관 퀘스트 | 그 기관 `ADMIN` |
| POST | `/api/institutions/{id}/quests` | 등록 | 그 기관 `ADMIN`, 기관 `ACTIVE` |
| PATCH | `/api/quests/{id}` | 수정 | 그 기관 관리자 |
| POST | `/api/quests/{id}/close` | 모집 마감 | 그 기관 관리자 |

### 참여와 증빙

| 메서드 | 경로 | 목적 | 호출자 |
| --- | --- | --- | --- |
| POST | `/api/quests/{id}/participations` | 수락. 상태 `accepted` | `USER` |
| POST | `/api/participations/{id}/start` | `in_progress` | 본인 |
| POST | `/api/participations/{id}/pause` | `paused` 토글 | 본인, `in_progress` |
| POST | `/api/participations/{id}/track` | 경로 점 추가와 검사 | 본인, `in_progress`이고 일시정지 아님 |
| POST | `/api/participations/{id}/check-ins` | 체크인 | 본인, `in_progress` |
| POST | `/api/participations/{id}/photos` | 사진 저장과 검사 | 본인, `in_progress` |
| POST | `/api/participations/{id}/submit` | `submitted` | 본인 |
| GET | `/api/me/participations` | 내 기록 | `USER` |

출생 연도로 14세 미만이고 보호자 동의 기록이 없으면 수락은 403이다.

### 승인과 내보내기

| 메서드 | 경로 | 목적 | 호출자 |
| --- | --- | --- | --- |
| GET | `/api/institutions/{id}/participations` | 검토 목록. 인정 시간 초안 포함 | 그 기관 `ADMIN` |
| POST | `/api/participations/{id}/approve` | 인정 시간 확정. 웹만 | 웹, 그 기관 `ADMIN` |
| POST | `/api/participations/{id}/hold` | `submitted` 유지, 메모만 | 웹, 그 기관 `ADMIN` |
| POST | `/api/participations/{id}/reject` | 거절. 웹만 | 웹, 그 기관 `ADMIN` |
| GET | `/api/institutions/{id}/exports` | 승인분 CSV 또는 Excel. 웹만 | 웹, 그 기관 `ADMIN` |

쿼리 `format=csv|xlsx`. PDF는 만들지 않는다. 실명은 `recognition_names`가 있는 행만 넣고, 나머지는 닉네임도 실명 칸에 넣지 않는다. Flutter는 인정 시간을 읽기만 한다.

### 명단. 웹

| 메서드 | 경로 | 목적 | 호출자 |
| --- | --- | --- | --- |
| GET | `/api/institutions/{id}/members` | 명단 | 웹, 그 기관 `ADMIN` |
| POST | `/api/institutions/{id}/members` | 닉네임으로 명단 추가 | 웹, 그 기관 `ADMIN` |
| DELETE | `/api/institutions/{id}/members/{userId}` | 명단 제거 | 웹, 그 기관 `ADMIN` |

### 랭킹

| 메서드 | 경로 | 목적 | 호출자 |
| --- | --- | --- | --- |
| GET | `/api/rankings` | `period=week\|month`, `segment=individual\|neighborhood\|institution` | `USER` |

### 운영. 웹

| 메서드 | 경로 | 목적 | 호출자 |
| --- | --- | --- | --- |
| POST | `/api/institutions` | 기관 가입 신청. `PENDING` | 웹, 로그인 |
| GET | `/api/operator/institutions` | 신청 목록 | 웹, `OPERATOR` |
| POST | `/api/operator/institutions/{id}/approve` | 기관을 `ACTIVE`로 | 웹, `OPERATOR` |
| POST | `/api/reports` | 신고 접수 | 로그인 |
| GET | `/api/operator/reports` | 신고 목록 | 웹, `OPERATOR` |
| POST | `/api/operator/reports/{id}/close` | 신고 닫기 | 웹, `OPERATOR` |
| POST | `/api/operator/users/{id}/suspend` | 사용자 정지 | 웹, `OPERATOR` |
| GET | `/api/notices` | 공지 목록 | 로그인 |
| POST | `/api/operator/notices` | 공지 작성 | 웹, `OPERATOR` |

## 서버 패키지

`server/` 아래 Gradle, Java 21, Spring Boot 3이다.

```text
kr.dongnequest
  participation    상태 기계와 전이. 규칙의 중심
  evidence         경로, 체크인, 사진, 플래그
  quest
  approval         인정 시간과 승인, 거절
  ranking          승인 건수 조회
  institution      기관, 명단
  operator         가입 승인, 신고, 정지, 공지
  export           CSV, Excel
  auth             JWT, SocialLogin, IdentityVerification
  storage          ObjectStorage, 로컬, S3
  config
```

`participation` 전이는 한 타입의 메서드만 호출한다. 컨트롤러는 `ADMIN` 멤버십과 `operator`를 검사하고 그 메서드를 호출한다.

`web/`은 Next.js 한 앱이다. 영역은 라우트 그룹으로 나눈다. `app/(institution)`, `app/(operator)`.

## 부정 사용 검사

서버가 점을 받을 때 플래그를 붙인다. 플래그만으로 참여를 거절하지 않는다. 최종 거절은 기관 관리자다.

| 코드 | 조건 |
| --- | --- |
| `MOCK_LOCATION` | 단말이 모의 위치라고 보고 |
| `IMPOSSIBLE_JUMP` | 구간 속도가 초속 45m를 넘거나, 짧은 시간에 수백 미터 |
| `SUSPICIOUS_SPEED` | 초속 12m를 넘고 45m 이하. 거리는 인정 |
| `POOR_ACCURACY` | 정확도 100m 초과 |
| `OUTSIDE_GEOFENCE` | 반경 퀘스트인데 반경 밖 |
| `OUTSIDE_SCHEDULE` | 일정 시작 30분 전보다 이르거나 종료 후 |
| `CHECK_IN_FAR` | 체크인 점 반경 밖 |
| `PHOTO_TIME` | EXIF 또는 촬영 시각이 참여 구간과 다름 |
| `PHOTO_PLACE` | 그 시각의 경로 점과 80m 초과 |
| `MISSING_PROOF` | 제출 시 요구 증빙이 없음 |

불가능한 도약은 거리 합계에 넣지 않는다. 점은 저장한다.

## Flutter와 API

Flutter 기관 화면은 현장용으로 얕게 둔다. 명단, 가입 승인, 신고 처리, 정지, 공지 작성은 웹이다.

| 화면 | API |
| --- | --- |
| 스플래시, 온보딩 | 없음 |
| 로그인 | `POST /api/auth/social`, 기관 링크는 `POST /api/auth/institution` |
| 홈, 상세 | `GET /api/quests`, `GET /api/quests/{id}` |
| 진행 | start, pause, track, check-ins, photos, submit |
| 내 기록 | `GET /api/me/participations` |
| 랭킹 | `GET /api/rankings`. 헤더의 지키미는 앱 에셋 |
| 기관 현장 화면 | 퀘스트 조회와 인정 시간 읽기. 확정은 웹 |

## 웹 페이지

한 Next.js 앱이다.

기관 관리. MVP의 본체.

| 경로 | 하는 일 |
| --- | --- |
| `/institution/quests` | 퀘스트 목록 |
| `/institution/quests/new` | 등록 |
| `/institution/quests/[id]` | 수정, 마감 |
| `/institution/reviews` | 증빙 목록 |
| `/institution/reviews/[id]` | 경로와 사진을 보고 승인, 보류 메모, 또는 거절. 인정 시간 확정 |
| `/institution/roster` | 명단 |
| `/institution/exports` | 승인분 CSV, Excel |

운영. 최소.

| 경로 | 하는 일 |
| --- | --- |
| `/operator/institutions` | 기관 가입 승인 |
| `/operator/reports` | 신고 |
| `/operator/users` | 정지 |
| `/operator/notices` | 공지 |

`/login`은 공통이다. 보상과 정산 페이지는 만들지 않는다.

## Decisions (2026-11-28)

1. 한 계정은 시민이면서 기관 관리자일 수 있다. 역할 컬럼은 없고, 기관 권한은 `ADMIN` 멤버십이다.
2. 한 관리자는 여러 기관을 맡는다. 기관마다 멤버십 행이 있다.
3. 보류는 `submitted`에 메모만 남긴다. 상태는 추가하지 않는다.
4. 출생 연도를 받고 14세 미만은 그 값에서 계산한다. 보호자 동의는 누가, 언제, 방법으로 서버에 남긴다.
5. 동네는 사용자가 고른다.
6. 기관 랭킹은 그 기관이 승인한 참여만 센다.
7. 실명은 1365 인정에 동의한 사람만, 닉네임과 따로 받는다. 내보내기의 실명 칸은 그 사용자만 채운다.
8. MVP 내보내기는 CSV와 Excel이다. PDF는 없다.
9. Flutter는 인정 시간을 읽기만 한다. 확정은 웹이다.
10. 사진만 대상으로 한 신고는 없다.
