<!-- InstanceBegin template="/Templates/fhe2.dwt" codeOutsideHTMLIsLocked="false" -->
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

<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0" >

<table border="0" align="center" >
<tr>
    <td>
	<table width="810" height="100" background="../images/template_banner.jpg">
	<td width="52" align="left" valign="bottom">&nbsp;</td>
	<td width="739" align="left" valign="bottom">
	<font size="5" face="Arial Narrow" color="#669ACC">
	<!-- InstanceBeginEditable name="Banner_Title" -->
	AGENT PICTURE <!-- InstanceEndEditable -->
	</font>
	</td>
	</table>
    </td>
  </tr>
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	<font size="1" face="Verdana" color="#669ACC">
	  <!-- InstanceBeginEditable name="body" -->
<cfoutput>
<table  width="55%" border="0" align="center">
  <tr>
    <th width="428" scope="col"><div align="center"><font size="1">Please add a picture to be displayed on your listings. You can only add images with .jpg extensions </font></div></th>
  </tr>
  <tr>
    <td>
	<form method="post" name="form" action="agentimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      
	        <div align="center">
	            <input type="hidden" name="agentid" value="#url.agentid#">
	            <input type="file" name="file1">
	            <input type="submit" value="Submit">
	          </div>
	</form></td></tr>
</table>
</cfoutput><!-- InstanceEndEditable --></font><div align="center"></div><font size="1" face="Verdana" color="#669ACC"><!-- InstanceBeginEditable name="body" -->
<div align="center"><cfoutput><a href="index.cfm?agentid=#URL.agentid#">Back to Agent Management Home</a></cfoutput></div>
<!-- InstanceEndEditable -->
	  </font>
    </td>
  </tr>
	<tr>
	<td><div align="left"><img src="../images/copyright.jpg" width="810" height="15"></div></td>
  </tr>
</table>
</BODY><!-- InstanceEnd -->