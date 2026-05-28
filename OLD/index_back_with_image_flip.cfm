<HTML>
<HEAD>
<TITLE>Welcome To Featured Homes &amp; Estates.</TITLE>
<script type="text/javascript" language="JavaScript">
<!--
// Use Freely as long as following disclaimer is intact ::
//---------------------------------------------------------------
// Cross Browser Multi-Orientation Menu v1.0 23rd October 2003
// This script written by Rik Comery. www.ricom.co.uk
// For support, visit the "Resources" section at www.ricom.co.uk
// All rights reserved.


var Menu = new Array ()
var subMenu = new Array ()

////// ADD MENU ITEMS  //////////////////////////////////////////////////////////////////////////////////////////////
//  To add a new menu item, follow the format below.  Every "Menu" must adhere to the following rules
//
//  1. Each menu has a number. i.e. "Menu[0]". This number must start at 0 and be incremented by one for each menu item added.
//  2. Whether you want a sub menu or not, each menu must have the "subMenu[x] = new Array()" line, where x is the same as the 
//     main "Menu[x]" number.
//  3. If you DO want a sub menu, you must assign it TWO numbers. i.e. "subMenu[x][x]". The first number is the same 
//     as the main "Menu" number, and the second must start at 0 and be incremented by one, for every sub menu item added.
//  4. the script is CASE SENSITIVE. 
//
//  -- Example --
//  Menu[0] = new Array ("Link Name", "URL", "Frame Target")
//    subMenu[0] = new Array()
//    subMenu[0][0] = new Array ("Link Name", "URL", "Frame Target")
//    subMenu[0][1] = new Array ("Link Name", "URL", "Frame Target")
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  
Menu[0] = new Array("SOLUTIONS", "","_top")
     subMenu[0] = new Array() 
	 subMenu[0][0] = new Array ("Buyers", "state.cfm","_top")
     subMenu[0][1] = new Array ("Agent/Broker", "/agents/signup.cfm?code=1","_top")
	 subMenu[0][2] = new Array ("For Sale by Owner", "/agents/signup.cfm?code=2","_top")
	 subMenu[0][3] = new Array ("Builders", "/agents/signup.cfm?code=3","_top")
   
   Menu[1] = new Array("SERVICES", "","_top") 
     subMenu[1] = new Array()
     subMenu[1][0] = new Array ("Moving Service", "moving.cfm","_top")
     subMenu[1][1] = new Array ("Setting up Utilities", "utilities.cfm","_top")
     subMenu[1][2] = new Array ("Mortgage Services", "mortgage.cfm","_top")
	 subMenu[1][3] = new Array ("CMA Tools", "community.cfm","_top") 
 	  
Menu[2] = new Array("CONTACT US", "/contactus.cfm","_top")
     subMenu[2] = new Array() 
////// FORMAT MENU  ///////////////////////////////////////////////////////////////////
orientation = "horizontal"                 // Orientation of menu.  (horizontal, vertical)
cellPadding = 0                          // Cell Padding
cellBorder = 0                            // Include table border (for no border, enter 0)
verticalOffset = 0                        // Vertical offset of Sub Menu. (if set to 0, default offset will be used)
horizontalOffset = 0                     // Horizontal offset of Sub Menu. (if set to 0, default offset will be used)
subMenuDelay = 2                           // Time sub menu stays visible for (in seconds)

// Main Menu Items
borderColor = ""                    // Border Colour 
menuBackground = "#FFFFCC"                 // Cell Background Colour
menuHoverBackground = "#FFFFCC"            // Cell Background Colour on mouse rollover
fontFace = "HelveticaNeue LightCond"                         // Font Face
fontColour = "#000066"                     // Font Colour
fontHoverColour = "#000066"                // Font Colour on mouse rollover
fontSize = "10pt"                           // Font Size
fontDecoration = "none"                    // Style of the link text (none, underline, overline, line-through)
fontWeight = "bold"                      // Font Weight (normal, bold)

// Sub Menu Items
sborderColor = "#000000"                    // Border Colour 
smenuBackground = "#6699CC"                 // Cell Background Colour
smenuHoverBackground = "#ffffff"            // Cell Background Colour on mouse rolloverr
sfontFace = "HelveticaNeue LightCond"                         // Font Face
sfontColour = "#000066"                     // Font Colour
sfontHoverColour = "#000066"                // Font Colour on mouse rollover
sfontSize = "10pt"                           // Font Size
sfontDecoration = "none"                    // Style of the link text (none, underline, overline, line-through)
sfontWeight = "bold"                      // Font Weight (normal, bold)



////// DO NOT EDIT BELOW THIS LINE  ///////////////////////////////////////////////////////////////////

// Browser Sniffer
var isIE = (document.getElementById && document.all)?true:false;
var isNS4 = (document.layers)?true:false;
var isNS6 = (document.getElementById && !document.all)?true:false;

var timer
var obj = (isIE)?"document.all":"document.getElementById"

// Default horizontal and vertical offsets
if (verticalOffset == 0 || verticalOffset == "") 
{
  verticalOffset = (orientation=="horizontal")?20:5
}

if (horizontalOffset == 0 || horizontalOffset == "") 
{
  horizontalOffset = (orientation=="horizontal")?-1:70
}

// Menu Styles
document.writeln ('<style>');
document.writeln ('.rcMenuStatic {font-family:'+fontFace+';font-size:'+fontSize+';color:'+fontColour+';font-weight:'+fontWeight+';background-color:'+menuBackground+'; cursor:hand; text-decoration:'+fontDecoration+'}');
document.writeln ('.rcMenuHover  {font-family:'+fontFace+';font-size:'+fontSize+';color:'+fontHoverColour+';font-weight:'+fontWeight+';background-color:'+menuHoverBackground+'; cursor:hand; text-decoration:'+fontDecoration+'}');
document.writeln ('.rcSubMenuStatic {font-family:'+sfontFace+';font-size:'+sfontSize+';color:'+sfontColour+';font-weight:'+sfontWeight+';text-decoration:'+sfontDecoration+';background-color:'+smenuBackground+'; cursor:hand}');
document.writeln ('.rcSubMenuHover  {font-family:'+sfontFace+';font-size:'+sfontSize+';color:'+sfontHoverColour+';font-weight:'+sfontWeight+';text-decoration:'+sfontDecoration+';background-color:'+smenuHoverBackground+'; cursor:hand}');
document.writeln ('</style>');

// Build and show the main menu items
function showMenus()
{
  if (orientation == "vertical")
  {
    document.writeln ('<table border="0" cellpadding="0" cellspacing="'+cellBorder+'" bgColor="'+borderColor+'">')
  }
  else
  {
    document.writeln ('<table border="0" cellpadding="0" cellspacing="'+cellBorder+'" bgColor="'+borderColor+'"><tr>')
  }  
  for (x=0; x<Menu.length; x++)
  {
    if (orientation=="vertical") document.writeln('<tr>')
    document.writeln ('<td onclick="tdMouseClick(\'mainLink'+x+'\')" onMouseOver="hoverMenu(); popDown('+x+', \'button'+x+'\'); " onMouseOut="clearMenu('+x+')" ><div id="button'+x+'"><table border="0" cellpadding="0" cellspacing="1" width="100%"><tr><td>&nbsp;</td><td class="rcMenuStatic" id="cell'+x+'" nowrap>');
    document.writeln ('<a id="mainLink'+x+'" href="'+Menu[x][1]+'" target="'+Menu[x][2]+'" class="rcMenuStatic">'+Menu[x][0]+'</a></td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>');
    document.writeln ('</tr></table></div></td>');    
    if (orientation=="vertical") document.writeln('</tr>')
  }
  if (orientation == "vertical")
  {
    document.writeln ('</table>');
  }
  else

  {
      document.writeln ('</tr></table>');
  }   

}  

// Build the sub menu items
  for (x=0; x<Menu.length; x++)
  { 
    if (subMenu[x].length > 0)
    {     
      document.writeln ('<div id="MENU'+x+'" style="visibility:hidden; position:absolute; z-index:2" >');
      document.writeln ('<table border="0" cellpadding="3" cellspacing="'+cellBorder+'" bgColor="'+sborderColor+'">');
      for (y=0; y<subMenu[x].length; y++)
      {
        document.writeln ('<tr><td id="subMenu'+x+y+'" class="rcSubMenuStatic" onMouseOver="hoverMenu(); highlightMenu(\'sub\','+x+','+y+')" onMouseOut="clearMenu('+x+');" onclick="tdMouseClick(\'subLink'+x+y+'\')" nowrap><a id="subLink'+x+y+'" href="'+subMenu[x][y][1]+'" target="'+subMenu[x][y][2]+'" class="rcSubMenuStatic">'+subMenu[x][y][0]+'</a></td></tr>');
      }
      document.writeln ('</table></div>');
    }
  }

// Change colour or menu and submenu items when the mouse hovers over.  
function highlightMenu(element,mainMenu,dropMenu,state)
{
  state=(state == "hover")?"rcMenuHover":"rcMenuStatic"
  if (element == "sub")
  {
    for (x=0; x < subMenu[mainMenu].length; x++)
    {
      eval(obj+'("subMenu'+mainMenu+x+'").className = "rcSubMenuStatic"')
      eval(obj+'("subLink'+mainMenu+x+'").className = "rcSubMenuStatic"')
    }
    eval(obj+'("subMenu'+mainMenu+dropMenu+'").className="rcSubMenuHover"')
    eval(obj+'("subLink'+mainMenu+dropMenu+'").className="rcSubMenuHover"')
  }
  else
  {
    eval(obj+'("cell'+mainMenu+'").className = "'+state+'"')
    eval(obj+'("mainLink'+mainMenu+'").className = "'+state+'"')
  }
}

// Find positioning for sub menus
function getOffset(obj, dim) 
{
  if(dim=="left") 
  {
    oLeft = obj.offsetLeft;
    while(obj.offsetParent!=null)
    {   
      oParent = obj.offsetParent
      oLeft += oParent.offsetLeft
      obj = oParent
    }
    return oLeft;
  }
  else if(dim=="top")
  {
    oTop = obj.offsetTop;
    while(obj.offsetParent!=null)
    {
      oParent = obj.offsetParent
      oTop += oParent.offsetTop
      obj = oParent
    }
    return oTop
  }
  else
  {
    alert("Error: invalid offset dimension '" + dim + "' in getOffset()")
    return false;
  }
}

// Show sub menus
function popDown(param, id)
{
  var menu;
  var button;

  if (id)
  {
    getOffset(eval(obj+'(id)'),'left');
    getOffset(eval(obj+'(id)'),'top');
  }
  n = 0;
  while (n < Menu.length)
  {

    //button = eval(obj+'("cell'+n+'")')
    menu = "MENU"+n
    if (param == n)
    {
        if (eval(obj+'(menu)'))
        {
          eval(obj+'(menu).style.visibility = "visible"')
          eval(obj+'(menu).style.left = oLeft + horizontalOffset;')
          eval(obj+'(menu).style.top = oTop + verticalOffset;')
        }
         highlightMenu('main',n,'','hover')
         if (subMenu[param].length > 0)
         {
           for (x=0; x<subMenu[param].length; x++)
           {
             eval (obj+'("subMenu'+param+x+'").className = "rcSubMenuStatic"')
             eval (obj+'("subLink'+param+x+'").className = "rcSubMenuStatic"')
           }
         }
      }
      else 
      {
        if (eval(obj+'(menu)'))
        {
          eval(obj+'(menu).style.visibility = "hidden"')
        }
        highlightMenu ('main',n,'','static')

      }
    n++
  }  
}

// Re-set timer for sub menus
function hoverMenu()
{
  if(timer)
  clearTimeout(timer)
}

// Set timer for sub menus
function clearMenu(menu)
{
  setDelay = subMenuDelay*1000
  delay = (subMenu[menu].length > 0)?setDelay:1
  
  timer = setTimeout("popDown("+(Menu.length + 1)+")",delay)
}

// when you click the box, perform the same function as if the user had clicked the hyperlink
function tdMouseClick(theElement)
{
  eval(obj+'(theElement).click()')
}
////// END MENU CODE  ///////////////////////////////////////////////////////////////////
//-->
</script>

<SCRIPT LANGUAGE="JavaScript">
<!-- Begin
var timeDelay = 2; // change delay time in seconds
var Pix = new Array
("houses/1000/1000_1.jpg" 
,"houses/1007/1007_1.jpg" 
,"houses/1008/1008_1.jpg" 
,"houses/1009/1009_1.jpg"
,"houses/1012/1012_1.jpg"
);
var howMany = Pix.length;
timeDelay *= 1000;
var PicCurrentNum = 0;
var PicCurrent = new Image();
PicCurrent.src = Pix[PicCurrentNum];
function startPix() {
setInterval("slideshow()", timeDelay);
}
function slideshow() {
PicCurrentNum++;
if (PicCurrentNum == howMany) {
PicCurrentNum = 0;
}
PicCurrent.src = Pix[PicCurrentNum];
document["ChangingPix"].src = PicCurrent.src;
}
//  End -->
</script>

</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0" OnLoad="startPix()">
<table width="814" border="0" align="center" cellpadding="0" cellspacing="0">
  <tr>
    <td colspan="11">
      <object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,29,0" width="814" height="185">
        <param name="movie" value="m5final.swf">
        <param name="quality" value="high">
        <embed src="m5final.swf" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash" width="814" height="185"></embed>
    </object></td>
  </tr>
  <tr> 
    <td width="678" bgcolor="FFFFCC"> 
      <script>showMenus()</script>
    </td>
    <td width="136" bgcolor="FFFFCC"> 
      <div align="right"><a href="/agents/index.cfm"><font color="#990000" size="2"><strong>LOGIN / REGISTER
        &gt;&gt;</strong></font> </a></div></td>
  </tr>
</table>
<table width="791" border="0" align="center" cellpadding="0" cellspacing="0" bgcolor="#FFFFCC">
  <tr> 
    <td colspan="6" bgcolor="#FFFFCC"><div align="center"><img src="images/772---horizontal-line.jpg" width="791" height="10"></div></td>
  </tr>
  <tr> 
    <td width="9" bgcolor="#990033">&nbsp;</td>
    <td bgcolor="#FFFFCC" width="218"><img src="images/TITLE---Our-Featured-Listin.jpg" width="220" height="25"></td>
    <td width="7" bgcolor="6699cc">&nbsp;</td>
    <td width="326" bgcolor="#FFFFCC"><img src="images/TITLE---National-Home-Searc.jpg" width="324" height="25"></td>
    <td bgcolor="6699cc">&nbsp;</td>
    <td bordercolor="#FFFFFF" bgcolor="#FFFFFF" width="221"><img src="images/TITLE---Real-Estate-News.jpg" width="220" height="25"></td>
    <td bgcolor="#FFFFCC"><font color="#FFFFFF">&nbsp;</font></td>
  </tr>
  <tr>
    <td rowspan="3" bgcolor="#FFFFCC">&nbsp;</td>
    <td align="center" valign="top" bgcolor="FFFFCC">&nbsp;</td>
    <td rowspan="3" bgcolor="FFFFCC"><img src="images/239---verticle-line2.jpg" width="6" height="205"></td>
    <td rowspan="3" bgcolor="#FFFFCC"> <font color="#CCCCCC"> 
      <object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,29,0" width="346" height="244" align="top">
        <param name="movie" value="fmEngine.swf">
        <param name="quality" value="high">
        <param name="BGCOLOR" value="#FFFFCC">
        <embed src="fmEngine.swf" width="346" height="244" align="top" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash" bgcolor="#E7DCC8
	  "></embed> </object>
    </font> </td>
    <td width="6" rowspan="3" bgcolor="FFFFCC"><img src="images/239---verticle-line2.jpg" width="6" height="205"></td>
    <td width="221" rowspan="3" bgcolor="FFFFCC"> <div style="border:1px grey solid; height:209px; width:220px; overflow-y:auto; overflow-x:auto; "> 
        <cfquery name="news" datasource="custom">
        select * from news 
        </cfquery>
        <cfoutput query="news"> 
          <hr width="100%">
          <font color="##000066" size="-2" face="Verdana, Arial, Helvetica, sans-serif">#dateformat(ndate,'m/d/yyyy')# 
          </font> <font size="-2" face="Verdana, Arial, Helvetica, sans-serif"> 
          <br>
          <b><a href="news.cfm?id=#id#" target="_blank"> <font color="##333333">#ntitle#</font> 
          </a></b></font> </cfoutput> </div></td>
    <td width="4" rowspan="3" bgcolor="#FFFFCC"><font color="#FFFFFF">&nbsp;</font></td>
  </tr>
  <tr> 
    <td align="center" valign="top" bgcolor="FFFFCC"> 
      <!--Featured Listings Script-->
      <p><!--img src="houses/1000/1000_1.jpg" name="ChangingPix" width="147" height="100" border="1"-->
	    <font size="2" face="Verdana">Agents, builders, and for sale buy owners, for a limited time post your listings with us.</font><br>
      <div align="center"><font size="2" face="Verdana">Start by clicking below</font></div> 
      </p>
    </td>
  </tr>
  <tr> 
    <td align="center" valign="top" bgcolor="FFFFCC"><table width="218" border="0" cellspacing="0" cellpadding="0">
        <tr> 
          <td><a href="state.cfm"><img src="images/FEATUREDLISTINGS-BUYERS2.jpg" width="220" height="27" border="0"></a></td>
        </tr>
        <tr> 
          <td><a href="/agents/signup.cfm?code=2"><img src="images/FEATUREDLISTINGS-SELLERS2.jpg" width="220" height="25" border="0"></a></td>
        </tr>
        <tr> 
          <td><a href="/agents/signup.cfm?code=1"><img src="images/FEATUREDLISTINGS-AGENTS2.jpg" width="220" height="26" border="0"></a></td>
        </tr>
        <tr> 
          <td><a href="/agents/signup.cfm?code=3"><img src="images/FEATUREDLISTING-BUILDERS2.jpg" width="220" height="27" border="0"></a></td>
        </tr>
      </table></td>
  </tr>
  <tr bgcolor="#FFFFCC"> 
    <td colspan="7"><div align="center"><img src="images/772---horizontal-line.jpg" width="791" height="10"></div></td>
  </tr>
  <tr bgcolor="#FFFFCC">
    <td height="40"><p>&nbsp;</p></td>
    <td height="40" align="left" valign="top">
	<div style="border:1px grey solid; height:150px; width:225px; overflow-y:auto; overflow-x:auto; ">
	<script type="text/javascript"><!--
google_ad_client = "pub-7937676824669820";
google_ad_width = 250;
google_ad_height = 250;
google_ad_format = "250x250_as";
google_ad_type = "text";
google_ad_channel ="";
google_color_border = "FDFFCA";
google_color_bg = "FDFFCA";
google_color_link = "990000";
google_color_url = "006699";
google_color_text = "000000";
//--></script>
<script type="text/javascript"
  src="http://pagead2.googlesyndication.com/pagead/show_ads.js">
</script>
</div>
</td>
    <td height="40"><p><img src="images/239---verticle-line2.jpg" width="6" height="150"></p></td>
    <td height="40" align="left" valign="top" bgcolor="#FFFFCC"><script language="javascript" src="http://www.bankrate.com/realfc/jsfeeds/realfc-mtg.js"></script></td>
    <td height="40"><p><img src="images/239---verticle-line2.jpg" width="6" height="150"></p></td>
    <td height="40" valign="top">
	<a href="http://www.dpbolvw.net/7j115qgpmgo35AC795535474B875" target="_blank" onmouseover="window.status='http://www.reliacredit.com/cj.php';return true;" onmouseout="window.status=' ';return true;">
<img src="http://www.ftjcfx.com/jn121m-3sywHJOQLNJJHJILIPMLJ" alt="" border="0"></a>

	</td>
    <td height="40"><p>&nbsp;</p></td>
  </tr>
  <tr bgcolor="#FFFFCC">
    <td height="19" colspan="6"><div align="center"><img src="images/772---horizontal-line.jpg" width="791" height="10"></div></td>
    <td height="19">&nbsp;</td>
  </tr>
  <tr> 
    <td bgcolor="#FFFFCC">&nbsp;</td>
    <td colspan="6" valign="top" bgcolor="FFFFCC"> 
     <!-- Search Google -->
<center>
<form method="get" action="http://www.google.com/custom" target="_top">
<table width="801" align="left" bgcolor="#ffffcc">
<tr>
<td width="101" height="34" align="left" valign="top" nowrap="nowrap">
<a href="http://www.google.com"><img src="images/Logo_25wht.gif" width="75" height="32" border="0"></a></img></a>
</td>
<td width="196" valign="middle">
<input type="text" name="q" size="31" maxlength="255" value=""></input></td>
<td width="226" valign="middle">
<input type="submit" name="sa" value="Search"></input>
<input type="hidden" name="client" value="pub-7937676824669820"></input>
<input type="hidden" name="forid" value="1"></input>
<input type="hidden" name="ie" value="ISO-8859-1"></input>
<input type="hidden" name="oe" value="ISO-8859-1"></input>
<input type="hidden" name="cof" value="GALT:#990000;GL:1;DIV:#336699;VLC:336699;AH:center;BGC:FFFFCC;LBGC:990000;ALC:CC0000;LC:CC0000;T:000033;GFNT:6699CC;GIMP:6699CC;LH:150;LW:300;L:http://www.4featuredhomes.com/images/FHE-logo.jpg;S:http://www.4FeaturedHomes.com;FORID:1;"></input>
<input type="hidden" name="hl" value="en"></input>
<input type="hidden" name="hl" value="en"></input></td>
<td width="258" valign="middle"><div align="center"><font color="99000" size="2" face="Verdana"><a href="http://featuredhomes.proboards51.com/">FHE HURRICANE MESSAGE BOARD </a></font>
      <a href="message.cfm"><font color="99000">
    <!--Weather Code -->
  
    <!-- End weather code-->
      </font></a></div></td>
</tr>
<tr align="center">
  <td height="12" colspan="4" valign="top" nowrap="nowrap"><img src="images/772---horizontal-line.jpg" width="791" height="10"></td>
</tr>
<tr align="center">
  <td colspan="4" valign="top" nowrap="nowrap">
      <!-- Counter code-->
      <cfquery name="hitcount" datasource="custom">
    select ctr
    from dbo.counter
    where id='1'
      </cfquery>
      <cfset newct=#hitcount.ctr# + 1>
      <cfquery name="updatecount" datasource="custom">
    update counter set ctr=#newct# where id='1'
      </cfquery>
     <div align="center">
	 <cfoutput query="hitcount"><font face="Verdana" color="990000" size="2">YOU ARE VISTOR NUMBER 000#ctr#</font></cfoutput>
	 </div>
      <!--End Counter Code-->	  </td>
  </tr>
</table>
</form>
</center>
<!-- Search Google --> 

      <!-- <div align="center"><font color="#0000FF" size="1" face="Arial, Helvetica, sans-serif">
	      <a href="/lookup.cfm?id=AL">Alabama</a> | 
			  <a href="/lookup.cfm?id=AK">Alaska</a> | 
			  <a href="/lookup.cfm?id=AZ">Arizona</a> | 
			  <a href="/lookup.cfm?id=AR">Arkansas</a> | 
			  <a href="/lookup.cfm?id=CA">California</a> | 
			  <a href="/lookup.cfm?id=CO">Colorado</a> | 
			  <a href="/lookup.cfm?id=CT">Connecticut</a> | 
			  <a href="/lookup.cfm?id=DE">Delaware</a> | 
			  <a href="/lookup.cfm?id=DC">District of Columbia</a> | 
			  <a href="/lookup.cfm?id=FL">Florida</a> | 
			  <a href="/lookup.cfm?id=GA">Georgia</a> | 
			  <a href="/lookup.cfm?id=HI">Hawaii</a> | 
              <a href="/lookup.cfm?id=ID">Idaho</a> | 
              <a href="/lookup.cfm?id=IL">Illinois</a> | 
              <a href="/lookup.cfm?id=IN">Indiana</a> | 
              <a href="/lookup.cfm?id=IA">Iowa</a> | 
              <a href="/lookup.cfm?id=KS">Kansas</a> | 
              <a href="/lookup.cfm?id=KY">Kentucky</a> | 
              <a href="/lookup.cfm?id=LA">Louisiana</a> | 
              <a href="/lookup.cfm?id=ME">Maine</a> | 
              <a href="/lookup.cfm?id=MD">Maryland</a> | 
              <a href="/lookup.cfm?id=MA">Massachusets</a> | 
              <a href="/lookup.cfm?id=MI">Michigan</a> | 
              <a href="/lookup.cfm?id=MN">Minnesota</a> | 
              <a href="/lookup.cfm?id=MS">Mississippi</a> | 
              <a href="/lookup.cfm?id=MO">Missouri</a> | 
              <a href="/lookup.cfm?id=MT">Montana</a> | 
              <a href="/lookup.cfm?id=NE">Nebraska</a> | 
              <a href="/lookup.cfm?id=NV">Nevada</a> | 
              <a href="/lookup.cfm?id=NH">New Hampshire</a> |  
              <a href="/lookup.cfm?id=NJ">New Jersey</a> | 
              <a href="/lookup.cfm?id=NM">New Mexico</a> | 
              <a href="/lookup.cfm?id=NY">New York</a> | 
              <a href="/lookup.cfm?id=NC"><br>
              North Carolina</a> | 
              <a href="/lookup.cfm?id=ND">North Dakota</a> | 
              <a href="/lookup.cfm?id=OH">Ohio</a> | 
              <a href="/lookup.cfm?id=OK">Oklahoma</a> | 
              <a href="/lookup.cfm?id=OR">Oregon</a> | 
              <a href="/lookup.cfm?id=PA">Pennsylvania</a> | 
              <a href="/lookup.cfm?id=RI">Rhode Island</a> | 
              <a href="/lookup.cfm?id=SC">South Carolina</a> | 
              <a href="/lookup.cfm?id=SD">South Dakota</a> | 
              <a href="/lookup.cfm?id=TN">Tennessee</a> | 
              <a href="/lookup.cfm?id=TX">Texas</a> | 
              <a href="/lookup.cfm?id=UT">Utah</a> | 
              <a href="/lookup.cfm?id=VT">Vermont</a> | 
              <a href="/lookup.cfm?id=VA">Virginia</a> | 
              <a href="/lookup.cfm?id=WA">Washington</a> | 
              <a href="/lookup.cfm?id=WV">West Virginia</a> | 
              <a href="/lookup.cfm?id=WI">Wisconsin</a> | 
    <a href="/lookup.cfm?id=WY">Wyoming</a></font></div> -->
    </td>
  </tr>
  <tr bgcolor="#6699cc"> 
    <td colspan="2" bgcolor="#6699cc"> <div align="left"><font color="#FFFFFF" size="1" face="Arial, Helvetica, sans-serif"> 
    <a href="aboutus.cfm">About us</a></font></div></td>
    <td colspan="5"> <div align="right"><font color="#FFFFFF" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
</table>
</BODY>
</HTML>
