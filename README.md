# OrangeFox Recovery для Galaxy Watch6 44mm (SM-R940 / fresh6bl)

Сборка OrangeFox Recovery R12.0 (ветка `fox_12.1`) через GitHub Actions.

- Официальная прошивка-источник: `R940XXS2CZF5` (OXM, Wear OS 16, июль 2026).
- Из стокового `recovery.img` взяты ядро, dtb, recovery_dtbo, модули ядра
  (`lib/modules`) и firmware (`vendor/firmware`).
- Дерево устройства: `device/samsung/fresh6bl` (на основе рабочего дерева TWRP,
  дополнено `fox_fresh6bl.mk` и `vendorsetup.sh`).
- Workflow: `.github/workflows/build.yml` — синхронизация OrangeFox `fox_12.1`
  (`OrangeFox/sync`), затем `lunch twrp_fresh6bl-eng && mka recoveryimage`.

Результаты сборки (артефакты workflow и GitHub Release):

- `OrangeFox-R12.0-Unofficial-fresh6bl.img` — образ recovery для раздела `recovery`;
- `OrangeFox-R12.0-Unofficial-fresh6bl.tar` — тот же образ в tar (Odin, слот AP);
- `OrangeFox-R12.0-Unofficial-fresh6bl.zip` — установщик OrangeFox;
- `orangefox-recovery.img` — копия образа с простым именем;
- `orangefox-fresh6bl-with-dk-vbmeta.tar` — `recovery.img` + `vbmeta.img` из
  `R940-DiamondKernel` одним tar для слота AP (отключает проверку AVB/dm-verity);
- `SHA256SUMS.txt` — контрольные суммы.

Прошивка:

- Разблокированный загрузчик обязателен (разблокировка стирает данные).
- Прошивать через Odin (или аналог для часов) в слот AP.
- Образ подписан тестовым ключом AVB — на заблокированном загрузчике не загрузится.
- ВНИМАНИЕ: сборка на реальных часах не проверялась. Возможны проблемы
  с загрузкой/тачем/дисплеем. Перед прошивкой сохраните данные.
- Для возврата — полная стоковая прошивка (AP, BL, CSC_OXM).

Скрин: 432x432 (квадратный AMOLED), в теме OrangeFox задано `OF_SCREEN_H := 1080`.
Крипто/расшифровка данных не включены (`TW_INCLUDE_CRYPTO` не задан).
