prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.0'
,p_default_workspace_id=>5401991925201113
,p_default_application_id=>105
,p_default_id_offset=>0
,p_default_owner=>'CVS_APP'
);
end;
/
 
prompt APPLICATION 105 - Test
--
-- Application Export:
--   Application:     105
--   Name:            Test
--   Exported By:     SYSTEM
--   Flashback:       0
--   Export Type:     Component Export
--   Manifest
--     PLUGIN: 36848291554326707864
--   Manifest End
--   Version:         26.1.0
--   Instance ID:     2400112968643822
--

begin
  -- replace components
  wwv_flow_imp.g_mode := 'REPLACE';
end;
/
prompt --application/shared_components/plugins/dynamic_action/apex_input_normalizer
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(36848291554326707864)
,p_plugin_type=>'DYNAMIC ACTION'
,p_name=>'APEX_INPUT_NORMALIZER'
,p_display_name=>'Input Normalizer'
,p_apexlang_name=>'apexInputNormalizer'
,p_category=>'MISC'
,p_javascript_file_urls=>'#PLUGIN_FILES#apex_input_normalizer.js'
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'PROCEDURE render (',
'    p_dynamic_action IN apex_plugin.t_dynamic_action,',
'    p_plugin         IN apex_plugin.t_plugin,',
'    p_param          IN apex_plugin.t_dynamic_action_render_param,',
'    p_result         IN OUT NOCOPY apex_plugin.t_dynamic_action_render_result',
')',
'IS',
'BEGIN',
'    p_result.function_name := ''apexInputNormalizer.init'';',
'    p_result.function_param.open_object;',
'    p_result.function_param.put(''preset'', p_dynamic_action.attributes.get_varchar2(''preset'', ''safe''));',
'    p_result.function_param.put(''cleanInvisible'', p_dynamic_action.attributes.get_boolean(''clean-invisible''));',
'    p_result.function_param.put(''trim'', p_dynamic_action.attributes.get_boolean(''trim''));',
'    p_result.function_param.put(''collapseSpaces'', p_dynamic_action.attributes.get_boolean(''collapse-spaces''));',
'    p_result.function_param.put(''singleLine'', p_dynamic_action.attributes.get_boolean(''single-line''));',
'    p_result.function_param.put(''typographic'', p_dynamic_action.attributes.get_boolean(''typographic''));',
'    p_result.function_param.put(''removeAccents'', p_dynamic_action.attributes.get_boolean(''remove-accents''));',
'    p_result.function_param.put(''letterCase'', p_dynamic_action.attributes.get_varchar2(''letter-case'', ''none''));',
'    p_result.function_param.close_object;',
'END render;'))
,p_api_version=>3
,p_render_function=>'render'
,p_standard_attributes=>'ITEM:REQUIRED'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Cleans the value of the affected items in the browser: invisible characters, stray whitespace, typographic quotes and dashes pasted from Office or Excel, accents and letter case, depending on the preset. Add it as an action of a Change or Lose Focus '
||'Dynamic Action on the items to clean, with Affected Elements set to the same items. The item is only updated when the value actually changes, and then the custom event "input-normalizer-change" fires on the item with this.data = {preset, before, afte'
||'r}. This is input cleanup only: always validate the value on the server as well.',
'',
'Created and maintained by Waykitech. Released under the MIT License. Source code, documentation and issues: https://github.com/Waykitech/Input-Normalizer. Contact: info@waykitech.com.'))
,p_version_identifier=>'1.1.0'
,p_about_url=>'https://github.com/Waykitech/Input-Normalizer'
,p_files_version=>2461377170948
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(21484653847115995)
,p_plugin_id=>wwv_flow_imp.id(36848291554326707864)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_static_id=>'clean-invisible'
,p_prompt=>'Clean Invisible Characters'
,p_apexlang_name=>'cleanInvisibleCharacters'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(36848689075205025822)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'custom'
,p_help_text=>'Replace non-breaking spaces with normal spaces, remove zero-width characters and soft hyphens, and apply Unicode NFC normalization.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(21484887365115995)
,p_plugin_id=>wwv_flow_imp.id(36848291554326707864)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_static_id=>'collapse-spaces'
,p_prompt=>'Collapse Spaces'
,p_apexlang_name=>'collapseSpaces'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(36848689075205025822)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'custom'
,p_help_text=>'Replace every run of spaces and tabs with one space. Line breaks are not affected.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(21485221172115995)
,p_plugin_id=>wwv_flow_imp.id(36848291554326707864)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>8
,p_display_sequence=>80
,p_static_id=>'letter-case'
,p_prompt=>'Letter Case'
,p_apexlang_name=>'letterCase'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'none'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(36848689075205025822)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'custom'
,p_lov_type=>'STATIC'
,p_help_text=>'Convert the value to uppercase or lowercase.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(21485515737115995)
,p_plugin_attribute_id=>wwv_flow_imp.id(21485221172115995)
,p_display_sequence=>30
,p_display_value=>'Lowercase'
,p_return_value=>'lower'
,p_apexlang_name=>'lower'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(21485339747115995)
,p_plugin_attribute_id=>wwv_flow_imp.id(21485221172115995)
,p_display_sequence=>10
,p_display_value=>'Keep'
,p_return_value=>'none'
,p_apexlang_name=>'none'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(21485428922115995)
,p_plugin_attribute_id=>wwv_flow_imp.id(21485221172115995)
,p_display_sequence=>20
,p_display_value=>'Uppercase'
,p_return_value=>'upper'
,p_apexlang_name=>'upper'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(36848689075205025822)
,p_plugin_id=>wwv_flow_imp.id(36848291554326707864)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_static_id=>'preset'
,p_prompt=>'Preset'
,p_apexlang_name=>'preset'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'safe'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_help_text=>'Safe: replaces non-breaking spaces with normal spaces, removes zero-width characters and soft hyphens, applies Unicode NFC normalization and trims leading and trailing whitespace. Office / Excel Paste: Safe plus typographic quotes, dashes and ellipsi'
||'s converted to plain ASCII and runs of spaces or tabs collapsed into one space; line breaks are kept. Identifier: Safe plus line breaks removed, accents removed, uppercase, every run of characters other than A-Z, 0-9 and underscore replaced with one '
||unistr('underscore, and leading or trailing underscores removed (for example "Caf\00E9 Ol\00E9 2" becomes "CAFE_OLE_2"). Custom: choose the rules with the attributes below.')
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(36848968914864033829)
,p_plugin_attribute_id=>wwv_flow_imp.id(36848689075205025822)
,p_display_sequence=>40
,p_display_value=>'Custom'
,p_return_value=>'custom'
,p_apexlang_name=>'custom'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(36848883236002722393)
,p_plugin_attribute_id=>wwv_flow_imp.id(36848689075205025822)
,p_display_sequence=>30
,p_display_value=>'Identifier'
,p_return_value=>'identifier'
,p_apexlang_name=>'identifier'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(21484577384115995)
,p_plugin_attribute_id=>wwv_flow_imp.id(36848689075205025822)
,p_display_sequence=>20
,p_display_value=>'Office / Excel Paste'
,p_return_value=>'office'
,p_apexlang_name=>'office'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(36848696229884028056)
,p_plugin_attribute_id=>wwv_flow_imp.id(36848689075205025822)
,p_display_sequence=>10
,p_display_value=>'Safe'
,p_return_value=>'safe'
,p_apexlang_name=>'safe'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(21485117486115995)
,p_plugin_id=>wwv_flow_imp.id(36848291554326707864)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>7
,p_display_sequence=>70
,p_static_id=>'remove-accents'
,p_prompt=>'Remove Accents'
,p_apexlang_name=>'removeAccents'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(36848689075205025822)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'custom'
,p_help_text=>unistr('Remove diacritical marks (for example "\00E1" becomes "a" and "\00F1" becomes "n").')
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(21484965993115995)
,p_plugin_id=>wwv_flow_imp.id(36848291554326707864)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>50
,p_static_id=>'single-line'
,p_prompt=>'Remove Line Breaks'
,p_apexlang_name=>'removeLineBreaks'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(36848689075205025822)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'custom'
,p_help_text=>'Replace every line break, together with the spaces around it, with one space. Useful for text items that receive multi-line pastes.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(21484736976115995)
,p_plugin_id=>wwv_flow_imp.id(36848291554326707864)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>30
,p_static_id=>'trim'
,p_prompt=>'Trim'
,p_apexlang_name=>'trim'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(36848689075205025822)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'custom'
,p_help_text=>'Remove leading and trailing whitespace, including line breaks.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(21485065192115995)
,p_plugin_id=>wwv_flow_imp.id(36848291554326707864)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>6
,p_display_sequence=>60
,p_static_id=>'typographic'
,p_prompt=>'Plain Quotes and Dashes'
,p_apexlang_name=>'plainQuotesAndDashes'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(36848689075205025822)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'custom'
,p_help_text=>'Convert typographic single and double quotes, primes, hyphens, en and em dashes, the minus sign and the ellipsis character to their plain ASCII equivalents.'
);
end;
/
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '2F2A2120496E707574204E6F726D616C697A65722076312E312E30207C20286329205761796B6974656368207C204D4954204C6963656E7365202A2F0A7661722061706578496E7075744E6F726D616C697A6572203D202866756E6374696F6E20282920';
wwv_flow_imp.g_varchar2_table(2) := '7B0A202020202775736520737472696374273B0A0A20202020766172204556454E545F4E414D45203D2027696E7075742D6E6F726D616C697A65722D6368616E6765273B0A0A202020207661722050524553455453203D207B0A20202020202020207361';
wwv_flow_imp.g_varchar2_table(3) := '66653A207B0A202020202020202020202020636C65616E496E76697369626C653A20747275652C0A2020202020202020202020207472696D3A20747275650A20202020202020207D2C0A20202020202020206F66666963653A207B0A2020202020202020';
wwv_flow_imp.g_varchar2_table(4) := '20202020636C65616E496E76697369626C653A20747275652C0A2020202020202020202020207479706F677261706869633A20747275652C0A202020202020202020202020636F6C6C617073655370616365733A20747275652C0A202020202020202020';
wwv_flow_imp.g_varchar2_table(5) := '2020207472696D3A20747275650A20202020202020207D2C0A20202020202020206964656E7469666965723A207B0A202020202020202020202020636C65616E496E76697369626C653A20747275652C0A20202020202020202020202073696E676C654C';
wwv_flow_imp.g_varchar2_table(6) := '696E653A20747275652C0A2020202020202020202020207479706F677261706869633A20747275652C0A20202020202020202020202072656D6F7665416363656E74733A20747275652C0A2020202020202020202020206C6574746572436173653A2027';
wwv_flow_imp.g_varchar2_table(7) := '7570706572272C0A2020202020202020202020206964656E7469666965723A20747275652C0A202020202020202020202020636F6C6C617073655370616365733A20747275652C0A2020202020202020202020207472696D3A20747275650A2020202020';
wwv_flow_imp.g_varchar2_table(8) := '2020207D0A202020207D3B0A0A2020202066756E6374696F6E20746F426F6F6C65616E2876616C756529207B0A202020202020202072657475726E2076616C7565203D3D3D2074727565207C7C2076616C7565203D3D3D20275927207C7C2076616C7565';
wwv_flow_imp.g_varchar2_table(9) := '203D3D3D202774727565273B0A202020207D0A0A2020202066756E6374696F6E207265736F6C766552756C65732873657474696E677329207B0A202020202020202076617220707265736574203D20537472696E67282873657474696E67732026262073';
wwv_flow_imp.g_varchar2_table(10) := '657474696E67732E70726573657429207C7C20277361666527292E746F4C6F7765724361736528293B0A20202020202020207661722072756C65733B0A0A202020202020202069662028505245534554535B7072657365745D29207B0A20202020202020';
wwv_flow_imp.g_varchar2_table(11) := '202020202072756C6573203D20505245534554535B7072657365745D3B0A20202020202020207D20656C73652069662028707265736574203D3D3D2027637573746F6D2729207B0A20202020202020202020202072756C6573203D207B0A202020202020';
wwv_flow_imp.g_varchar2_table(12) := '20202020202020202020636C65616E496E76697369626C653A20746F426F6F6C65616E2873657474696E67732E636C65616E496E76697369626C65292C0A2020202020202020202020202020202073696E676C654C696E653A20746F426F6F6C65616E28';
wwv_flow_imp.g_varchar2_table(13) := '73657474696E67732E73696E676C654C696E65292C0A202020202020202020202020202020207479706F677261706869633A20746F426F6F6C65616E2873657474696E67732E7479706F67726170686963292C0A20202020202020202020202020202020';
wwv_flow_imp.g_varchar2_table(14) := '72656D6F7665416363656E74733A20746F426F6F6C65616E2873657474696E67732E72656D6F7665416363656E7473292C0A202020202020202020202020202020206C6574746572436173653A2073657474696E67732E6C6574746572436173652C0A20';
wwv_flow_imp.g_varchar2_table(15) := '202020202020202020202020202020636F6C6C617073655370616365733A20746F426F6F6C65616E2873657474696E67732E636F6C6C61707365537061636573292C0A202020202020202020202020202020207472696D3A20746F426F6F6C65616E2873';
wwv_flow_imp.g_varchar2_table(16) := '657474696E67732E7472696D290A2020202020202020202020207D3B0A20202020202020207D20656C7365207B0A20202020202020202020202072756C6573203D20505245534554532E736166653B0A20202020202020207D0A0A202020202020202072';
wwv_flow_imp.g_varchar2_table(17) := '657475726E207B0A202020202020202020202020636C65616E496E76697369626C653A20212172756C65732E636C65616E496E76697369626C652C0A20202020202020202020202073696E676C654C696E653A20212172756C65732E73696E676C654C69';
wwv_flow_imp.g_varchar2_table(18) := '6E652C0A2020202020202020202020207479706F677261706869633A20212172756C65732E7479706F677261706869632C0A20202020202020202020202072656D6F7665416363656E74733A20212172756C65732E72656D6F7665416363656E74732C0A';
wwv_flow_imp.g_varchar2_table(19) := '2020202020202020202020206C6574746572436173653A2072756C65732E6C657474657243617365203D3D3D2027757070657227207C7C2072756C65732E6C657474657243617365203D3D3D20276C6F77657227203F2072756C65732E6C657474657243';
wwv_flow_imp.g_varchar2_table(20) := '617365203A20276E6F6E65272C0A2020202020202020202020206964656E7469666965723A20212172756C65732E6964656E7469666965722C0A202020202020202020202020636F6C6C617073655370616365733A20212172756C65732E636F6C6C6170';
wwv_flow_imp.g_varchar2_table(21) := '73655370616365732C0A2020202020202020202020207472696D3A20212172756C65732E7472696D0A20202020202020207D3B0A202020207D0A0A2020202066756E6374696F6E20636C65616E496E76697369626C652876616C756529207B0A20202020';
wwv_flow_imp.g_varchar2_table(22) := '2020202076616C7565203D2076616C75652E7265706C616365282F5B5C75303041305C75323030375C75323032465D2F672C20272027293B0A202020202020202076616C7565203D2076616C75652E7265706C616365282F5B5C75303041445C75323030';
wwv_flow_imp.g_varchar2_table(23) := '422D5C75323030445C75323036305C75464546465D2F672C202727293B0A202020202020202072657475726E2076616C75652E6E6F726D616C697A65203F2076616C75652E6E6F726D616C697A6528274E46432729203A2076616C75653B0A202020207D';
wwv_flow_imp.g_varchar2_table(24) := '0A0A2020202066756E6374696F6E2073696E676C654C696E652876616C756529207B0A202020202020202072657475726E2076616C75652E7265706C616365282F5B205C745D2A283F3A5C725C6E7C5C727C5C6E7C5C75323032387C5C7532303239292B';
wwv_flow_imp.g_varchar2_table(25) := '5B205C745D2A2F672C20272027293B0A202020207D0A0A2020202066756E6374696F6E207479706F677261706869632876616C756529207B0A202020202020202072657475726E2076616C75650A2020202020202020202020202E7265706C616365282F';
wwv_flow_imp.g_varchar2_table(26) := '5B5C75323031385C75323031395C75323031415C75323031425C75323033325D2F672C20275C2727290A2020202020202020202020202E7265706C616365282F5B5C75323031435C75323031445C75323031455C75323031465C75323033335D2F672C20';
wwv_flow_imp.g_varchar2_table(27) := '272227290A2020202020202020202020202E7265706C616365282F5B5C75323031302D5C75323031355C75323231325D2F672C20272D27290A2020202020202020202020202E7265706C616365282F5C75323032362F672C20272E2E2E27293B0A202020';
wwv_flow_imp.g_varchar2_table(28) := '207D0A0A2020202066756E6374696F6E2072656D6F7665416363656E74732876616C756529207B0A2020202020202020696620282176616C75652E6E6F726D616C697A6529207B0A20202020202020202020202072657475726E2076616C75653B0A2020';
wwv_flow_imp.g_varchar2_table(29) := '2020202020207D0A202020202020202072657475726E2076616C75652E6E6F726D616C697A6528274E464427292E7265706C616365282F5B5C75303330302D5C75303336465D2F672C202727292E6E6F726D616C697A6528274E464327293B0A20202020';
wwv_flow_imp.g_varchar2_table(30) := '7D0A0A2020202066756E6374696F6E20746F4964656E7469666965722876616C756529207B0A202020202020202072657475726E2076616C75650A2020202020202020202020202E7265706C616365282F5B5E412D5A612D7A302D395F5D2B2F672C2027';
wwv_flow_imp.g_varchar2_table(31) := '5F27290A2020202020202020202020202E7265706C616365282F5F7B322C7D2F672C20275F27290A2020202020202020202020202E7265706C616365282F5E5F2B7C5F2B242F672C202727293B0A202020207D0A0A2020202066756E6374696F6E20636F';
wwv_flow_imp.g_varchar2_table(32) := '6C6C617073655370616365732876616C756529207B0A202020202020202072657475726E2076616C75652E7265706C616365282F5B205C745C665C765D2B2F672C20272027293B0A202020207D0A0A2020202066756E6374696F6E206170706C7952756C';
wwv_flow_imp.g_varchar2_table(33) := '65732876616C75652C2072756C657329207B0A202020202020202069662028747970656F662076616C756520213D3D2027737472696E6727207C7C2076616C7565203D3D3D20272729207B0A20202020202020202020202072657475726E2076616C7565';
wwv_flow_imp.g_varchar2_table(34) := '3B0A20202020202020207D0A0A20202020202020206966202872756C65732E636C65616E496E76697369626C6529207B0A20202020202020202020202076616C7565203D20636C65616E496E76697369626C652876616C7565293B0A2020202020202020';
wwv_flow_imp.g_varchar2_table(35) := '7D0A20202020202020206966202872756C65732E73696E676C654C696E6529207B0A20202020202020202020202076616C7565203D2073696E676C654C696E652876616C7565293B0A20202020202020207D0A20202020202020206966202872756C6573';
wwv_flow_imp.g_varchar2_table(36) := '2E7479706F6772617068696329207B0A20202020202020202020202076616C7565203D207479706F677261706869632876616C7565293B0A20202020202020207D0A20202020202020206966202872756C65732E72656D6F7665416363656E747329207B';
wwv_flow_imp.g_varchar2_table(37) := '0A20202020202020202020202076616C7565203D2072656D6F7665416363656E74732876616C7565293B0A20202020202020207D0A20202020202020206966202872756C65732E6C657474657243617365203D3D3D202775707065722729207B0A202020';
wwv_flow_imp.g_varchar2_table(38) := '20202020202020202076616C7565203D2076616C75652E746F55707065724361736528293B0A20202020202020207D20656C7365206966202872756C65732E6C657474657243617365203D3D3D20276C6F7765722729207B0A2020202020202020202020';
wwv_flow_imp.g_varchar2_table(39) := '2076616C7565203D2076616C75652E746F4C6F7765724361736528293B0A20202020202020207D0A20202020202020206966202872756C65732E6964656E74696669657229207B0A20202020202020202020202076616C7565203D20746F4964656E7469';
wwv_flow_imp.g_varchar2_table(40) := '666965722876616C7565293B0A20202020202020207D0A20202020202020206966202872756C65732E636F6C6C6170736553706163657329207B0A20202020202020202020202076616C7565203D20636F6C6C617073655370616365732876616C756529';
wwv_flow_imp.g_varchar2_table(41) := '3B0A20202020202020207D0A20202020202020206966202872756C65732E7472696D29207B0A20202020202020202020202076616C7565203D2076616C75652E7472696D28293B0A20202020202020207D0A0A202020202020202072657475726E207661';
wwv_flow_imp.g_varchar2_table(42) := '6C75653B0A202020207D0A0A2020202066756E6374696F6E206E6F726D616C697A652876616C75652C2073657474696E677329207B0A202020202020202072657475726E206170706C7952756C65732876616C75652C207265736F6C766552756C657328';
wwv_flow_imp.g_varchar2_table(43) := '73657474696E677329293B0A202020207D0A0A2020202066756E6374696F6E206E6F726D616C697A654974656D28656C656D656E742C2072756C65732C2070726573657429207B0A2020202020202020766172206974656D4964203D20656C656D656E74';
wwv_flow_imp.g_varchar2_table(44) := '20262620656C656D656E742E69643B0A0A202020202020202069662028216974656D496429207B0A20202020202020202020202072657475726E2066616C73653B0A20202020202020207D0A0A2020202020202020766172206974656D203D2061706578';
wwv_flow_imp.g_varchar2_table(45) := '2E6974656D286974656D4964293B0A0A202020202020202069662028216974656D207C7C20216974656D2E6E6F6465207C7C20747970656F66206974656D2E67657456616C756520213D3D202766756E6374696F6E2729207B0A20202020202020202020';
wwv_flow_imp.g_varchar2_table(46) := '202072657475726E2066616C73653B0A20202020202020207D0A0A2020202020202020766172206265666F7265203D206974656D2E67657456616C756528293B0A0A202020202020202069662028747970656F66206265666F726520213D3D2027737472';
wwv_flow_imp.g_varchar2_table(47) := '696E672729207B0A20202020202020202020202072657475726E2066616C73653B0A20202020202020207D0A0A2020202020202020766172206166746572203D206170706C7952756C6573286265666F72652C2072756C6573293B0A0A20202020202020';
wwv_flow_imp.g_varchar2_table(48) := '20696620286166746572203D3D3D206265666F726529207B0A20202020202020202020202072657475726E2066616C73653B0A20202020202020207D0A0A20202020202020206974656D2E73657456616C7565286166746572293B0A0A20202020202020';
wwv_flow_imp.g_varchar2_table(49) := '20617065782E6A5175657279286974656D2E6E6F6465292E74726967676572284556454E545F4E414D452C207B0A2020202020202020202020207072657365743A207072657365742C0A2020202020202020202020206265666F72653A206265666F7265';
wwv_flow_imp.g_varchar2_table(50) := '2C0A20202020202020202020202061667465723A2061667465720A20202020202020207D293B0A0A202020202020202072657475726E20747275653B0A202020207D0A0A2020202066756E6374696F6E20696E69742873657474696E67732C206461436F';
wwv_flow_imp.g_varchar2_table(51) := '6E7465787429207B0A202020202020202076617220636F6E74657874203D206461436F6E74657874207C7C20746869733B0A20202020202020207661722072756C6573203D207265736F6C766552756C65732873657474696E6773293B0A202020202020';
wwv_flow_imp.g_varchar2_table(52) := '202076617220707265736574203D20537472696E67282873657474696E67732026262073657474696E67732E70726573657429207C7C20277361666527292E746F4C6F7765724361736528293B0A0A20202020202020206966202821636F6E7465787420';
wwv_flow_imp.g_varchar2_table(53) := '7C7C2021636F6E746578742E6166666563746564456C656D656E747329207B0A20202020202020202020202072657475726E3B0A20202020202020207D0A0A2020202020202020636F6E746578742E6166666563746564456C656D656E74732E65616368';
wwv_flow_imp.g_varchar2_table(54) := '2866756E6374696F6E202829207B0A2020202020202020202020206E6F726D616C697A654974656D28746869732C2072756C65732C20707265736574293B0A20202020202020207D293B0A202020207D0A0A2020202072657475726E207B0A2020202020';
wwv_flow_imp.g_varchar2_table(55) := '202020696E69743A20696E69742C0A20202020202020206E6F726D616C697A653A206E6F726D616C697A652C0A20202020202020207265736F6C766552756C65733A207265736F6C766552756C65730A202020207D3B0A0A7D2928293B0A';
null;
end;
/
begin
wwv_flow_imp_shared.create_plugin_file(
 p_id=>wwv_flow_imp.id(36849910876407746114)
,p_plugin_id=>wwv_flow_imp.id(36848291554326707864)
,p_file_name=>'apex_input_normalizer.js'
,p_mime_type=>'text/javascript'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
