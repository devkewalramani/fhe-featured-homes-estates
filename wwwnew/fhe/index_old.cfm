
<html>
<!-- DW6 -->
<head>
<title>.:Featured Homes &amp; Estates</title>
<link rel="stylesheet" href="main.css" type="text/css">
</head>

<body > 

<div id="pagecell1"> 
  <!--pagecell1--> 
  <img src="images/FHE-Logo-RED-Eurostile.jpg" width="221" height="29">
   <br> 
   <img src="images/FILLER.png">
  <img alt="" src="images/tl_curve_white.gif" height="6" width="6" id="tl">
   <img alt="" src="images/tr_curve_white.gif" height="6" width="6" id="tr"> 

  <div id="content"> 
    <div align="left"></div>
    <div class="feature"> 
      <div align="center">
        <object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,29,0" width="824" height="290" align="absmiddle">
              <param name="movie" value="preload.swf">
              <param name="quality" value="high">
              <param name="SCALE" value="exactfit">
              <embed src="preload.swf" width="824" height="290" align="absmiddle" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash" scale="exactfit"></embed>
        </object> 
      </div>
	<table width="99%" height="143"  border="0" align="center" background="images/background---gradient--grey.jpg">
  <tr>
    <td width="33%"> <object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,29,0" width="201" height="162">
        <param name="movie" value="leftnavigation.swf">
        <param name="quality" value="high">
        <embed src="leftnavigation.swf" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash" width="201" height="162"></embed>
	    </object>    </td>
    <td width="33%">
	
	  <img src="images/locate_button.gif" >
	        <br>
	        <br>
	        <select name="board">
	            <option>South East Florida</option>
            </select>
			  <br>
			  <br>
              <a href="auth/index.cfm" target="_blank"><img src="images/FHE--search-button.jpg" border="0"></a>
		  </td>
	  
    <td width="33%">
	<object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,29,0" width="201" height="162" align="right">
      <param name="movie" value="featuredlistings.swf">
      <param name="quality" value="high">
      <embed src="featuredlistings.swf" width="201" height="162" align="right" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash"></embed>
    </object></td>
  </tr>
</table>
	<!--Create div tag for bottom insert here & CSS -->
	
	<div id="pageNav"> 
    <div id="sectionLinks">
	<style type="text/css">
a { color: #009; text-decoration: underline;}
a:hover { color: #900; text-decoration: underline;}
.header-brm { font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 10px; background: #e6e6e6; font-weight: bold; text-decoration: none;}
.body-brm { font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 10px; color: #000000;}
.headline-brm { font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 12px; color: #000000;}
.background-brm {background: #FFFFe6; border: double thin #ffcc00;}
.tdbk {  background-color: #CC0000}
.dots {  font-family: Arial, Helvetica, sans-serif; font-size: 10px; font-weight: normal; color: #999999; line-height: normal}
.smalltype {  font-family: Arial, Helvetica, sans-serif; font-size: 10px}
.whitetype {  font-family: Arial, Helvetica, sans-serif; font-size: 11px; line-height: normal; color: #FFFFFF; font-weight: bold; text-decoration: none}
.market-header-brm { font-family: Arial, Helvetica, sans-serif; font-size: 10px; font-weight: bold; text-decoration: underline;}
.market {  font-family: Arial, Helvetica, sans-serif; font-size: 12px}	
</style>
	 <script language="javascript" src="http://www.bankrate.com/realfc/jsfeeds/realfc-mtg.js"></script>
    </div> 
	

    <div class="relatedLinks"> 
     
    </div> 
    <div class="relatedLinks">
      <p>&nbsp;      </p>
    </div> 
    <div id="advert"> </div> 
  </div> 
	  
      <h3>Current News </h3> 
      <div style="border:1px grey solid; height:200px; overflow-y:auto; overflow-x:auto; ">
		<p>
            <cfquery name="news" datasource="custom">
        	select *
			from news
            </cfquery>
            <cfoutput query="news">
			#dateformat(ndate,'m/d/yyyy')# - <font color="blue"><b>#ntitle#</b></font>
			<br>
			#fhenews#
			<br><br>
			</cfoutput>
        </p>
	  </div>
	  
	  <h3>Title 2 </h3> 
      <p>
       Space to add more </p> 
      <p>&nbsp;</p>
      <p>&nbsp;</p>
      <p>&nbsp;</p>
      <p>&nbsp;
      </p>
	  
    </div> 
    
  </div> 
   <div id="siteInfo">    &copy;2003
    Featured Homes &amp; Estates </div> 
</div> 
<!--end pagecell1--> 
<br> 
 
</body>
</html>
