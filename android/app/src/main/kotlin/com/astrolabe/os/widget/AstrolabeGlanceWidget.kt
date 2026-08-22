package com.astrolabe.os.widget

import android.content.Context
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.DpSize
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.GlanceTheme
import androidx.glance.Image
import androidx.glance.ImageProvider
import androidx.glance.action.actionStartActivity
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.LinearProgressIndicator
import androidx.glance.appwidget.SizeMode
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.background
import androidx.glance.currentState
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Column
import androidx.glance.layout.Row
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.layout.size
import androidx.glance.layout.width
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import androidx.glance.unit.ColorProvider
import com.astrolabe.os.MainActivity
import com.astrolabe.os.R

class AstrolabeGlanceWidget : GlanceAppWidget() {

    // دعم القياسات المختلفة
    override val sizeMode = SizeMode.Responsive(
        setOf(
            DpSize(140.dp, 110.dp), // Small Square
            DpSize(260.dp, 110.dp)  // Medium Rectangular
        )
    )

    // ألوان التصميم الفلكي
    private val colorAstroGold = ColorProvider(android.graphics.Color.parseColor("#D4AF37"))
    private val colorHealthEmerald = ColorProvider(android.graphics.Color.parseColor("#10B981"))
    private val colorCriticalRed = ColorProvider(android.graphics.Color.parseColor("#EF4444"))
    private val colorDarkBg = ColorProvider(android.graphics.Color.parseColor("#0A0E17"))
    private val colorCardSurface = ColorProvider(android.graphics.Color.parseColor("#121826"))
    private val colorTextMuted = ColorProvider(android.graphics.Color.parseColor("#94A3B8"))
    private val colorWhite = ColorProvider(android.graphics.Color.WHITE)

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            GlanceTheme {
                val prefs = currentState<androidx.datastore.preferences.core.Preferences>()
                
                val prayerName = prefs[AstrolabeWidgetKeys.PRAYER_NAME] ?: "الظهر"
                val prayerTime = prefs[AstrolabeWidgetKeys.PRAYER_TIME] ?: "12:22 م"
                val prayerProgress = prefs[AstrolabeWidgetKeys.PRAYER_PROGRESS] ?: 0.45
                val hijriDate = prefs[AstrolabeWidgetKeys.HIJRI_DATE] ?: "23 صفر 1448"
                val medName = prefs[AstrolabeWidgetKeys.MED_NAME] ?: "كونكور"
                val medDose = prefs[AstrolabeWidgetKeys.MED_DOSE] ?: "5mg"
                val isMedDue = prefs[AstrolabeWidgetKeys.IS_MED_DUE] ?: false

                AstrolabeWidgetContent(
                    prayerName = prayerName,
                    prayerTime = prayerTime,
                    prayerProgress = prayerProgress.toFloat(),
                    hijriDate = hijriDate,
                    medName = medName,
                    medDose = medDose,
                    isMedDue = isMedDue
                )
            }
        }
    }

    @Composable
    private fun AstrolabeWidgetContent(
        prayerName: String,
        prayerTime: String,
        prayerProgress: Float,
        hijriDate: String,
        medName: String,
        medDose: String,
        isMedDue: Boolean
    ) {
        Box(
            modifier = GlanceModifier
                .fillMaxSize()
                .background(colorDarkBg)
                .cornerRadius(18.dp)
                .padding(12.dp)
                .clickable(actionStartActivity<MainActivity>())
        ) {
            Column(modifier = GlanceModifier.fillMaxSize()) {
                // شريط الرأس (اسم التطبيق والتاريخ الهجري)
                Row(
                    modifier = GlanceModifier.fillMaxWidth(),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text(
                        text = "الإسطرلاب",
                        style = TextStyle(
                            color = colorAstroGold,
                            fontSize = 11.sp,
                            fontWeight = FontWeight.Bold
                        )
                    )
                    Spacer(modifier = GlanceModifier.defaultWeight())
                    Text(
                        text = hijriDate,
                        style = TextStyle(color = colorTextMuted, fontSize = 10.sp)
                    )
                }

                Spacer(modifier = GlanceModifier.height(8.dp))

                // قسم الصلاة والقوس الفلكي
                Row(
                    modifier = GlanceModifier.fillMaxWidth(),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Column {
                        Text(
                            text = "صلاة $prayerName",
                            style = TextStyle(color = colorWhite, fontSize = 14.sp, fontWeight = FontWeight.Bold)
                        )
                        Text(
                            text = "الأذان $prayerTime",
                            style = TextStyle(color = colorTextMuted, fontSize = 11.sp)
                        )
                    }
                    Spacer(modifier = GlanceModifier.defaultWeight())
                    Text(
                        text = prayerTime,
                        style = TextStyle(
                            color = colorAstroGold,
                            fontSize = 15.sp,
                            fontWeight = FontWeight.Bold
                        )
                    )
                }

                Spacer(modifier = GlanceModifier.height(6.dp))

                // مقياس تقدم قوس الشمس
                LinearProgressIndicator(
                    progress = prayerProgress,
                    modifier = GlanceModifier.fillMaxWidth().height(4.dp).cornerRadius(2.dp),
                    color = colorAstroGold,
                    backgroundColor = ColorProvider(android.graphics.Color.parseColor("#1E293B"))
                )

                Spacer(modifier = GlanceModifier.height(8.dp))

                // بطاقة الدواء المدمجة
                Row(
                    modifier = GlanceModifier
                        .fillMaxWidth()
                        .background(colorCardSurface)
                        .cornerRadius(10.dp)
                        .padding(horizontal = 8.dp, vertical = 6.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text(
                        text = "$medName ($medDose)",
                        style = TextStyle(color = colorWhite, fontSize = 11.sp)
                    )
                    Spacer(modifier = GlanceModifier.defaultWeight())
                    Text(
                        text = if (isMedDue) "حان الوقت" else "بعد الظهر",
                        style = TextStyle(
                            color = if (isMedDue) colorCriticalRed else colorHealthEmerald,
                            fontSize = 10.sp,
                            fontWeight = FontWeight.Bold
                        )
                    )
                }
            }
        }
    }
}
