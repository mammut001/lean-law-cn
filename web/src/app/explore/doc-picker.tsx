"use client"

import { useMemo, useState } from "react"
import { CheckIcon, ChevronsUpDownIcon } from "lucide-react"
import {
  Command,
  CommandEmpty,
  CommandGroup,
  CommandInput,
  CommandItem,
  CommandList,
} from "@/components/ui/command"
import { Popover, PopoverContent, PopoverTrigger } from "@/components/ui/popover"
import type { CorpusDoc } from "@/lib/types"
import { GROUP_ORDER, GROUP_SHORT } from "@/lib/site"
import { cn } from "@/lib/utils"

const LIMIT = 120

/** 选文件：按标题搜，按类别筛。1713 份一次只列前 120 份，免得列表太长。 */
export function DocPicker({
  docs,
  current,
  onPick,
}: {
  docs: CorpusDoc[] | null
  current: string
  onPick: (id: string) => void
}) {
  const [open, setOpen] = useState(false)
  const [query, setQuery] = useState("")
  const [group, setGroup] = useState("")

  const sorted = useMemo(
    () =>
      [...(docs ?? [])].sort(
        (a, b) =>
          GROUP_ORDER.indexOf(a.group as (typeof GROUP_ORDER)[number]) -
            GROUP_ORDER.indexOf(b.group as (typeof GROUP_ORDER)[number]) || b.published.localeCompare(a.published),
      ),
    [docs],
  )
  const counts = useMemo(() => {
    const m = new Map<string, number>()
    for (const d of sorted) m.set(d.group, (m.get(d.group) ?? 0) + 1)
    return m
  }, [sorted])
  const hits = useMemo(() => {
    const terms = query.trim().split(/\s+/).filter(Boolean)
    return sorted.filter((d) => (!group || d.group === group) && terms.every((t) => d.title.includes(t)))
  }, [sorted, query, group])
  const shown = hits.slice(0, LIMIT)
  const title = docs?.find((d) => d.id === current)?.title

  return (
    <Popover open={open} onOpenChange={setOpen}>
      <PopoverTrigger asChild>
        <button
          type="button"
          aria-label="选择文件"
          className="flex h-10 w-full max-w-[34rem] min-w-0 items-center gap-2 rounded-[3px] border border-ink-3 bg-paper px-3 text-left font-serif text-[1.0625rem] text-ink hover:border-ink focus-visible:ring-2 focus-visible:ring-ink/30 focus-visible:outline-none"
        >
          <span className="min-w-0 flex-1 truncate">{title ?? "选择文件"}</span>
          <ChevronsUpDownIcon className="size-4 shrink-0 text-ink-3" aria-hidden />
        </button>
      </PopoverTrigger>
      <PopoverContent align="start" className="w-[min(40rem,calc(100vw-2rem))] gap-0 rounded-[3px] p-0">
        <Command shouldFilter={false} className="rounded-[3px]!">
          <CommandInput value={query} onValueChange={setQuery} placeholder="按标题搜：刑法、婚姻家庭、劳动争议……" />
          <div className="flex flex-wrap gap-1 px-2 pt-2 pb-1" role="group" aria-label="按类别筛选">
            {["", ...GROUP_ORDER.filter((g) => counts.has(g))].map((g) => (
              <button
                key={g || "all"}
                type="button"
                onClick={() => setGroup(g)}
                aria-pressed={group === g}
                className={cn(
                  "rounded-[2px] px-2 py-0.5 text-xs",
                  group === g ? "bg-ink text-paper" : "text-ink-2 hover:bg-paper-2",
                )}
              >
                {g ? (GROUP_SHORT[g] ?? g) : "全部"}
                <span className="ml-1 tabular-nums opacity-70">{g ? counts.get(g) : sorted.length}</span>
              </button>
            ))}
          </div>
          <CommandList className="max-h-[min(60vh,28rem)]">
            {!docs ? (
              <p className="py-6 text-center text-sm text-ink-3">正在载入文件清单……</p>
            ) : (
              <CommandEmpty>没有标题含“{query.trim()}”的文件</CommandEmpty>
            )}
            {GROUP_ORDER.map((g) => {
              const items = shown.filter((d) => d.group === g)
              if (!items.length) return null
              return (
                <CommandGroup key={g} heading={GROUP_SHORT[g] ?? g}>
                  {items.map((d) => (
                    <CommandItem
                      key={d.id}
                      value={d.id}
                      onSelect={() => {
                        onPick(d.id)
                        setOpen(false)
                      }}
                      className="gap-2 rounded-[2px]"
                    >
                      <CheckIcon className={cn("size-4 shrink-0", d.id === current ? "opacity-100" : "opacity-0")} />
                      <span className="min-w-0 flex-1 truncate">{d.title}</span>
                      <span className="shrink-0 text-xs text-ink-3 tabular-nums">
                        {d.articles ? `${d.articles} 条` : "不分条"}　{d.published}
                      </span>
                    </CommandItem>
                  ))}
                </CommandGroup>
              )
            })}
            {hits.length > LIMIT && (
              <p className="px-3 py-2 text-xs text-ink-3">还有 {hits.length - LIMIT} 份没列出，输入标题里的字缩小范围。</p>
            )}
          </CommandList>
        </Command>
      </PopoverContent>
    </Popover>
  )
}
