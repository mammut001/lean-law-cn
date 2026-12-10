import { cn } from "@/lib/utils"

const KW =
  /\b(def|theorem|example|structure|inductive|where|deriving|namespace|end|import|open|by|if|then|else|fun|match|with|let|have|abbrev|instance|true|false)\b/g
const TACTIC = /\b(decide|simp|omega|unfold|exact|rfl)\b/g

type Tok = { t: string; c?: string }

function tokenize(line: string): Tok[] {
  // 注释
  const ci = line.indexOf("--")
  if (/^\s*(\/-|-\/|\/--)/.test(line) || line.trimStart().startsWith("--")) return [{ t: line, c: "text-ink-3" }]
  const code = ci >= 0 && !line.slice(0, ci).includes('"') ? line.slice(0, ci) : line
  const rest = code === line ? "" : line.slice(code.length)
  const toks: Tok[] = []
  // 字符串
  const parts = code.split(/("(?:[^"\\]|\\.)*")/)
  for (const part of parts) {
    if (part.startsWith('"')) {
      toks.push({ t: part, c: "text-ink-2" })
      continue
    }
    let last = 0
    const re = new RegExp(`${KW.source}|${TACTIC.source}`, "g")
    for (const m of part.matchAll(re)) {
      if (m.index! > last) toks.push({ t: part.slice(last, m.index) })
      toks.push({ t: m[0], c: m[1] ? "font-semibold text-ink" : "italic text-ink" })
      last = m.index! + m[0].length
    }
    if (last < part.length) toks.push({ t: part.slice(last) })
  }
  if (rest) toks.push({ t: rest, c: "text-ink-3" })
  return toks
}

/** Lean 源码，原样显示，只做最简单的着色。 */
export function LeanCode({
  code,
  className,
  caption,
  wrap,
}: {
  code: string
  className?: string
  caption?: string
  /** 长行折行显示（字符串里的中文原文） */
  wrap?: boolean
}) {
  const lines = code.replace(/\n+$/, "").split("\n")
  // 先算出哪些行在块注释 /- … -/ 里
  const comment: boolean[] = []
  let inBlock = false
  for (const ln of lines) {
    const starts = /^\s*\/-/.test(ln)
    if (starts) inBlock = true
    comment.push(inBlock)
    if (inBlock && ln.includes("-/")) inBlock = false
  }
  return (
    <figure className={cn("min-w-0", className)}>
      <pre
        className={cn(
          "rounded-[3px] border border-rule bg-paper-2 px-4 py-3 font-mono text-[0.8125rem] leading-[1.7] text-ink-2",
          wrap ? "whitespace-pre-wrap [overflow-wrap:anywhere]" : "overflow-x-auto",
        )}
      >
        <code>
          {lines.map((ln, i) => {
            const isComment = comment[i]
            return (
              <span key={i} className="block">
                {isComment ? (
                  <span className="text-ink-3">{ln || " "}</span>
                ) : (
                  tokenize(ln).map((t, j) => (
                    <span key={j} className={t.c}>
                      {t.t}
                    </span>
                  ))
                )}
                {ln === "" && " "}
              </span>
            )
          })}
        </code>
      </pre>
      {caption && <figcaption className="mt-2 text-sm text-ink-3">{caption}</figcaption>}
    </figure>
  )
}

/** 从一整个 Lean 文件里取出某几个声明（连同紧挨着的文档注释）。 */
export function pickDecls(src: string, names: string[]): string {
  const lines = src.split("\n")
  const out: string[] = []
  for (const name of names) {
    const re = new RegExp(`^(def|theorem|structure|inductive)\\s+${name.replace(/\./g, "\\.")}\\b`)
    const i = lines.findIndex((l) => re.test(l))
    if (i < 0) continue
    let s = i
    if (i > 0 && lines[i - 1].trim().endsWith("-/")) {
      s = i - 1
      while (s > 0 && !lines[s].trimStart().startsWith("/--")) s--
    }
    let e = i + 1
    while (e < lines.length && lines[e].trim() !== "" && !/^(def|theorem|structure|inductive|example|\/--|--|end)(\s|$)/.test(lines[e])) e++
    out.push(lines.slice(s, e).join("\n"))
  }
  return out.join("\n\n")
}
