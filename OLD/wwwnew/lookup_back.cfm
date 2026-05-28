<!-- InstanceBegin template="/Templates/fhe.dwt" codeOutsideHTMLIsLocked="false" -->
<HEAD>
<!-- InstanceBeginEditable name="doctitle" -->
<TITLE>Welcome To Featured Homes&amp;Estates.</TITLE>
<!-- InstanceEndEditable --><meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<!-- InstanceBeginEditable name="head" --><!-- InstanceEndEditable --><!-- InstanceBeginEditable name="Head" -->

<!-- InstanceEndEditable -->
</HEAD>
<BODY bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<table border="0" align="center" bgcolor="#CCCCCC">
  <tr>
    <td width="774" height="100%" bgcolor="#FFFFFF">
	  <!-- InstanceBeginEditable name="body" -->

<cfquery name="state" datasource="custom">
select *
from dbo."state"
where state='#form.state#'
</cfquery>

<cfquery name="citylookup" datasource="custom">
select distinct city
from dbo."zipcode"
where state='#form.state#'
</cfquery>

<cfquery name="mlslookup" datasource="custom">
Select *
from dbo."mls"
where state='#form.state#'
</cfquery>


<cfif #state.approved# eq 'y'>
<br>
<table width="100%"  border="0" bgcolor="#FFFFFF">
  <tr>
    <td colspan="4"><div align="center"><strong>SEARCH FEATURED HOMES AND ESTATES LISTINGS IN <cfoutput>#form.state#</cfoutput></strong></div></td>
    </tr>
  <tr>
    <td colspan="4">&nbsp;</td>
  </tr>
  <tr>
  <td>&nbsp;</td>
    <td width="33%"  bgcolor="#000000"><div align="left"><strong><font color="#FFFFFF">FHE ID</font></strong></div></td>
	<td colspan="2">&nbsp;</td>
  </tr>
  <tr>
  <td>&nbsp;</td>
    <td bgcolor="#666666" ><div align="left"><font color="#FFFFFF">Quick Search by FHE id </font></div></td>
	<td colspan="2">&nbsp;</td>
  </tr>
  <tr bgcolor="#CCCCCC">
  <td bgcolor="#FFFFFF">&nbsp;</td>
  <form name="form" action="results.cfm?search=1" method="post">
    <td bgcolor="#CCCCCC" >
        <div align="left">
          <input type="text" name="fhe_id">
          <input type="submit" name="Submit" value="GO">
        </div></td></form>
	<td colspan="2" bgcolor="#FFFFFF">&nbsp;</td>
    </tr>
  <tr bgcolor="#CCCCCC">
    <td bgcolor="#FFFFFF">&nbsp;</td>
    <td bgcolor="#FFFFFF" ><div align="center">OR</div></td>
    <td colspan="2" bgcolor="#FFFFFF">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="4"><hr align="center" width="100%" noshade color="#666666"></td>
    </tr>
	</table>
	
	<cfoutput><form name="form" action="results.cfm?search=2&state=#form.state#" method="post"></cfoutput>
	<table width="100%"  border="0" bgcolor="#FFFFFF">
  <tr>
    <td width="35%" bgcolor="#000000"><div align="left"><strong><font color="#FFFFFF">PROPERTY TYPE</font></strong></div></td>
    <td width="31%" bgcolor="#000000"><div align="left"><font color="#FFFFFF"><strong>PRICE RANGE</strong></font></div></td>
    <td colspan="2" bgcolor="#000000"><font color="#FFFFFF"><strong>PROPERTY FEATURES</strong></font></td>
  </tr>
  <tr>
    <td bgcolor="#666666"><div align="left"><font color="#FFFFFF">Select the type of property</font></div></td>
    <td bgcolor="#666666"><div align="left"><font color="#FFFFFF">Select the price of the property</font></div></td>
    <td width="17%" bgcolor="#666666"><font color="#FFFFFF">Min Bedrooms</font></td>
    <td width="17%" bgcolor="#666666"><font color="#FFFFFF">Min Bathrooms</font></td>
  </tr>
  <tr>
    <td bgcolor="#CCCCCC">
	<select name="type" >
	<option value="" selected>No Preference</option>
	  <option value="Single family home">Single family home</option>
	      <option value="Townhouse">Townhouse</option>
	      <option value="Condo">Condo</option>
	      <option value="Duplex">Duplex</option>
	      <option value="Co-op">Co-op</option>
	      <option value="Manufactured home w/ land">Manufactured home w/ land</option>
	      <option value="Mobile home">Mobile home</option>
		  <option value="Vacant Lot">Vacant Lot</option>
	      <option value="Planned Unit Development">Planned Unit Development</option>
	      <option value="Pre-construction Home">Pre-construction Home</option>
	      <option value="Pre-construction condo/town home">Pre-construction condo/town home</option>
	      <option value="SFR Rental">Single Family Rental Rental</option>
	      <option value="Condo/Rental Home Rental">Condo/Rental Home Rental</option>
    </select></td>
    <td bgcolor="#CCCCCC"><div align="right">from
            <select name="price1">
			<option value="" selected>No Preference</option>
              <option value="150000">$150,000</option>
              <option value="200000">$200,000</option>
              <option value="250000">$250,000</option>
              <option value="300000">$300,000</option>
              <option value="350000">$350,000</option>
              <option value="400000">$400,000</option>
              <option value="500000">$500,000</option>
              <option value="600000">$600,000</option>
              <option value="700000">$700,000</option>
              <option value="800000">$800,000</option>
              <option value="900000">$900,000</option>
              <option value="1000000">$1,000,000</option>
			  <option value="5000000">$5,000,000</option>
			  <option value="10000000">$10,000,000</option>
			  <option value="20000000">$20,000,000</option>
			  <option value="40000000">$40,000,000</option>
            </select>
    </div></td>
    <td bgcolor="#CCCCCC"><select name="bedrooms">
	      <option value="" selected>No Preference</option>
	      <option value="1">1</option>
	      <option value="2">2</option>
	      <option value="3">3</option>
	      <option value="4">4</option>
		  <option value="5">5</option>
		  <option value="6">6 or more</option>
	      </select></td>
    <td bgcolor="#CCCCCC"><select name="bathrooms">
	      <option value="" selected>No Preference</option>
	      <option value="1">1</option>
		  <option value="1.5">1.5</option>
	      <option value="2">2</option>
		  <option value="2.5">2.5</option>
	      <option value="3">3</option>
		  <option value="3">3.5</option>
	      <option value="4">4</option>
		  <option value="4">4.5</option>
		  <option value="5">5</option>
		  <option value="5">5 or more</option>
	      </select></td>
  </tr>
  <tr>
    <td>&nbsp;</td>
    <td bgcolor="#CCCCCC"><div align="right">to
            <select name="price2">
			<option value="" selected>No Preference</option>
              <option value="150000">$150,000</option>
              <option value="200000">$200,000</option>
              <option value="250000">$250,000</option>
              <option value="300000">$300,000</option>
              <option value="350000">$350,000</option>
              <option value="400000">$400,000</option>
              <option value="500000">$500,000</option>
              <option value="600000">$600,000</option>
              <option value="700000">$700,000</option>
              <option value="800000">$800,000</option>
              <option value="900000">$900,000</option>
              <option value="1000000">$1,000,000</option>
			  <option value="5000000">$5,000,000</option>
			  <option value="10000000">$10,000,000</option>
			  <option value="20000000">$20,000,000</option>
			  <option value="40000000">$40,000,000</option>
            </select>
    </div></td>
    <td colspan="2" bgcolor="#666666"><font color="#FFFFFF">Garage</font></td>
  </tr>
  <tr>
    <td bgcolor="#000000"><font color="#FFFFFF"><strong>CITY</strong></font></td>
    <td>&nbsp;</td>
    <td colspan="2" bgcolor="#CCCCCC"><select name="garage">
			<option value="" selected>No Preference</option>
              <option value="No">No</option>
              <option value="Yes">Yes</option>
            </select></td>
  </tr>
  <tr>
    <td bgcolor="#666666"><font color="#FFFFFF">Select the cities where you want to search</font></td>
    <td>&nbsp;</td>
    <td bgcolor="#666666"><font color="#FFFFFF">Pool</font></td>
    <td bgcolor="#666666"><font color="#FFFFFF">Water front</font></td>
  </tr>
  <tr>
    <td bgcolor="#CCCCCC"><select name="city" >
	<option value="" selected>ALL</option>
	<cfoutput query="citylookup">
	<option value="#city#">#city#</option>
	</cfoutput>
	</select></td>
    <td><div align="center">
      <input type="submit" name="submit" value="SEARCH">
    </div></td>
    <td bgcolor="#CCCCCC"><select name="pool">
			<option value="" selected>No Preference</option>
              <option value="No">No</option>
              <option value="Yes">Yes</option>
            </select></td>
    <td bgcolor="#CCCCCC"><select name="waterfront">
			<option value="" selected>No Preference</option>
              <option value="No">No</option>
              <option value="Yes">Yes</option>
            </select></td>
  </tr>
  <tr>
    <td colspan="4"><div align="center"><strong>OR</strong></div></td>
    </tr>
  <tr>
    <td colspan="4"><hr align="center" width="100%" noshade color="#666666"></td>
  </tr>
  <cfoutput query="mlslookup">
  <tr>
    <td colspan="4">
	<a href="#mlsurl#">Click here to search #mlsname# MLS</a><br>
      </td>
  </tr>
</cfoutput>
</table>
</form>


<cfelseif #state.approved# eq 'n'>
<br><br><br>
<center>We are sorry but Featured Homes and Estates currently has no listings in <cfoutput>#form.state#</cfoutput>
<br>
<cfoutput><a href="http://idx.4featuredhomes.com/dir/index.php?state=#form.state#">Please click here to search the #form.state#'s MLS
</a></cfoutput>
</center>

<br><br><br>

</cfif>


<!-- InstanceEndEditable -->
    </td>
  </tr>
	<tr>
	<td bgcolor="#CCCCCC"><div align="right"><font color="#666666" size="1" face="Arial, Helvetica, sans-serif">&copy; 
        2005 Copyright, Featured Homes &amp; Estates Corporation.</font></div></td>
  </tr>
</table>
</BODY>

<!-- InstanceEnd -->