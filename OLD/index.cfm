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
Menu[0] = new Array("CONTACT US", "/contactus.cfm","_top")
     subMenu[0] = new Array() 
  
Menu[1] = new Array("SOLUTIONS", "","_top")
     subMenu[1] = new Array() 
	 subMenu[1][0] = new Array ("Buyers", "state.cfm","_top")
     subMenu[1][1] = new Array ("Agent/Broker", "/agents/signup.cfm?code=1","_top")
	 subMenu[1][2] = new Array ("For Sale by Owner", "/agents/signup.cfm?code=2","_top")
	 subMenu[1][3] = new Array ("Builders", "/agents/signup.cfm?code=3","_top")

////// FORMAT MENU  ///////////////////////////////////////////////////////////////////
orientation = "horizontal"                 // Orientation of menu.  (horizontal, vertical)
cellPadding = 0                          // Cell Padding
cellBorder = 0                            // Include table border (for no border, enter 0)
verticalOffset = 0                        // Vertical offset of Sub Menu. (if set to 0, default offset will be used)
horizontalOffset = 0                     // Horizontal offset of Sub Menu. (if set to 0, default offset will be used)
subMenuDelay = 2                           // Time sub menu stays visible for (in seconds)

// Main Menu Items
borderColor = ""                    // Border Colour 
menuBackground = "#CCCCCC"                 // Cell Background Colour
menuHoverBackground = "#CCCCCC"            // Cell Background Colour on mouse rollover
fontFace = "Verdana"                         // Font Face
fontColour = "#000033"                     // Font Colour
fontHoverColour = "#FFFFFF"                // Font Colour on mouse rollover
fontSize = "7pt"                           // Font Size
fontDecoration = "none"                    // Style of the link text (none, underline, overline, line-through)
fontWeight = "bold"                      // Font Weight (normal, bold)

// Sub Menu Items
sborderColor = "#000000"                    // Border Colour 
smenuBackground = "#999999"                 // Cell Background Colour
smenuHoverBackground = "#999999"            // Cell Background Colour on mouse rolloverr
sfontFace = "Verdana"                         // Font Face
sfontColour = "#ffffff"                     // Font Colour
sfontHoverColour = "#000000"                // Font Colour on mouse rollover
sfontSize = "7pt"                           // Font Size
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
    document.writeln ('<a id="mainLink'+x+'" href="'+Menu[x][1]+'" target="'+Menu[x][2]+'" class="rcMenuStatic">'+Menu[x][0]+'</a></td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>');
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
////// END MENU CODE  ////////////////////////////////////////////////////////////////
//-->
</script>
</HEAD>

<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<script language="JavaScript"> 

function openDir( form ) { 

	var newIndex = form.fieldname.selectedIndex; 

	if ( newIndex == 0 ) { 

		alert( "Please select a location!" ); 

	} else { 

		cururl = form.fieldname.options[ newIndex ].value; 

		window.location.assign( cururl ); 

	} 

} 

</script> 

<table width="775" border="0" align="center" cellpadding="0" cellspacing="0">
  <tr>
    <td colspan="11"> <object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,29,0" width="774" height="285">
        <param name="movie" value="preload.swf">
        <param name="quality" value="high">
        <embed src="preload.swf" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash" width="774" height="285"></embed></object></td>
  </tr>
  <tr> 
    <td width="621" bgcolor="#CCCCCC"> 
     <script>showMenus()</script>
    </td>
    <td width="154" align="right" valign="top" bgcolor="#CCCCCC"> 
      <div align="right"><a href="/agents/index.cfm"><font color="#000033" size="1" face="Verdana, Arial, Helvetica, sans-serif"><strong>LOGIN 
        / REGISTER &gt;&gt;</strong></font> </a></div></td>
  </tr>
</table>
<table width="774" border="0" align="center" cellpadding="0" cellspacing="0" bgcolor="#FFFFFF">
<form name="form" action="results.cfm?search=2" method="post">
<input type="hidden" name="type" value="">
<input type="hidden" name="price1" value="">
<input type="hidden" name="price2" value="">
<input type="hidden" name="bedrooms" value="">
<input type="hidden" name="bathrooms" value="">
<input type="hidden" name="garage" value="">
<input type="hidden" name="pool" value="">
<input type="hidden" name="waterfront" value="">
  <tr> 
    <td colspan="6" bgcolor="#FFFFFF"><div align="center"></div></td>
  </tr>
  <tr> 

    <td height="24" bgcolor="#CCCCCC">&nbsp;</td>
    <td width="163" bgcolor="#CCCCCC"><img src="images/TITLE---Search-FHE-Listing.jpg" width="135" height="25"></td>
    <td width="1" bgcolor="#CCCCCC">&nbsp;</td>
    <td width="369" bgcolor="#CCCCCC"><img src="images/TITLE-Search-Nationwide.jpg" width="135" height="25"></td>
    <td bgcolor="#CCCCCC">&nbsp;</td>
    <td width="236" colspan="2" bordercolor="#FFFFFF" bgcolor="#CCCCCC"><font color="#FFFFFF"><img src="images/TITLE---new-at-fhe.jpg" width="135" height="25"></font></td>
  </tr>
  <tr> 
    <td width="4" height="21" bgcolor="#CCCCCC">&nbsp;</td>
    <td colspan="6" bgcolor="#CCCCCC"> <hr></td>
  </tr>
  <tr> 
    <td rowspan="8" bgcolor="#CCCCCC">&nbsp;</td>
    <td align="left" valign="top" bgcolor="#CCCCCC"><img src="images/TITLE-select-a-state.jpg" width="83" height="16"></td>
    <td rowspan="8" bgcolor="#CCCCCC"><img src="images/239-vertical-line.jpg" width="1" height="239"></td>
    <td rowspan="8" valign="bottom" bgcolor="#CCCCCC"> <font color="#CCCCCC"> 
      <object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,29,0" width="346" height="244" align="texttop">
        <param name="movie" value="fmEngine.swf">
        <param name="quality" value="high">
        <param name="BGCOLOR" value="#CCCCCC">
        <embed src="fmEngine.swf" width="346" height="244" align="texttop" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash" bgcolor="#CCCCCC"></embed> 
      </object>
      <br>
      </font> </td>
    <td width="1" rowspan="8" bgcolor="#CCCCCC"><img src="images/239-vertical-line.jpg" width="1" height="239"></td>
    <td colspan="2" rowspan="8" bgcolor="#CCCCCC">
	<table width="237" border="0" cellspacing="0" cellpadding="0">
        <tr> 
          <td width="237"><object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,29,0" width="210" height="110">
              <param name="movie" value="lowerad.swf">
              <param name="quality" value="high">
              <embed src="lowerad.swf" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash" width="210" height="110"></embed></object></td>
        </tr>
        <tr> 
          <td><img src="images/FreeTrial-Button.jpg" width="199" height="64"></td>
        </tr>
        <tr> 
          <td>
		 <img src="images/TITLE---Services.jpg">
		  </td>
        </tr>
        <tr> 
          <td>
		  
			</td>
        </tr>
        <tr> 
        <td height="24">
		 <select name="fieldname" size="1" onChange="openDir( this.form )"> 
          <option>Choose One</option> 
          <option value=http://www.4featuredhomes.com/state.cfm>Buyers</option> 
          <option value=http://www.4featuredhomes.com/agents/signup.cfm?code=1>Agent/Broker</option>
          <option value=http://www.4featuredhomes.com/agents/signup.cfm?code=2>For Sale by Owner</option>
          <option value=http://www.4featuredhomes.com/agents/signup.cfm?code=3>Builders</option>
          </select>
        </td>
        </tr>
      </table>
    </td>
  </tr>
  <tr> 
    <td align="left" valign="top" bgcolor="#CCCCCC">
	<select name="State" width="15">
                    <option value="">--</option>
                    <option value="AA">AA</option>
                    <option value="AE">AE</option>
                    <option value="AK">AK</option>
                    <option value="AL">AL</option>
                    <option value="AP">AP</option>
                    <option value="AR">AR</option>
                    <option value="AS">AS</option>
                    <option value="AZ">AZ</option>
                    <option value="CA">CA</option>
                    <option value="CO">CO</option>
                    <option value="CT">CT</option>
                    <option value="DC">DC</option>
                    <option value="DE">DE</option>
                    <option value="FL">FL</option>
                    <option value="FM">FM</option>
                    <option value="GA">GA</option>
                    <option value="GU">GU</option>
                    <option value="HI">HI</option>
                    <option value="IA">IA</option>
                    <option value="ID">ID</option>
                    <option value="IL">IL</option>
                    <option value="IN">IN</option>
                    <option value="KS">KS</option>
                    <option value="KY">KY</option>
                    <option value="LA">LA</option>
                    <option value="MA">MA</option>
                    <option value="MD">MD</option>
                    <option value="ME">ME</option>
                    <option value="MH">MH</option>
                    <option value="MI">MI</option>
                    <option value="MN">MN</option>
                    <option value="MO">MO</option>
                    <option value="MP">MP</option>
                    <option value="MS">MS</option>
                    <option value="MT">MT</option>
                    <option value="NC">NC</option>
                    <option value="ND">ND</option>
                    <option value="NE">NE</option>
                    <option value="NH">NH</option>
                    <option value="NJ">NJ</option>
                    <option value="NM">NM</option>
                    <option value="NV">NV</option>
                    <option value="NY">NY</option>
                    <option value="OH">OH</option>
                    <option value="OK">OK</option>
                    <option value="OR">OR</option>
                    <option value="PA">PA</option>
                    <option value="PR">PR</option>
                    <option value="PW">PW</option>
                    <option value="RI">RI</option>
                    <option value="SC">SC</option>
                    <option value="SD">SD</option>
                    <option value="TN">TN</option>
                    <option value="TX">TX</option>
                    <option value="UT">UT</option>
                    <option value="VA">VA</option>
                    <option value="VI">VI</option>
                    <option value="VT">VT</option>
                    <option value="WA">WA</option>
                    <option value="WI">WI</option>
                    <option value="WV">WV</option>
                    <option value="WY">WY</option>
                  </select>
	</td>
  </tr>
  <tr> 
    <td align="left" valign="top" bgcolor="#CCCCCC"><img src="images/TITLE---select-a-city.jpg" width="83" height="16"></td>
  </tr>
  <tr> 
    <td align="left" valign="top" bgcolor="#CCCCCC">
	<input name="city" type="text" size="15" maxlength="50" value="">
	</td>
  </tr>
  <tr> 
    <td align="left" valign="top" bgcolor="#CCCCCC"><img src="images/TITLE-price-range.jpg" width="83" height="16"></td>
  </tr>
  <tr> 
    <td align="left" valign="top" bgcolor="#CCCCCC">
	<select name="price">
<option value="">Select One</option>
<option value="Less than $150,000">Less than $150,000</option>
<option value="$150,000 - $200,000">$150,000 - $200,000</option>
<option value="$200,000 - $250,000">$200,000 - $250,000</option>
<option value="$250,000 - $300,000">$250,000 - $300,000</option>
<option value="$300,000 - $350,000">$300,000 - $350,000</option>
<option value="$350,000 - $400,000">$350,000 - $400,000</option>
<option value="$400,000 - $500,000">$400,000 - $500,000</option>
<option value="$500,000 - $600,000">$500,000 - $600,000</option>
<option value="$600,000 - $700,000">$600,000 - $700,000</option>
<option value="$700,000 - $800,000">$700,000 - $800,000</option>
<option value="$800,000 - $900,000">$800,000 - $900,000</option>
<option value="$900,000 - $1,000,000">$900,000 - $1,000,000</option>
<option value="Over $1,000,000">Over $1,000,000</option>
</select>
</td>
  </tr>
  <tr> 
    <td align="left" valign="top" bgcolor="#CCCCCC">
	<input name="Search" type="submit" id="Search" value="Search">
	</td>
  </tr>
  <tr> 
    <td height="95" align="center" valign="top" bgcolor="#CCCCCC"> 
      <table width="141" border="0" align="left" cellpadding="0" cellspacing="0">
        <tr> 
          <td>&nbsp;</td>
        </tr>
        <tr> 
          <td><a href="state.cfm"><img src="images/BUTTON---DETAILED-SEARCH.jpg" width="126" height="19" border="0"></a></td>
        </tr>
        <tr> 
          <td><hr></td>
        </tr>
        <tr> 
          <td><a href="mortgage.cfm"><img src="images/BUTTON-MORTGAGE-SERVICES.jpg" width="126" height="19" border="0"></a></td>
        </tr>
        <tr> 
          <td><a href="utilities.cfm"><img src="images/BUTTON---SETTING-UP-UTILITI.jpg" width="126" height="19" border="0"></a></td>
        </tr>
        <tr>
          <td><a href="moving.cfm"><img src="images/BUTTON---MOVING-SERVICE.jpg" width="126" height="19" border="0"></a></td>
        </tr>
        <tr> 
          <td width="141"><a href="community.cfm"><img src="images/BUTTON---CMA-TOOLS.jpg" width="126" height="19" border="0"></a></td>
        </tr>
      </table>
    </td>
  </tr>
  <tr bgcolor="#CCCCCC"> 
    <td colspan="7"> <div align="center"> 
        <hr>
      </div></td>
  </tr>
  <tr bgcolor="#FFFFCC"> 
    <td height="19" bgcolor="#CCCCCC">&nbsp;</td>
    <td height="19" align="left" valign="top" bgcolor="#CCCCCC"><img src="images/TITLE---FHE-News.jpg" width="110" height="25"></td>
    <td height="19" bgcolor="#CCCCCC">&nbsp;</td>
    <td height="19" colspan="4" align="left" valign="top" bgcolor="#CCCCCC"><img src="images/TITLE---Welcome..jpg" width="110" height="25"></td>
  </tr>
  <tr bgcolor="#FFFFCC"> 
    <td height="19" bgcolor="#CCCCCC">&nbsp;</td>
    <td rowspan="2" align="left" valign="top" bgcolor="#CCCCCC"> <div style="border:1px grey solid; height:209px; width:150
	px; overflow-y:auto; overflow-x:auto; "> 
        <cfquery name="news" datasource="custom">
        select * from news 
        </cfquery>
        <cfoutput query="news"> 
          <hr width="100%">
          <font color="##000066" size="-2" face="Verdana, Arial, Helvetica, sans-serif">#dateformat(ndate,'m/d/yyyy')# 
          </font> <font size="-2" face="Verdana, Arial, Helvetica, sans-serif"> 
          <br>
          <b><a href="news.cfm?id=#id#" target="_blank"> <font color="##333333">#ntitle#</font> 
          </a></b></font> </cfoutput>  
        </div></td>
    <td height="19" bgcolor="#CCCCCC">&nbsp;</td>
    <td height="19" colspan="4" align="left" valign="top" bgcolor="#CCCCCC"><hr></td>
  </tr>
  <tr bgcolor="#FFFFCC"> 
    <td height="193" bgcolor="#CCCCCC"> <p>&nbsp;</p></td>
    <td height="193" bgcolor="#CCCCCC"> <p><img src="images/210-vertical-line.jpg" width="1" height="210"></p></td>
    <td height="193" colspan="4" align="left" valign="top" bgcolor="#CCCCCC"> 
      <p><img src="images/Home-Page-MAIN-TEXT.jpg" width="500" height="210"></p>
      <p>&nbsp;</p></td>
  </tr>
  <tr bgcolor="#6699cc"> 
    <td colspan="2" bgcolor="#666666"> <div align="left"><font color="#FFFFFF" size="1" face="Arial, Helvetica, sans-serif"> 
        <a href="aboutus.cfm">About us</a></font></div></td>
    <td colspan="5" bgcolor="#666666"> <div align="right"><font color="#FFFFFF" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
  </form>
</table>
</BODY>
</HTML>
