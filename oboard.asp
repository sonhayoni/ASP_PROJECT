<html>
    <head>
        <!-- utf인코딩 + title -->
        <meta charset="utf-8"/>
        <meta name="viewport" content="width=devece-width, initial-scale=1, shrink-to-fit=no"/>
        <meta name="description" content="고객문의 접수 웹사이트"/>
        <title>고객문의</title>
        <link rel="icon" type="image/x-icon" href="http://devece-width.cafe24.com/webbasic/inc/favicon.ico" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">    
    </head>

    <script>



        function inputPhoneNumber(obj){
            var number = obj.value.replace(/[^0-9]/g,'');
            var phone  = "";

            if(number.length < 4){
                phone = number;

            } else if(number.length < 7){
                phone += number.substr(0,3);
                phone += "-";
                phone += number.substr(3);
            
            } else if(number.length < 11){
                phone += number.substr(0,3);
                phone += "-";
                phone += number.substr(3,3);
                phone += "-";
                phone += number.substr(6);

            } else{
                phone += number.substr(0,3);
                phone += "-";
                phone += number.substr(3,4);
                phone += "-";
                phone += number.substr(7);

            }

            obj.value = phone;
        }


       function validateForm() {
            var corpName  = document.getElementById('corp_name').value.trim();
            var dutyName  = document.getElementById('duty_name').value.trim();
            var telNumber = document.getElementById('tel_number').value.trim();
            var email     = document.getElementById('email').value.trim();
            var content   = document.getElementById('content').value.trim();

            if (corpName === '')  return alert('회사명을 입력해주세요.');
            if (dutyName === '')  return alert('담당자를 입력해주세요.');
            if (telNumber === '') return alert('전화번호를 입력해주세요.');
            if (email === '')     return alert('이메일을 입력해주세요.');
            if (content === '')   return alert('문의사항을 입력해주세요.');

            document.oes.submit();
        }



    </script>

    <body class="bg-light">
        <div class="py-5 container text-center">
            <div class="input-group mb-3">
                <h3>문의사항</h3>
            </div>
            <form name="oes" action="oboarddb.asp" method="post">
                <div class="input-group mb-3">
                    <h6>문의사항을 작성하여 보내주시면 빠른 시일 안에 답변드리겠습니다.</h6>
                </div>
                <div class="input-group mb-3">
                    <span class="input-group-text">회사명&nbsp;&nbsp;&nbsp;</span>
                    <input type="text" class="form-control" id="corp_name" name="corp_name" value="">
                </div>
                <div class="input-group mb-3">
                    <span class="input-group-text">담당자&nbsp;&nbsp;&nbsp;</span>
                    <input type="text" class="form-control" id="duty_name" name="duty_name" value="">
                </div>
                <div class="input-group mb-3">
                    <span class="input-group-text">연락처&nbsp;&nbsp;&nbsp;</span>
                    <input type="text" class="form-control" id="tel_number" name="tel_number" value="" oninput="inputPhoneNumber(this);" maxlength="13">
                </div>
                <div class="input-group mb-3">
                    <span class="input-group-text">이메일&nbsp;&nbsp;&nbsp;</span>
                    <input type="text" class="form-control" id="email" name="email" value="">
                </div>
                <div class="input-group mb-3">
                    <span class="input-group-text">문의유형&nbsp;&nbsp;&nbsp;</span>
                    <select name="type" id="type" class="form-control">
                        <option value="1">견적문의</option>
                        <option value="2" selected>상품문의</option>
                        <option value="3">기타문의</option>
                    </select>
                </div>
                <div class="input-group mb-3">
                    <span class="input-group-text">문의사항&nbsp;&nbsp;&nbsp;</span>
                    <textarea id="content" name="content" row="5" class="form-control"></textarea>
                </div>
                <div class="input-group mb-3">
                    <button type="button" class="btn btn-outline-primary" onclick="validateForm();">등록</button>
                    <button type="button" class="btn btn-outline-secondary" onclick="location.replace('oboard.asp');">취소</button>
                </div>
            </form>
        </div>
        


        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>