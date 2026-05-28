<cfinclude template="include_CheckAuthority.cfm">
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">

<html>
<head>
	<title>View Recipes</title>
</head>

<body>
<h1>View Recipes</h1><p>
<cfquery name="getRecipes" datasource="DatasourceName">
SELECT 	* 
FROM 	Recipes
WHERE	UserID = #Session.UserID#
</cfquery>
<cfif getRecipes.RecordCount gt 0>
<cfoutput query="getRecipes">
<b>#getRecipes.RecipeName#</b><br>
Takes #getRecipes.TimeToMake# minutes to cook.<br>
Serves #getRecipes.Serves#.<p>
</cfoutput>
<cfelse>
You have no recipes.  You can add recipes to your list by viewing a part of the site that has not yet been developed...
</cfif>

</body>
</html>
