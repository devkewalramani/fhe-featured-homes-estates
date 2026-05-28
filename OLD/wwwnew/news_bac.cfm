 
<HEAD>
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<table border="0" align="center" cellpadding="0" cellspacing="0" bgcolor="#CCCCCC">
  <tr> 
    <td width="774" bgcolor="#FFFFFF"> <img src="images/BANNER-NEWS.jpg" width="810" height="100"></td>
  </tr>
  <tr> 
    <td width="774" height="100%" bgcolor="#FFFFFF"> <cfquery name="news" datasource="custom">
      select * from dbo."news" where id='#url.id#' </cfquery> <cfoutput query="news"> 
        <table width="100%"  border="0">
          <tr> 
            <th scope="col">
<div align="left">
<hr>
                <font color="##993300" size="1" face="Verdana, Arial, Helvetica, sans-serif">#dateformat(ndate,'mm/dd/yyy')# 
                - <span class="style1">#ntitle#</span></font></div></th>
          </tr>
          <tr> 
            <td><textarea cols="100" rows="20">#fhenews#</textarea></td>
          </tr>
        </table>
      </cfoutput> </td>
  </tr>
  <tr> 
    <td bordercolor="#FFFFFF" bgcolor="#FFFFFF"> <div align="left"><img src="images/copyright.jpg" width="700" height="15"></div></td>
  </tr>
</table>
</BODY>
