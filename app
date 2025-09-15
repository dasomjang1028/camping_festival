<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>스노우라인랜드 캠핑 미션</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Noto Sans KR', sans-serif;
            background: linear-gradient(135deg, #2c5530 0%, #1a3a1e 100%);
            min-height: 100vh;
            color: #333;
        }

        .container {
            max-width: 390px;
            margin: 0 auto;
            background: white;
            min-height: 100vh;
            position: relative;
            overflow: hidden;
        }

        .screen {
            display: none;
            padding: 20px;
            min-height: 100vh;
            animation: slideIn 0.3s ease-out;
        }

        .screen.active {
            display: block;
        }

        @keyframes slideIn {
            from { transform: translateX(100%); }
            to { transform: translateX(0); }
        }

        .header {
            display: flex;
            align-items: center;
            padding: 20px 0;
            border-bottom: 1px solid #eee;
        }

        .back-btn {
            background: none;
            border: none;
            font-size: 24px;
            color: #2c5530;
            cursor: pointer;
            margin-right: 15px;
        }

        .header-title {
            font-size: 18px;
            font-weight: 600;
            color: #2c5530;
        }

        .progress-bar {
            width: 100%;
            height: 4px;
            background: #f0f0f0;
            margin: 20px 0;
            border-radius: 2px;
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #2c5530, #4a7c59);
            transition: width 0.3s ease;
            border-radius: 2px;
        }

        .mission-card {
            background: #f8fdf9;
            border: 2px solid #e8f5e8;
            border-radius: 16px;
            padding: 20px;
            margin: 20px 0;
            text-align: center;
        }

        .mission-icon {
            font-size: 48px;
            margin-bottom: 15px;
        }

        .mission-title {
            font-size: 20px;
            font-weight: 600;
            color: #2c5530;
            margin-bottom: 10px;
        }

        .mission-desc {
            color: #666;
            line-height: 1.5;
            margin-bottom: 20px;
        }

        .upload-area {
            border: 2px dashed #2c5530;
            border-radius: 12px;
            padding: 40px 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            margin: 20px 0;
        }

        .upload-area:hover {
            background: #f8fdf9;
            border-color: #4a7c59;
        }

        .upload-area.uploaded {
            background: #e8f5e8;
            border-color: #2c5530;
            border-style: solid;
        }

        .upload-icon {
            font-size: 36px;
            color: #2c5530;
            margin-bottom: 10px;
        }

        .upload-text {
            color: #2c5530;
            font-weight: 500;
        }

        .preview-image {
            max-width: 100%;
            max-height: 200px;
            border-radius: 8px;
            margin: 10px 0;
        }

        .btn {
            width: 100%;
            padding: 16px;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin: 10px 0;
        }

        .btn-primary {
            background: linear-gradient(135deg, #2c5530 0%, #4a7c59 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(44, 85, 48, 0.3);
        }

        .btn-primary:disabled {
            background: #ccc;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }

        .btn-secondary {
            background: white;
            color: #2c5530;
            border: 2px solid #2c5530;
        }

        .hashtag-input {
            width: 100%;
            padding: 12px;
            border: 2px solid #e8f5e8;
            border-radius: 8px;
            font-size: 14px;
            margin: 10px 0;
        }

        .hashtag-input:focus {
            outline: none;
            border-color: #2c5530;
        }

        .hashtag-example {
            background: #f8fdf9;
            padding: 10px;
            border-radius: 8px;
            font-size: 12px;
            color: #666;
            margin: 10px 0;
        }

        .survey-question {
            margin: 25px 0;
        }

        .question-title {
            font-size: 16px;
            font-weight: 600;
            color: #2c5530;
            margin-bottom: 15px;
        }

        .rating-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 15px 0;
        }

        .rating-label {
            font-size: 12px;
            color: #666;
        }

        .star-rating {
            display: flex;
            gap: 8px;
        }

        .star {
            font-size: 28px;
            color: #ddd;
            cursor: pointer;
            transition: color 0.2s ease;
        }

        .star.active {
            color: #ffd700;
        }

        .star:hover {
            color: #ffd700;
        }

        .radio-group {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .radio-option {
            display: flex;
            align-items: center;
            padding: 12px;
            border: 2px solid #e8f5e8;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .radio-option:hover {
            border-color: #2c5530;
            background: #f8fdf9;
        }

        .radio-option.selected {
            border-color: #2c5530;
            background: #e8f5e8;
        }

        .radio-option input {
            margin-right: 10px;
        }

        .textarea {
            width: 100%;
            min-height: 100px;
            padding: 12px;
            border: 2px solid #e8f5e8;
            border-radius: 8px;
            font-size: 14px;
            resize: vertical;
            font-family: inherit;
        }

        .textarea:focus {
            outline: none;
            border-color: #2c5530;
        }

        .success-animation {
            text-align: center;
            padding: 40px 20px;
        }

        .checkmark {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: #2c5530;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            margin: 0 auto 20px;
            animation: checkmarkPop 0.6s ease-out;
        }

        @keyframes checkmarkPop {
            0% { transform: scale(0); }
            50% { transform: scale(1.2); }
            100% { transform: scale(1); }
        }

        .reward-card {
            background: linear-gradient(135deg, #fff7e6 0%, #f0f8ff 100%);
            border: 2px solid #ffd700;
            border-radius: 16px;
            padding: 20px;
            margin: 20px 0;
            text-align: center;
        }

        .reward-icon {
            font-size: 48px;
            margin-bottom: 15px;
        }

        .bottom-fixed {
            position: fixed;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 390px;
            max-width: 100%;
            background: white;
            padding: 20px;
            border-top: 1px solid #eee;
        }

        .step-indicator {
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 20px 0;
        }

        .step {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: #ddd;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            font-weight: 600;
            margin: 0 5px;
        }

        .step.active {
            background: #2c5530;
            color: white;
        }

        .step.completed {
            background: #4a7c59;
            color: white;
        }

        .step-line {
            width: 20px;
            height: 2px;
            background: #ddd;
        }

        .step-line.completed {
            background: #4a7c59;
        }

        .hidden {
            display: none !important;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- 화면 1: 미션 선택 -->
        <div class="screen active" id="screen1">
            <div class="header">
                <button class="back-btn" onclick="goBack()">‹</button>
                <span class="header-title">캠핑 미션</span>
            </div>
            
            <div class="progress-bar">
                <div class="progress-fill" style="width: 20%"></div>
            </div>

            <div class="step-indicator">
                <div class="step active">1</div>
                <div class="step-line"></div>
                <div class="step">2</div>
                <div class="step-line"></div>
                <div class="step">3</div>
                <div class="step-line"></div>
                <div class="step">4</div>
            </div>

            <div class="mission-card">
                <div class="mission-icon">🏕️</div>
                <div class="mission-title">캠핑 체험 미션을 선택하세요</div>
                <div class="mission-desc">웰컴기프트로 받은 제품을 활용한 캠핑 체험을 진행해보세요!</div>
            </div>

            <div class="radio-group">
                <div class="radio-option" onclick="selectMission(this, 'cooking')">
                    <input type="radio" name="mission" value="cooking">
                    <div>
                        <strong>🍳 캠핑 요리 체험</strong><br>
                        <small>제품을 활용한 캠핑 요리 만들어보기</small>
                    </div>
                </div>
                <div class="radio-option" onclick="selectMission(this, 'setup')">
                    <input type="radio" name="mission" value="setup">
                    <div>
                        <strong>⛺ 캠핑 세팅 체험</strong><br>
                        <small>제품을 활용한 캠핑장 세팅하기</small>
                    </div>
                </div>
                <div class="radio-option" onclick="selectMission(this, 'activity')">
                    <input type="radio" name="mission" value="activity">
                    <div>
                        <strong>🎯 캠핑 액티비티</strong><br>
                        <small>제품과 함께하는 캠핑 활동 체험</small>
                    </div>
                </div>
            </div>

            <div class="bottom-fixed">
                <button class="btn btn-primary" id="nextBtn1" onclick="nextScreen(2)" disabled>다음 단계</button>
            </div>
        </div>

        <!-- 화면 2: 사진/영상 업로드 -->
        <div class="screen" id="screen2">
            <div class="header">
                <button class="back-btn" onclick="prevScreen(1)">‹</button>
                <span class="header-title">체험 인증</span>
            </div>
            
            <div class="progress-bar">
                <div class="progress-fill" style="width: 50%"></div>
            </div>

            <div class="step-indicator">
                <div class="step completed">1</div>
                <div class="step-line completed"></div>
                <div class="step active">2</div>
                <div class="step-line"></div>
                <div class="step">3</div>
                <div class="step-line"></div>
                <div class="step">4</div>
            </div>

            <div class="mission-card">
                <div class="mission-icon">📸</div>
                <div class="mission-title">체험 사진/영상을 업로드하세요</div>
                <div class="mission-desc">제품을 활용한 캠핑 체험 모습을 사진이나 영상으로 남겨주세요.</div>
            </div>

            <div class="upload-area" id="uploadArea" onclick="document.getElementById('fileInput').click()">
                <div class="upload-icon">📷</div>
                <div class="upload-text">탭하여 사진/영상 업로드</div>
                <input type="file" id="fileInput" accept="image/*,video/*" style="display: none;" onchange="handleFileUpload(event)">
            </div>

            <div id="previewContainer" class="hidden">
                <img id="previewImage" class="preview-image" style="display: none;">
                <video id="previewVideo" class="preview-image" controls style="display: none;"></video>
            </div>

            <div class="bottom-fixed">
                <button class="btn btn-primary" id="nextBtn2" onclick="nextScreen(3)" disabled>다음 단계</button>
            </div>
        </div>

        <!-- 화면 3: SNS 해시태그 입력 -->
        <div class="screen" id="screen3">
            <div class="header">
                <button class="back-btn" onclick="prevScreen(2)">‹</button>
                <span class="header-title">SNS 공유</span>
            </div>
            
            <div class="progress-bar">
                <div class="progress-fill" style="width: 75%"></div>
            </div>

            <div class="step-indicator">
                <div class="step completed">1</div>
                <div class="step-line completed"></div>
                <div class="step completed">2</div>
                <div class="step-line completed"></div>
                <div class="step active">3</div>
                <div class="step-line"></div>
                <div class="step">4</div>
            </div>

            <div class="mission-card">
                <div class="mission-icon">📱</div>
                <div class="mission-title">SNS에 공유해주세요</div>
                <div class="mission-desc">업로드한 사진/영상을 SNS에 공유하고 해시태그를 입력해주세요.</div>
            </div>

            <div class="hashtag-example">
                <strong>필수 해시태그:</strong><br>
                #스노우라인랜드 #캠핑신제품체험 #할로윈캠핑
            </div>

            <input type="text" class="hashtag-input" id="hashtagInput" placeholder="사용한 해시태그를 입력해주세요" onchange="validateHashtags()">

            <input type="text" class="hashtag-input" id="captionInput" placeholder="게시글 내용 (선택사항)" style="margin-top: 20px;">

            <div class="radio-group" style="margin-top: 20px;">
                <div style="font-weight: 600; margin-bottom: 10px; color: #2c5530;">공유한 SNS 플랫폼</div>
                <div class="radio-option" onclick="selectSNS(this, 'instagram')">
                    <input type="radio" name="sns" value="instagram">
                    <div>📷 Instagram</div>
                </div>
                <div class="radio-option" onclick="selectSNS(this, 'facebook')">
                    <input type="radio" name="sns" value="facebook">
                    <div>👥 Facebook</div>
                </div>
                <div class="radio-option" onclick="selectSNS(this, 'tiktok')">
                    <input type="radio" name="sns" value="tiktok">
                    <div>🎵 TikTok</div>
                </div>
            </div>

            <div class="bottom-fixed">
                <button class="btn btn-primary" id="nextBtn3" onclick="nextScreen(4)" disabled>다음 단계</button>
            </div>
        </div>

        <!-- 화면 4: 설문조사 -->
        <div class="screen" id="screen4">
            <div class="header">
                <button class="back-btn" onclick="prevScreen(3)">‹</button>
                <span class="header-title">설문조사</span>
            </div>
            
            <div class="progress-bar">
                <div class="progress-fill" style="width: 90%"></div>
            </div>

            <div class="step-indicator">
                <div class="step completed">1</div>
                <div class="step-line completed"></div>
                <div class="step completed">2</div>
                <div class="step-line completed"></div>
                <div class="step completed">3</div>
                <div class="step-line completed"></div>
                <div class="step active">4</div>
            </div>

            <div class="mission-card">
                <div class="mission-icon">📝</div>
                <div class="mission-title">체험 후기를 들려주세요</div>
                <div class="mission-desc">소중한 의견이 더 나은 제품과 서비스를 만드는데 도움이 됩니다.</div>
            </div>

            <div class="survey-question">
                <div class="question-title">1. 전체적인 만족도는 어떠셨나요?</div>
                <div class="rating-container">
                    <span class="rating-label">매우 불만족</span>
                    <div class="star-rating" id="overallRating">
                        <span class="star" onclick="setRating('overall', 1)">★</span>
                        <span class="star" onclick="setRating('overall', 2)">★</span>
                        <span class="star" onclick="setRating('overall', 3)">★</span>
                        <span class="star" onclick="setRating('overall', 4)">★</span>
                        <span class="star" onclick="setRating('overall', 5)">★</span>
                    </div>
                    <span class="rating-label">매우 만족</span>
                </div>
            </div>

            <div class="survey-question">
                <div class="question-title">2. 제품의 캠핑 활용도는 어떠셨나요?</div>
                <div class="rating-container">
                    <span class="rating-label">매우 낮음</span>
                    <div class="star-rating" id="productRating">
                        <span class="star" onclick="setRating('product', 1)">★</span>
                        <span class="star" onclick="setRating('product', 2)">★</span>
                        <span class="star" onclick="setRating('product', 3)">★</span>
                        <span class="star" onclick="setRating('product', 4)">★</span>
                        <span class="star" onclick="setRating('product', 5)">★</span>
                    </div>
                    <span class="rating-label">매우 높음</span>
                </div>
            </div>

            <div class="survey-question">
                <div class="question-title">3. 다른 캠퍼들에게 추천하시겠나요?</div>
                <div class="radio-group">
                    <div class="radio-option" onclick="selectRecommend(this, 'yes')">
                        <input type="radio" name="recommend" value="yes">
                        <div>네, 적극 추천하겠습니다</div>
                    </div>
                    <div class="radio-option" onclick="selectRecommend(this, 'maybe')">
                        <input type="radio" name="recommend" value="maybe">
                        <div>상황에 따라 추천할 것 같습니다</div>
                    </div>
                    <div class="radio-option" onclick="selectRecommend(this, 'no')">
                        <input type="radio" name="recommend" value="no">
                        <div>추천하지 않을 것 같습니다</div>
                    </div>
                </div>
            </div>

            <div class="survey-question">
                <div class="question-title">4. 자유로운 의견을 남겨주세요 (선택사항)</div>
                <textarea class="textarea" id="feedback" placeholder="좋았던 점, 아쉬웠던 점, 개선사항 등을 자유롭게 적어주세요"></textarea>
            </div>

            <div class="bottom-fixed">
                <button class="btn btn-primary" id="submitBtn" onclick="completeMission()" disabled>설문 완료</button>
            </div>
        </div>

        <!-- 화면 5: 완료 및 리워드 -->
        <div class="screen" id="screen5">
            <div class="progress-bar">
                <div class="progress-fill" style="width: 100%"></div>
            </div>

            <div class="success-animation">
                <div class="checkmark">✓</div>
                <div class="mission-title">미션 완료!</div>
                <div class="mission-desc">캠핑 체험 미션을 성공적으로 완료하셨습니다.</div>
            </div>

            <div class="reward-card">
                <div class="reward-icon">🎁</div>
                <div style="font-size: 18px; font-weight: 600; color: #2c5530; margin-bottom: 10px;">
                    축하합니다!
                </div>
                <div style="color: #666; margin-bottom: 15px;">
                    리워드를 받으셨습니다
                </div>
                <div style="background: white; padding: 15px; border-radius: 8px; margin: 10px 0;">
                    <div style="font-weight: 600; color: #2c5530;">20% 할인 쿠폰</div>
                    <div style="font-size: 12px; color: #666;">쿠폰코드: SNOW2024</div>
                </div>
                <div style="background: white; padding: 15px; border-radius: 8px;">
                    <div style="font-weight: 600; color: #2c5530;">스노우라인 텀블러</div>
                    <div style="font-size: 12px; color: #666;">현장에서 수령 가능</div>
                </div>
            </div>

            <button class="btn btn-primary" onclick="restartMission()">새로운 미션 시작</button>
            <button class="btn btn-secondary" onclick="goToMain()">메인으로 돌아가기</button>
        </div>
    </div>

    <script>
        let currentScreen = 1;
        let missionData = {
            mission: null,
            file: null,
            hashtags: null,
            sns: null,
            ratings: {},
            recommend: null
        };

        function selectMission(element, mission) {
            document.querySelectorAll('.radio-option').forEach(opt => opt.classList.remove('selected'));
            element.classList.add('selected');
            element.querySelector('input').checked = true;
            missionData.mission = mission;
            document.getElementById('nextBtn1').disabled = false;
        }

        function selectSNS(element, sns) {
            document.querySelectorAll('#screen3 .radio-option').forEach(opt => opt.classList.remove('selected'));
            element.classList.add('selected');
            element.querySelector('input').checked = true;
            missionData.sns = sns;
            validateScreen3();
        }

        function selectRecommend(element, value) {
            document.querySelectorAll('#screen4 .radio-option').forEach(opt => opt.classList.remove('selected'));
            element.classList.add('selected');
            element.querySelector('input').checked = true;
            missionData.recommend = value;
            validateScreen4();
        }

        function handleFileUpload(event) {
            const file = event.target.files[0];
            if (file) {
                missionData.file = file;
                const uploadArea = document.getElementById('uploadArea');
                const previewContainer = document.getElementById('previewContainer');
                const previewImage = document.getElementById('previewImage');
                const previewVideo = document.getElementById('previewVideo');

                uploadArea.classList.add('uploaded');
                uploadArea.innerHTML = '<div class="upload-icon">✓</div><div class="upload-text">업로드 완료</div>';
                
                const reader = new FileReader();
                reader.onload = function(e) {
                    if (file.type.startsWith('image/')) {
                        previewImage.src = e.target.result;
                        previewImage.style.display = 'block';
                        previewVideo.style.display = 'none';
                    } else if (file.type.startsWith('video/')) {
                        previewVideo.src = e.target.result;
                        previewVideo.style.display = 'block';
                        previewImage.style.display = 'none';
                    }
                    previewContainer.classList.remove('hidden');
                };
                reader.readAsDataURL(file);

                document.getElementById('nextBtn2').disabled = false;
            }
        }

        function validateHashtags() {
            const hashtags = document.getElementById('hashtagInput').value;
            const requiredTags = ['스노우라인랜드', '캠핑신제품체험', '할로윈캠핑'];
            const hasAllRequired = requiredTags.every(tag => hashtags.includes(tag));
            
            if (hasAllRequired) {
                missionData.hashtags = hashtags;
            }
            validateScreen3();
        }

        function validateScreen3() {
            const hasHashtags = missionData.hashtags && missionData.hashtags.length > 0;
            const hasSNS = missionData.sns !== null;
            document.getElementById('nextBtn3').disabled = !(hasHashtags && hasSNS);
        }

        function setRating(type, rating) {
            const ratingContainer = document.getElementById(type + 'Rating');
            const stars = ratingContainer.querySelectorAll('.star');
            
            stars.forEach((star, index) => {
                if (index < rating) {
                    star.classList.add('active');
                } else {
                    star.classList.remove('active');
                }
            });
            
            missionData.ratings[type] = rating;
            validateScreen4();
        }

        function validateScreen4() {
            const hasOverallRating = missionData.ratings.overall > 0;
            const hasProductRating = missionData.ratings.product > 0;
            const hasRecommend = missionData.recommend !== null;
            
            document.getElementById('submitBtn').disabled = !(hasOverallRating && hasProductRating && hasRecommend);
        }

        function nextScreen(screenNum) {
            document.getElementById('screen' + currentScreen).classList.remove('active');
            currentScreen = screenNum;
            document.getElementById('screen' + currentScreen).classList.add('active');
            window.scrollTo(0, 0);
        }

        function prevScreen(screenNum) {
            document.getElementById('screen' + currentScreen).classList.remove('active');
            currentScreen = screenNum;
            document.getElementById('screen' + currentScreen).classList.add('active');
            window.scrollTo(0, 0);
        }

        function completeMission() {
            // 설문 데이터 수집
            missionData.feedback = document.getElementById('feedback').value;
            
            // 서버에 데이터 전송 (실제 구현 시)
            console.log('Mission completed:', missionData);
            
            // 완료 화면으로 이동
            nextScreen(5);
        }

        function restartMission() {
            // 데이터 초기화
            missionData = {
                mission: null,
                file: null,
                hashtags: null,
                sns: null,
                ratings: {},
                recommend: null
            };
            
            // 폼 초기화
            document.querySelectorAll('.radio-option').forEach(opt => opt.classList.remove('selected'));
            document.querySelectorAll('input[type="radio"]').forEach(input => input.checked = false);
            document.getElementById('hashtagInput').value = '';
            document.getElementById('captionInput').value = '';
            document.getElementById('feedback').value = '';
            
            // 업로드 영역 초기화
            const uploadArea = document.getElementById('uploadArea');
            uploadArea.classList.remove('uploaded');
            uploadArea.innerHTML = '<div class="upload-icon">📷</div><div class="upload-text">탭하여 사진/영상 업로드</div>';
            document.getElementById('previewContainer').classList.add('hidden');
            
            // 별점 초기화
            document.querySelectorAll('.star').forEach(star => star.classList.remove('active'));
            
            // 버튼 상태 초기화
            document.getElementById('nextBtn1').disabled = true;
            document.getElementById('nextBtn2').disabled = true;
            document.getElementById('nextBtn3').disabled = true;
            document.getElementById('submitBtn').disabled = true;
            
            // 첫 화면으로 이동
            nextScreen(1);
        }

        function goToMain() {
            alert('메인 페이지로 이동합니다.');
            // 실제 구현 시 메인 페이지 URL로 리다이렉트
            // window.location.href = '/main';
        }

        function goBack() {
            alert('이전 페이지로 돌아갑니다.');
            // 실제 구현 시 이전 페이지로 이동
            // window.history.back();
        }

        // 페이지 로드 시 초기화
        document.addEventListener('DOMContentLoaded', function() {
            // 초기 상태 설정
            currentScreen = 1;
        });
    </script>
</body>
</html> 
