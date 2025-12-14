# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

### NOTE
Webコンテナで複数のプロセスを起動するため、overmindを利用
docker-composeの web の tty: true を設定すると先頭のプロセスしか起動しないためコメントアウト（foremanからの変更点）

デバッグは pry-rails, pry-byebugが必要。下記コマンドでブレークポイントを設定する
```
binding.pry
```
ステップ実行するには次のコマンドでコンテナに入る
```
docker-compose exec web connect
```
