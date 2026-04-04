-- SQL-скрипт создания таблицы `weather_history`
-- Данный синтаксис полностью соответствует внутренней реализации Room Database
-- на основе класса-сущности WeatherEntity.kt

CREATE TABLE IF NOT EXISTS `weather_history` (
    `id` INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    `city_name` TEXT NOT NULL,
    `temperature` REAL NOT NULL,
    `description` TEXT NOT NULL,
    `humidity` INTEGER NOT NULL,
    `timestamp` INTEGER NOT NULL DEFAULT (strftime('%s','now') * 1000)
);

-- Индексы можно добавить здесь при необходимости (например, для быстрого поиска по городу)
-- CREATE INDEX `index_weather_history_city_name` ON `weather_history` (`city_name`);
