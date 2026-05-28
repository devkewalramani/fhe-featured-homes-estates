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
	<!-- InstanceBeginEditable name="Banner_Title" -->UPLOAD IMAGE<!-- InstanceEndEditable -->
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
<table  width="69%" border="0" align="center">
  <tr>
    <th width="102" scope="col">&nbsp;</th>
    <th width="417" scope="col"><div align="center">You can upload upto 10 images for the listing. Please click on submit for each image before selecting the next image. <br>
            <em><font color="##FF0000" size="-1">* Note Image 1 will used as the thumbnail when the listing is searched</font></em></div></th>
  </tr>
  <tr>
    <td><img name="image1" src="/houses/#url.fhe_id#/#url.fhe_id#_1.jpg" width="102" height="90" alt="No Image Uploaded"></td>
    <td>      <form method="post" name="form" action="uploadimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      <div align="left"><font color="##FF0000">*</font> Image 1.
	          <input type="hidden" name="fhe_id" value="#url.fhe_id#">
	          <input type="file" name="file1">
	          <input type="submit" value="Submit">
	        </div>
    </form></td></tr>
  <tr>
    <td><img name="image1" src="/houses/#url.fhe_id#/#url.fhe_id#_2.jpg" width="102" height="90" alt="No Image Uploaded"></td>
    <td>        <form method="post" name="form" action="uploadimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      <div align="left">Image 2.
	          <input type="hidden" name="fhe_id" value="#url.fhe_id#">
	          <input type="file" name="file2">
	          <input type="submit" value="Submit">
	        </div>
      </form></td></tr>
  <tr>
    <td><img name="image1" src="/houses/#url.fhe_id#/#url.fhe_id#_3.jpg" width="102" height="90" alt="No Image Uploaded"></td>
    <td>       <form method="post" name="form" action="uploadimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      <div align="left">Image 3.
	          <input type="hidden" name="fhe_id" value="#url.fhe_id#">
	          <input type="file" name="file3">
	          <input type="submit" value="Submit">
	        </div>
     </form></td></tr>
  <tr>
    <td><img name="image1" src="/houses/#url.fhe_id#/#url.fhe_id#_4.jpg" width="102" height="90" alt="No Image Uploaded"></td>
    <td>        <form method="post" name="form" action="uploadimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      <div align="left">Image 4.
	          <input type="hidden" name="fhe_id" value="#url.fhe_id#">
	          <input type="file" name="file4">
	          <input type="submit" value="Submit">
	        </div>
      </form></td></tr>
  <tr>
    <td><img name="image1" src="/houses/#url.fhe_id#/#url.fhe_id#_5.jpg" width="102" height="90" alt="No Image Uploaded"></td>
    <td>        <form method="post" name="form" action="uploadimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      <div align="left">Image 5.
	          <input type="hidden" name="fhe_id" value="#url.fhe_id#">
	          <input type="file" name="file5">
	          <input type="submit" value="Submit">
	        </div>
      </form></td></tr>
  <tr>
    <td><img name="image1" src="/houses/#url.fhe_id#/#url.fhe_id#_6.jpg" width="102" height="90" alt="No Image Uploaded"></td>
    <td>        <form method="post" name="form" action="uploadimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      <div align="left">Image 6.
	          <input type="hidden" name="fhe_id" value="#url.fhe_id#">
	          <input type="file" name="file6">
	          <input type="submit" value="Submit">
	        </div>
      </form></td></tr>
  <tr>
    <td><img name="image1" src="/houses/#url.fhe_id#/#url.fhe_id#_7.jpg" width="102" height="90" alt="No Image Uploaded"></td>
    <td>        <form method="post" name="form" action="uploadimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      <div align="left">Image 7.
	          <input type="hidden" name="fhe_id" value="#url.fhe_id#">
	          <input type="file" name="file7">
	          <input type="submit" value="Submit">
	        </div>
      </form></td></tr>
  <tr>
    <td><img name="image1" src="/houses/#url.fhe_id#/#url.fhe_id#_8.jpg" width="102" height="90" alt="No Image Uploaded"></td>
    <td>        <form method="post" name="form" action="uploadimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      <div align="left">Image 8.
	          <input type="hidden" name="fhe_id" value="#url.fhe_id#">
	          <input type="file" name="file8">
	          <input type="submit" value="Submit">
	        </div>
      </form></td></tr>
  <tr>
    <td><img name="image1" src="/houses/#url.fhe_id#/#url.fhe_id#_9.jpg" width="102" height="90" alt="No Image Uploaded"></td>
    <td>        <form method="post" name="form" action="uploadimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      <div align="left">Image 9.
	          <input type="hidden" name="fhe_id" value="#url.fhe_id#">
	          <input type="file" name="file9">
	          <input type="submit" value="Submit">
	        </div>
      </form></td></tr>
  <tr>
    <td><img name="image1" src="/houses/#url.fhe_id#/#url.fhe_id#_10.jpg" width="102" height="90" alt="No Image Uploaded"></td>
    <td>       <form method="post" name="form" action="uploadimagescript.cfm" enctype="multipart/form-data" onsubmit="return check(this)" target="_blank">
	      <div align="left">Image 10.
	          <input type="hidden" name="fhe_id" value="#url.fhe_id#">
	          <input type="file" name="file10">
	          <input type="submit" value="Submit">
	        </div>
     </form></td></tr>
</table>
</cfoutput>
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