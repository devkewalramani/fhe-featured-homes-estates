


<html>

<head>

<script language="javascript">

function check()
{
//Checks wheather any file is present for uploading
if(document.frm.filesent.value=="")
{
alert("Please select the image")
return false
}
var t=document.frm.filesent.value
var f=t.split('.')
if (f.length>2)
{
alert("The file type is not Correct or please check the file type...")
return false
}
else
{

if((document.frm.filesent.value.lastIndexOf(".jpg")==-1))
{

alert("You can upload only JPG extention files")
return false
}
}
return true

}
</script>
</head>


<body>
<form method="post" name="frm" action="test.cfm" enctype="multipart/form-data" onsubmit="return check(this)">
<input type="hidden" name="fhe_id" value="1234">
<input type="file" name="filesent">
<input type="submit" value="Submit">
</form>
</body>
</html>

