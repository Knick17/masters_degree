# Данные NAAD за 2018 год

NetCDF-файлы не хранятся в Git из-за их размера. Скачайте необходимые наборы данных по ссылкам ниже и положите файлы непосредственно в каталог `data/`, не изменяя их имена.

| № | Файл | Размер | Ссылка |
|---:|---|---:|---|
| 1 | `NAAD14km_mslhf_2018.nc` | 3.3 ГБ | [Скачать](http://cloud.mail.ru/public/k2nL/8tbPKmQXSTyzdYkCgNzaU6x1GPEqDuP3uTWivgVCR) |
| 2 | `NAAD14km_t2_2018.nc` | 3.3 ГБ | [Скачать](http://cloud.mail.ru/public/k7KT/egmQrjZ5JQX9dbpzQpRgLkz2kZDcKkJEth1RFQko7) |
| 3 | `NAAD14km_msshf_2018.nc` | 3.3 ГБ | [Скачать](http://cloud.mail.ru/public/k3Qk/1LitvW4AKnpiHsdAqV4rfCLGyBuk5sqUQc8T7kBes) |

Назначение файлов:

- `t2` — температура воздуха на высоте 2 м;
- `mslhf` — средний поверхностный поток скрытого тепла;
- `msshf` — средний поверхностный поток явного тепла.

Для работы `EDA/eda_101.ipynb` достаточно файла `NAAD14km_t2_2018.nc`.
