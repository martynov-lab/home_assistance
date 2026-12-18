package com.martynovlab.home_assistance

import android.content.SharedPreferences
import org.json.JSONObject
import java.util.Locale
import kotlin.math.roundToInt

/** Widget storage keys; the Flutter side writes the same ones. */
object MeteoWidgetData {
    const val BASE_URL = "base_url"
    const val CO2 = "co2"
    const val CO2_LEVEL = "co2_level"
    const val TEMPERATURE = "temperature"
    const val HUMIDITY = "humidity"
    const val PRESSURE = "pressure"
    const val BATTERY = "battery"
    const val UPDATED_AT = "updated_at"

    /** Stores a `/state` response in the same format as the app does. */
    fun save(prefs: SharedPreferences, state: JSONObject, now: Long) {
        prefs.edit()
            .putOrRemove(CO2, state.optNumber("co2")?.toInt()?.toString())
            .putOrRemove(CO2_LEVEL, state.optStringOrNull("co2_level"))
            .putOrRemove(
                TEMPERATURE,
                state.optNumber("temperature")?.let { String.format(Locale.ROOT, "%.1f", it.toDouble()) },
            )
            .putOrRemove(HUMIDITY, state.optNumber("humidity")?.toDouble()?.roundToInt()?.toString())
            .putOrRemove(PRESSURE, state.optNumber("pressure_mmhg")?.toDouble()?.roundToInt()?.toString())
            .putOrRemove(BATTERY, state.optJSONObject("battery")?.optNumber("percent")?.toInt()?.toString())
            .putString(UPDATED_AT, now.toString())
            .apply()
    }

    private fun SharedPreferences.Editor.putOrRemove(key: String, value: String?) =
        if (value == null) remove(key) else putString(key, value)

    private fun JSONObject.optNumber(key: String): Number? =
        if (isNull(key)) null else opt(key) as? Number

    private fun JSONObject.optStringOrNull(key: String): String? =
        if (isNull(key)) null else optString(key)
}
