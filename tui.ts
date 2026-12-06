import { Plugin } from "@opencode/plugin/tui"
import { GoUsageRpc } from "./rpc.js"

export default Plugin.define({
  id: "go-usage-tui",
  setup(context) {
    const goUsage = context.client.rpc(GoUsageRpc)
    return goUsage.events.on("warning", (event) => {
      const { message } = event.data as { message: string }
      context.ui.toast.show({
        title: "OpenCode Go 用量预警",
        message,
        variant: "warning",
        duration: 8000,
      })
    })
  },
})
