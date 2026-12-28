# Changelog

## [0.1.0-rc.16](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.15...v0.1.0-rc.16) (2026-12-28)


### Features

* clear the status when the agent stops working ([#37](https://github.com/usespotlightai/terraform-spotlight-slack/issues/37)) ([e90d041](https://github.com/usespotlightai/terraform-spotlight-slack/commit/e90d0414803b9623956510d3b00200c6003632d8))
* say which agent speaks, and post what it says on a task ([#36](https://github.com/usespotlightai/terraform-spotlight-slack/issues/36)) ([99eb39f](https://github.com/usespotlightai/terraform-spotlight-slack/commit/99eb39f1db38d10fe430a1e7bb07110a03a24af3))
* set the status with Slack's agent sessions when asked ([#34](https://github.com/usespotlightai/terraform-spotlight-slack/issues/34)) ([4c216d5](https://github.com/usespotlightai/terraform-spotlight-slack/commit/4c216d545208035be6e5af870fa9ce46d26bf7c8))

## [0.1.0-rc.15](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.14...v0.1.0-rc.15) (2026-12-22)


### Features

* bring the first message of the thread with a mention in a thread ([#31](https://github.com/usespotlightai/terraform-spotlight-slack/issues/31)) ([5e816a1](https://github.com/usespotlightai/terraform-spotlight-slack/commit/5e816a120bc6358b52bf7c9c495812b12e01551f))
* continue a chat with a plain reply in its thread ([#33](https://github.com/usespotlightai/terraform-spotlight-slack/issues/33)) ([a81ff82](https://github.com/usespotlightai/terraform-spotlight-slack/commit/a81ff825fbd34fa89239ff6661ff639c8f7905fe))

## [0.1.0-rc.14](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.13...v0.1.0-rc.14) (2026-11-18)


### Bug Fixes

* **SPO-296:** stop naming grade requests, which Spotlight no longer opens ([#29](https://github.com/usespotlightai/terraform-spotlight-slack/issues/29)) ([55536eb](https://github.com/usespotlightai/terraform-spotlight-slack/commit/55536eb9ed608f3609c83c85a07d774ef61ab250))

## [0.1.0-rc.13](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.12...v0.1.0-rc.13) (2026-11-15)


### ⚠ BREAKING CHANGES

* **SPO-279:** go back to the bot token, and defer the OAuth install ([#27](https://github.com/usespotlightai/terraform-spotlight-slack/issues/27))

### Features

* **SPO-279:** go back to the bot token, and defer the OAuth install ([#27](https://github.com/usespotlightai/terraform-spotlight-slack/issues/27)) ([55d1122](https://github.com/usespotlightai/terraform-spotlight-slack/commit/55d11223abe4301e245be8cdacea8ec7f8bf30d6))

## [0.1.0-rc.12](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.11...v0.1.0-rc.12) (2026-11-15)


### ⚠ BREAKING CHANGES

* bot_token and bot_token_name are removed. Give client_id and client_secret, apply, and connect the team account.

### Features

* install the Slack app through OAuth, with the team's own app ([#25](https://github.com/usespotlightai/terraform-spotlight-slack/issues/25)) ([fc9fb16](https://github.com/usespotlightai/terraform-spotlight-slack/commit/fc9fb162f8dadae14a982b6907b19f0422ffb760))

## [0.1.0-rc.11](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.10...v0.1.0-rc.11) (2026-11-14)


### Features

* choose what the app posts to Slack ([#23](https://github.com/usespotlightai/terraform-spotlight-slack/issues/23)) ([7d2e2f1](https://github.com/usespotlightai/terraform-spotlight-slack/commit/7d2e2f1d69196f36175b38c8fd7b0b193ddcd2f8))

## [0.1.0-rc.10](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.9...v0.1.0-rc.10) (2026-11-11)


### Bug Fixes

* list the task's pull requests when it finishes ([#21](https://github.com/usespotlightai/terraform-spotlight-slack/issues/21)) ([33ffc34](https://github.com/usespotlightai/terraform-spotlight-slack/commit/33ffc3433f6022770b6482050b447b080ba9ad2d))

## [0.1.0-rc.9](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.8...v0.1.0-rc.9) (2026-11-11)


### Features

* send the Slack mark as the integration's logo ([#19](https://github.com/usespotlightai/terraform-spotlight-slack/issues/19)) ([1a63e89](https://github.com/usespotlightai/terraform-spotlight-slack/commit/1a63e89e30cd25ddd3ba4d18243b122dcb3e3acb))

## [0.1.0-rc.8](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.7...v0.1.0-rc.8) (2026-11-08)


### Bug Fixes

* set the thread status on chat.run-assigned ([#17](https://github.com/usespotlightai/terraform-spotlight-slack/issues/17)) ([3098634](https://github.com/usespotlightai/terraform-spotlight-slack/commit/3098634d00c48b016709f40689b11cfc54430fca))

## [0.1.0-rc.7](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.6...v0.1.0-rc.7) (2026-11-03)


### Bug Fixes

* wait until Slack has processed a question's images before posting it ([#15](https://github.com/usespotlightai/terraform-spotlight-slack/issues/15)) ([448a780](https://github.com/usespotlightai/terraform-spotlight-slack/commit/448a7806eb2f6bb19ac2add6cc1082b5bb069dd3))

## [0.1.0-rc.6](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.5...v0.1.0-rc.6) (2026-11-03)


### Features

* show a question's images in its Slack message ([#13](https://github.com/usespotlightai/terraform-spotlight-slack/issues/13)) ([8384ce7](https://github.com/usespotlightai/terraform-spotlight-slack/commit/8384ce7edf861f19399c215599c71710a5dff7dc))

## [0.1.0-rc.5](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.4...v0.1.0-rc.5) (2026-11-02)


### ⚠ BREAKING CHANGES

* the module needs a Spotlight whose `on` takes a list of bindings. `acknowledge` reacts only to a mention that reopens a task. Turn on interactivity with `webhook_url` as the request URL for the buttons.

### Features

* show a thinking status, buttons and task reactions in Slack ([#11](https://github.com/usespotlightai/terraform-spotlight-slack/issues/11)) ([8d484ea](https://github.com/usespotlightai/terraform-spotlight-slack/commit/8d484ea350ff94d34d4e79d328359ee592f5a954))

## [0.1.0-rc.4](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.3...v0.1.0-rc.4) (2026-11-02)


### Features

* react to a mention that reopens a task ([#10](https://github.com/usespotlightai/terraform-spotlight-slack/issues/10)) ([1005858](https://github.com/usespotlightai/terraform-spotlight-slack/commit/10058584a5b663685a489703a74e4a9842e8b8a2))
* sign a reply with its Slack user and drop the leading mention ([#9](https://github.com/usespotlightai/terraform-spotlight-slack/issues/9)) ([70dd3c4](https://github.com/usespotlightai/terraform-spotlight-slack/commit/70dd3c4f8811e61328fa9ac197f4fc7e42006a3c))


### Bug Fixes

* bring the files of a mention and a reply to the agent ([#7](https://github.com/usespotlightai/terraform-spotlight-slack/issues/7)) ([4faa112](https://github.com/usespotlightai/terraform-spotlight-slack/commit/4faa112fe056352c2c547d0b4b66d079945a876a))

## [0.1.0-rc.3](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.2...v0.1.0-rc.3) (2026-11-02)


### ⚠ BREAKING CHANGES

* **SPO-268:** start an agent chat from a mention ([#4](https://github.com/usespotlightai/terraform-spotlight-slack/issues/4))

### Features

* **SPO-268:** start an agent chat from a mention ([#4](https://github.com/usespotlightai/terraform-spotlight-slack/issues/4)) ([54aefb8](https://github.com/usespotlightai/terraform-spotlight-slack/commit/54aefb8c73c25b08bbe28143c984610097f3b783))

## [0.1.0-rc.2](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.1...v0.1.0-rc.2) (2026-11-01)


### Bug Fixes

* require provider 0.1.0-rc.4 or later and pin exact versions in the usage example ([#2](https://github.com/usespotlightai/terraform-spotlight-slack/issues/2)) ([7fecfb3](https://github.com/usespotlightai/terraform-spotlight-slack/commit/7fecfb38896786e0d3522f7b88e747531e6e27c3))

## [0.1.0-rc.1](https://github.com/usespotlightai/terraform-spotlight-slack/compare/v0.1.0-rc.0...v0.1.0-rc.1) (2026-10-31)


### Features

* add the Slack integration module ([9a5c932](https://github.com/usespotlightai/terraform-spotlight-slack/commit/9a5c93256d6fb00fcba8c0c3258843fd1a7ff1b1))
* react to a mention with the acknowledge emoji ([621d04d](https://github.com/usespotlightai/terraform-spotlight-slack/commit/621d04d8e54dc3b59560c31c674747594cdb0a84))

## Changelog
