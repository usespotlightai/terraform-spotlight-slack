variable "create" {
  description = "Whether to create the integration and its secrets. False creates nothing."
  type        = bool
  default     = true
}

variable "workspace" {
  description = "The slug of the Spotlight workspace, as in `acme`."
  type        = string
}

variable "team" {
  description = "The key of the team the integration belongs to, as in `core`."
  type        = string
}

variable "integration" {
  description = "The integration's name in the team. It is the last part of the webhook address, and the first part of every happening and mark kind the integration raises, as in `slack.app_mention`. Fixed for the integration's life."
  type        = string
  default     = "slack"

  validation {
    condition     = can(regex("^[a-z][a-z0-9]*$", var.integration)) && var.integration != "catalog"
    error_message = "integration is one word of lowercase letters and digits, and not catalog."
  }
}

variable "name" {
  description = "What the integration is called in the web app."
  type        = string
  default     = "Slack"
}

variable "logo" {
  description = "The mark the web app shows for the integration, as a base64 data URI of an SVG, PNG, WebP or JPEG image or as an https address. By default, the mark of Slack."
  type        = string
  default     = null
}

variable "spotlight_url" {
  description = "The address of your Spotlight, used only for the `webhook_url` output. Change it for a self-hosted Spotlight."
  type        = string
  default     = "https://app.usespotlight.ai"
}

variable "harness" {
  description = "The harness that answers in a chat started from a mention, as in `codex`. Null uses Spotlight's default harness."
  type        = string
  default     = null

  validation {
    condition     = var.harness == null || can(regex("^[a-z0-9]+(-[a-z0-9]+)*$", var.harness))
    error_message = "harness is lowercase words joined by dashes, as in claude-code."
  }
}

variable "notify" {
  description = "What the app posts to Slack. `questions` posts the questions of tasks. `finished` says in the thread of a task that the task is complete. `inbox_requests` posts the requests that wait for a person in the inbox, such as proposed memories or a station alert, to the channel of their task, or else to `routes[line]`. `notices` posts the notices of the team that are addressed to nobody, such as a config pull request that Spotlight opened, to `notices_channel`."
  type        = set(string)
  default     = ["questions", "finished"]

  validation {
    condition     = alltrue([for each in var.notify : contains(["questions", "finished", "inbox_requests", "notices"], each)])
    error_message = "notify holds only questions, finished, inbox_requests and notices."
  }
}

variable "notices_channel" {
  description = "The Slack channel ID for team notices, as in `C024BE91L`. Needed when `notify` holds `notices`, and not used otherwise."
  type        = string
  default     = null

  validation {
    condition     = var.notices_channel == null ? !contains(var.notify, "notices") : can(regex("^[A-Z0-9]+$", var.notices_channel))
    error_message = "notices_channel is a Slack channel ID, as in C024BE91L, and is needed when notify holds notices."
  }
}

variable "routes" {
  description = "The Slack channel ID for the questions and inbox requests of tasks that do not come from a Slack chat, by line key, as in `{ delivery = \"C024BE91L\" }`. A task created from a Slack chat posts its questions to the channel of that chat, in a new thread."
  type        = map(string)
  default     = {}
}

variable "post_message_approval" {
  description = "When set, each use of the `post-message` tool first asks a person, who is shown this text. Null lets agents and hooks post without asking."
  type        = string
  default     = null
}

variable "acknowledge" {
  description = "The name of the emoji the app reacts with on a mention that reopens a finished task from its thread, as in `eyes`. The bot then needs the `reactions:write` scope. Null turns the reaction off."
  type        = string
  default     = "eyes"

  validation {
    condition     = var.acknowledge == null || can(regex("^[a-z0-9_+'-]+$", var.acknowledge))
    error_message = "acknowledge is an emoji name without colons, as in eyes."
  }
}

variable "status" {
  description = "The status Slack shows in a chat's thread while the agent works, as in `is thinking…`. Slack clears it when the app replies. The bot then needs the `chat:write` scope. With `agent_sessions`, Slack shows its own text instead. Null turns the status off, with `agent_sessions` too."
  type        = string
  default     = "is thinking…"

  validation {
    condition     = var.status == null || can(regex("^[^\"\\\\{}]+$", var.status))
    error_message = "status is a short text without double quotes, backslashes or braces, as in is thinking…."
  }
}

variable "agent_sessions" {
  description = "Whether the status is set with Slack's `agents.sessions.setStatus`, which replaces `assistant.threads.setStatus`. Slack then shows its own text, the app's name and `is working`, in place of `status`, until the app replies in the chat. The Slack app must be declared as an agent, and the bot needs the `chat:write` scope."
  type        = bool
  default     = false
}

variable "finished_reaction" {
  description = "The name of the emoji the app reacts with when a task from Slack is complete, as in `white_check_mark`. It goes on the first message of the task's question thread, or on the mention that started the chat when the task asked nothing. The bot then needs the `reactions:write` scope. Null turns the reaction off."
  type        = string
  default     = "white_check_mark"

  validation {
    condition     = var.finished_reaction == null || can(regex("^[a-z0-9_+'-]+$", var.finished_reaction))
    error_message = "finished_reaction is an emoji name without colons, as in white_check_mark."
  }
}

variable "failed_reaction" {
  description = "The name of the emoji the app reacts with when a run of a task from Slack fails, as in `x`. It goes on the same message as `finished_reaction`, and comes off when the task is complete. Null turns the reaction off."
  type        = string
  default     = "x"

  validation {
    condition     = var.failed_reaction == null || can(regex("^[a-z0-9_+'-]+$", var.failed_reaction))
    error_message = "failed_reaction is an emoji name without colons, as in x."
  }
}

variable "create_secrets" {
  description = "Whether the module creates the two secrets from `signing_secret` and `bot_token`. False uses the workspace secrets named `signing_secret_name` and `bot_token_name`, which you keep yourself; the bot token's secret must then be bound to `slack.com` and `files.slack.com` in the `authorization` header, with the prefix `Bearer `."
  type        = bool
  default     = true
}

variable "signing_secret" {
  description = "The Slack app's signing secret. Needed when `create_secrets` is true."
  type        = string
  default     = null
  sensitive   = true
  ephemeral   = true
}

variable "bot_token" {
  description = "The Slack app's bot token (`xoxb-`). Needed when `create_secrets` is true."
  type        = string
  default     = null
  sensitive   = true
  ephemeral   = true

  validation {
    condition     = !var.create_secrets || (var.signing_secret != null && var.bot_token != null)
    error_message = "Give signing_secret and bot_token, or set create_secrets to false."
  }
}

variable "secret_version" {
  description = "Change it when `signing_secret` or `bot_token` changes, so Terraform sends the new values to Spotlight."
  type        = number
  default     = 1
}

variable "signing_secret_name" {
  description = "The name of the workspace secret that holds the signing secret."
  type        = string
  default     = "SLACK_SIGNING_SECRET"
}

variable "bot_token_name" {
  description = "The name of the workspace secret that holds the bot token."
  type        = string
  default     = "SLACK_BOT_TOKEN"
}
