import { Rpc } from "@opencode/plugin/rpc"

/** OpenCode Go 用量预警的跨端事件。 */
export const GoUsageRpc = Rpc.define({
  id: "go-usage",
  methods: {},
  events: {
    warning: {
      schema: {
        type: "object",
        properties: {
          message: { type: "string" },
        },
        required: ["message"],
        additionalProperties: false,
      },
    },
  },
})
