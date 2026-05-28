<cfcache action="flush">
<cfset housedir="C:\Inetpub\wwwroot\houses\" & #form.fhe_id#>

<cflock name="dir_lock" type="readonly" timeout="30">
<cfdirectory action="list" name="dir_check" directory="C:\Inetpub\wwwroot\houses\">
</cflock>

<!-- Check to see if the directory exists-->
<cfif dir_check.Name eq #form.fhe_id#>

<cfset filename=#form.fhe_id# & ".jpg">
<cfset imagefile=#housedir# & "\" & #filename#>
<cffile action="upload" filefield="filesent" destination=#imagefile#>
<cfx_jpegresize action="scale" factor="30" source=#imagefile# filename=#imagefile#>

<cfelse>

<cflock name="dir_lock" type="exclusive" timeout="30">
<cfdirectory action="create" directory="#housedir#">
</cflock>
<cfset filename=#form.fhe_id# & ".jpg">
<cfset imagefile=#housedir# & "\" & #filename#>
<cffile action="upload" filefield="filesent" destination=#imagefile#>
<cfx_jpegresize action="scale" factor="30" source=#imagefile# filename=#imagefile#>


</cfif>



