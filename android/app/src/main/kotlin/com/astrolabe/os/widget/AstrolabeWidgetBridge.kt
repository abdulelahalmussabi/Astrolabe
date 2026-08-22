package com.astrolabe.os.widget

import android.content.Context
import androidx.glance.appwidget.GlanceAppWidgetManager
import androidx.glance.appwidget.state.updateAppWidgetState

object AstrolabeWidgetBridge {

    suspend fun updateWidgetData(
        context: Context,
        prayerName: String,
        prayerTime: String,
        progress: Double,
        hijriDate: String,
        medName: String,
        medDose: String,
        isMedDue: Boolean
    ) {
        val glanceManager = GlanceAppWidgetManager(context)
        val glanceIds = glanceManager.getGlanceIds(AstrolabeGlanceWidget::class.java)

        glanceIds.forEach { glanceId ->
            updateAppWidgetState(context, glanceId) { prefs ->
                prefs[AstrolabeWidgetKeys.PRAYER_NAME] = prayerName
                prefs[AstrolabeWidgetKeys.PRAYER_TIME] = prayerTime
                prefs[AstrolabeWidgetKeys.PRAYER_PROGRESS] = progress
                prefs[AstrolabeWidgetKeys.HIJRI_DATE] = hijriDate
                prefs[AstrolabeWidgetKeys.MED_NAME] = medName
                prefs[AstrolabeWidgetKeys.MED_DOSE] = medDose
                prefs[AstrolabeWidgetKeys.IS_MED_DUE] = isMedDue
            }
            AstrolabeGlanceWidget().update(context, glanceId)
        }
    }
}
