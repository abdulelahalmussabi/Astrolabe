package com.astrolabe.os.widget

import androidx.datastore.preferences.core.booleanPreferencesKey
import androidx.datastore.preferences.core.doublePreferencesKey
import androidx.datastore.preferences.core.stringPreferencesKey

object AstrolabeWidgetKeys {
    val PRAYER_NAME = stringPreferencesKey("prayer_name")
    val PRAYER_TIME = stringPreferencesKey("prayer_time")
    val PRAYER_PROGRESS = doublePreferencesKey("prayer_progress")
    val HIJRI_DATE = stringPreferencesKey("hijri_date")
    val MED_NAME = stringPreferencesKey("med_name")
    val MED_DOSE = stringPreferencesKey("med_dose")
    val IS_MED_DUE = booleanPreferencesKey("is_med_due")
}
