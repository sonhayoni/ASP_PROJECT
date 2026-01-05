<%@ CodePage="65001" Language="VBScript" %>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%
Session.CodePage = 65001
Response.Charset = "utf-8"
%>

<!-- #include virtual="/inc/db.asp" -->
<!-- #include virtual="/inc/init_db.asp" -->
<!-- #include virtual="/inc/util.asp" -->

<%
Call dbOpen()
Call ensureTable()

Dim CORP_NAME, DUTY_NAME, TEL_NUMBER, EMAIL, REQ_TYPE, REQ_CONTENT
CORP_NAME   = encodestr(Request("CORP_NAME"))
DUTY_NAME   = encodestr(Request("DUTY_NAME"))
TEL_NUMBER  = encodestr(Request("TEL_NUMBER"))
EMAIL       = encodestr(Request("EMAIL"))
REQ_TYPE    = encodestr(Request("REQ_TYPE"))
REQ_CONTENT = encodestr(Request("REQ_CONTENT"))

If CORP_NAME = "" Or DUTY_NAME = "" Or TEL_NUMBER = "" Or EMAIL = "" Or REQ_TYPE = "" Or REQ_CONTENT = "" Then
  Response.Write "<script>alert('필수값 누락');history.back();</script>"
  Call dbClose()
  Response.End
End If

Dim insertSql
insertSql = "INSERT INTO OESBOARD (CORP_NAME, DUTY_NAME, TEL_NUMBER, EMAIL, REQ_TYPE, REQ_CONTENT, STATUS) " & _
            "VALUES ('" & CORP_NAME & "','" & DUTY_NAME & "','" & TEL_NUMBER & "','" & EMAIL & "','" & REQ_TYPE & "','" & REQ_CONTENT & "',0)"

DbCon.Execute insertSql

Response.Write "<script>alert('완료');location.replace('oboard.asp');</script>"

Call dbClose()
%>
