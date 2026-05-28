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

   Menu[0] = new Array("SEARCH", "http://www.4featuredhomes.com","_top")
     subMenu[0] = new Array()       

   Menu[1] = new Array("SERVICES", "./services.cfm","_top") 
     subMenu[1] = new Array()
     subMenu[1][0] = new Array ("Mortgage Services", "","_top")
     subMenu[1][1] = new Array ("Buyer Services", "","_top")
     subMenu[1][2] = new Array ("Seller Services", "","_top")       

   Menu[2] = new Array("SOLUTIONS", "","_top")
     subMenu[2] = new Array() 
	 subMenu[2][0] = new Array ("Agent Solutions", "","_top")
     subMenu[2][1] = new Array ("Broker Solutions", "","_top")

   Menu[3] = new Array("MEMBERS", "","_top") 
     subMenu[3] = new Array()
     subMenu[3][0] = new Array ("Members Log in", "/auth/login.cfm","_top")
     subMenu[3][1] = new Array ("Real Estate Lead Program", "","_top")
	 subMenu[3][2] = new Array ("Listing Packages", "","_top")

   Menu[4] = new Array("ABOUT US", "","_top")
     subMenu[4] = new Array() 
 	 
	Menu[5] = new Array("FHE NEWS", "","_top")
     subMenu[5] = new Array() 
	 
	Menu[6] = new Array("CONTACT US", "","_top")
     subMenu[6] = new Array() 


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
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1"></HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<table width="772" border="0" align="center" cellpadding="0" cellspacing="0">
  <tr> 
    <td colspan="11"><object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,29,0" width="774" height="185">
        <param name="movie" value="preload.swf">
        <param name="quality" value="high">
        <embed src="preload.swf" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash" width="774" height="185"></embed></object></td>
  </tr>
  <tr> 
    <td width="573"><script>showMenus()</script></td>
    <td width="201"><div align="right"><a href="/agents/index.cfm"><font color="#666666" size="2" face="HelveticaNeue LightCond"><strong>AGENT/SELLER 
        LOGIN &gt;&gt;</strong></font> </a></div></td>
  </tr>
</table>
<table width="784" border="0" align="center" cellpadding="0" cellspacing="0">
  <tr> 
    <td colspan="7" bgcolor="#FFFFFF"><img src="file:///C|/Documents%20and%20Settings/Robi%20Das/Desktop/wwwroot/images/772---horizontal-line.jpg" width="772" height="10"></td>
  </tr>
  <tr> 
    <td width="11" bgcolor="#FFFFFF">&nbsp;</td>
    <td width="325" bgcolor="#CCCCCC">&nbsp;</td>
    <td width="9" bgcolor="#CCCCCC">&nbsp;</td>
    <td width="220" bgcolor="#CCCCCC">&nbsp;</td>
    <td bgcolor="#CCCCCC">&nbsp;</td>
    <td bordercolor="#FFFFFF" bgcolor="#FFFFFF">&nbsp;</td>
    <td bgcolor="#CCCCCC">&nbsp;</td>
  </tr>
  <tr> 
    <td bgcolor="#FFFFFF"><font color="#CCCCCC"><img src="file:///C|/Documents%20and%20Settings/Robi%20Das/Desktop/wwwroot/images/239%20-%20vertical%20line.png" width="8" height="231"></font></td>
    <td valign="bottom" bgcolor="#CCCCCC"> <font color="#CCCCCC">&nbsp; </font></td>
    <td bgcolor="#CCCCCC"><font color="#CCCCCC"><img src="file:///C|/Documents%20and%20Settings/Robi%20Das/Desktop/wwwroot/images/239%20-%20vertical%20line.png" width="8" height="231"></font></td>
    <td bgcolor="#CCCCCC"> <div style="border:1px grey solid; height:209px; width:220px; overflow-y:auto; overflow-x:auto; "> 
        <font color="#CCCCCC"><cfoutput query="news"><br>
          <br>
          <br>
        </cfoutput> </font></div></td>
    <td width="9" bgcolor="#CCCCCC"><font color="#CCCCCC"><img src="file:///C|/Documents%20and%20Settings/Robi%20Das/Desktop/wwwroot/images/239%20-%20vertical%20line.png" width="8" height="231"></font></td>
    <td width="209" bgcolor="#CCCCCC"><font color="#CCCCCC"><br>
      </font></td>
    <td width="1" bgcolor="#CCCCCC">&nbsp;</td>
  </tr>
  <tr> 
    <td colspan="7" bgcolor="#FFFFFF"><img src="file:///C|/Documents%20and%20Settings/Robi%20Das/Desktop/wwwroot/images/772---horizontal-line.jpg" width="772" height="10"></td>
  </tr>
  <tr bgcolor="#999999"> 
    <td colspan="7"> <div align="right"><font color="#333333" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation</font><font color="#000066" size="1" face="Arial, Helvetica, sans-serif">.</font></div></td>
  </tr>
</table>
</BODY>
</HTML>
