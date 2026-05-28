<!-- InstanceBegin template="/Templates/fhe.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
<!-- InstanceEndEditable -->

<!-- InstanceBeginEditable name="head" -->
<script language="javascript">

function check()
{
//Checks wheather any file is present for uploading
if(document.frm.file1.value=="")
{
alert("Please select the image")
return false
}
var t=document.frm.file1.value
var f=t.split('.')
if (f.length>2)
{
alert("The file type is not Correct or please check the file type...")
return false
}
else
{

if((document.frm.file1.value.lastIndexOf(".jpg")==-1))
{

alert("You can upload only JPG extention files")
return false
}
}
return true

}
</script>
<!-- InstanceEndEditable -->
</HEAD>

<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">

<table border="0" align="center" bgcolor="#CCCCCC">
<tr>
    <td width="774" bgcolor="#FFFFFF">
	<img src="../images/FHE-logo.jpg">  
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	  <!-- InstanceBeginEditable name="body" -->
<cfoutput>
<table  width="69%" border="0" align="center">
  <tr>
    <th width="417" scope="col"><div align="center">Please add a picture to be displayed on your listings. You can only add images with .jpg extensions </div></th>
  </tr>
  <tr>
    <td>
	<form method="post" name="form" action="agentimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      <div align="left">
	        <input type="hidden" name="agentid" value="#url.agentid#">
	          <input type="file" name="file1">
	          <input type="submit" value="Submit">
	        </div>
    </form></td></tr>

</table>
</cfoutput>
<div align="center"><cfoutput><a href="index.cfm?agentid=#URL.agentid#">Back to Agent Management Home</a></cfoutput></div>
<!-- InstanceEndEditable -->
    </td>
  </tr>
	<tr>
	<td bgcolor="#CCCCCC"><div align="right"><font color="#666666" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->