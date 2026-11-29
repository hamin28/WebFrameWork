# 모이자

지도에서 모임을 찾고 참여할 수 있는 웹프레임워크 팀 프로젝트입니다. 회원가입과 로그인 후 모임 및 관심 목록 기능을 이용할 수 있습니다.

## 1. 실행 전 준비

Windows에서 VS Code, IntelliJ IDEA, MySQL Workbench가 설치되어 있다고 가정합니다. Workbench 외에 **MySQL Server도 설치하고 실행**해야 합니다. 처음 의존성을 설치할 때 인터넷 연결이 필요합니다.

| 항목 | 이 프로젝트에서 확인한 요구사항 |
| --- | --- |
| Java | JDK 17 (`BackEnd/build.gradle`) |
| Gradle | Gradle Wrapper 9.7.1 포함. 별도 설치 불필요 |
| Spring Boot | 4.2.0-M2 |
| Node.js / npm | Node.js 22.13 이상인 22.x 또는 24 이상과 npm. 실제 개발·검증 버전은 미확인 |
| 프런트엔드 | React 19, Vite 8 |
| MySQL Server | SQL 덤프를 만든 서버: 8.0.46. 동일 버전 사용 권장 |
| VS Code, IntelliJ IDEA, MySQL Workbench | 정확한 개발 및 테스트 버전 미확인. IntelliJ에서 Gradle 및 JDK 17 사용 필요 |

PowerShell에서 `java -version`, `node -v`, `npm -v`로 설치 여부를 확인합니다. Java를 찾지 못하면 JDK 17 설치와 `JAVA_HOME`, `Path` 설정을 확인하고 터미널을 다시 엽니다. IDE에서 실행한다면 IntelliJ의 Gradle JVM도 JDK 17로 선택합니다.

## 2. 압축 해제 및 폴더 구조

`WebFrameWork.zip`을 압축 해제하고 아래 파일이 있는 `WebFrameWork` 폴더를 프로젝트 최상위 폴더로 사용합니다.

```text
WebFrameWork/
├─ README.md
├─ Dump20261129.sql              # 데이터베이스 덤프
├─ BackEnd/
│  ├─ build.gradle
│  ├─ gradlew.bat
│  ├─ src/main/resources/application.yaml
│  └─ uploads/meetings/          # 기존 모임 이미지
└─ FrontEnd/
   ├─ package.json
   ├─ package-lock.json
   ├─ index.html                 # Kakao Maps SDK 설정
   └─ src/
```

IntelliJ에서는 `BackEnd`를 Gradle 프로젝트로 열고, VS Code에서는 `FrontEnd`를 엽니다. 아래 명령은 각 폴더를 작업 디렉터리로 하여 PowerShell에서 실행합니다.

## 3. MySQL 데이터 가져오기

1. MySQL Server를 실행하고 Workbench에서 로컬 서버에 접속합니다. 접속할 때 표시되는 호스트, 포트, 계정과 비밀번호를 확인합니다.
2. Workbench에서 **Server → Data Import**를 선택합니다.
3. **Import from Self-Contained File**을 선택하고 최상위 폴더의 `Dump20261129.sql`을 지정한 뒤 **Start Import**를 실행합니다. 데이터베이스 생성 및 테이블 생성 권한이 필요합니다.
4. SQL에는 `CREATE DATABASE IF NOT EXISTS myproject`와 `USE myproject`가 포함되어 있습니다. 가져온 후 Schemas를 새로고침하여 `myproject`의 `member`, `meeting`, `meeting_images`, `meeting_participants`, `favorites` 테이블을 확인합니다.

**주의:** 이 SQL에는 기존 테이블을 삭제하고 다시 만드는 명령이 포함되어 있습니다. 이미 `myproject` 데이터베이스가 있다면 데이터를 백업하거나 별도의 MySQL 환경에서 실행하세요. 가져오기 오류가 나면 Workbench의 로그와 서버 버전, 계정 권한을 확인합니다.

## 4. 백엔드 DB 설정

`BackEnd/src/main/resources/application.yaml`을 열어 `spring.datasource`의 세 항목을 본인 PC의 MySQL 설정에 맞춥니다.

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3307/myproject
    username: 본인의_MySQL_계정
    password: 본인의_MySQL_비밀번호
```

압축 파일의 주소는 `localhost:3307/myproject`입니다. MySQL 서버가 3306 등 다른 포트에서 실행 중이면 URL의 포트를 바꾸세요. 나머지 기존 설정은 유지합니다. 비밀번호가 들어 있는 설정 파일을 공개 저장소에 올리거나 README에 적지 마세요.

## 5. Kakao 지도 설정

`FrontEnd/index.html`의 Kakao Maps SDK 주소에서 `appkey=` 뒤에 **Kakao JavaScript 키**를 사용합니다. 현재 파일에는 키가 직접 들어 있습니다. 지도가 표시되지 않으면 Kakao Developers에서 해당 앱의 지도 사용 설정과 웹 플랫폼 도메인에 실제 접속 주소 `http://localhost:5174`가 등록되어 있는지 확인합니다. 키를 교체할 때는 SDK 주소의 `appkey` 값만 변경하고 `libraries=services,clusterer&autoload=false`는 유지합니다.

이 프로젝트는 프런트엔드에서 키를 읽으므로 브라우저에 노출됩니다. 제출 전 해당 키의 공개·도메인 제한 설정을 확인하고, 비밀 키나 다른 계정의 자격 증명은 포함하지 마세요. Kakao 앱에 대한 접근 권한이나 키가 없다면 제출자에게 별도로 문의하세요.

## 6. 백엔드 실행

PowerShell에서 `BackEnd` 폴더로 이동한 뒤 실행합니다.

```powershell
cd .\BackEnd
.\gradlew.bat bootRun
```

위 `cd` 명령은 프로젝트 최상위 폴더에서 실행합니다. 최초 실행 시 Wrapper와 라이브러리를 다운로드합니다. 서버 포트는 별도 지정이 없어 기본값 **8080**입니다. 실행 중인 터미널은 열어 둡니다.

IntelliJ에서 실행할 경우 `com.example.demo.DemoApplication`을 실행할 수 있습니다. 이때 실행 구성의 **Working directory를 `BackEnd` 폴더**로 지정하세요. 이미지 폴더가 상대 경로로 지정되어 있기 때문입니다.

## 7. 프런트엔드 실행

새 PowerShell 창을 열고 프로젝트 최상위 폴더에서 실행합니다.

```powershell
cd .\FrontEnd
npm install
npm run dev
```

브라우저에서 **http://localhost:5174**에 접속합니다. `npm install`은 `package.json`에 기록된 패키지를 설치하며, 지도 등의 아이콘에 사용하는 `lucide-react`도 함께 설치합니다. 별도로 설치해야 한다면 `FrontEnd` 폴더에서 `npm install lucide-react`를 실행하세요. 백엔드는 기본적으로 `http://localhost:8080`을 사용합니다. 다른 백엔드 주소를 사용해야 한다면 프런트엔드의 `VITE_API_BASE_URL` 환경 변수를 설정한 뒤 개발 서버를 다시 시작하세요.

종료할 때는 각 터미널에서 `Ctrl+C`를 누릅니다.

## 8. 이미지 및 테스트 계정

기존 모임 이미지는 `BackEnd/uploads/meetings`에 들어 있습니다. 이 폴더 구조와 파일명을 유지하고 백엔드를 `BackEnd`에서 실행하세요. 이미지는 `/uploads/meetings/파일명`으로 제공되며, 새 이미지를 저장하려면 해당 폴더에 쓰기 권한이 필요합니다.

SQL에 회원 데이터는 포함되어 있으나 공유 가능한 테스트 계정과 비밀번호는 확인되지 않았습니다. 로그인 화면의 회원가입 기능으로 새 계정을 만들거나 제출자에게 테스트 계정을 별도로 문의하세요. 비밀번호는 이 README에 기재하지 않습니다.

## 9. 문제 해결

| 증상 | 확인 사항 |
| --- | --- |
| DB 연결 오류 | MySQL Server 실행 여부와 `application.yaml`의 포트, DB 이름, 계정 및 비밀번호 확인 |
| 테이블이 없다는 오류 | SQL import의 성공 여부와 `myproject` 스키마 확인 |
| Gradle 실행 실패 | JDK 17, 인터넷 연결 및 오류 로그 확인. Wrapper가 지정한 Gradle 및 의존성 다운로드가 필요함 |
| `npm install` 또는 Vite 실행 실패 | Node.js 버전을 확인하고 `FrontEnd` 폴더에서 실행했는지 확인 |
| 포트가 이미 사용 중 | 백엔드 8080 또는 프런트엔드 5174를 사용하는 프로그램 확인. 포트를 바꾼 경우 API 주소와 Kakao 도메인 설정도 함께 확인 |
| 지도가 보이지 않음 | 브라우저 개발자 도구의 오류, Kakao JavaScript 키와 지도 사용 설정, 등록 도메인 확인 |
| 기존 이미지가 보이지 않음 | `BackEnd/uploads/meetings` 파일 존재 여부와 백엔드 작업 디렉터리 확인 |

이 문서는 제출 압축 파일의 소스와 SQL을 기준으로 작성했습니다. 별도 PC에서 전체 설치와 실행을 직접 검증한 결과는 아닙니다.


