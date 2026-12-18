package com.martynovlab.home_assistance

import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.text.format.DateFormat
import android.widget.RemoteViews
import androidx.core.content.ContextCompat
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import java.util.Date

/** Builds the widget layout from the stored readings. */
object MeteoWidgetViews {
    private const val NO_VALUE = "—"

    fun build(context: Context, data: SharedPreferences): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.meteo_widget)
        val level = data.getString(MeteoWidgetData.CO2_LEVEL, null)
        val levelColor = ContextCompat.getColor(context, levelColorRes(level))

        views.setTextViewText(R.id.widget_co2, data.value(MeteoWidgetData.CO2))
        views.setTextColor(R.id.widget_co2, levelColor)
        views.setTextViewText(R.id.widget_co2_level, context.getString(levelLabelRes(level)))
        views.setTextColor(R.id.widget_co2_level, levelColor)
        views.setTextViewText(R.id.widget_temperature, "${data.value(MeteoWidgetData.TEMPERATURE)}°")
        views.setTextViewText(R.id.widget_humidity, "${data.value(MeteoWidgetData.HUMIDITY)}%")
        views.setTextViewText(R.id.widget_pressure, data.value(MeteoWidgetData.PRESSURE))
        views.setTextViewText(R.id.widget_updated, updatedText(context, data))

        views.setOnClickPendingIntent(
            R.id.widget_root,
            HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
        )
        views.setOnClickPendingIntent(R.id.widget_refresh, refreshIntent(context))
        return views
    }

    private fun SharedPreferences.value(key: String) = getString(key, null) ?: NO_VALUE

    private fun updatedText(context: Context, data: SharedPreferences): String {
        val millis = data.getString(MeteoWidgetData.UPDATED_AT, null)?.toLongOrNull()
            ?: return context.getString(R.string.widget_no_data)
        val time = DateFormat.getTimeFormat(context).format(Date(millis))
        return context.getString(R.string.widget_updated, time)
    }

    private fun refreshIntent(context: Context): PendingIntent {
        val intent = Intent(context, MeteoWidgetProvider::class.java)
            .setAction(MeteoWidgetProvider.ACTION_REFRESH)
        return PendingIntent.getBroadcast(
            context,
            0,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    private fun levelColorRes(level: String?) = when (level) {
        "good" -> R.color.widget_good
        "moderate" -> R.color.widget_moderate
        "high" -> R.color.widget_high
        else -> R.color.widget_text_secondary
    }

    private fun levelLabelRes(level: String?) = when (level) {
        "good" -> R.string.widget_level_good
        "moderate" -> R.string.widget_level_moderate
        "high" -> R.string.widget_level_high
        else -> R.string.widget_level_unknown
    }
}
