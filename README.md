# TWRP Device Tree – KYV41

KYOCERA KYV41 向け TWRP デバイスツリーです。

## Features

- Android 8.1.0 ベース
- `/data` の暗号化・復号に対応

## Data Decryption

`/data` の復号は Stock ROM の暗号化方式および関連コンポーネントに依存します。
異なる ROM やバージョンでは、正常に復号できない場合があります。
