void print(string text) { g_Game.AlertMessage( at_logged, text); }
void println(string text) { print(text + "\n"); }

void PluginInit() {
	g_Module.ScriptInfo.SetAuthor( "naelstrof" );
	g_Module.ScriptInfo.SetContactInfo( "naelstrof@gmail.com" );
}

void MapInit() {
	float multiply_factor = 3.5;
	try {
		string balancing_factor_string = g_EngineFuncs.CVarGetString("mp_pcbalancing_factorlist");
		array<string> factor_strings = balancing_factor_string.Split(";");
		int factor_count = factor_strings.length();
		array<float> factors;
		for (int i=0;i<factor_count;i++) {
			factors.insertLast(atof(factor_strings[i])*multiply_factor);
		}
		string new_factors = "";
		for (int i=0;i<factor_count;i++) {
			if (factors[i] <= 0) {
				new_factors += "" + multiply_factor + ";";
			} else {
				new_factors += "" + factors[i] + ";";
			}
		}
		new_factors = new_factors.SubString(0,new_factors.Length()-1);
		g_EngineFuncs.CVarSetFloat("mp_disable_pcbalancing", 0);
		if (factor_count == 0) {
			g_EngineFuncs.CVarSetString("mp_pcbalancing_factorlist", ""+multiply_factor);
		} else {
			g_EngineFuncs.CVarSetString("mp_pcbalancing_factorlist", new_factors);
		}
	} catch {
		g_EngineFuncs.CVarSetFloat("mp_disable_pcbalancing", 0);
		g_EngineFuncs.CVarSetString("mp_pcbalancing_factorlist", ""+multiply_factor);
	}
}
