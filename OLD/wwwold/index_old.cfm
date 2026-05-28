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
	 subMenu[0][0] = new Array ("Agent", "","_top")
     subMenu[0][1] = new Array ("Broker", "","_top")
	 subMenu[0][2] = new Array ("For Sale by Owner", "","_top")
	 subMenu[0][3] = new Array ("Builders", "","_top")
   
   Menu[1] = new Array("SERVICES", "","_top") 
     subMenu[1] = new Array()
     subMenu[1][0] = new Array ("Moving Service", "","_top")
     subMenu[1][1] = new Array ("Setting up Utilities", "","_top")
     subMenu[1][2] = new Array ("Mortgage Services", "","_top")
	 subMenu[1][3] = new Array ("Community data tool", "","_top")
	 subMenu[1][4] = new Array ("CMA Tools", "","_top")      

   Menu[2] = new Array("FHE NEWS", "","_top")
     subMenu[2] = new Array() 
	 
   Menu[3] = new Array("ABOUT US", "","_top")
     subMenu[3] = new Array() 
 	  
	Menu[4] = new Array("CONTACT US", "","_top")
     subMenu[4] = new Array() 


////// FORMAT MENU  ///////////////////////////////////////////////////////////////////
orientation = "horizontal"                 // Orientation of menu.  (horizontal, vertical)
cellPadding = 5                            // Cell Padding
cellBorder = 0                            // Include table border (for no border, enter 0)
verticalOffset = 0                        // Vertical offset of Sub Menu. (if set to 0, default offset will be used)
horizontalOffset = 0                     // Horizontal offset of Sub Menu. (if set to 0, default offset will be used)
subMenuDelay = 2                           // Time sub menu stays visible for (in seconds)

// Main Menu Items
borderColor = ""                    // Border Colour 
menuBackground = "#ffffff"                 // Cell Background Colour
menuHoverBackground = "#ffffff"            // Cell Background Colour on mouse rollover
fontFace = "HelveticaNeue LightCond"                         // Font Face
fontColour = "#666666"                     // Font Colour
fontHoverColour = "#666666"                // Font Colour on mouse rollover
fontSize = "10pt"                           // Font Size
fontDecoration = "none"                    // Style of the link text (none, underline, overline, line-through)
fontWeight = "bold"                      // Font Weight (normal, bold)

// Sub Menu Items
sborderColor = "#000000"                    // Border Colour 
smenuBackground = "#eeeeee"                 // Cell Background Colour
smenuHoverBackground = "#ffffff"            // Cell Background Colour on mouse rolloverr
sfontFace = "HelveticaNeue LightCond"                         // Font Face
sfontColour = "#666666"                     // Font Colour
sfontHoverColour = "#666666"                // Font Colour on mouse rollover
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
    document.writeln ('<td onclick="tdMouseClick(\'mainLink'+x+'\')" onMouseOver="hoverMenu(); popDown('+x+', \'button'+x+'\'); " onMouseOut="clearMenu('+x+')" ><div id="button'+x+'"><table border="0" cellpadding="'+cellPadding+'" cellspacing="0" width="100%"><tr><td class="rcMenuStatic" id="cell'+x+'" nowrap>');
    document.writeln ('<a id="mainLink'+x+'" href="'+Menu[x][1]+'" target="'+Menu[x][2]+'" class="rcMenuStatic">'+Menu[x][0]+'</a></td>');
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
      document.writeln ('<table border="0" cellpadding="'+cellPadding+'" cellspacing="'+cellBorder+'" bgColor="'+sborderColor+'">');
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
</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<table width="772" border="0" align="center" cellpadding="0" cellspacing="0">
  <tr> 
    <td colspan="11"><object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,29,0" width="774" height="285">
        <param name="movie" value="preload.swf">
        <param name="quality" value="high">
        <embed src="preload.swf" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash" width="774" height="285"></embed></object></td>
  </tr>
  <tr> 
    <td width="573"><script>showMenus()</script></td>
    <td width="201"><div align="right"><a href="/agents/index.cfm"><font color="#000066" size="2" face="HelveticaNeue LightCond"><strong>AGENT/SELLER 
        LOGIN &gt;&gt;</strong></font> </a></div></td>
  </tr>
</table>
<table width="772" border="0" align="center" cellpadding="0" cellspacing="0">
  <tr> 
    <td colspan="7"><img src="images/772---horizontal-line.jpg" width="772" height="10"></td>
  </tr>
  <tr> 
    <td width="11">&nbsp;</td>
    <td width="324"><img src="images/TITLE---Blue---National-Hom.jpg" width="324" height="25"></td>
    <td width="8">&nbsp;</td>
    <td width="220"><img src="images/TITLE---Blue---Real-Estate-.jpg" width="220" height="25"></td>
    <td>&nbsp;</td>
    <td><img src="images/TITLE---Blue---Our-Featured.jpg" width="197" height="25"></td>
    <td>&nbsp;</td>
  </tr>
  <tr> 
    <td><img src="images/239%20-%20vertical%20line.png" width="8" height="231"></td>
    <td rowspan="2" valign="bottom"> <object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,29,0" width="324" height="195" align="absbottom">
      <param name="movie" value="fmEngine.swf">
      <param name="quality" value="high">
      <embed src="fmEngine.swf" width="500" height="195" align="absbottom" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash"></embed>
    </object> </td>
    <td><img src="images/239%20-%20vertical%20line.png" width="8" height="231"></td>
    <td><div style="border:1px grey solid; height:209px; width:220px; overflow-y:auto; overflow-x:auto; "> 
        <font color="#999999">
        <cfquery name="news" datasource="custom">
        select * from news 
        </cfquery>
        <cfoutput query="news"> <font size="2" face="HelveticaNeue LightCond"><br>#dateformat(ndate,'m/d/yyyy')#<br>
          <b><a href="news.cfm?id=#id#" target="_blank"><font color="##666666">#ntitle#</font></a></b></font> 
        </cfoutput></font><font color="#666666"><cfoutput query="news"></cfoutput></font><cfoutput query="news"><br>
          <br>
        </cfoutput> </div></td>
    <td width="8"><img src="images/239%20-%20vertical%20line.png" width="8" height="231"></td>
    <td width="213"><a href="g.htm"><img src="images/temp---featured-listing.jpg" width="197" height="209" border="0"></a></td>
    <td width="1">&nbsp;</td>
  </tr>
  <tr> 
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td colspan="3">&nbsp;</td>
  </tr>
  <tr> 
    <td colspan="7"><img src="images/772---horizontal-line.jpg" width="772" height="10"></td>
  </tr>
  <tr> 
    <td>&nbsp;</td>
    <td><img src="images/Title---Blue---Agent-Direct.jpg" width="324" height="25"></td>
    <td>&nbsp;</td>
    <td colspan="4"><img src="images/Title-Blue-Select-a-State.jpg" width="427" height="25"></td>
  </tr>
  <tr> 
    <td><img src="images/169--vertical-line.jpg" width="8" height="165"></td>
    <td><img src="images/TEXT---Getting-Started-Inst.jpg" width="298" height="154"></td>
    <td><img src="images/169--vertical-line.jpg" width="8" height="165"></td>
    <td colspan="4"> <table width="435">
        <tr> 
          <td width="104"><font color="#666666" size="1" face="Arial, Helvetica, sans-serif"><a href="/lookup.cfm?id=AL">Alabama</a><br />
            <a href="/lookup.cfm?id=AK">Alaska</a><br />
            <a href="/lookup.cfm?id=AZ">Arizona</a><br />
            <a href="/lookup.cfm?id=AR">Arkansas</a><br />
            <a href="/lookup.cfm?id=CA">California</a><br />
            <a href="/lookup.cfm?id=CO">Colorado</a><br />
            <a href="/lookup.cfm?id=CT">Connecticut</a><br />
            <a href="/lookup.cfm?id=DE">Delaware</a><br />
            <a href="/lookup.cfm?id=DC">District of Columbia</a><br />
            <a href="/lookup.cfm?id=FL">Florida</a><br />
            </font> </td>
          <td width="66" valign="top"> <font color="#666666" size="1" face="Arial, Helvetica, sans-serif"> 
            <a href="/lookup.cfm?id=GA">Georgia</a><br />
            <a href="/lookup.cfm?id=HI">Hawaii</a><br />
            <a href="/lookup.cfm?id=ID">Idaho</a><br />
            <a href="/lookup.cfm?id=IL">Illinois</a><br />
            <a href="/lookup.cfm?id=IN">Indiana</a><br />
            <a href="/lookup.cfm?id=IA">Iowa</a><br />
            <a href="/lookup.cfm?id=KS">Kansas</a><br />
            <a href="/lookup.cfm?id=KY">Kentucky</a><br />
            <a href="/lookup.cfm?id=LA">Louisiana</a><br />
            <a href="/lookup.cfm?id=ME">Maine</a><br />
            </font> </td>
          <td width="80" valign="top"> <font color="#666666" size="1" face="Arial, Helvetica, sans-serif"> 
            <a href="/lookup.cfm?id=MD">Maryland</a><br />
            <a href="/lookup.cfm?id=MA">Massachusets</a><br />
            <a href="/lookup.cfm?id=MI">Michigan</a><br />
            <a href="/lookup.cfm?id=MN">Minnesota</a><br />
            <a href="/lookup.cfm?id=MS">Mississippi</a><br />
            <a href="/lookup.cfm?id=MO">Missouri</a><br />
            <a href="/lookup.cfm?id=MT">Montana</a><br />
            <a href="/lookup.cfm?id=NE">Nebraska</a><br />
            <a href="/lookup.cfm?id=NV">Nevada</a><br />
            <a href="/lookup.cfm?id=NH">New Hampshire</a><br />
            </font> </td>
          <td width="83" valign="top"> <font color="#666666" size="1" face="Arial, Helvetica, sans-serif"> 
            <a href="/lookup.cfm?id=NJ">New Jersey</a><br />
            <a href="/lookup.cfm?id=NM">New Mexico</a><br />
            <a href="/lookup.cfm?id=NY">New York</a><br />
            <a href="/lookup.cfm?id=NC">North Carolina</a><br />
            <a href="/lookup.cfm?id=ND">North Dakota</a><br />
            <a href="/lookup.cfm?id=OH">Ohio</a><br />
            <a href="/lookup.cfm?id=OK">Oklahoma</a><br />
            <a href="/lookup.cfm?id=OR">Oregon</a><br />
            <a href="/lookup.cfm?id=PA">Pennsylvania</a><br />
            <a href="/lookup.cfm?id=RI">Rhode Island</a><br />
            </font> </td>
          <td width="78"> <font color="#666666" size="1" face="Arial, Helvetica, sans-serif"> 
            <a href="/lookup.cfm?id=SC">South Carolina</a><br />
            <a href="/lookup.cfm?id=SD">South Dakota</a><br />
            <a href="/lookup.cfm?id=TN">Tennessee</a><br />
            <a href="/lookup.cfm?id=TX">Texas</a><br />
            <a href="/lookup.cfm?id=UT">Utah</a><br />
            <a href="/lookup.cfm?id=VT">Vermont</a><br />
            <a href="/lookup.cfm?id=VA">Virginia</a><br />
            <a href="/lookup.cfm?id=WA">Washington</a><br />
            <a href="/lookup.cfm?id=WV">West Virginia</a><br />
            <a href="/lookup.cfm?id=WI">Wisconsin</a><br />
            <a href="/lookup.cfm?id=WY">Wyoming</a></font></td>
        </tr>
      </table></td>
  </tr>
  <tr> 
    <td colspan="7" bgcolor="#CCCCCC"><div align="right"><font color="#666666" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
</table>
</BODY>
</HTML>
